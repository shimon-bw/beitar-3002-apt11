# -*- coding: utf-8 -*-
"""
מחולל COLLADA (.dae) של דירה 11, בניין 2, ביתר עילית מגרש 3002.

הקובץ שנוצר נפתח ישירות ב-SketchUp דרך File > Import, ביחידות מטריות,
כשהוא מחולק לקבוצות לפי חדרים. אותם נתונים בדיוק כמו ב-apt11-build.rb.

הרצה:  python -I make_dae.py
"""

import os
from xml.sax.saxutils import escape

# ---- פרמטרים ---------------------------------------------------------------
H_WALL, H_PAR, T_DOOR = 270.0, 110.0, 210.0
W_SILL, W_HEAD = 90.0, 220.0
EXT_Y = 1658.0
SLAB_T, FIN_T, GLASS = 25.0, 2.0, 2.0

# ---- קירות -----------------------------------------------------------------
WALLS = [
    # מעטפת
    ("ממ”ד – מערב",       [4, 0, 16, 299],        "ext", []),
    ("ממ”ד – צפון",       [16, 0, 377, 20],       "ext", []),
    ("ממ”ד – דלת",        [377, 0, 397, 334],     "ext",
     [(213, 296, 0, T_DOOR, "door")]),
    ("דופן צפונית",                 [397, 0, 912, 18],      "ext", []),
    ("מחסן – מזרח",            [912, 0, 939, 507],     "ext", []),
    ("ממ”ד – חלון",       [4, 299, 210, 341],     "ext",
     [(49, 149, 100, 200, "win")]),   # חלון ממ"ד תקני: 100×100, אדן 100
    ("ממ”ד – דרום",       [210, 299, 377, 334],   "ext", []),
    ("דופן מערבית",                 [189, 334, 222, 1160],  "ext",
     [(403, 493, 0, 230, "vit"), (664, 750, W_SILL, W_HEAD, "win")]),
    ("סלון – צפון",            [939, 480, 1233, 500],  "ext", []),
    ("דלת כניסה",                   [1154, 500, 1179, 690], "ext",
     [(515, 616, 0, T_DOOR, "door")]),
    ("כניסה – צפון",           [1179, 670, 1304, 690], "ext", []),
    ("סלון – מזרח",            [1292, 690, 1304, 1127], "ext", []),
    ("ח. שינה 3 – חלון",       [222, 1127, 420, 1160], "ext",
     [(246, 366, W_SILL, W_HEAD, "win")]),
    ("סלון – ויטרינה",         [990, 1127, 1292, 1160], "ext",
     [(1045, 1266, 0, 230, "vit")]),
    ("ח. שינה 4 – מערב",       [387, 1144, 420, 1500], "ext", []),
    ("מטבח – מזרח",            [990, 1160, 1023, 1500], "ext", []),
    ("דופן דרומית",                 [420, 1467, 1023, 1500], "ext",
     [(435, 554, W_SILL, W_HEAD, "win"), (802, 922, W_SILL, W_HEAD, "win")]),
    # מחיצות פנים
    ("ח. רחצה צפונית – מזרח",  [577, 18, 587, 184],    "int", []),
    ("ח. רחצה צפונית – דלת",   [397, 184, 705, 194],   "int",
     [(494, 568, 0, T_DOOR, "door")]),
    ("מחסן – דלת",             [705, 184, 714, 502],   "int",
     [(228, 304, 0, T_DOOR, "door")]),
    ("קיר המסדרון",                 [577, 194, 587, 1127],  "int",
     [(221, 297, 0, T_DOOR, "door"), (341, 421, 0, T_DOOR, "door"),
      (678, 772, 0, T_DOOR, "door"), (866, 942, 0, T_DOOR, "door")]),
    ("ח. שינה 2 – צפון",       [397, 324, 577, 334],   "int", []),
    ("שירותים – צפון",         [714, 324, 912, 334],   "int", []),
    ("אסלה – דלת",             [812, 334, 822, 497],   "int",
     [(412, 490, 0, T_DOOR, "door")]),
    ("אסלה – דרום",            [812, 497, 912, 507],   "int", []),
    ("סלון – מחיצה צפונית",    [919, 500, 1159, 507],  "int", []),
    ("ח. שינה 2 – דרום",       [222, 609, 577, 619],   "int", []),
    ("מסדרון – מזרח",          [703, 609, 713, 1467],  "int", []),
    ("מ. שרות ← ח. רחצה",      [402, 619, 412, 847],   "int",
     [(689, 759, 0, T_DOOR, "door")]),
    ("ח. רחצה / מ. שרות – דרום", [222, 847, 577, 857], "int", []),
    ("מטבח – קטע קיר",         [713, 1012, 783, 1022], "int", []),
    ("ח. שינה 4 – דלת",        [420, 1127, 703, 1137], "int",
     [(620, 697, 0, T_DOOR, "door")]),
    # מעקות
    ("מעקה מרפסת 2 – מערב",    [0, 341, 19, 1015],     "par", []),
    ("מעקה מרפסת 2 – דרום",    [0, 1005, 189, 1015],   "par", []),
    ("מעקה מרפסת 1 – מערב",    [206, 1160, 216, 1658], "par", []),
    ("מעקה מרפסת 1 – דרום",    [216, 1648, 1292, 1658], "par", []),
    ("מעקה מרפסת 1 – מזרח",    [1292, 1127, 1304, 1658], "par", []),
]

