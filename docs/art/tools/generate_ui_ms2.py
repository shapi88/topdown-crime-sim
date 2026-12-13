import os, sys, math, random, base64, io
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from PIL import Image, ImageDraw
from generate_sprint1_assets import draw_car, PAL as P1
from font_data import F, ACC, COMBO, CHARSET
random.seed(3)
OUT = os.environ.get("ART_OUT", "/workspace/ui-ms2")  # local work folder (Sprint 1/2 PNG paths below are local too)
T = (0,0,0,0)
# ---- Metal Slug 2 inspired UI palette (warm, saturated, heavy outline) ----
C = dict(ol=(14,10,12,255), st0=(38,40,48,255), st1=(70,74,86,255), st2=(112,118,130,255), st3=(166,172,182,255), st4=(222,226,232,255),
 y0=(255,240,150,255), y1=(255,212,58,255), o1=(244,138,30,255), o0=(188,78,18,255), r1=(226,46,32,255), r0=(128,16,16,255),
 g1=(92,220,96,255), g0=(30,120,52,255), b1=(70,150,255,255), b0=(26,52,130,255), inset=(22,20,26,235), screen=(18,40,34,255),
 rust=(140,70,40,255), brass=(214,160,70,255), brass0=(130,86,30,255))
def R(d, x, y, w, h, c): d.rectangle([x, y, x+w-1, y+h-1], fill=c)
def px(im, x, y, c):
    if 0 <= x < im.width and 0 <= y < im.height: im.putpixel((x, y), c)

# ---------- fonts ----------
def glyph_rows(ch):
    if ch in COMBO:
        base, acc = COMBO[ch]; rows = ["00000"]*10
        g = F[base]
        for i in range(7): rows[2+i] = g[i]
        if acc == "cedil": rows[9] = "00100"
        else: rows[0], rows[1] = ACC[acc]
        return rows
    return ["00000","00000"] + F[ch] + ["00000"]
def draw_text(im, x, y, s, col=C["st4"], shadow=C["ol"], scale=1):
    for ch in s.upper():
        if ch not in CHARSET: ch = "?"
        rows = glyph_rows(ch)
        for r, row in enumerate(rows):
            for k, b in enumerate(row):
                if b == "1":
                    for a in range(scale):
                        for bb in range(scale):
                            if shadow: px(im, x+k*scale+a+scale, y+r*scale+bb+scale, shadow)
        for r, row in enumerate(rows):
            for k, b in enumerate(row):
                if b == "1":
                    for a in range(scale):
                        for bb in range(scale): px(im, x+k*scale+a, y+r*scale+bb, col)
        x += 6*scale
    return x
def text_w(s, scale=1): return len(s)*6*scale

# big numbers 6x10 core, drawn in an 8x12 cell with outline + yellow->orange ramp
BIG = {
"0":["011110","111111","110011","110011","110011","110011","110011","110011","111111","011110"],
"1":["001100","011100","111100","001100","001100","001100","001100","001100","111111","111111"],
"2":["011110","111111","110011","000011","000110","001100","011000","110000","111111","111111"],
"3":["111110","111111","000011","000011","011110","011110","000011","000011","111111","111110"],
"4":["000110","001110","011110","110110","110110","111111","111111","000110","000110","000110"],
"5":["111111","111111","110000","111110","111111","000011","000011","110011","111111","011110"],
"6":["011110","111111","110000","111110","111111","110011","110011","110011","111111","011110"],
"7":["111111","111111","000011","000110","000110","001100","001100","011000","011000","011000"],
"8":["011110","111111","110011","110011","011110","111111","110011","110011","111111","011110"],
"9":["011110","111111","110011","110011","111111","011111","000011","000011","111111","011110"],
"/":["000011","000011","000110","000110","001100","001100","011000","011000","110000","110000"],
",":["000000","000000","000000","000000","000000","000000","000000","011000","011000","110000"],
"x":["000000","000000","110011","110011","011110","001100","011110","110011","110011","000000"],
"-":["000000","000000","000000","000000","111111","111111","000000","000000","000000","000000"],
"+":["000000","001100","001100","001100","111111","111111","001100","001100","001100","000000"],
}
BIGSET = "0123456789/,x-+"
RAMP = [C["y0"],C["y1"],C["y1"],C["y1"],C["y1"],C["o1"],C["o1"],C["o1"],C["o0"],C["o0"]]
def draw_big(im, x, y, s, ramp=RAMP):
    for ch in s:
        g = BIG[ch]
        for r,row in enumerate(g):
            for k,b in enumerate(row):
                if b=="1":
                    for dx in (-1,0,1):
                        for dy in (-1,0,1,2): px(im, x+1+k+dx, y+1+r+dy, C["ol"])
        for r,row in enumerate(g):
            for k,b in enumerate(row):
                if b=="1": px(im, x+1+k, y+1+r, ramp[r])
        x += 8
    return x

