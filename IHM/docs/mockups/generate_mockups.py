"""Genera dos mockups (1024x600) de la propuesta de HMI para la dobladora.

Se dibujan a 2x y se reducen para que se vean suaves. Los iconos son
simplemente una propuesta visual; en la app real se dibujan con FLTK.
"""
from PIL import Image, ImageDraw, ImageFont
import os

S = 2
W, H = 1024, 600

BG = (14, 20, 27)
PANEL = (22, 33, 45)
PANEL2 = (27, 41, 55)
DARK = (10, 16, 22)
BORDER = (48, 67, 88)
TEXT = (240, 245, 250)
MUTED = (145, 162, 180)
ACCENT = (0, 184, 212)
GREEN = (46, 204, 113)
AMBER = (245, 166, 35)
RED = (231, 76, 60)
RED_DARK = (92, 33, 36)

FONTS = {
    'regular': r'C:\Windows\Fonts\segoeui.ttf',
    'bold': r'C:\Windows\Fonts\segoeuib.ttf',
    'light': r'C:\Windows\Fonts\segoeuisl.ttf',
}
_cache = {}


def font(size, bold=False):
    key = (size, bold)
    if key not in _cache:
        _cache[key] = ImageFont.truetype(FONTS['bold' if bold else 'regular'], int(size * S))
    return _cache[key]


def sc(v):
    return int(round(v * S))


def rr(d, box, radius, fill=None, outline=None, width=0):
    d.rounded_rectangle([sc(v) for v in box], radius=sc(radius), fill=fill,
                        outline=outline, width=sc(width))


def T(d, xy, s, size, fill=TEXT, bold=False, anchor='lt'):
    d.text((sc(xy[0]), sc(xy[1])), s, font=font(size, bold), fill=fill, anchor=anchor)


def line(d, pts, fill, width=3, joint='curve'):
    d.line([(sc(x), sc(y)) for x, y in pts], fill=fill, width=sc(width), joint=joint)


def dot(d, cx, cy, r, fill):
    d.ellipse([sc(cx - r), sc(cy - r), sc(cx + r), sc(cy + r)], fill=fill)


def icon_play(d, cx, cy, r=38, color=ACCENT, inner=BG):
    dot(d, cx, cy, r, color)
    d.polygon([(sc(cx - 10), sc(cy - 20)), (sc(cx - 10), sc(cy + 20)),
               (sc(cx + 24), sc(cy))], fill=inner)


def icon_sliders(d, cx, cy, color=ACCENT):
    for i, off in enumerate((-22, 0, 22)):
        line(d, [(cx - 34, cy + off), (cx + 34, cy + off)], MUTED, 5)
        kx = cx + (18, -14, 8)[i]
        dot(d, kx, cy + off, 8, color)


def icon_book(d, cx, cy, color=ACCENT):
    x0, y0, w, h = cx - 32, cy - 38, 64, 76
    rr(d, (x0, y0, x0 + w, y0 + h), 8, fill=None, outline=color, width=4)
    line(d, [(x0 + 17, y0), (x0 + 17, y0 + h)], color, 3)
    for i in range(3):
        y = y0 + 20 + i * 15
        line(d, [(x0 + 28, y), (x0 + w - 12, y)], color, 3)


def icon_bell(d, cx, cy, color=ACCENT):
    pts = [(cx - 24, cy + 22), (cx - 18, cy + 6), (cx - 13, cy - 18),
           (cx - 5, cy - 29), (cx + 5, cy - 29), (cx + 13, cy - 18),
           (cx + 18, cy + 6), (cx + 24, cy + 22)]
    d.polygon([(sc(x), sc(y)) for x, y in pts], fill=color)
    d.rectangle([sc(cx - 30), sc(cy + 22), sc(cx + 30), sc(cy + 28)], fill=color)
    d.ellipse([sc(cx - 7), sc(cy + 28), sc(cx + 7), sc(cy + 41)], fill=color)


def icon_lock(d, cx, cy, color=AMBER):
    rr(d, (cx - 13, cy, cx + 13, cy + 20), 3, fill=color)
    d.arc([sc(cx - 9), sc(cy - 16), sc(cx + 9), sc(cy + 8)], 180, 360,
          fill=color, width=sc(4))


def icon_back(d, x, y, color=TEXT):
    line(d, [(x + 22, y), (x, y)], color, 4)
    d.polygon([(sc(x), sc(y)), (sc(x + 10), sc(y - 8)), (sc(x + 10), sc(y + 8))], fill=color)


