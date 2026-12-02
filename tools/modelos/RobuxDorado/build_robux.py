# Robux Dorado — cosmético 3D para Roblox (UGC / accesorio).
# Uso:  blender.exe --background --factory-startup --python build_robux.py
# Genera en esta carpeta: RobuxDorado.fbx, RobuxDorado.glb, texturas *_Color/_Metal/_Rough.png y renders preview_*.png
import bpy, bmesh, math, os
from mathutils import Vector, Matrix

OUT = os.path.dirname(os.path.abspath(__file__))
bpy.ops.wm.read_factory_settings(use_empty=True)

# ---------- paleta / atlas (4 columnas x 2 filas, 512x512) ----------
# celda: (color base, metal, rugosidad, emisión)
CELLS = {
    "gold":   ((1.00, 0.70, 0.12), 1.0, 0.22, 0.0),
    "dark":   ((0.70, 0.40, 0.04), 1.0, 0.30, 0.0),
    "light":  ((1.00, 0.86, 0.38), 1.0, 0.12, 0.0),
    "gem":    ((1.00, 0.93, 0.55), 0.3, 0.05, 1.0),
    "star":   ((1.00, 1.00, 0.88), 0.0, 0.10, 1.0),
    "ring":   ((1.00, 0.78, 0.25), 1.0, 0.15, 0.0),
}
ORDER = list(CELLS)
COLS, ROWS, N = 4, 2, 512
CW, CH = 1 / COLS, 1 / ROWS

def cell_rect(name):
    i = ORDER.index(name)
    c, r = i % COLS, i // COLS
    return c * CW, r * CH

def build_atlas():
    imgs = {k: bpy.data.images.new("RobuxDorado_" + k, N, N, alpha=False) for k in ("Color", "Metal", "Rough", "Emit")}
    px = {k: [0.0] * (N * N * 4) for k in imgs}
    for y in range(N):
        for x in range(N):
            u, v = (x + .5) / N, (y + .5) / N
            ci = min(int(u / CW), COLS - 1) + COLS * min(int(v / CH), ROWS - 1)
            name = ORDER[ci] if ci < len(ORDER) else "gold"
            col, met, rough, emi = CELLS[name]
            lu, lv = (u % CW) / CW, (v % CH) / CH          # 0..1 dentro de la celda
            shade = 0.78 + 0.42 * lv                          # más claro arriba
            sheen = 0.5 + 0.5 * math.sin((lu * 1.3 + lv) * 9.0)
            shade *= 0.92 + 0.16 * sheen ** 6                 # brillos diagonales
            if name in ("gem", "star"):
                shade = 0.9 + 0.1 * lv
            i4 = (y * N + x) * 4
            for k in range(3):
                px["Color"][i4 + k] = min(1.0, col[k] * shade)
                px["Emit"][i4 + k] = col[k] * emi
            for k in range(3):
                px["Metal"][i4 + k] = met
                px["Rough"][i4 + k] = rough * (1.15 - 0.3 * sheen ** 6)
            for k in imgs:
                px[k][i4 + 3] = 1.0
    for k, img in imgs.items():
        img.pixels[:] = px[k]
        img.filepath_raw = os.path.join(OUT, f"RobuxDorado_{k}.png")
        img.file_format = "PNG"
        if k != "Color":
            img.colorspace_settings.name = "Non-Color"
        img.save()
    return imgs

# ---------- geometría ----------
def poly(r, n, rot=90.0):
    return [(r * math.cos(math.radians(rot + i * 360 / n)), r * math.sin(math.radians(rot + i * 360 / n))) for i in range(n)]

def new_obj(name, bm):
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me); bm.free()
    ob = bpy.data.objects.new(name, me)
    bpy.context.collection.objects.link(ob)
    return ob

def prism(name, pts, y0, y1):
    bm = bmesh.new()
    a = [bm.verts.new((x, y0, z)) for x, z in pts]
    b = [bm.verts.new((x, y1, z)) for x, z in pts]
    bm.faces.new(a[::-1]); bm.faces.new(b)
    n = len(pts)
    for i in range(n):
        j = (i + 1) % n
        bm.faces.new((a[i], a[j], b[j], b[i]))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    return new_obj(name, bm)