def make_fonts():
    cols = 16; n = len(CHARSET); rows = (n+cols-1)//cols
    im = Image.new("RGBA", (cols*6, rows*10), T)
    for i, ch in enumerate(CHARSET): draw_text(im, (i%cols)*6, (i//cols)*10, ch, col=(255,255,255,255), shadow=None)
    im.save(f"{OUT}/fonts/font_text_6x10.png")
    big = Image.new("RGBA", (len(BIGSET)*8, 12), T)
    draw_big(big, 0, 0, BIGSET); big.save(f"{OUT}/fonts/font_numbers_8x12.png")

# ---------- metal panel (9-slice friendly: 8 px margins) ----------
def metal_panel(im, x, y, w, h, inset=True, accent=None):
    d = ImageDraw.Draw(im)
    R(d, x, y, w, h, C["ol"])
    R(d, x+1, y+1, w-2, h-2, C["st2"])
    for i in range(x+2, x+w-2):
        for j in range(y+2, y+h-2):
            if random.random() < 0.08: px(im, i, j, C["st3"] if random.random()<0.5 else C["st1"])
    R(d, x+1, y+1, w-2, 1, C["st4"]); R(d, x+1, y+1, 1, h-2, C["st3"])
    R(d, x+1, y+h-2, w-2, 1, C["st0"]); R(d, x+w-2, y+1, 1, h-2, C["st1"])
    if accent:
        R(d, x+8, y+1, w-16, 2, accent)
    for (rx, ry) in [(x+2, y+2), (x+w-6, y+2), (x+2, y+h-6), (x+w-6, y+h-6)]:
        R(d, rx, ry, 4, 4, C["st0"]); R(d, rx, ry, 3, 3, C["st3"]); px(im, rx, ry, C["st4"]); px(im, rx+2, ry+2, C["st1"])
    if inset and w > 16 and h > 16:
        R(d, x+6, y+6, w-12, h-12, C["ol"]); R(d, x+7, y+7, w-14, h-14, C["inset"])
        R(d, x+7, y+h-8, w-14, 1, C["st1"])

def button(im, x, y, w, h, state):
    d = ImageDraw.Draw(im)
    face = {0: C["st1"], 1: C["o1"], 2: C["o0"]}[state]; hi = {0: C["st3"], 1: C["y1"], 2: C["o1"]}[state]
    sh = {0: C["st0"], 1: C["o0"], 2: C["r0"]}[state]
    R(d, x, y, w, h, C["ol"]); R(d, x+1, y+1, w-2, h-2, face)
    if state != 2: R(d, x+1, y+1, w-2, 1, hi); R(d, x+1, y+1, 1, h-2, hi); R(d, x+1, y+h-2, w-2, 1, sh); R(d, x+w-2, y+1, 1, h-2, sh)
    else: R(d, x+1, y+1, w-2, 1, sh); R(d, x+1, y+1, 1, h-2, sh)
    for (rx, ry) in [(x+2, y+2), (x+w-4, y+2), (x+2, y+h-4), (x+w-4, y+h-4)]: R(d, rx, ry, 2, 2, C["st4"] if state==0 else C["y0"])

# ---------- icons ----------
def icon_heart(im, x, y):
    m = ["0110110","1111111","1111111","1111111","0111110","0011100","0001000"]
    for r,row in enumerate(m):
        for k,b in enumerate(row):
            if b=="1":
                for dx in (-1,0,1):
                    for dy in (-1,0,1): px(im, x+3+k*2//1+dx, y+3+r+dy, C["ol"]) if False else None
    d = ImageDraw.Draw(im)
    pts = [(x+8,y+14),(x+2,y+8),(x+1,y+5),(x+3,y+2),(x+6,y+2),(x+8,y+4),(x+10,y+2),(x+13,y+2),(x+15,y+5),(x+14,y+8)]
    d.polygon(pts, fill=C["r1"], outline=C["ol"])
    R(d, x+4, y+4, 2, 2, C["y0"]); px(im, x+3, y+5, (255,140,120,255))
    d.line([(x+9,y+12),(x+13,y+8)], fill=C["r0"])
def icon_star(im, x, y, on):
    d = ImageDraw.Draw(im); cx, cy = x+8, y+8; pts=[]
    for i in range(10):
        r = 7 if i%2==0 else 3; a = -math.pi/2 + i*math.pi/5; pts.append((cx+r*math.cos(a), cy+r*math.sin(a)))
    d.polygon(pts, fill=C["y1"] if on else C["st1"], outline=C["ol"])
    if on: px(im, cx-1, cy-3, C["y0"]); px(im, cx, cy-3, C["y0"]); R(d, cx-1, cy+1, 3, 2, C["o1"])
def icon_coin(im, x, y):
    d = ImageDraw.Draw(im); d.ellipse([x+1,y+1,x+14,y+14], fill=C["y1"], outline=C["ol"]); d.ellipse([x+3,y+3,x+12,y+12], outline=C["o1"])
    d.line([(x+4,y+5),(x+5,y+10),(x+7,y+7),(x+8,y+7),(x+10,y+10),(x+11,y+5)], fill=C["ol"])
    R(d, x+4, y+7, 8, 1, C["o0"]); px(im, x+4, y+3, C["y0"])
def icon_bullet(im, x, y):
    d = ImageDraw.Draw(im); R(d, x+6, y+5, 4, 9, C["ol"]); R(d, x+7, y+6, 2, 7, C["brass"]); px(im, x+7, y+6, C["y0"])
    d.polygon([(x+6,y+5),(x+8,y+1),(x+9,y+5)], fill=C["o0"], outline=C["ol"])
def icon_phone(im, x, y):
    d = ImageDraw.Draw(im); R(d, x+4, y+1, 9, 14, C["ol"]); R(d, x+5, y+2, 7, 12, C["st1"]); R(d, x+6, y+3, 5, 7, C["g1"]); R(d, x+7, y+11, 3, 1, C["st3"])

def make_hud_icons():
    im = Image.new("RGBA", (96, 16), T)
    icon_heart(im, 0, 0); icon_star(im, 16, 0, True); icon_star(im, 32, 0, False); icon_coin(im, 48, 0); icon_bullet(im, 64, 0); icon_phone(im, 80, 0)
    im.save(f"{OUT}/ui/hud_icons_ms2.png"); return im

def w_fists(im, x, y):
    d = ImageDraw.Draw(im)  # clenched fist facing +X, knuckles forward
    d.rounded_rectangle([x+8, y+3, x+22, y+13], radius=3, fill=C["o0"], outline=C["ol"])
    d.rounded_rectangle([x+9, y+4, x+21, y+12], radius=2, fill=(232,170,120,255))
    for k in range(4): R(d, x+18, y+4+k*2, 4, 2, (246,196,150,255)); px(im, x+21, y+5+k*2, C["ol"])
    R(d, x+10, y+10, 7, 3, (196,130,90,255)); d.line([(x+12,y+11),(x+17,y+11)], fill=C["ol"])
    R(d, x+3, y+5, 6, 7, C["ol"]); R(d, x+4, y+6, 4, 5, C["r1"]); R(d, x+4, y+6, 4, 1, C["o1"])
    for k in (24, 26): px(im, x+k, y+4, C["y1"]); px(im, x+k+1, y+12, C["y1"])
def w_pistol(im, x, y):
    d = ImageDraw.Draw(im)
    R(d, x+6, y+3, 22, 6, C["ol"]); R(d, x+7, y+4, 20, 4, C["st2"]); R(d, x+7, y+4, 20, 1, C["st4"])
    d.polygon([(x+8,y+8),(x+15,y+8),(x+13,y+15),(x+7,y+15)], fill=C["st0"], outline=C["ol"]); R(d, x+9, y+10, 3, 4, C["rust"])
    R(d, x+15, y+8, 5, 3, C["ol"]); R(d, x+26, y+2, 2, 2, C["ol"])
def w_smg(im, x, y):
    d = ImageDraw.Draw(im)
    R(d, x+3, y+3, 26, 6, C["ol"]); R(d, x+4, y+4, 24, 4, C["st1"]); R(d, x+4, y+4, 24, 1, C["st3"]); R(d, x+28, y+5, 3, 2, C["ol"])
    R(d, x+14, y+8, 4, 8, C["ol"]); R(d, x+15, y+9, 2, 6, C["brass0"]); d.polygon([(x+6,y+8),(x+11,y+8),(x+10,y+14),(x+6,y+14)], fill=C["st0"], outline=C["ol"])
    R(d, x+0, y+4, 4, 3, C["ol"])
def w_shotgun(im, x, y):
    d = ImageDraw.Draw(im)
    R(d, x+10, y+4, 21, 3, C["ol"]); R(d, x+11, y+5, 19, 1, C["st3"]); R(d, x+12, y+7, 14, 3, C["ol"]); R(d, x+13, y+8, 12, 1, C["rust"])
    d.polygon([(x+1,y+6),(x+11,y+4),(x+12,y+10),(x+2,y+12)], fill=C["rust"], outline=C["ol"]); px(im, x+4, y+8, (186,120,70,255))
def make_weapon_icons():
    im = Image.new("RGBA", (128, 16), T)
    w_fists(im, 0, 0); w_pistol(im, 32, 0); w_smg(im, 64, 0); w_shotgun(im, 96, 0)
    im.save(f"{OUT}/ui/weapon_icons.png"); return im

def make_minimap_icons():
    # shapes differ, not only colours (QA): arrow, rect, shield, bag, circle, star, cross, crosshair, house, flag
    im = Image.new("RGBA", (80, 8), T); d = ImageDraw.Draw(im)
    d.polygon([(1,1),(7,4),(1,7),(3,4)], fill=C["y1"], outline=C["ol"])                       # 0 player
    R(d, 9, 2, 6, 4, C["ol"]); R(d, 10, 3, 4, 2, C["st4"])                                      # 1 car
    d.polygon([(17,0),(22,0),(22,4),(19,7),(17,4)], fill=C["b1"], outline=C["ol"]); px(im, 19, 2, C["r1"]); px(im, 20, 2, C["r1"])  # 2 police shield
    d.polygon([(25,3),(30,3),(31,7),(24,7)], fill=C["g1"], outline=C["ol"]); d.arc([25,0,30,5], 180, 360, fill=C["ol"])  # 3 shop bag
    d.ellipse([33,1,38,6], fill=C["g1"], outline=C["ol"]); px(im, 35, 3, C["ol"])              # 4 client
    d.polygon([(43,0),(44,3),(47,3),(45,5),(46,7),(43,6),(40,7),(41,5),(39,3),(42,3)], fill=C["y1"], outline=C["ol"])  # 5 objective
    d.polygon([(50,0),(53,0),(53,2),(55,2),(55,5),(53,5),(53,7),(50,7),(50,5),(48,5),(48,2),(50,2)], fill=C["r1"], outline=C["st4"])  # 6 hospital cross
    d.ellipse([57,0,63,6], outline=C["r1"]); R(d, 60, 0, 1, 7, C["r1"]); R(d, 57, 3, 7, 1, C["r1"])  # 7 gun shop
    d.polygon([(64,4),(68,0),(72,4),(71,4),(71,7),(65,7),(65,4)], fill=C["o1"], outline=C["ol"])  # 8 lab/safehouse
    R(d, 73, 0, 1, 8, C["ol"]); d.polygon([(74,0),(79,1),(74,4)], fill=C["b1"], outline=C["ol"])  # 9 politics flag
    im.save(f"{OUT}/ui/minimap_icons.png"); return im

def make_9slices():
    p = Image.new("RGBA", (24, 24), T); metal_panel(p, 0, 0, 24, 24, inset=False); p.save(f"{OUT}/ui/panel_metal_9s.png")
    q = Image.new("RGBA", (24, 24), T); metal_panel(q, 0, 0, 24, 24, inset=True); q.save(f"{OUT}/ui/panel_metal_inset_9s.png")
    b = Image.new("RGBA", (72, 16), T)
    for s in range(3): button(b, s*24, 0, 24, 16, s)
    b.save(f"{OUT}/ui/button_9s.png")

# ---------- game scene backdrop (640x360, world 1:1) ----------
def scene():
    S2 = "/workspace/sprint2-art"
    bg = Image.new("RGBA", (640, 360), (42,46,54,255))
    lanes = Image.open(f"{S2}/tiles/city_lanes_tileset.png"); tiles1 = Image.open("/workspace/sprint1-art/tiles/docas_velhas_tileset.png")
    def tile(src, c, r): return src.crop((c*32, r*32, c*32+32, r*32+32))
    plain = tile(lanes, 0, 1).crop((0,8,32,32)).resize((32,32))
    for x in range(0, 640, 32):
        for y in range(0, 360, 32): bg.alpha_composite(tile(tiles1, 0, 0) if False else plain, (x, y))
    # sidewalks bands
    sd = ImageDraw.Draw(bg)
    for y in (96, 224):
        R(sd, 0, y, 640, 32, P1["concrete_base"])
        for i in range(0, 640):
            for j in range(y, y+32):
                if random.random() < 0.1: px(bg, i, j, P1["concrete_dark"] if random.random() < 0.6 else P1["concrete_light"])
        for x in range(0, 640, 16): R(sd, x, y, 1, 32, P1["concrete_dark"])
        R(sd, 0, y+31 if y == 96 else y, 640, 1, P1["concrete_light"]); R(sd, 0, y+30 if y == 96 else y+1, 640, 1, P1["curb_shadow"])
    for y in range(0, 360, 32):
        for x in (288,): pass
    for x in range(0, 640, 32): bg.alpha_composite(tile(lanes, 2, 0), (x, 160))
    for y in range(0, 96, 32): bg.alpha_composite(tile(lanes, 3, 0), (368, y))
    for y in range(256, 360, 32): bg.alpha_composite(tile(lanes, 3, 0), (368, y))
    for x0 in (384, 416): bg.alpha_composite(tile(lanes, 4, 0), (x0-64, 128))
    bc = Image.open(f"{S2}/tiles/buildings_civic.png"); cm = Image.open(f"{S2}/tiles/buildings_commerce.png"); pw = Image.open(f"{S2}/tiles/buildings_power.png")
    bg.alpha_composite(cm.crop((0,0,96,96)), (64, 0)); bg.alpha_composite(bc.crop((0,0,96,96)), (176, 0))
    bg.alpha_composite(cm.crop((96,0,192,96)), (432, 0)); bg.alpha_composite(pw.crop((96,0,192,96)), (528, 0))
    bg.alpha_composite(bc.crop((192,0,288,96)), (96, 256)); bg.alpha_composite(pw.crop((192,0,288,96)), (448, 256))
    car = Image.open("/workspace/sprint1-art/vehicles/car_sedan_player.png").crop((0,0,64,32))
    pol = Image.open("/workspace/sprint1-art/vehicles/car_police.png").crop((0,0,64,32))
    civ = Image.open(f"{S2}/vehicles/car_civilian.png").crop((0,32,64,64))
    bg.alpha_composite(car, (300, 168)); bg.alpha_composite(pol, (170, 168)); bg.alpha_composite(civ.transpose(Image.ROTATE_180), (520, 132))
    ppl = Image.open(f"{S2}/sprites/npc_civilians.png")
    for i,(xx,yy) in enumerate([(40,100),(250,228),(470,100),(600,230)]): bg.alpha_composite(ppl.crop((32,i*32,64,i*32+32)), (xx, yy))
    return bg

def hud(im, hp=7, stars=2, money="12,450", weapon=1, mag="12", reserve="48"):
    d = ImageDraw.Draw(im)
    # top-left: health + wanted
    metal_panel(im, 6, 6, 140, 40, inset=True, accent=C["r1"])
    hi = Image.open(f"{OUT}/ui/hud_icons_ms2.png")
    im.alpha_composite(hi.crop((0,0,16,16)), (13, 13))
    for s in range(10):
        x = 32 + s*10; c = C["r1"] if s < hp else C["r0"]
        R(d, x, 15, 9, 10, C["ol"]); R(d, x+1, 16, 7, 8, c)
        if s < hp: R(d, x+1, 16, 7, 2, C["o1"]); R(d, x+1, 16, 2, 1, C["y0"])
    draw_text(im, 33, 28, "HP 70/100", C["st4"])
    for s in range(5): im.alpha_composite(hi.crop((16 if s < stars else 32, 0, 32 if s < stars else 48, 16)), (150 + s*15, 9))
    # top-right: money
    metal_panel(im, 474, 6, 160, 30, inset=True, accent=C["y1"])
    im.alpha_composite(hi.crop((48,0,64,16)), (482, 13))
    x = draw_big(im, 502, 14, money); draw_text(im, x+4, 16, "WKC", C["y1"])
    draw_text(im, 588, 38, "+90", C["g1"]); 
    # bottom-left: minimap
    metal_panel(im, 6, 244, 110, 110, inset=False, accent=C["g1"])
    mm = Image.new("RGBA", (94, 94), C["screen"]); md = ImageDraw.Draw(mm)
    for (a,b,c_,dd) in [(0,40,94,12),(40,0,10,94),(70,0,8,50),(0,72,60,8),(15,10,8,62)]:
        R(md, a, b, c_, dd, (70,96,84,255)); R(md, a, b, c_, 1, (110,140,120,255))
    for gx in range(0, 94, 6):
        for gy in range(0, 94, 6): px(mm, gx, gy, (30,60,50,255))
    rot = mm.rotate(-12, resample=Image.NEAREST, fillcolor=C["screen"])
    im.alpha_composite(rot, (14, 252))
    mi = Image.open(f"{OUT}/ui/minimap_icons.png")
    def blip(i, x, y): im.alpha_composite(mi.crop((i*8,0,i*8+8,8)), (14+x, 252+y))
    blip(0, 43, 43); blip(2, 18, 44); blip(1, 70, 30); blip(1, 10, 70); blip(3, 47, 8); blip(4, 76, 60); blip(4, 30, 80); blip(5, 82, 12); blip(6, 4, 22); blip(7, 60, 4)
    draw_text(im, 102, 248, "N", C["y1"])
    R(d, 14, 340, 94, 1, C["ol"]); draw_text(im, 16, 341, "OLD DOCKS", C["st4"]) if False else None
    metal_panel(im, 6, 228, 110, 18, inset=False); draw_text(im, 14, 232, "OLD DOCKS", C["y1"]); draw_text(im, 84, 232, "1X", C["st3"])
    # bottom-right: weapon + ammo
    metal_panel(im, 474, 314, 160, 40, inset=True, accent=C["o1"])
    wi = Image.open(f"{OUT}/ui/weapon_icons.png")
    w2 = wi.crop((weapon*32,0,weapon*32+32,16)).resize((64,32), Image.NEAREST)
    im.alpha_composite(w2, (480, 318))
    draw_text(im, 548, 300+6, "", C["st4"]); draw_text(im, 482, 338, "PISTOL", C["st4"])
    x = draw_big(im, 548, 322, mag); x = draw_big(im, x, 322, "/"); draw_big(im, x, 322, reserve, ramp=[C["st4"]]*3+[C["st3"]]*5+[C["st2"]]*2)
    for b in range(12):
        R(d, 548 + b*6, 340, 4, 7, C["ol"]); R(d, 549 + b*6, 341, 2, 5, C["brass"] if b < 12 else C["st1"]); px(im, 549+b*6, 341, C["y0"])
    # right: phone with client order
    px0, py0 = 580, 120
    R(d, px0, py0, 50, 86, C["ol"]); R(d, px0+1, py0+1, 48, 84, C["st0"]); R(d, px0+1, py0+1, 48, 1, C["st2"])
    R(d, px0+4, py0+8, 42, 64, C["g0"]); R(d, px0+5, py0+9, 40, 62, (12,40,22,255))
    R(d, px0+5, py0+9, 40, 10, C["g0"]); draw_text(im, px0+7, py0+8, "MSG", C["y0"], shadow=None)
    for i, line in enumerate(["NEW", "ORDER", "2 BAGS", "PIER 3"]): draw_text(im, px0+7, py0+20+i*11, line, C["g1"], shadow=None)
    R(d, px0+20, py0+76, 10, 4, C["st2"]); R(d, px0+18, py0+3, 14, 2, C["st1"])
    im.alpha_composite(hi.crop((80,0,96,16)), (px0-14, py0-6))

def pause_menu(im):
    ov = Image.new("RGBA", im.size, (10, 6, 8, 150)); im.alpha_composite(ov)
    metal_panel(im, 200, 50, 240, 260, inset=True, accent=C["o1"])
    draw_text(im, 320 - text_w("PAUSED", 2)//2, 64, "PAUSED", C["y1"], scale=2)
    items = ["RESUME", "SAVE GAME", "LOAD GAME", "NEW GAME", "OPTIONS", "QUIT"]
    for i, t in enumerate(items):
        y = 98 + i*32; st = 1 if i == 1 else 0
        button(im, 236, y, 168, 24, st); draw_text(im, 320 - text_w(t)//2, y+8, t, C["ol"] if st else C["st4"], shadow=None if st else C["ol"])
        if st: draw_text(im, 224, y+8, ">", C["y1"])
    draw_text(im, 212, 294, "A: OK  B: BACK", C["st3"])

def save_menu(im):
    ov = Image.new("RGBA", im.size, (10, 6, 8, 170)); im.alpha_composite(ov)
    metal_panel(im, 90, 36, 460, 288, inset=True, accent=C["y1"])
    draw_text(im, 320 - text_w("SAVE / LOAD", 2)//2, 50, "SAVE / LOAD", C["y1"], scale=2)
    slots = [("AUTOSAVE", "OLD DOCKS", "DAY 4", "12,450", "02:13"), ("SLOT 1", "OLD DOCKS", "DAY 3", "8,120", "01:40"), ("SLOT 2", "EMPTY", "", "", "")]
    for i, (n, z, dd, m, t) in enumerate(slots):
        y = 82 + i*62; st = 1 if i == 1 else 0
        metal_panel(im, 110, y, 420, 54, inset=True, accent=C["o1"] if st else None)
        if st: draw_text(im, 100, y+22, ">", C["y1"])
        draw_text(im, 124, y+12, n, C["y1"] if st else C["st4"])
        draw_text(im, 124, y+28, z + ("   " + dd if dd else ""), C["st3"])
        if m:
            x = draw_big(im, 380, y+14, m); draw_text(im, x+4, y+16, "WKC", C["y1"]); draw_text(im, 470, y+34, t, C["st3"])
            R(ImageDraw.Draw(im), 300, y+10, 64, 36, C["ol"]); th = scene().crop((240, 120, 400, 210)).resize((62, 34), Image.NEAREST); im.alpha_composite(th, (301, y+11))
    for i, t in enumerate(["SAVE", "LOAD", "DELETE", "BACK"]):
        x = 130 + i*96; st = 1 if i == 1 else 0
        button(im, x, 284, 84, 22, st); draw_text(im, x + 42 - text_w(t)//2, 291, t, C["ol"] if st else C["st4"], shadow=None if st else C["ol"])
    draw_text(im, 112, 268, "ÇÃÕÉÊÁÍÓÚ - PT OK", C["st3"])

def to_svg(png_path, svg_path, scale=2):
    im = Image.open(png_path); W, H = im.width*scale, im.height*scale
    buf = io.BytesIO(); im.resize((W, H), Image.NEAREST).save(buf, "PNG", optimize=True)
    b64 = base64.b64encode(buf.getvalue()).decode()
    open(svg_path, "w").write(f'<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="{W}" height="{H}" viewBox="0 0 {W} {H}"><image width="{W}" height="{H}" style="image-rendering:pixelated" href="data:image/png;base64,{b64}" xlink:href="data:image/png;base64,{b64}"/></svg>')

if __name__ == "__main__":
    make_fonts(); make_hud_icons(); make_weapon_icons(); make_minimap_icons(); make_9slices()
    a = scene(); hud(a); a.save(f"{OUT}/mock/hud_mockup.png")
    b = scene(); hud(b); pause_menu(b); b.save(f"{OUT}/mock/pause_menu_mockup.png")
    c = scene(); hud(c); save_menu(c); c.save(f"{OUT}/mock/save_load_mockup.png")
    # asset sheet
    sh = Image.new("RGBA", (200, 120), (22,24,30,255)); y = 4
    for p in ["ui/hud_icons_ms2","ui/weapon_icons","ui/minimap_icons","ui/panel_metal_9s","ui/button_9s","fonts/font_numbers_8x12","fonts/font_text_6x10"]:
        i = Image.open(f"{OUT}/{p}.png"); sh.alpha_composite(i, (4, y)); y += i.height + 3
    sh.save(f"{OUT}/mock/ui_asset_sheet.png")
    for n in ["hud_mockup","pause_menu_mockup","save_load_mockup","ui_asset_sheet"]:
        to_svg(f"{OUT}/mock/{n}.png", f"{OUT}/mock/{n}.svg", 2 if n != "ui_asset_sheet" else 4)
    for s in [(a,"hud"),(b,"pause"),(c,"save")]: s[0].resize((1280,720), Image.NEAREST).save(f"{OUT}/mock/{s[1]}_2x.png")
    print("ok")
