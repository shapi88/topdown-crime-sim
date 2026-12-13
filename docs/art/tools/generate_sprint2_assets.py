import os, sys, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from PIL import Image, ImageDraw
from generate_sprint1_assets import PAL, px, fill_noise, draw_rect, draw_topdown_person, draw_car
random.seed(7)
OUT = os.path.dirname(os.path.abspath(__file__))
O = PAL["outline"]

# ---------- glyph font 3x5 for roof signs ----------
G = {"P":["111","101","111","100","100"],"O":["111","101","101","101","111"],"L":["100","100","100","100","111"],
"I":["111","010","010","010","111"],"C":["111","100","100","100","111"],"E":["111","100","110","100","111"],
"H":["101","101","111","101","101"],"S":["111","100","111","001","111"],"T":["111","010","010","010","010"],
"V":["101","101","101","101","010"],"G":["111","100","101","101","111"],"U":["101","101","101","101","111"],
"N":["101","111","111","111","101"],"A":["010","101","111","101","101"],"R":["110","101","110","101","101"],
"M":["101","111","111","101","101"],"F":["111","100","110","100","100"],"K":["101","101","110","101","101"],
"W":["101","101","111","111","101"],"B":["110","101","110","101","110"],"D":["110","101","101","101","110"],
"Y":["101","101","010","010","010"],"Q":["111","101","101","111","001"],"1":["010","110","010","010","111"]," ":["000","000","000","000","000"]}
def text(img, x, y, s, c, scale=1):
    for ch in s:
        g = G[ch]
        for r,row in enumerate(g):
            for k,b in enumerate(row):
                if b=="1":
                    for a in range(scale):
                        for bb in range(scale):
                            px(img, x+k*scale+a, y+r*scale+bb, c)
        x += 4*scale

def roof(img, ox, oy, w, h, base, dark, light):
    d = ImageDraw.Draw(img)
    fill_noise(img, ox, oy, w, h, base, dark, light, 0.10, 0.06)
    d.rectangle([ox, oy, ox+w-1, oy+h-1], outline=O)
    d.rectangle([ox+1, oy+1, ox+w-2, oy+2], fill=light)
    d.rectangle([ox+1, oy+h-4, ox+w-2, oy+h-2], fill=dark)

def hvac(img, x, y):
    d = ImageDraw.Draw(img)
    draw_rect(d, x, y, 10, 8, PAL["metal_dark"], outline=O)
    d.ellipse([x+2, y+1, x+7, y+6], fill=PAL["metal_light"], outline=O)