def ring(name, outer, inner, y0, y1):
    bm = bmesh.new()
    n = len(outer)
    oa = [bm.verts.new((x, y0, z)) for x, z in outer]; ob_ = [bm.verts.new((x, y1, z)) for x, z in outer]
    ia = [bm.verts.new((x, y0, z)) for x, z in inner]; ib = [bm.verts.new((x, y1, z)) for x, z in inner]
    for i in range(n):
        j = (i + 1) % n
        bm.faces.new((oa[i], oa[j], ia[j], ia[i]))      # cara y0
        bm.faces.new((ob_[i], ib[i], ib[j], ob_[j]))    # cara y1
        bm.faces.new((oa[i], ob_[i], ob_[j], oa[j]))    # lateral exterior
        bm.faces.new((ia[i], ia[j], ib[j], ib[i]))      # lateral interior
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    return new_obj(name, bm)

def gem(name, base, top, y_base, y_top):
    """Gema cuadrada tallada: base cuadrada -> faceta -> mesa."""
    bm = bmesh.new()
    sq = lambda h, y: [bm.verts.new((sx * h, y, sz * h)) for sx, sz in ((1, 1), (-1, 1), (-1, -1), (1, -1))]
    mid_y = y_base + (y_top - y_base) * 0.55
    b = sq(base, y_base); m = sq(base * 0.86, mid_y); t = sq(top, y_top)
    bm.faces.new(b)
    for i in range(4):
        j = (i + 1) % 4
        bm.faces.new((b[i], b[j], m[j], m[i]))
        bm.faces.new((m[i], m[j], t[j], t[i]))
    bm.faces.new(t[::-1])
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    return new_obj(name, bm)

def sparkle(name, center, r, t, rot=0.0):
    """Destello de 4 puntas facetado (doble pirámide)."""
    bm = bmesh.new()
    cx, cy, cz = center
    pts = []
    for i in range(8):
        rr = r if i % 2 == 0 else r * 0.24
        a = math.radians(rot + 90 + i * 45)
        pts.append(bm.verts.new((cx + rr * math.cos(a), cy, cz + rr * math.sin(a))))
    f = bm.verts.new((cx, cy - t, cz)); k = bm.verts.new((cx, cy + t, cz))
    for i in range(8):
        j = (i + 1) % 8
        bm.faces.new((pts[i], pts[j], f)); bm.faces.new((pts[j], pts[i], k))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    return new_obj(name, bm)

def bevel(ob, w, seg=2, angle=40):
    m = ob.modifiers.new("bev", "BEVEL")
    m.width, m.segments, m.limit_method = w, seg, "ANGLE"
    m.angle_limit = math.radians(angle)
    m.harden_normals = True

parts = []  # (obj, celda)
R = 1.0
# cuerpo y borde exterior
body = prism("Body", poly(R * 0.84, 6), -0.12, 0.12); bevel(body, 0.02); parts.append((body, "dark"))
rim = ring("Rim", poly(R, 6), poly(R * 0.82, 6), -0.18, 0.18); bevel(rim, 0.045, 3); parts.append((rim, "gold"))
# símbolo (hexágono hueco + gema cuadrada) en ambas caras
for s, tag in ((-1, "F"), (1, "B")):
    sym = ring("Sym" + tag, poly(0.62, 6), poly(0.44, 6), s * 0.12, s * 0.185); bevel(sym, 0.025, 2); parts.append((sym, "light"))
    g = gem("Gem" + tag, 0.24, 0.13, s * 0.11, s * 0.23); parts.append((g, "gem"))
    # 6 tachuelas en las esquinas del borde
    for i, (x, z) in enumerate(poly(R * 0.91, 6)):
        st = gem(f"Stud{tag}{i}", 0.05, 0.022, s * 0.17, s * 0.225); parts.append((st, "light")); st.location = (x, 0, z)
# destellos alrededor
for i, (c, r, rot) in enumerate((((1.05, -0.05, 0.95), 0.30, 0), ((-1.15, 0.0, -0.55), 0.22, 12), ((0.95, 0.05, -1.0), 0.15, -8), ((-0.8, -0.05, 1.12), 0.12, 20))):
    sp = sparkle(f"Spark{i}", c, r, 0.05, rot); parts.append((sp, "star"))