def icon_logo(d, x, y):
    line(d, [(x, y + 14), (x + 16, y + 14), (x + 29, y - 2)], ACCENT, 7)
    line(d, [(x + 29, y - 2), (x + 38, y + 6)], ACCENT, 7)
    dot(d, x + 1, y + 14, 4, ACCENT)
    dot(d, x + 38, y + 6, 4, ACCENT)


def top_bar(d, title, right_mode=None, title_x=108, title_center=None, mode_color=AMBER):
    d.rectangle([0, 0, sc(W), sc(64)], fill=PANEL)
    line(d, [(0, 64), (W, 64)], BORDER, 1)
    if title_center is not None:
        T(d, (title_center, 32), title, 27, TEXT, bold=True, anchor='mm')
    else:
        icon_logo(d, 20, 32)
        T(d, (title_x, 20), title, 26, TEXT, bold=True)
    # chips a la derecha
    x = 646
    if right_mode:
        rr(d, (x, 16, x + 126, 48), 16, fill=(17, 27, 37))
        dot(d, x + 18, 32, 5, mode_color)
        T(d, (x + 30, 32), right_mode, 16, TEXT, bold=True, anchor='lm')
        x += 138
    rr(d, (x, 16, x + 112, 48), 16, fill=(17, 27, 37))
    dot(d, x + 18, 32, 5, GREEN)
    T(d, (x + 30, 32), 'PIC', 16, TEXT, bold=True, anchor='lm')
    T(d, (1008, 32), '12:30', 17, MUTED, anchor='rm')


def tile(d, box, title, subtitle, icon, accent=False, badge=None, lock=False):
    x0, y0, x1, y1 = box
    rr(d, box, 16, fill=(17, 44, 54) if accent else PANEL,
       outline=ACCENT if accent else BORDER, width=2)
    cx, cy = x0 + 64, (y0 + y1) / 2
    icon(d, cx, cy)
    tx = x0 + 128
    T(d, (tx, cy - 38), title, 29, TEXT, bold=True)
    T(d, (tx, cy + 12), subtitle, 16, MUTED)
    if badge is not None:
        bx, by = x1 - 42, y0 + 38
        dot(d, bx, by, 17, RED if badge else (35, 50, 65))
        T(d, (bx, by), str(badge), 16, TEXT, bold=True, anchor='mm')
    if lock:
        icon_lock(d, x1 - 36, y0 + 32)


def bottom_status(d, items):
    d.rectangle([0, sc(536), sc(W), sc(H)], fill=PANEL)
    line(d, [(0, 536), (W, 536)], BORDER, 1)
    x = 22
    for label, state, color in items:
        line(d, [(x, 557), (x, 581)], color, 4)
        T(d, (x + 14, 556), label, 14, MUTED)
        T(d, (x + 14, 574), state, 16, TEXT, bold=True)
        x += 270


def screen_menu(path):
    img = Image.new('RGB', (W * S, H * S), BG)
    d = ImageDraw.Draw(img)
    top_bar(d, 'DOBLADORA', right_mode='LISTO', mode_color=GREEN)
    # tiles 2x2
    tile(d, (16, 84, 504, 298), 'OPERACIÓN', 'Manual / Automático',
         lambda dd, cx, cy: icon_play(dd, cx, cy), accent=True)
    tile(d, (520, 84, 1008, 298), 'PRUEBAS', 'E/S · Encoder · Calibración',
         icon_sliders, lock=True)
    tile(d, (16, 314, 504, 528), 'RECETAS', 'Ángulos guardados', icon_book)
    tile(d, (520, 314, 1008, 528), 'ALARMAS', 'Sin alarmas', icon_bell, badge=0)
    bottom_status(d, [('PINZA', 'ABIERTA', AMBER),
                      ('EJE', 'SIN REFERENCIA', AMBER),
                      ('EMERGENCIA', 'OK', GREEN)])
    img.resize((W, H), Image.LANCZOS).save(path)


def chip(d, box, text, color, dot_color=None):
    rr(d, box, 14, fill=(17, 27, 37))
    x0, y0, x1, y1 = box
    cy = (y0 + y1) / 2
    dot(d, x0 + 18, cy, 5, dot_color or MUTED)
    T(d, (x0 + 30, cy), text, 14, color, bold=True, anchor='lm')