def facade(img, ox, oy, w, wall, sign_c, label, txt_c=None, door_c=None):
    """front strip (south side, last 24px of block): wall + windows + door + sign"""
    d = ImageDraw.Draw(img)
    fy = oy + 72
    fill_noise(img, ox, fy, w, 24, wall, PAL["curb_shadow"], PAL["concrete_light"], 0.12, 0.06)
    d.rectangle([ox, fy, ox+w-1, fy+23], outline=O)
    # windows
    for wx in range(ox+6, ox+w-10, 14):
        if abs(wx - (ox+w//2-6)) < 14: continue
        draw_rect(d, wx, fy+11, 8, 7, PAL["amber_glow"], outline=O)
        draw_rect(d, wx+1, fy+12, 6, 2, PAL["amber_dark"])
    # door
    dc = door_c or PAL["glass_dark"]
    draw_rect(d, ox+w//2-6, fy+10, 12, 14, dc, outline=O)
    draw_rect(d, ox+w//2-5, fy+11, 2, 12, PAL["glass_light"])
    # sign
    sw = len(label)*4+5
    sx = ox + (w - sw)//2
    draw_rect(d, sx, fy+2, sw, 8, sign_c, outline=O)
    text(img, sx+3, fy+3, label, txt_c or PAL["white"])

# ---------- BUILDINGS: 96x96 blocks (3x3 tiles), north roof 72px + south facade 24px ----------
def b_police(img, ox):
    d = ImageDraw.Draw(img)
    roof(img, ox, 0, 96, 72, PAL["police_navy"], PAL["police_dark"], PAL["police_blue"])
    # radio mast + parking with stripes
    draw_rect(d, ox+8, 8, 36, 30, PAL["asphalt_base"], outline=O)
    for k in range(4): draw_rect(d, ox+10+k*9, 10, 1, 26, PAL["road_white"])
    d.ellipse([ox+62, 10, ox+82, 30], fill=PAL["metal_dark"], outline=O)
    draw_rect(d, ox+71, 12, 2, 16, PAL["metal_light"]); draw_rect(d, ox+71, 13, 2, 2, PAL["crimson_bright"])
    text(img, ox+28, 48, "POLICE", PAL["white"], 1)
    draw_rect(d, ox+24, 46, 2, 9, PAL["police_blue"]); draw_rect(d, ox+54, 46, 2, 9, PAL["police_blue"])
    hvac(img, ox+76, 52)
    facade(img, ox, 0, 96, PAL["concrete_base"], PAL["police_blue"], "POLICE", door_c=PAL["police_dark"])

def b_fire(img, ox):
    d = ImageDraw.Draw(img)
    roof(img, ox, 0, 96, 72, PAL["brick_base"], PAL["brick_dark"], PAL["rust_light"])
    for yy in range(6, 70, 6): draw_rect(d, ox+2, yy, 92, 1, PAL["brick_mortar"])
    # drill tower
    draw_rect(d, ox+70, 8, 18, 18, PAL["concrete_dark"], outline=O); draw_rect(d, ox+74, 12, 10, 10, PAL["crimson_base"], outline=O)
    text(img, ox+12, 46, "FIRE", PAL["amber_glow"], 2)
    # south facade: 2 big red bay doors
    fy = 72
    fill_noise(img, ox, fy, 96, 24, PAL["brick_base"], PAL["brick_dark"], PAL["rust_light"])
    d.rectangle([ox, fy, ox+95, fy+23], outline=O)
    for bx in (ox+8, ox+52):
        draw_rect(d, bx, fy+6, 36, 18, PAL["crimson_base"], outline=O)
        for gy in range(fy+8, fy+23, 3): draw_rect(d, bx+1, gy, 34, 1, PAL["crimson_bright"])
    draw_rect(d, ox+38, fy+1, 20, 5, PAL["amber_glow"], outline=O)

def b_hospital(img, ox):
    d = ImageDraw.Draw(img)
    roof(img, ox, 0, 96, 72, PAL["concrete_light"], PAL["concrete_base"], PAL["white"])
    # helipad
    d.ellipse([ox+28, 6, ox+68, 46], fill=PAL["asphalt_base"], outline=O)
    d.ellipse([ox+31, 9, ox+65, 43], outline=PAL["road_yellow"])
    text(img, ox+42, 17, "H", PAL["white"], 3)
    # red cross
    draw_rect(d, ox+8, 50, 16, 6, PAL["crimson_bright"]); draw_rect(d, ox+13, 45, 6, 16, PAL["crimson_bright"])
    hvac(img, ox+78, 52); hvac(img, ox+64, 52)
    facade(img, ox, 0, 96, PAL["white"], PAL["crimson_base"], "HOSPITAL", door_c=PAL["glass_dark"])

def b_shop(img, ox):
    d = ImageDraw.Draw(img)
    roof(img, ox, 0, 96, 72, PAL["roof_base"], PAL["roof_dark"], PAL["roof_light"])
    hvac(img, ox+10, 10); hvac(img, ox+26, 10)
    # green awning (economy color)
    for k in range(0, 96, 8):
        draw_rect(d, ox+k, 62, 4, 10, PAL["green_mid"]); draw_rect(d, ox+k+4, 62, 4, 10, PAL["white"])
    d.rectangle([ox, 62, ox+95, 71], outline=O)
    text(img, ox+40, 30, "GROW", PAL["neon_green"], 2)
    facade(img, ox, 0, 96, PAL["concrete_base"], PAL["green_dark"], "SHOP", PAL["neon_green"])
    # shop window crates
    fy=72
    draw_rect(d, ox+6, fy+11, 30, 11, PAL["glass_dark"], outline=O); draw_rect(d, ox+60, fy+11, 30, 11, PAL["glass_dark"], outline=O)
    for k in range(4): draw_rect(d, ox+8+k*7, fy+16, 5, 5, PAL["green_mid"], outline=O); draw_rect(d, ox+62+k*7, fy+16, 5, 5, PAL["amber_dark"], outline=O)

def b_gun(img, ox):
    d = ImageDraw.Draw(img)
    roof(img, ox, 0, 96, 72, PAL["metal_dark"], PAL["roof_dark"], PAL["roof_light"])
    # crosshair logo
    d.ellipse([ox+34, 14, ox+62, 42], outline=PAL["crimson_bright"], width=2)
    draw_rect(d, ox+47, 10, 2, 36, PAL["crimson_bright"]); draw_rect(d, ox+30, 27, 36, 2, PAL["crimson_bright"])
    hvac(img, ox+8, 52); hvac(img, ox+78, 8)
    facade(img, ox, 0, 96, PAL["concrete_dark"], PAL["crimson_dark"], "GUNS", PAL["white"], door_c=PAL["metal_dark"])
    fy=72
    for bx in (ox+8, ox+68):  # barred windows
        draw_rect(d, bx, fy+11, 20, 9, PAL["glass_dark"], outline=O)
        for k in range(bx+2, bx+20, 4): draw_rect(d, k, fy+11, 1, 9, PAL["metal_light"])

def b_gas(img, ox):
    d = ImageDraw.Draw(img)
    # forecourt asphalt + canopy roof (north), kiosk (south)
    fill_noise(img, ox, 0, 96, 96, PAL["asphalt_base"], PAL["asphalt_dark"], PAL["asphalt_light"])
    draw_rect(d, ox+6, 6, 84, 40, PAL["white"], outline=O)
    draw_rect(d, ox+6, 6, 84, 5, PAL["amber_glow"]); draw_rect(d, ox+6, 41, 84, 5, PAL["amber_glow"])
    d.rectangle([ox+6, 6, ox+89, 45], outline=O)
    text(img, ox+36, 21, "GAS", PAL["crimson_base"], 2)
    for k in range(3):  # pumps under canopy edge
        draw_rect(d, ox+16+k*26, 50, 10, 8, PAL["crimson_base"], outline=O); draw_rect(d, ox+18+k*26, 52, 6, 3, PAL["amber_glow"])
    for k in range(ox+4, ox+92, 10): draw_rect(d, k, 63, 5, 1, PAL["road_white"])
    draw_rect(d, ox, 70, 96, 2, PAL["curb_shadow"])
    facade(img, ox, 0, 96, PAL["concrete_light"], PAL["amber_dark"], "FUEL")

def b_party(img, ox):
    d = ImageDraw.Draw(img)
    roof(img, ox, 0, 96, 72, PAL["teal_base"], PAL["teal_dark"], PAL["teal_light"])
    # flag pole + banner
    draw_rect(d, ox+12, 8, 2, 30, PAL["metal_light"])
    draw_rect(d, ox+14, 8, 18, 11, PAL["amber_glow"], outline=O); draw_rect(d, ox+14, 12, 18, 3, PAL["crimson_base"])
    # loudspeakers / rally balcony
    draw_rect(d, ox+40, 40, 46, 18, PAL["teal_dark"], outline=O)
    text(img, ox+44, 46, "PARTY", PAL["amber_glow"])
    hvac(img, ox+70, 10)
    facade(img, ox, 0, 96, PAL["concrete_light"], PAL["amber_dark"], "PARTY HQ", PAL["outline"])

def b_tv(img, ox):
    d = ImageDraw.Draw(img)
    roof(img, ox, 0, 96, 72, PAL["roof_base"], PAL["roof_dark"], PAL["roof_light"])
    # satellite dishes + antenna tower
    for (cx, cy, r) in [(20, 20, 11), (46, 16, 8), (20, 50, 7)]:
        d.ellipse([ox+cx-r, cy-r, ox+cx+r, cy+r], fill=PAL["white"], outline=O)
        d.ellipse([ox+cx-r//2, cy-r//2, ox+cx+r//2, cy+r//2], fill=PAL["metal_light"], outline=PAL["metal_dark"])
        px(img, ox+cx, cy, O)
    draw_rect(d, ox+70, 8, 12, 50, PAL["metal_dark"], outline=O)
    for yy in range(10, 56, 6): d.line([(ox+71, yy), (ox+80, yy+5)], fill=PAL["metal_light"])
    draw_rect(d, ox+74, 6, 4, 3, PAL["crimson_bright"])
    facade(img, ox, 0, 96, PAL["concrete_base"], PAL["police_blue"], "TV 1")

def b_parliament(img, ox):
    d = ImageDraw.Draw(img)
    roof(img, ox, 0, 96, 72, PAL["concrete_light"], PAL["concrete_base"], PAL["white"])
    # central dome (copper-teal)
    d.ellipse([ox+26, 6, ox+70, 50], fill=PAL["teal_base"], outline=O)
    d.ellipse([ox+32, 12, ox+64, 44], fill=PAL["teal_light"], outline=PAL["teal_dark"])
    for a in range(0, 360, 45):
        import math
        x2 = ox+48+int(16*math.cos(math.radians(a))); y2 = 28+int(16*math.sin(math.radians(a)))
        d.line([(ox+48, 28), (x2, y2)], fill=PAL["teal_dark"])
    d.ellipse([ox+44, 24, ox+52, 32], fill=PAL["amber_glow"], outline=O)
    draw_rect(d, ox+8, 56, 80, 2, PAL["concrete_base"])
    # columns facade
    fy = 72
    fill_noise(img, ox, fy, 96, 24, PAL["concrete_light"], PAL["concrete_base"], PAL["white"])
    d.rectangle([ox, fy, ox+95, fy+23], outline=O)
    d.polygon([(ox+10, fy+7), (ox+48, fy+1), (ox+86, fy+7)], fill=PAL["white"], outline=O)
    for k in range(8): draw_rect(d, ox+12+k*10, fy+8, 4, 13, PAL["white"], outline=PAL["concrete_dark"])
    draw_rect(d, ox+4, fy+21, 88, 3, PAL["concrete_dark"])

def make_buildings():
    groups = {"buildings_civic": [b_police, b_fire, b_hospital],
              "buildings_commerce": [b_shop, b_gun, b_gas],
              "buildings_power": [b_party, b_tv, b_parliament]}
    out = []
    for name, fns in groups.items():
        img = Image.new("RGBA", (288, 96), PAL["transparent"])
        for i, f in enumerate(fns): f(img, i*96)
        p = os.path.join(OUT, "tiles", name + ".png"); img.save(p); out.append(p)
    return out

# ---------- ROAD LANES & EDGES 256x64 (8x2 tiles) ----------
def make_lanes():
    img = Image.new("RGBA", (256, 64), PAL["transparent"]); d = ImageDraw.Draw(img)
    def asphalt(c, r): fill_noise(img, c*32, r*32, 32, 32, PAL["asphalt_base"], PAL["asphalt_dark"], PAL["asphalt_light"], 0.12, 0.06)
    for c in range(8):
        for r in range(2): asphalt(c, r)
    # row0: dashed white H, dashed white V, double yellow H, double yellow V, crosswalk H, crosswalk V, stop line E, stop line S
    for x in range(2, 32, 10): draw_rect(d, x, 15, 6, 2, PAL["road_white"])
    for y in range(2, 32, 10): draw_rect(d, 32+15, y, 2, 6, PAL["road_white"])
    draw_rect(d, 64, 13, 32, 2, PAL["road_yellow"]); draw_rect(d, 64, 17, 32, 2, PAL["road_yellow"])
    draw_rect(d, 96+13, 0, 2, 32, PAL["road_yellow"]); draw_rect(d, 96+17, 0, 2, 32, PAL["road_yellow"])
    for y in range(2, 32, 6): draw_rect(d, 128+4, y, 24, 3, PAL["road_white"])
    for x in range(2, 32, 6): draw_rect(d, 160+x, 4, 3, 24, PAL["road_white"])
    draw_rect(d, 192+28, 0, 3, 32, PAL["road_white"])
    draw_rect(d, 224, 28, 32, 3, PAL["road_white"])
    # row1: curb edges N,S,W,E (asphalt with curb), corners NW, NE, SW, SE (outer)
    cur = lambda x, y, w, h: (draw_rect(d, x, y, w, h, PAL["concrete_light"]))
    cur(0, 32, 32, 3); draw_rect(d, 0, 35, 32, 1, PAL["curb_shadow"])
    cur(32, 61, 32, 3); draw_rect(d, 32, 60, 32, 1, PAL["curb_shadow"])
    cur(64, 32, 3, 32); draw_rect(d, 67, 32, 1, 32, PAL["curb_shadow"])
    cur(125, 32, 3, 32); draw_rect(d, 124, 32, 1, 32, PAL["curb_shadow"])
    cur(128, 32, 32, 3); cur(128, 32, 3, 32)
    cur(160, 32, 32, 3); cur(189, 32, 3, 32)
    cur(192, 61, 32, 3); cur(192, 32, 3, 32)
    cur(224, 61, 32, 3); cur(253, 32, 3, 32)
    # oil stains & tyre marks sprinkled
    for (x, y) in [(20, 40), (200, 8), (100, 50)]: d.ellipse([x, y, x+6, y+4], fill=PAL["oil_slick"])
    p = os.path.join(OUT, "tiles", "city_lanes_tileset.png"); img.save(p); return p

# ---------- PRODUCTION ICONS 256x32 (8 icons) ----------
def make_icons():
    img = Image.new("RGBA", (256, 32), PAL["transparent"]); d = ImageDraw.Draw(img)
    # 0 seeds packet
    o=0; draw_rect(d, o+8, 4, 16, 24, PAL["white"], outline=O); draw_rect(d, o+8, 4, 16, 5, PAL["green_mid"], outline=O)
    for (x,y) in [(12,14),(18,15),(14,20),(19,22),(11,24)]: d.ellipse([o+x, y, o+x+3, y+2], fill=PAL["wood_dark"])
    # 1 pot
    o=32; d.polygon([(o+6,10),(o+26,10),(o+22,28),(o+10,28)], fill=PAL["rust_base"], outline=O); draw_rect(d, o+5, 7, 22, 4, PAL["rust_light"], outline=O)
    # 2 soil bag
    o=64; d.rounded_rectangle([o+6,5,o+26,28], radius=3, fill=PAL["wood_dark"], outline=O); draw_rect(d, o+9, 12, 14, 8, PAL["wood_light"], outline=O)
    d.ellipse([o+12,2,o+20,8], fill=PAL["wood_base"], outline=O)
    # 3 fertilizer bottle
    o=96; draw_rect(d, o+10, 9, 12, 19, PAL["teal_base"], outline=O); draw_rect(d, o+13, 4, 6, 6, PAL["white"], outline=O)
    draw_rect(d, o+12, 15, 8, 7, PAL["neon_green"], outline=O)
    # 4 grow lamp
    o=128; draw_rect(d, o+15, 2, 2, 8, PAL["metal_dark"]); d.polygon([(o+8,10),(o+24,10),(o+28,20),(o+4,20)], fill=PAL["metal_light"], outline=O)
    d.ellipse([o+10,16,o+22,24], fill=PAL["amber_glow"], outline=O); d.ellipse([o+6,18,o+26,30], fill=(255,196,68,70))
    # 5 packaging baggies
    o=160
    for (x,y) in [(6,8),(14,12)]:
        draw_rect(d, o+x, y, 12, 14, (220,230,236,200), outline=O); draw_rect(d, o+x, y, 12, 2, PAL["crimson_base"])
    draw_rect(d, o+16, 16, 8, 6, PAL["green_mid"])
    # 6 jar (bulk packaging)
    o=192; d.rounded_rectangle([o+8,8,o+24,28], radius=3, fill=PAL["glass_light"], outline=O); draw_rect(d, o+9, 5, 14, 4, PAL["amber_dark"], outline=O)
    draw_rect(d, o+11, 16, 10, 9, PAL["green_mid"])
    # 7 Woke Coin glyph (W with two strokes)
    o=224; d.ellipse([o+3,3,o+28,28], fill=PAL["amber_glow"], outline=O); d.ellipse([o+6,6,o+25,25], outline=PAL["amber_dark"])
    W=[(9,11),(12,21),(15,14),(16,14),(19,21),(22,11)]
    d.line([(o+x,y) for x,y in W], fill=O, width=2)
    draw_rect(d, o+8, 15, 16, 1, O); draw_rect(d, o+8, 18, 16, 1, O)
    p = os.path.join(OUT, "ui", "production_icons.png"); img.save(p)
    # small 16x16 coin for HUD text inline
    c = img.crop((224,0,256,32)).resize((16,16), Image.NEAREST)
    cp = os.path.join(OUT, "ui", "woke_coin_16.png"); c.save(cp)
    return p, cp

# ---------- CIVILIANS 128x128: 4 variants (rows) x 4 frames (idle, step+, idle, step-) ----------
def make_civilians():
    img = Image.new("RGBA", (128, 128), PAL["transparent"])
    variants = [(PAL["rust_base"], PAL["rust_dark"], (92,64,42,255)),
                (PAL["green_mid"], PAL["green_dark"], PAL["hair_dark"]),
                ((150,90,170,255), (100,56,120,255), (200,170,90,255)),
                (PAL["concrete_light"], PAL["concrete_dark"], (60,40,30,255))]
    for r, (m, dk, h) in enumerate(variants):
        row = Image.new("RGBA", (128, 32), PAL["transparent"])
        for f, st in enumerate([0, 1, 0, -1]): draw_topdown_person(row, f*32, m, dk, h, step=st)
        img.alpha_composite(row, (0, r*32))
    p = os.path.join(OUT, "sprites", "npc_civilians.png"); img.save(p); return p

# ---------- VEHICLES ----------
def big_vehicle(img, ox, length, body, light, dark, cab, kind, frame=0):
    d = ImageDraw.Draw(img)
    L = length
    d.rounded_rectangle([ox+3, 4, ox+L-2, 30], radius=3, fill=PAL["shadow"])
    for wx in [ox+10, ox+L-22] + ([ox+L//2-6] if L > 64 else []):
        draw_rect(d, wx, 2, 10, 3, O); draw_rect(d, wx, 27, 10, 3, O)
    d.rounded_rectangle([ox+2, 4, ox+L-4, 27], radius=3, fill=body, outline=O)
    draw_rect(d, ox+4, 6, L-10, 2, light); draw_rect(d, ox+4, 24, L-10, 2, dark)
    # cab at front (+X)
    draw_rect(d, ox+L-20, 5, 15, 22, cab, outline=O)
    draw_rect(d, ox+L-12, 7, 5, 18, PAL["glass_dark"], outline=O); draw_rect(d, ox+L-10, 8, 1, 16, PAL["glass_light"])
    if kind == "fire":
        draw_rect(d, ox+8, 12, L-32, 8, PAL["metal_light"], outline=O)  # ladder
        for k in range(ox+10, ox+L-26, 5): draw_rect(d, k, 13, 1, 6, PAL["metal_dark"])
    if kind == "amb":
        draw_rect(d, ox+16, 13, 14, 6, PAL["crimson_bright"]); draw_rect(d, ox+20, 9, 6, 14, PAL["crimson_bright"])
        draw_rect(d, ox+4, 14, L-26, 1, PAL["crimson_base"])
    if kind == "van":
        draw_rect(d, ox+8, 10, L-32, 12, light, outline=dark)
    if kind in ("fire", "amb"):
        a, b = (PAL["crimson_bright"], PAL["police_blue"]) if kind=="amb" else (PAL["crimson_bright"], PAL["amber_glow"])
        if frame: a, b = b, a
        draw_rect(d, ox+L-24, 6, 4, 9, a, outline=O); draw_rect(d, ox+L-24, 17, 4, 9, b, outline=O)
    # headlights
    draw_rect(d, ox+L-5, 7, 2, 4, PAL["amber_glow"]); draw_rect(d, ox+L-5, 21, 2, 4, PAL["amber_glow"])
    draw_rect(d, ox+2, 7, 2, 4, PAL["crimson_bright"]); draw_rect(d, ox+2, 21, 2, 4, PAL["crimson_bright"])

def taxi_sign(img, ox):
    d = ImageDraw.Draw(img); draw_rect(d, ox+26, 12, 8, 8, PAL["amber_glow"], outline=O)

def make_vehicles():
    out = []
    civ = Image.new("RGBA", (192, 96), PAL["transparent"])
    colors = [(PAL["teal_base"], PAL["teal_light"], PAL["teal_dark"]),
              (PAL["metal_light"], PAL["white"], PAL["metal_dark"]),
              (PAL["green_mid"], PAL["neon_green"], PAL["green_dark"])]
    for r, (m, l, dk) in enumerate(colors):
        row = Image.new("RGBA", (192, 32), PAL["transparent"])
        for k in range(3): draw_car(row, k*64, m, l, dk, damage=k)
        civ.alpha_composite(row, (0, r*32))
    p = os.path.join(OUT, "vehicles", "car_civilian.png"); civ.save(p); out.append(p)
    taxi = Image.new("RGBA", (192, 32), PAL["transparent"])
    for k in range(3): draw_car(taxi, k*64, PAL["amber_glow"], (255,226,140,255), PAL["amber_dark"], damage=k); taxi_sign(taxi, k*64)
    p = os.path.join(OUT, "vehicles", "car_taxi.png"); taxi.save(p); out.append(p)
    van = Image.new("RGBA", (240, 32), PAL["transparent"])  # Whale: 80px long, 3 damage states
    for k in range(3):
        big_vehicle(van, k*80, 80, PAL["white"], PAL["concrete_light"], PAL["concrete_dark"], PAL["concrete_light"], "van")
        if k >= 1:
            d = ImageDraw.Draw(van); d.line([(k*80+50, 6), (k*80+58, 16)], fill=O, width=2); d.ellipse([k*80+20, 18, k*80+30, 26], fill=PAL["rust_dark"])
        if k == 2:
            d.ellipse([k*80+60, 8, k*80+74, 22], fill=(28,28,32,210)); d.ellipse([k*80+64, 12, k*80+70, 18], fill=PAL["amber_glow"])
    p = os.path.join(OUT, "vehicles", "van_whale.png"); van.save(p); out.append(p)
    fire = Image.new("RGBA", (192, 32), PAL["transparent"])
    for f in range(2): big_vehicle(fire, f*96, 96, PAL["crimson_base"], PAL["crimson_bright"], PAL["crimson_dark"], PAL["crimson_base"], "fire", f)
    p = os.path.join(OUT, "vehicles", "truck_fire.png"); fire.save(p); out.append(p)
    amb = Image.new("RGBA", (160, 32), PAL["transparent"])
    for f in range(2): big_vehicle(amb, f*80, 80, PAL["white"], PAL["white"], PAL["concrete_light"], PAL["white"], "amb", f)
    p = os.path.join(OUT, "vehicles", "ambulance.png"); amb.save(p); out.append(p)
    return out

def preview(paths):
    scale = 3; pad = 20
    ims = [(p, Image.open(p)) for p in paths]
    W = max(i.width for _, i in ims)*scale + 2*pad
    H = sum(i.height*scale + 30 for _, i in ims) + pad
    sh = Image.new("RGBA", (W, H), (22, 24, 30, 255)); d = ImageDraw.Draw(sh); y = pad
    for p, i in ims:
        d.text((pad, y), os.path.relpath(p, OUT) + f" ({i.width}x{i.height})", fill=(220,226,236,255)); y += 14
        s = i.resize((i.width*scale, i.height*scale), Image.NEAREST)
        d.rectangle([pad-2, y-2, pad+s.width+1, y+s.height+1], fill=(34,38,48,255)); sh.alpha_composite(s, (pad, y)); y += s.height + 16
    sh.save(os.path.join(OUT, "sprint2_preview.png"))

if __name__ == "__main__":
    a = make_buildings(); b = make_lanes(); c = make_icons(); e = make_civilians(); v = make_vehicles()
    preview(a + [b, c[0], e] + v)
    print("ok")