SLAB_APT = [[4, 0, 939, 341], [189, 341, 939, 507], [939, 480, 1233, 507],
            [189, 507, 1179, 690], [189, 690, 1304, 1160], [387, 1160, 1023, 1500]]
SLAB_BAL = [[0, 341, 189, 1015], [216, 1160, 387, 1658],
            [1023, 1160, 1292, 1658], [387, 1500, 1023, 1658]]

ROOMS = [
    ("ח. שינה / ממ”ד", "356×274", (232, 220, 200), [[16, 20, 377, 299]]),
    ("ח. רחצה",             "176×161", (207, 220, 224), [[397, 18, 577, 184]]),
    ("מחסן דירתי",          "327×301", (210, 206, 198),
     [[587, 18, 714, 194], [714, 18, 912, 324]]),
    ("מבואה",               "",             (222, 218, 210), [[397, 194, 705, 324]]),
    ("ח. שינה 2",           "350×270", (232, 220, 200), [[222, 334, 577, 609]]),
    ("מסדרון",              "",             (222, 218, 210), [[587, 334, 703, 1127]]),
    ("שירותים",             "87×158",  (207, 220, 224),
     [[714, 334, 812, 501], [822, 334, 912, 497]]),
    ("מ. שרות",             "175×224", (207, 220, 224), [[222, 619, 402, 847]]),
    ("ח. רחצה ראשית",       "160×224", (207, 220, 224), [[412, 619, 577, 847]]),
    ("ח. שינה 3",           "350×265", (232, 220, 200), [[222, 857, 577, 1127]]),
    ("ח. שינה 4",           "279×325", (232, 220, 200), [[420, 1137, 703, 1467]]),
    ("מטבח",                "271×450", (230, 214, 189), [[713, 1022, 990, 1467]]),
    ("סלון",                "436/576 × 500/427", (230, 214, 189),
     [[713, 507, 1154, 690], [713, 690, 990, 1022], [990, 690, 1292, 1127]]),
    ("מרפסת 1",             "37.04 מ”ר", (207, 203, 194),
     [[216, 1160, 387, 1658], [1023, 1160, 1292, 1658], [387, 1500, 1023, 1658]]),
    ("מרפסת 2",             "10.74 מ”ר", (207, 203, 194), [[0, 341, 189, 1015]]),
]

MATERIALS = {
    "ext":   ("קיר חוץ",   (222, 219, 212), 1.0),
    "int":   ("מחיצת גבס", (234, 232, 227), 1.0),
    "par":   ("מעקה",      (210, 207, 200), 1.0),
    "slab":  ("בטון",      (168, 168, 165), 1.0),
    "glass": ("זכוכית",    (150, 190, 205), 0.35),
}

# ---- גאומטריה --------------------------------------------------------------
NORMALS = [(0, 0, -1), (0, 0, 1), (0, -1, 0), (1, 0, 0), (0, 1, 0), (-1, 0, 0)]
FACES = [(0, 3, 2, 0), (0, 2, 1, 0), (4, 5, 6, 1), (4, 6, 7, 1),
         (0, 1, 5, 2), (0, 5, 4, 2), (1, 2, 6, 3), (1, 6, 5, 3),
         (2, 3, 7, 4), (2, 7, 6, 4), (3, 0, 4, 5), (3, 4, 7, 5)]