# corona de rayos detrás del borde (aura)
def ray(name, ang, r0, r1, wdt, y):
    bm = bmesh.new()
    a = math.radians(ang); d = (math.cos(a), math.sin(a)); n = (-d[1], d[0])
    p0 = bm.verts.new((d[0]*r0 + n[0]*wdt, y, d[1]*r0 + n[1]*wdt))
    p1 = bm.verts.new((d[0]*r0 - n[0]*wdt, y, d[1]*r0 - n[1]*wdt))
    tip = bm.verts.new((d[0]*r1, y, d[1]*r1))
    f = bm.verts.new((d[0]*(r0+r1)/2, y - 0.07, d[1]*(r0+r1)/2)); k = bm.verts.new((d[0]*(r0+r1)/2, y + 0.07, d[1]*(r0+r1)/2))
    for q in ((p0, p1, f), (p1, tip, f), (tip, p0, f), (p1, p0, k), (tip, p1, k), (p0, tip, k)):
        bm.faces.new(q)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    return new_obj(name, bm)
for i in range(12):
    ang = 90 + i * 30 + 15
    ln = 1.42 if i % 2 == 0 else 1.22
    parts.append((ray(f"Ray{i}", ang, 0.78, ln, 0.11 if i % 2 == 0 else 0.08, 0.06), "light"))
# más destellos pequeños
for i, (c, r, rot) in enumerate((((1.45, 0.0, 0.25), 0.11, 0), ((-1.4, 0.02, 0.6), 0.13, 30), ((0.2, -0.05, -1.55), 0.12, 10), ((-0.3, 0.0, 1.58), 0.10, -15))):
    parts.append((sparkle(f"SparkS{i}", c, r, 0.04, rot), "star"))
# segundo anillo cruzado
bpy.ops.mesh.primitive_torus_add(major_radius=1.5, minor_radius=0.03, major_segments=56, minor_segments=6)
tor2 = bpy.context.active_object; tor2.name = "Orbit2"
tor2.rotation_euler = (math.radians(100), math.radians(28), 0)
parts.append((tor2, "ring"))
# mini gemas sobre los anillos
for i in range(6):
    a = math.radians(i * 60 + 20)
    v = Matrix.Rotation(math.radians(-22), 4, "Y") @ Matrix.Rotation(math.radians(78), 4, "X") @ Vector((1.38*math.cos(a), 1.38*math.sin(a), 0))
    g = gem(f"Bead{i}", 0.07, 0.035, -0.06, 0.06)
    g.location = v
    parts.append((g, "gem"))
# anillo orbital inclinado
bpy.ops.mesh.primitive_torus_add(major_radius=1.38, minor_radius=0.04, major_segments=56, minor_segments=6)
tor = bpy.context.active_object; tor.name = "Orbit"
tor.rotation_euler = (math.radians(78), math.radians(-22), 0)
parts.append((tor, "ring"))

# ---------- UV al atlas (proyección plana XZ dentro de la celda) ----------
bpy.context.view_layer.update()
for ob, cell in parts:
    for m in ob.modifiers:
        pass
    bpy.context.view_layer.objects.active = ob
    for m in list(ob.modifiers):
        ob.select_set(True)
        with bpy.context.temp_override(object=ob, active_object=ob):
            bpy.ops.object.modifier_apply(modifier=m.name)
    ob.data.transform(ob.matrix_world); ob.matrix_world = Matrix.Identity(4)
    u0, v0 = cell_rect(cell)
    uv = ob.data.uv_layers.new(name="UVMap")
    for poly_ in ob.data.polygons:
        for li in poly_.loop_indices:
            co = ob.data.vertices[ob.data.loops[li].vertex_index].co
            lu = (co.x + 1.5) / 3.0; lv = (co.z + 1.5) / 3.0
            uv.data[li].uv = (u0 + CW * (0.22 + 0.56 * min(max(lu, 0), 1)), v0 + CH * (0.22 + 0.56 * min(max(lv, 0), 1)))

# ---------- unir en una sola malla ----------
bpy.ops.object.select_all(action="DESELECT")
for ob, _ in parts:
    ob.select_set(True)
bpy.context.view_layer.objects.active = body
bpy.ops.object.join()
coin = bpy.context.active_object; coin.name = "RobuxDorado"
tri = coin.modifiers.new("tri", "TRIANGULATE")
with bpy.context.temp_override(object=coin, active_object=coin):
    bpy.ops.object.modifier_apply(modifier="tri")
ntris = len(coin.data.polygons)
print("TRIANGULOS:", ntris)

