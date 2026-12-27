import bpy, time
sc = bpy.context.scene; r = sc.render; y = sc.cycles; pr = bpy.context.preferences.addons['cycles'].preferences
def usa(t):
    pr.compute_device_type = t; pr.get_devices(); [setattr(q, 'use', q.type == t) for q in pr.devices]; y.device = 'GPU'; print('@', t, [(q.name, q.use) for q in pr.devices], flush=True)
def foto(w, m, u, f): r.resolution_x = w; r.resolution_y = w // 2; r.resolution_percentage = 100; y.samples = m; y.adaptive_threshold = u; r.filepath = f; t = time.time(); bpy.ops.render.render(write_still=True); print('@ hecho', f, round(time.time() - t), 's', flush=True)
r.image_settings.file_format = 'JPEG'; r.image_settings.quality = 96
for t in ('OPTIX', 'CUDA'):
    try: usa(t); foto(1536, 24, .05, '/tmp/h/out/mini.jpg'); break
    except Exception as e: print('@ fallo', t, str(e)[:200], flush=True)
y.tile_size = 4096; r.image_settings.file_format = 'PNG'; foto(8192, 160, .012, '/tmp/h/out/final.png')