class Mesh:
    """אוסף תיבות שהופך לגאומטריה אחת ב-COLLADA."""

    def __init__(self):
        self.pos = []
        self.tris = []

    def box(self, x0, y0, x1, y1, z0, z1):
        if abs(x1 - x0) < 0.05 or abs(y1 - y0) < 0.05 or abs(z1 - z0) < 0.05:
            return
        # תוכנית (x ימינה, y כלפי מטה) → SketchUp (X ימינה, Y צפונה, Z מעלה), במטרים
        X0, X1 = min(x0, x1) / 100.0, max(x0, x1) / 100.0
        Y0, Y1 = (EXT_Y - max(y0, y1)) / 100.0, (EXT_Y - min(y0, y1)) / 100.0
        Z0, Z1 = min(z0, z1) / 100.0, max(z0, z1) / 100.0
        base = len(self.pos)
        self.pos += [(X0, Y0, Z0), (X1, Y0, Z0), (X1, Y1, Z0), (X0, Y1, Z0),
                     (X0, Y0, Z1), (X1, Y0, Z1), (X1, Y1, Z1), (X0, Y1, Z1)]
        for a, b, c, n in FACES:
            self.tris.append((base + a, n, base + b, n, base + c, n))

    def empty(self):
        return not self.tris


def wall_boxes(rect, kind, ops, mesh, glass):
    """מפרק קיר לקטעים מסביב לפתחים — בדיוק כמו בסקריפט הרובי."""
    x0, y0, x1, y1 = rect
    h = H_PAR if kind == "par" else H_WALL
    vert = (x1 - x0) < (y1 - y0)
    a0, a1 = (y0, y1) if vert else (x0, x1)

    def seg(b0, b1, z0, z1):
        if vert:
            mesh.box(x0, b0, x1, b1, z0, z1)
        else:
            mesh.box(b0, y0, b1, y1, z0, z1)

    cur = a0
    for a, b, bot, top, k in sorted(ops):
        seg(cur, a, 0, h)
        if bot > 0:
            seg(a, b, 0, bot)
        if top < h:
            seg(a, b, top, h)
        cur = b
        if k in ("win", "vit"):
            cx, cy = (x0 + x1) / 2.0, (y0 + y1) / 2.0
            if vert:
                glass.box(cx - GLASS / 2, a, cx + GLASS / 2, b, bot, top)
            else:
                glass.box(a, cy - GLASS / 2, b, cy + GLASS / 2, bot, top)
    seg(cur, a1, 0, h)


# ---- כתיבת COLLADA ---------------------------------------------------------
def fnum(v):
    return ("%.6f" % v).rstrip("0").rstrip(".") or "0"


def geometry_xml(gid, name, mesh, matsym):
    pos = " ".join(fnum(c) for p in mesh.pos for c in p)
    nrm = " ".join(fnum(c) for n in NORMALS for c in n)
    p = " ".join(str(i) for t in mesh.tris for i in t)
    return f'''  <geometry id="{gid}" name="{escape(name)}">
   <mesh>
    <source id="{gid}-pos">
     <float_array id="{gid}-pos-a" count="{len(mesh.pos) * 3}">{pos}</float_array>
     <technique_common><accessor source="#{gid}-pos-a" count="{len(mesh.pos)}" stride="3">
      <param name="X" type="float"/><param name="Y" type="float"/><param name="Z" type="float"/>
     </accessor></technique_common>
    </source>
    <source id="{gid}-nrm">
     <float_array id="{gid}-nrm-a" count="{len(NORMALS) * 3}">{nrm}</float_array>
     <technique_common><accessor source="#{gid}-nrm-a" count="{len(NORMALS)}" stride="3">
      <param name="X" type="float"/><param name="Y" type="float"/><param name="Z" type="float"/>
     </accessor></technique_common>
    </source>
    <vertices id="{gid}-vtx"><input semantic="POSITION" source="#{gid}-pos"/></vertices>
    <triangles count="{len(mesh.tris)}" material="{matsym}">
     <input semantic="VERTEX" source="#{gid}-vtx" offset="0"/>
     <input semantic="NORMAL" source="#{gid}-nrm" offset="1"/>
     <p>{p}</p>
    </triangles>
   </mesh>
  </geometry>'''