def screen_operation(path):
    img = Image.new('RGB', (W * S, H * S), BG)
    d = ImageDraw.Draw(img)
    top_bar(d, 'OPERACIÓN', right_mode='MANUAL', title_center=512)
    icon_back(d, 22, 32)
    T(d, (52, 32), 'Inicio', 17, MUTED, anchor='lm')

    # panel angulo actual
    rr(d, (16, 80, 520, 316), 16, fill=PANEL, outline=BORDER, width=2)
    T(d, (38, 96), 'ÁNGULO ACTUAL', 15, MUTED)
    T(d, (38, 112), '92.4°', 94, TEXT, bold=True)
    # barra
    bx0, bx1, by = 38, 498, 268
    rr(d, (bx0, by, bx1, by + 16), 8, fill=(32, 47, 62))
    frac = 92.4 / 180.0
    rr(d, (bx0, by, bx0 + (bx1 - bx0) * frac, by + 16), 8, fill=ACCENT)
    tx = bx0 + (bx1 - bx0) * (90.0 / 180.0)
    line(d, [(tx, by - 6), (tx, by + 22)], AMBER, 4)
    T(d, (bx0, 294), '0°', 13, MUTED)
    T(d, (bx1, 294), '180°', 13, MUTED, anchor='rt')

    # panel objetivo
    rr(d, (536, 80, 1008, 236), 16, fill=PANEL, outline=BORDER, width=2)
    T(d, (558, 96), 'OBJETIVO', 15, MUTED)
    rr(d, (558, 120, 838, 194), 10, fill=DARK, outline=ACCENT, width=2)
    T(d, (576, 124), '090.0°', 53, TEXT, bold=True)
    rr(d, (852, 120, 916, 194), 12, fill=PANEL2, outline=BORDER, width=2)
    T(d, (884, 157), '−', 42, TEXT, bold=True, anchor='mm')
    rr(d, (928, 120, 992, 194), 12, fill=PANEL2, outline=BORDER, width=2)
    T(d, (960, 157), '+', 40, TEXT, bold=True, anchor='mm')
    T(d, (558, 204), 'Paso 1°', 13, MUTED)

    # chips de estado
    chip(d, (536, 248, 684, 304), 'Pinza: CERRADA', TEXT, dot_color=GREEN)
    chip(d, (692, 248, 840, 304), 'Home: OK', TEXT, dot_color=GREEN)
    chip(d, (848, 248, 1008, 304), 'Válvula: REPOSO', TEXT, dot_color=MUTED)

    # modo (segmentado)
    rr(d, (16, 328, 196, 384), 12, fill=ACCENT)
    T(d, (106, 356), 'MANUAL', 16, DARK, bold=True, anchor='mm')
    rr(d, (196, 328, 396, 384), 12, fill=PANEL, outline=BORDER, width=2)
    T(d, (296, 356), 'AUTOMÁTICO', 16, MUTED, bold=True, anchor='mm')
    # paro de ciclo
    rr(d, (736, 328, 1008, 384), 12, fill=RED_DARK, outline=RED, width=2)
    T(d, (872, 356), 'PARO DE CICLO', 17, TEXT, bold=True, anchor='mm')

    # botones de accion
    labels = [('SUJETAR', ACCENT, False), ('SOLTAR', ACCENT, False),
              ('DOBLAR', AMBER, True), ('RETORNAR', AMBER, True)]
    x0 = 16
    bw = 239
    for i, (label, col, hold) in enumerate(labels):
        bx = x0 + i * (bw + 12)
        rr(d, (bx, 400, bx + bw, 480), 14, fill=PANEL, outline=col, width=2)
        T(d, (bx + bw / 2, 422), label, 20, TEXT, bold=True, anchor='mm')
        if hold:
            T(d, (bx + bw / 2, 454), 'mantener', 13, MUTED, anchor='mm')
            T(d, (bx + bw / 2, 470), 'presionado', 11, MUTED, anchor='mm')

    bottom = PANEL
    d.rectangle([0, sc(512), sc(W), sc(H)], fill=bottom)
    line(d, [(0, 512), (W, 512)], BORDER, 1)
    for x, label, state, col in [
        (22, 'PARO DE EMERGENCIA', 'OK', GREEN),
        (332, 'PIC', 'CONECTADO', GREEN),
        (650, 'SENSOR DE PINZA', 'CERRADA', GREEN),
    ]:
        dot(d, x + 4, 548, 5, col)
        T(d, (x + 16, 532), label, 13, MUTED)
        T(d, (x + 16, 550), state, 15, TEXT, bold=True)
    img.resize((W, H), Image.LANCZOS).save(path)


if __name__ == '__main__':
    out = os.path.dirname(os.path.abspath(__file__))
    os.makedirs(out, exist_ok=True)
    screen_menu(os.path.join(out, '01_menu.png'))
    screen_operation(os.path.join(out, '02_operacion.png'))
    print('ok', out)