# ---------- material ----------
imgs = build_atlas()
mat = bpy.data.materials.new("RobuxDorado_Mat"); mat.use_nodes = True
nt = mat.node_tree
bsdf = next(n for n in nt.nodes if n.type == "BSDF_PRINCIPLED")
def tex(k):
    n = nt.nodes.new("ShaderNodeTexImage"); n.image = imgs[k]; n.interpolation = "Closest" if k != "Color" else "Linear"; return n
nt.links.new(tex("Color").outputs[0], bsdf.inputs["Base Color"])
nt.links.new(tex("Metal").outputs[0], bsdf.inputs["Metallic"])
nt.links.new(tex("Rough").outputs[0], bsdf.inputs["Roughness"])
em_in = bsdf.inputs.get("Emission Color") or bsdf.inputs.get("Emission")
nt.links.new(tex("Emit").outputs[0], em_in)
if "Emission Strength" in bsdf.inputs:
    bsdf.inputs["Emission Strength"].default_value = 2.5
coin.data.materials.clear(); coin.data.materials.append(mat)
for p in coin.data.polygons:
    p.use_smooth = True

# ---------- exportar ----------
bpy.ops.object.select_all(action="DESELECT"); coin.select_set(True)
bpy.ops.export_scene.fbx(filepath=os.path.join(OUT, "RobuxDorado.fbx"), use_selection=True,
                         axis_forward="-Z", axis_up="Y", apply_scale_options="FBX_SCALE_ALL",
                         path_mode="COPY", embed_textures=True, mesh_smooth_type="FACE")
try:
    bpy.ops.export_scene.gltf(filepath=os.path.join(OUT, "RobuxDorado.glb"), use_selection=True, export_format="GLB")
except Exception as e:
    print("GLB fallo:", e)

# ---------- renders de vista previa ----------
sc = bpy.context.scene
for eng in ("BLENDER_EEVEE_NEXT", "BLENDER_EEVEE", "CYCLES"):
    try:
        sc.render.engine = eng; break
    except TypeError:
        pass
print("MOTOR:", sc.render.engine)
if sc.render.engine == "CYCLES":
    sc.cycles.samples = 96
sc.render.resolution_x = sc.render.resolution_y = 900
sc.render.film_transparent = False
w = bpy.data.worlds.new("W"); sc.world = w; w.use_nodes = True
bg = next(n for n in w.node_tree.nodes if n.type == "BACKGROUND")
bg.inputs[0].default_value = (0.05, 0.02, 0.10, 1); bg.inputs[1].default_value = 1.0
try:
    sc.view_settings.view_transform = "AgX"; sc.view_settings.look = "AgX - Punchy"
except Exception:
    pass
try:
    sc.eevee.use_bloom = True
except Exception:
    pass

def light(name, kind, loc, energy, color=(1, 1, 1), size=2.0):
    ld = bpy.data.lights.new(name, kind); ld.energy = energy; ld.color = color
    if kind == "AREA": ld.size = size
    lo = bpy.data.objects.new(name, ld); lo.location = loc
    sc.collection.objects.link(lo)
    c = lo.constraints.new("TRACK_TO"); c.target = coin; c.track_axis = "TRACK_NEGATIVE_Z"; c.up_axis = "UP_Y"
light("Key", "AREA", (2.5, -4, 3), 900, (1, 0.95, 0.85), 3)
light("Fill", "AREA", (-4, -3, -0.5), 350, (0.75, 0.6, 1.0), 4)
light("Rim", "AREA", (0, 4, 2.5), 900, (1, 0.8, 0.5), 2)

cam_d = bpy.data.cameras.new("Cam"); cam_d.lens = 70
cam = bpy.data.objects.new("Cam", cam_d); sc.collection.objects.link(cam); sc.camera = cam
tc = cam.constraints.new("TRACK_TO"); tc.target = coin; tc.track_axis = "TRACK_NEGATIVE_Z"; tc.up_axis = "UP_Y"
for tag, loc in (("frente", (0.0, -8.5, 0.6)), ("tres_cuartos", (4.6, -6.8, 2.2)), ("lado", (8.0, -2.0, 0.8))):
    cam.location = loc
    sc.render.filepath = os.path.join(OUT, f"preview_{tag}.png")
    bpy.ops.render.render(write_still=True)

bpy.ops.wm.save_as_mainfile(filepath=os.path.join(OUT, "RobuxDorado.blend"))
print("LISTO", ntris)
