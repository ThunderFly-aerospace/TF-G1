# Exports the coloured assembly of TF-G1 from STL/visual_models/TF-G1.blend to GLB and STL:
#   blender -b STL/visual_models/TF-G1.blend --disable-autoexec -P src/drawings/visual_model/export_assembly.py -- build/visual_model
# See README.md in this directory. The .blend file is only read. Its unit is 1 cm, the nose points to -X.
import os
import sys

import bmesh
import bpy
from mathutils import Matrix, Vector

out = os.path.abspath(sys.argv[sys.argv.index('--') + 1])
os.makedirs(out, exist_ok=True)
scene = bpy.context.scene

COLORS = {  # sRGB, metallic, roughness
    'dark': ((0.13, 0.14, 0.15), 0.0, 0.35),
    'white': ((0.90, 0.90, 0.89), 0.0, 0.40),
    'yellow': ((0.95, 0.80, 0.05), 0.0, 0.45),
    'rubber': ((0.06, 0.06, 0.06), 0.0, 0.85),
    'carbon': ((0.08, 0.08, 0.09), 0.1, 0.40),
    'metal': ((0.62, 0.65, 0.68), 0.7, 0.35),
    'wood': ((0.80, 0.62, 0.40), 0.0, 0.60),
}
TARGET_FACES = {'888 2103': 6000, 'APC': 6000, 'wood': 12000, 'PLA_telo': 100000}

def linear(c):
    return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4

materials = {}
for name, (rgb, metallic, roughness) in COLORS.items():
    m = bpy.data.materials.new('TF-G1_' + name)
    m.use_nodes = True
    bsdf = next(n for n in m.node_tree.nodes if n.type == 'BSDF_PRINCIPLED')
    bsdf.inputs['Base Color'].default_value = [linear(c) for c in rgb] + [1]
    bsdf.inputs['Metallic'].default_value = metallic
    bsdf.inputs['Roughness'].default_value = roughness
    materials[name] = m
order = list(COLORS)

def color(name, c, wheel_center):
    if name.startswith('888 2103'):
        return 'rubber' if Vector((c.x - wheel_center.x, c.z - wheel_center.z)).length > 2.0 else 'yellow'
    if name == 'PLA_telo':
        if c.x > 70:                                      # tail
            return 'dark' if abs(c.y) > 13.4 or abs(c.y) < 1.0 else 'yellow'
        if c.z < -12:                                     # wheel holders
            return 'yellow'
        if c.x < 1 or abs(c.y) > 8:                       # motor mount, undercarriage couplings
            return 'dark'
        if 17 < c.x < 36 and c.z > 7.6:                   # pylon cover
            return 'white'
        return 'dark' if c.z > 0 else 'white'             # upper and lower cover
    for prefix, result in (('PLA-', 'yellow'), ('PLA_Rotor', 'metal'), ('dural', 'metal'), ('Titan', 'metal'),
                           ('Cylinder', 'metal'), ('APC', 'dark'), ('Carbon', 'carbon'), ('wood', 'wood')):
        if name.startswith(prefix):
            return result
    raise ValueError(name)

for o in list(scene.objects):
    if o.type != 'MESH':
        bpy.data.objects.remove(o)
parts = sorted(scene.objects, key=lambda o: o.name)
for o in parts:
    o.data = o.data.copy()
    o.data.transform(o.matrix_world)
    o.matrix_world = Matrix.Identity(4)
    bm = bmesh.new()
    bm.from_mesh(o.data)
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.0005)
    bm.to_mesh(o.data)
    bm.free()
    target = next((n for k, n in TARGET_FACES.items() if o.name.startswith(k)), None)
    if target and len(o.data.polygons) > target:
        bpy.context.view_layer.objects.active = o
        m = o.modifiers.new('decimate', 'DECIMATE')
        m.ratio = target / len(o.data.polygons)
        bpy.ops.object.modifier_apply(modifier=m.name)
    if o.name == 'PLA_telo':                              # sharp border between the covers
        bm = bmesh.new()
        bm.from_mesh(o.data)
        for co, no in (((0, 0, 0), (0, 0, 1)), ((0, 0, 7.6), (0, 0, 1))):
            geom = [f for f in bm.faces if f.calc_center_median().x < 60]
            geom += list({e for f in geom for e in f.edges}) + list({v for f in geom for v in f.verts})
            bmesh.ops.bisect_plane(bm, geom=geom, dist=0.0001, plane_co=co, plane_no=no)
        bmesh.ops.triangulate(bm, faces=[f for f in bm.faces if len(f.verts) > 3])
        bm.to_mesh(o.data)
        bm.free()
    xs = [v.co for v in o.data.vertices]
    center = Vector([(min(v[i] for v in xs) + max(v[i] for v in xs)) / 2 for i in range(3)])
    o.data.materials.clear()
    for name in order:
        o.data.materials.append(materials[name])
    for p in o.data.polygons:
        p.material_index = order.index(color(o.name, p.center, center))

for o in scene.objects:
    o.select_set(True)
bpy.context.view_layer.objects.active = parts[0]
bpy.ops.object.join()
model = bpy.context.view_layer.objects.active
model.name = 'TF-G1'
bpy.ops.object.shade_smooth_by_angle(angle=0.6)
bpy.ops.wm.stl_export(filepath=os.path.join(out, 'TF-G1.stl'), global_scale=10, export_selected_objects=True)

vs = [v.co for v in model.data.vertices]
center = Vector([(min(v[i] for v in vs) + max(v[i] for v in vs)) / 2 for i in range(3)])
model.data.transform(Matrix.Scale(0.01, 4) @ Matrix.Translation(-center))
bpy.ops.export_scene.gltf(filepath=os.path.join(out, 'TF-G1.glb'), export_format='GLB', use_selection=True,
                          export_yup=True, export_texcoords=False)
print('faces', len(model.data.polygons), 'size mm', [round(d * 1000) for d in model.dimensions])
