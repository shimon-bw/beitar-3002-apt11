# encoding: UTF-8
# ============================================================================
#  דירה 11 · בניין 2 · ביתר עילית מגרש 3002 (דגם I)
#  בונה את המודל בתוך SketchUp ביחידות מטריות, מחולק לקבוצות לפי חדרים.
#
#  הרצה:  Window ▸ Ruby Console  ואז להדביק שורה אחת:
#         load "C:/path/to/apt11-build.rb"
#
#  בסוף הריצה הסקריפט שומר beitar-3002-apt11.skp באותה תיקייה.
#
#  כל המידות בסנטימטרים, לפי התוכנית. ראשית הצירים = פינת המעטפת
#  הדרומית-מערבית. ציר Z = גובה.
# ============================================================================

module Apt11

  # ---- פרמטרים גלובליים ----------------------------------------------------
  H_WALL = 270.0        # גובה קירות
  H_PAR  = 110.0        # גובה מעקה מרפסת
  T_DOOR = 210.0        # גובה משקוף דלת
  W_SILL =  90.0        # אדן חלון
  W_HEAD = 220.0        # ראש חלון
  EXT_Y  = 1658.0       # עומק המעטפת (להיפוך ציר Y מהתוכנית)
  SLAB_T =  25.0        # עובי רצפה קונסטרוקטיבית
  FIN_T  =   2.0        # עובי ריצוף
  GLASS  =   2.0        # עובי זכוכית

  # ---- קירות ---------------------------------------------------------------
  # r = [x0,y0,x1,y1] במישור התוכנית · t = ext/int/par · o = פתחים לאורך הציר הארוך
  WALLS = [
    # ---------- מעטפת ----------
    {nm:'ממ״ד – מערב',        r:[4,0,16,299],        t:'ext'},
    {nm:'ממ״ד – צפון',        r:[16,0,377,20],       t:'ext'},
    {nm:'ממ״ד – דלת',         r:[377,0,397,334],     t:'ext',
      o:[{a:213,b:296,bot:0,top:T_DOOR,k:'door'}]},
    {nm:'דופן צפונית',        r:[397,0,912,18],      t:'ext'},
    {nm:'מחסן – מזרח',        r:[912,0,939,507],     t:'ext'},
    {nm:'ממ״ד – חלון',        r:[4,299,210,341],     t:'ext',
      o:[{a:49,b:149,bot:100,top:200,k:'win'}]},   # חלון ממ"ד תקני: 100×100, אדן 100
    {nm:'ממ״ד – דרום',        r:[210,299,377,334],   t:'ext'},
    {nm:'דופן מערבית',        r:[189,334,222,1160],  t:'ext',
      o:[{a:403,b:493,bot:0,top:230,k:'vit'},
         {a:664,b:750,bot:W_SILL,top:W_HEAD,k:'win'}]},
    {nm:'סלון – צפון',        r:[939,480,1233,500],  t:'ext'},
    {nm:'דלת כניסה',          r:[1154,500,1179,690], t:'ext',
      o:[{a:515,b:616,bot:0,top:T_DOOR,k:'door'}]},
    {nm:'כניסה – צפון',       r:[1179,670,1304,690], t:'ext'},
    {nm:'סלון – מזרח',        r:[1292,690,1304,1127],t:'ext'},
    {nm:'ח. שינה 3 – חלון',   r:[222,1127,420,1160], t:'ext',
      o:[{a:246,b:366,bot:W_SILL,top:W_HEAD,k:'win'}]},
    {nm:'סלון – ויטרינה',     r:[990,1127,1292,1160],t:'ext',
      o:[{a:1045,b:1266,bot:0,top:230,k:'vit'}]},
    {nm:'ח. שינה 4 – מערב',   r:[387,1144,420,1500], t:'ext'},
    {nm:'מטבח – מזרח',        r:[990,1160,1023,1500],t:'ext'},
    {nm:'דופן דרומית',        r:[420,1467,1023,1500],t:'ext',
      o:[{a:435,b:554,bot:W_SILL,top:W_HEAD,k:'win'},
         {a:802,b:922,bot:W_SILL,top:W_HEAD,k:'win'}]},

    # ---------- מחיצות פנים ----------
    {nm:'ח. רחצה צפונית – מזרח', r:[577,18,587,184],  t:'int'},
    {nm:'ח. רחצה צפונית – דלת',  r:[397,184,705,194], t:'int',
      o:[{a:494,b:568,bot:0,top:T_DOOR,k:'door'}]},
    {nm:'מחסן – דלת',            r:[705,184,714,502], t:'int',
      o:[{a:228,b:304,bot:0,top:T_DOOR,k:'door'}]},
    {nm:'קיר המסדרון',           r:[577,194,587,1127],t:'int',
      o:[{a:221,b:297,bot:0,top:T_DOOR,k:'door'},
         {a:341,b:421,bot:0,top:T_DOOR,k:'door'},
         {a:678,b:772,bot:0,top:T_DOOR,k:'door'},
         {a:866,b:942,bot:0,top:T_DOOR,k:'door'}]},
    {nm:'ח. שינה 2 – צפון',      r:[397,324,577,334], t:'int'},
    {nm:'שירותים – צפון',        r:[714,324,912,334], t:'int'},
    {nm:'אסלה – דלת',            r:[812,334,822,497], t:'int',
      o:[{a:412,b:490,bot:0,top:T_DOOR,k:'door'}]},
    {nm:'אסלה – דרום',           r:[812,497,912,507], t:'int'},
    {nm:'סלון – מחיצה צפונית',   r:[919,500,1159,507],t:'int'},
    {nm:'ח. שינה 2 – דרום',      r:[222,609,577,619], t:'int'},
    {nm:'מסדרון – מזרח',         r:[703,609,713,1467],t:'int'},
    {nm:'מ. שרות ← ח. רחצה',     r:[402,619,412,847], t:'int',
      o:[{a:689,b:759,bot:0,top:T_DOOR,k:'door'}]},
    {nm:'ח. רחצה / מ. שרות – דרום', r:[222,847,577,857], t:'int'},
    {nm:'מטבח – קטע קיר',        r:[713,1012,783,1022],t:'int'},
    {nm:'ח. שינה 4 – דלת',       r:[420,1127,703,1137],t:'int',
      o:[{a:620,b:697,bot:0,top:T_DOOR,k:'door'}]},

    # ---------- מעקות מרפסות ----------
    {nm:'מעקה מרפסת 2 – מערב',   r:[0,341,19,1015],    t:'par'},
    {nm:'מעקה מרפסת 2 – דרום',   r:[0,1005,189,1015],  t:'par'},
    {nm:'מעקה מרפסת 1 – מערב',   r:[206,1160,216,1658],t:'par'},
    {nm:'מעקה מרפסת 1 – דרום',   r:[216,1648,1292,1658],t:'par'},
    {nm:'מעקה מרפסת 1 – מזרח',   r:[1292,1127,1304,1658],t:'par'}
  ]

  # ---- רצפה קונסטרוקטיבית ---------------------------------------------------
  SLAB_APT = [
    [4,0,939,341], [189,341,939,507], [939,480,1233,507],
    [189,507,1179,690], [189,690,1304,1160], [387,1160,1023,1500]
  ]
  SLAB_BAL = [
    [0,341,189,1015], [216,1160,387,1658],
    [1023,1160,1292,1658], [387,1500,1023,1658]
  ]

  # ---- חדרים ---------------------------------------------------------------
  # p = מלבני השטח הפנוי · d = מידות מהטבלה · c = גוון ריצוף
  ROOMS = [
    {n:'ח. שינה / ממ״ד', d:'356×274',  c:[232,220,200], p:[[16,20,377,299]]},
    {n:'ח. רחצה',        d:'176×161',  c:[207,220,224], p:[[397,18,577,184]]},
    {n:'מחסן דירתי',     d:'327×301',  c:[210,206,198], p:[[587,18,714,194],[714,18,912,324]]},
    {n:'מבואה',          d:'',         c:[222,218,210], p:[[397,194,705,324]]},
    {n:'ח. שינה 2',      d:'350×270',  c:[232,220,200], p:[[222,334,577,609]]},
    {n:'מסדרון',         d:'',         c:[222,218,210], p:[[587,334,703,1127]]},
    {n:'שירותים',        d:'87×158',   c:[207,220,224], p:[[714,334,812,501],[822,334,912,497]]},
    {n:'מ. שרות',        d:'175×224',  c:[207,220,224], p:[[222,619,402,847]]},
    {n:'ח. רחצה ראשית',  d:'160×224',  c:[207,220,224], p:[[412,619,577,847]]},
    {n:'ח. שינה 3',      d:'350×265',  c:[232,220,200], p:[[222,857,577,1127]]},
    {n:'ח. שינה 4',      d:'279×325',  c:[232,220,200], p:[[420,1137,703,1467]]},
    {n:'מטבח',           d:'271×450',  c:[230,214,189], p:[[713,1022,990,1467]]},
    {n:'סלון',           d:'436/576 × 500/427', c:[230,214,189],
      p:[[713,507,1154,690],[713,690,990,1022],[990,690,1292,1127]]},
    {n:'מרפסת 1',        d:'37.04 מ״ר', c:[207,203,194],
      p:[[216,1160,387,1658],[1023,1160,1292,1658],[387,1500,1023,1658]]},
    {n:'מרפסת 2',        d:'10.74 מ״ר', c:[207,203,194], p:[[0,341,189,1015]]}
  ]

  # ==========================================================================
  #  עזרים
  # ==========================================================================

  def self.cm(v)
    v / 2.54                                   # ס"מ → אינץ' (היחידה הפנימית)
  end

  def self.pt(x, y, z)
    Geom::Point3d.new(cm(x), cm(EXT_Y - y), cm(z))   # היפוך Y: בתוכנית הוא יורד
  end

  def self.box(ents, x0, y0, x1, y1, z0, z1, mat = nil, name = nil)
    return nil if (x1 - x0).abs < 0.05 || (y1 - y0).abs < 0.05 || (z1 - z0).abs < 0.05
    g = ents.add_group
    g.name = name if name
    f = g.entities.add_face([pt(x0, y0, z0), pt(x1, y0, z0),
                             pt(x1, y1, z0), pt(x0, y1, z0)])
    return nil if f.nil?
    f.reverse! if f.normal.z < 0
    f.pushpull(cm(z1 - z0))
    if mat
      g.entities.grep(Sketchup::Face).each do |fc|
        fc.material = mat
        fc.back_material = mat
      end
    end
    g
  end

  def self.material(model, name, rgb, alpha = 1.0)
    m = model.materials[name] || model.materials.add(name)
    m.color = Sketchup::Color.new(rgb[0], rgb[1], rgb[2])
    m.alpha = alpha
    m
  end

  def self.tag(model, name)
    model.layers[name] || model.layers.add(name)
  end

  def self.assign_tag(group, layer)
    group.layer = layer if group
  end

  # ---- בניית קיר בודד, עם חיתוך הפתחים -------------------------------------
  def self.build_wall(parent_ents, w, mats, glass_ents)
    x0, y0, x1, y1 = w[:r]
    h    = (w[:t] == 'par') ? H_PAR : H_WALL
    vert = (x1 - x0) < (y1 - y0)                 # קיר אנכי בתוכנית?
    a0, a1 = vert ? [y0, y1] : [x0, x1]
    mat  = mats[w[:t]]

    g = parent_ents.add_group
    g.name = w[:nm] || 'קיר'

    seg = lambda do |b0, b1, z0, z1|
      if vert
        box(g.entities, x0, b0, x1, b1, z0, z1, mat)
      else
        box(g.entities, b0, y0, b1, y1, z0, z1, mat)
      end
    end

    ops = (w[:o] || []).sort_by { |o| o[:a] }
    cur = a0
    ops.each do |o|
      seg.call(cur, o[:a], 0, h)                            # קטע מלא לפני הפתח
      seg.call(o[:a], o[:b], 0, o[:bot]) if o[:bot] > 0     # מתחת לפתח (אדן)
      seg.call(o[:a], o[:b], o[:top], h) if o[:top] < h     # מעל הפתח (משקוף)
      cur = o[:b]

      # זכוכית בחלונות ובוויטרינות
      next unless %w[win vit].include?(o[:k])
      cx = (x0 + x1) / 2.0
      cy = (y0 + y1) / 2.0
      gl = if vert
             box(glass_ents, cx - GLASS / 2, o[:a], cx + GLASS / 2, o[:b],
                 o[:bot], o[:top], mats['glass'], "זכוכית · #{w[:nm]}")
           else
             box(glass_ents, o[:a], cy - GLASS / 2, o[:b], cy + GLASS / 2,
                 o[:bot], o[:top], mats['glass'], "זכוכית · #{w[:nm]}")
           end
      gl
    end
    seg.call(cur, a1, 0, h)                                 # קטע אחרון
    g
  end

  # ==========================================================================
  #  הבנייה
  # ==========================================================================

  def self.build
    model = Sketchup.active_model
    model.start_operation('בניית דירה 11 · ביתר 3002', true)

    # יחידות מטריות — סנטימטרים, תצוגה עשרונית
    begin
      op = model.options['UnitsOptions']
      op['LengthUnit']      = 3     # 3 = סנטימטר
      op['LengthFormat']    = 2     # עשרוני
      op['LengthPrecision'] = 1
      op['AreaUnit']        = 3     # מ"ר
      op['VolumeUnit']      = 3     # מ"ק
    rescue StandardError
      # גרסאות ישנות לא מכירות את כל המפתחות — לא קריטי
    end

    ents = model.entities

    mats = {
      'ext'   => material(model, 'קיר חוץ',      [222, 219, 212]),
      'int'   => material(model, 'מחיצת גבס',    [234, 232, 227]),
      'par'   => material(model, 'מעקה',         [210, 207, 200]),
      'slab'  => material(model, 'בטון',         [168, 168, 165]),
      'glass' => material(model, 'זכוכית',       [150, 190, 205], 0.35)
    }

    t_ext   = tag(model, 'קירות חוץ')
    t_int   = tag(model, 'מחיצות פנים')
    t_par   = tag(model, 'מעקות מרפסת')
    t_slab  = tag(model, 'רצפה')
    t_glass = tag(model, 'זכוכית')
    t_lbl   = tag(model, 'תוויות')

    root = ents.add_group
    root.name = 'דירה 11 · בניין 2 · מגרש 3002'
    r = root.entities

    # ---------- רצפה קונסטרוקטיבית ----------
    g_slab = r.add_group
    g_slab.name = 'רצפה'
    SLAB_APT.each_with_index do |q, i|
      box(g_slab.entities, q[0], q[1], q[2], q[3], -SLAB_T, 0, mats['slab'], "תקרה #{i + 1}")
    end
    SLAB_BAL.each_with_index do |q, i|
      box(g_slab.entities, q[0], q[1], q[2], q[3], -SLAB_T, 0, mats['slab'], "מרפסת #{i + 1}")
    end
    assign_tag(g_slab, t_slab)

    # ---------- קירות ----------
    g_ext = r.add_group ; g_ext.name = 'קירות חוץ'
    g_int = r.add_group ; g_int.name = 'מחיצות פנים'
    g_par = r.add_group ; g_par.name = 'מעקות מרפסת'
    g_gls = r.add_group ; g_gls.name = 'זכוכית'

    WALLS.each do |w|
      parent = case w[:t]
               when 'ext' then g_ext
               when 'par' then g_par
               else            g_int
               end
      wg = build_wall(parent.entities, w, mats, g_gls.entities)
      assign_tag(wg, w[:t] == 'ext' ? t_ext : (w[:t] == 'par' ? t_par : t_int))
    end

    assign_tag(g_ext, t_ext)
    assign_tag(g_int, t_int)
    assign_tag(g_par, t_par)
    assign_tag(g_gls, t_glass)
    g_gls.entities.grep(Sketchup::Group).each { |gg| assign_tag(gg, t_glass) }

    # ---------- חדרים ----------
    g_rooms = r.add_group
    g_rooms.name = 'חדרים'

    ROOMS.each_with_index do |rm, i|
      num   = format('%02d', i + 1)
      label = rm[:d].empty? ? rm[:n] : "#{rm[:n]} · #{rm[:d]}"
      t_room = tag(model, "חדר · #{rm[:n]}")

      rg = g_rooms.entities.add_group
      rg.name = "#{num} · #{label}"
      mat = material(model, "ריצוף · #{rm[:n]}", rm[:c])

      area = 0.0
      rm[:p].each_with_index do |q, k|
        box(rg.entities, q[0], q[1], q[2], q[3], 0, FIN_T, mat, "ריצוף #{k + 1}")
        area += (q[2] - q[0]) * (q[3] - q[1])
      end

      # תווית שם בתוך הקבוצה, על שכבה נפרדת כדי שאפשר לכבות
      cx = rm[:p].map { |q| (q[0] + q[2]) / 2.0 }.inject(:+) / rm[:p].size
      cy = rm[:p].map { |q| (q[1] + q[3]) / 2.0 }.inject(:+) / rm[:p].size
      begin
        txt = rg.entities.add_text("#{rm[:n]}\n#{format('%.2f', area / 10_000.0)} מ\"ר",
                                   pt(cx, cy, FIN_T + 1))
        txt.layer = t_lbl if txt
      rescue StandardError
      end

      assign_tag(rg, t_room)
    end

    model.commit_operation
    model.active_view.zoom_extents

    puts "המודל נבנה: #{ROOMS.size} חדרים, #{WALLS.size} קירות."
    model
  end

  # ---- שמירה ל-skp ---------------------------------------------------------
  def self.build_and_save
    model = build
    begin
      dir  = File.dirname(File.expand_path(__FILE__))
      path = File.join(dir, 'beitar-3002-apt11.skp')
      model.save(path)
      puts "נשמר: #{path}"
    rescue StandardError => e
      puts "השמירה האוטומטית נכשלה (#{e.message}) — שמור ידנית ב-File ▸ Save As."
    end
    model
  end
end

Apt11.build_and_save