def build():
    geos, nodes, mats = [], [], {}
    counter = [0]

    def mat_id(key, name, rgb, alpha):
        if key not in mats:
            mats[key] = (f"mat{len(mats)}", name, rgb, alpha)
        return mats[key][0]

    def add(mesh, name, matkey):
        """רושם גאומטריה ומחזיר צומת COLLADA אחד (= קבוצה ב-SketchUp)."""
        if mesh.empty():
            return ""
        gid = f"geo{counter[0]}"
        counter[0] += 1
        mid = mats[matkey][0]
        geos.append(geometry_xml(gid, name, mesh, f"{mid}-sym"))
        return (f'<node id="{gid}-n" name="{escape(name)}">'
                f'<instance_geometry url="#{gid}">'
                f'<bind_material><technique_common>'
                f'<instance_material symbol="{mid}-sym" target="#{mid}"/>'
                f'</technique_common></bind_material>'
                f'</instance_geometry></node>')

    for key, (nm, rgb, al) in MATERIALS.items():
        mat_id(key, nm, rgb, al)

    # רצפה
    slab = Mesh()
    for q in SLAB_APT + SLAB_BAL:
        slab.box(q[0], q[1], q[2], q[3], -SLAB_T, 0)
    nodes.append(f'<node name="רצפה">{add(slab, "רצפה", "slab")}</node>')

    # קירות, לפי סוג, כל קיר צומת בפני עצמו
    glass = Mesh()
    for grp, kind in (("קירות חוץ", "ext"), ("מחיצות פנים", "int"),
                      ("מעקות מרפסת", "par")):
        inner = []
        for nm, rect, k, ops in WALLS:
            if k != kind:
                continue
            m = Mesh()
            wall_boxes(rect, k, ops, m, glass)
            inner.append(add(m, nm, k))
        nodes.append(f'<node name="{escape(grp)}">{"".join(inner)}</node>')
    nodes.append(f'<node name="זכוכית">{add(glass, "זכוכית", "glass")}</node>')

    # חדרים — קבוצה לכל חדר
    rooms = []
    for i, (nm, dim, rgb, rects) in enumerate(ROOMS, 1):
        m = Mesh()
        for q in rects:
            m.box(q[0], q[1], q[2], q[3], 0, FIN_T)
        key = f"room{i}"
        mat_id(key, f"ריצוף · {nm}", rgb, 1.0)
        label = f"{i:02d} · {nm}" + (f" · {dim}" if dim else "")
        rooms.append(f'<node name="{escape(label)}">{add(m, label, key)}</node>')
    nodes.append(f'<node name="חדרים">{"".join(rooms)}</node>')

    mat_xml, eff_xml = [], []
    for mid, name, rgb, alpha in mats.values():
        r, g, b = (c / 255.0 for c in rgb)
        eff_xml.append(
            f'  <effect id="{mid}-fx"><profile_COMMON><technique sid="t">'
            f'<lambert><diffuse><color>{fnum(r)} {fnum(g)} {fnum(b)} {fnum(alpha)}</color></diffuse>'
            f'<transparency><float>{fnum(alpha)}</float></transparency>'
            f'</lambert></technique></profile_COMMON></effect>')
        mat_xml.append(
            f'  <material id="{mid}" name="{escape(name)}">'
            f'<instance_effect url="#{mid}-fx"/></material>')

    return f'''<?xml version="1.0" encoding="utf-8"?>
<COLLADA xmlns="http://www.collada.org/2005/11/COLLADASchema" version="1.4.1">
 <asset>
  <contributor><authoring_tool>apt11 make_dae.py</authoring_tool></contributor>
  <unit name="meter" meter="1"/>
  <up_axis>Z_UP</up_axis>
 </asset>
 <library_effects>
{chr(10).join(eff_xml)}
 </library_effects>
 <library_materials>
{chr(10).join(mat_xml)}
 </library_materials>
 <library_geometries>
{chr(10).join(geos)}
 </library_geometries>
 <library_visual_scenes>
  <visual_scene id="scene" name="scene">
   <node id="apt" name="דירה 11 · בניין 2 · מגרש 3002">
    {"".join(nodes)}
   </node>
  </visual_scene>
 </library_visual_scenes>
 <scene><instance_visual_scene url="#scene"/></scene>
</COLLADA>
'''


if __name__ == "__main__":
    out = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                       "beitar-3002-apt11.dae")
    data = build()
    with open(out, "w", encoding="utf-8") as fh:
        fh.write(data)
    print("נכתב:", out, "|", len(data), "תווים")
