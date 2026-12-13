import os
import random
from PIL import Image, ImageDraw, ImageFont

random.seed(42)

OUT = "/workspace/sprint1-art"

# ============================================================
# OFFICIAL PALETTE — "DOCAS VELHAS" (GTA 2 x Schedule I)
# ============================================================
PAL = {
    # Asphalt & Roads
    "asphalt_dark":   (30, 33, 40, 255),
    "asphalt_base":   (42, 46, 54, 255),
    "asphalt_light":  (54, 59, 69, 255),
    "road_yellow":    (232, 184, 56, 255),
    "road_white":     (218, 222, 228, 255),
    "oil_slick":      (22, 25, 34, 255),

    # Sidewalk & Concrete
    "concrete_dark":  (88, 93, 102, 255),
    "concrete_base":  (116, 122, 132, 255),
    "concrete_light": (146, 152, 162, 255),
    "curb_shadow":    (62, 66, 74, 255),

    # Docks & Water
    "wood_dark":      (86, 58, 38, 255),
    "wood_base":      (122, 84, 54, 255),
    "wood_light":     (152, 108, 72, 255),
    "water_deep":     (18, 38, 56, 255),
    "water_mid":      (26, 56, 78, 255),
    "water_glint":    (54, 96, 124, 255),

    # Buildings & Industrial
    "roof_dark":      (48, 50, 58, 255),
    "roof_base":      (68, 72, 82, 255),
    "roof_light":     (92, 98, 110, 255),
    "rust_dark":      (108, 54, 40, 255),
    "rust_base":      (148, 76, 54, 255),
    "rust_light":     (182, 104, 74, 255),
    "brick_dark":     (92, 46, 42, 255),
    "brick_base":     (128, 64, 56, 255),
    "brick_mortar":   (70, 52, 48, 255),
    "teal_dark":      (28, 74, 88, 255),
    "teal_base":      (42, 108, 124, 255),
    "teal_light":     (68, 142, 158, 255),

    # Accents, Neon & Gameplay
    "neon_green":     (66, 232, 128, 255),
    "green_mid":      (40, 168, 88, 255),
    "green_dark":     (22, 98, 54, 255),
    "amber_glow":     (255, 196, 68, 255),
    "amber_dark":     (194, 124, 30, 255),
    "crimson_bright": (228, 58, 68, 255),
    "crimson_base":   (176, 36, 48, 255),
    "crimson_dark":   (112, 20, 30, 255),
    "police_blue":    (46, 124, 246, 255),
    "police_navy":    (28, 44, 78, 255),
    "police_dark":    (16, 24, 46, 255),

    # Characters & General
    "outline":        (16, 18, 24, 255),
    "shadow":         (12, 14, 20, 120),
    "skin_base":      (226, 178, 142, 255),
    "skin_shadow":    (184, 134, 102, 255),
    "hair_dark":      (42, 32, 28, 255),
    "white":          (242, 246, 250, 255),
    "glass_dark":     (34, 52, 68, 255),
    "glass_light":    (96, 144, 176, 255),
    "metal_dark":     (58, 64, 74, 255),
    "metal_light":    (168, 176, 188, 255),
    "transparent":    (0, 0, 0, 0),
}

def px(img, x, y, c):
    if 0 <= x < img.width and 0 <= y < img.height:
        img.putpixel((x, y), c)

def fill_noise(img, ox, oy, w, h, base, dark, light, p_dark=0.14, p_light=0.08):
    for y in range(oy, oy + h):
        for x in range(ox, ox + w):
            r = random.random()
            if r < p_dark:
                c = dark
            elif r < p_dark + p_light:
                c = light
            else:
                c = base
            img.putpixel((x, y), c)

def draw_rect(draw, x, y, w, h, fill, outline=None):
    draw.rectangle([x, y, x + w - 1, y + h - 1], fill=fill, outline=outline)

# ============================================================
# 1. TILESET: docas_velhas_tileset.png (256x128 = 8x4 of 32x32)
# ============================================================
def make_tileset():
    img = Image.new("RGBA", (256, 128), PAL["transparent"])
    d = ImageDraw.Draw(img)

    # --- ROW 0: ROADS & ASPHALT ---
    # (0,0) Clean asphalt
    fill_noise(img, 0, 0, 32, 32, PAL["asphalt_base"], PAL["asphalt_dark"], PAL["asphalt_light"])

    # (1,0) Vertical road (dashed yellow center)
    fill_noise(img, 32, 0, 32, 32, PAL["asphalt_base"], PAL["asphalt_dark"], PAL["asphalt_light"])
    draw_rect(d, 32 + 15, 2, 2, 10, PAL["road_yellow"])
    draw_rect(d, 32 + 15, 18, 2, 10, PAL["road_yellow"])

    # (2,0) Horizontal road (dashed yellow center)
    fill_noise(img, 64, 0, 32, 32, PAL["asphalt_base"], PAL["asphalt_dark"], PAL["asphalt_light"])
    draw_rect(d, 64 + 2, 15, 10, 2, PAL["road_yellow"])
    draw_rect(d, 64 + 18, 15, 10, 2, PAL["road_yellow"])

    # (3,0) Zebra crossing vertical
    fill_noise(img, 96, 0, 32, 32, PAL["asphalt_base"], PAL["asphalt_dark"], PAL["asphalt_light"])
    for sx in range(2, 30, 6):
        draw_rect(d, 96 + sx, 4, 4, 24, PAL["road_white"])

    # (4,0) Zebra crossing horizontal
    fill_noise(img, 128, 0, 32, 32, PAL["asphalt_base"], PAL["asphalt_dark"], PAL["asphalt_light"])
    for sy in range(2, 30, 6):
        draw_rect(d, 128 + 4, sy, 24, 4, PAL["road_white"])

    # (5,0) Worn asphalt with oil slick & patch
    fill_noise(img, 160, 0, 32, 32, PAL["asphalt_base"], PAL["asphalt_dark"], PAL["asphalt_light"], 0.22, 0.05)
    d.ellipse([160 + 7, 10, 160 + 23, 24], fill=PAL["oil_slick"])
    d.ellipse([160 + 11, 13, 160 + 18, 19], fill=(38, 42, 62, 255))
    draw_rect(d, 160 + 2, 2, 10, 7, PAL["asphalt_dark"])

    # (6,0) Road edge / parking stripe
    fill_noise(img, 192, 0, 32, 32, PAL["asphalt_base"], PAL["asphalt_dark"], PAL["asphalt_light"])
    draw_rect(d, 192 + 0, 28, 32, 2, PAL["road_white"])
    draw_rect(d, 192 + 0, 30, 32, 2, PAL["asphalt_dark"])

    # (7,0) Manhole cover in asphalt
    fill_noise(img, 224, 0, 32, 32, PAL["asphalt_base"], PAL["asphalt_dark"], PAL["asphalt_light"])
    d.ellipse([224 + 9, 9, 224 + 22, 22], fill=PAL["metal_dark"], outline=PAL["outline"])
    d.ellipse([224 + 11, 11, 224 + 20, 20], fill=PAL["concrete_dark"])
    for ly in [13, 15, 17]:
        draw_rect(d, 224 + 13, ly, 6, 1, PAL["metal_dark"])

    # --- ROW 1: SIDEWALKS, DOCKS & WATER ---
    # (0,1) Sidewalk concrete slabs (16x16 grid)
    fill_noise(img, 0, 32, 32, 32, PAL["concrete_base"], PAL["concrete_dark"], PAL["concrete_light"], 0.12, 0.10)
    draw_rect(d, 0, 32, 32, 1, PAL["concrete_dark"])
    draw_rect(d, 0, 48, 32, 1, PAL["concrete_dark"])
    draw_rect(d, 0, 32, 1, 32, PAL["concrete_dark"])
    draw_rect(d, 16, 32, 1, 32, PAL["concrete_dark"])
    draw_rect(d, 1, 33, 14, 1, PAL["concrete_light"])
    draw_rect(d, 17, 49, 14, 1, PAL["concrete_light"])

    # (1,1) Curb North
    fill_noise(img, 32, 32, 32, 32, PAL["concrete_base"], PAL["concrete_dark"], PAL["concrete_light"], 0.1, 0.1)
    draw_rect(d, 32, 32, 32, 3, PAL["curb_shadow"])
    draw_rect(d, 32, 35, 32, 2, PAL["concrete_light"])

    # (2,1) Curb South
    fill_noise(img, 64, 32, 32, 32, PAL["concrete_base"], PAL["concrete_dark"], PAL["concrete_light"], 0.1, 0.1)
    draw_rect(d, 64, 61, 32, 3, PAL["curb_shadow"])
    draw_rect(d, 64, 59, 32, 2, PAL["concrete_light"])

    # (3,1) Curb West
    fill_noise(img, 96, 32, 32, 32, PAL["concrete_base"], PAL["concrete_dark"], PAL["concrete_light"], 0.1, 0.1)
    draw_rect(d, 96, 32, 3, 32, PAL["curb_shadow"])
    draw_rect(d, 99, 32, 2, 32, PAL["concrete_light"])

    # (4,1) Curb East
    fill_noise(img, 128, 32, 32, 32, PAL["concrete_base"], PAL["concrete_dark"], PAL["concrete_light"], 0.1, 0.1)
    draw_rect(d, 157, 32, 3, 32, PAL["curb_shadow"])
    draw_rect(d, 155, 32, 2, 32, PAL["concrete_light"])

    # (5,1) Cracked industrial yard concrete
    fill_noise(img, 160, 32, 32, 32, PAL["concrete_dark"], PAL["curb_shadow"], PAL["concrete_base"], 0.18, 0.14)
    d.line([(160+4, 32+6), (160+12, 32+15), (160+19, 32+14), (160+27, 32+25)], fill=PAL["asphalt_dark"], width=1)
    d.line([(160+12, 32+15), (160+9, 32+26)], fill=PAL["asphalt_dark"], width=1)

    # (6,1) Wooden dock planks
    fill_noise(img, 192, 32, 32, 32, PAL["wood_base"], PAL["wood_dark"], PAL["wood_light"], 0.15, 0.12)
    for py in range(32, 64, 6):
        draw_rect(d, 192, py, 32, 1, PAL["wood_dark"])
        draw_rect(d, 192, py + 1, 32, 1, PAL["wood_light"])
    # Nail heads
    for py in range(35, 64, 6):
        px(img, 195, py, PAL["outline"])
        px(img, 220, py, PAL["outline"])

    # (7,1) Dark harbor water
    fill_noise(img, 224, 32, 32, 32, PAL["water_deep"], (14, 30, 46, 255), PAL["water_mid"], 0.18, 0.25)
    draw_rect(d, 224 + 4, 32 + 7, 8, 1, PAL["water_glint"])
    draw_rect(d, 224 + 18, 32 + 16, 10, 1, PAL["water_glint"])
    draw_rect(d, 224 + 7, 32 + 25, 9, 1, PAL["water_glint"])

    # --- ROW 2: 2.5D BUILDINGS & CONTAINERS ---
    # (0,2) Flat concrete warehouse roof
    fill_noise(img, 0, 64, 32, 32, PAL["roof_base"], PAL["roof_dark"], PAL["roof_light"], 0.12, 0.08)
    draw_rect(d, 0, 64, 32, 3, PAL["roof_light"])
    draw_rect(d, 0, 64, 3, 32, PAL["roof_light"])
    draw_rect(d, 0, 93, 32, 3, PAL["roof_dark"])
    draw_rect(d, 29, 64, 3, 32, PAL["roof_dark"])

    # (1,2) Corrugated metal industrial roof with rust
    for rx in range(32, 64):
        c = PAL["roof_light"] if rx % 4 == 0 else (PAL["roof_dark"] if rx % 4 == 2 else PAL["roof_base"])
        draw_rect(d, rx, 64, 1, 32, c)
    # Rust patches
    draw_rect(d, 38, 70, 9, 6, PAL["rust_base"])
    draw_rect(d, 40, 72, 5, 3, PAL["rust_dark"])
    draw_rect(d, 52, 82, 8, 7, PAL["rust_base"])

    # (2,2) Roof with AC unit & vent
    fill_noise(img, 64, 64, 32, 32, PAL["roof_base"], PAL["roof_dark"], PAL["roof_light"], 0.1, 0.08)
    draw_rect(d, 64 + 6, 64 + 6, 14, 14, PAL["metal_light"], outline=PAL["outline"])
    d.ellipse([64 + 8, 64 + 8, 64 + 17, 64 + 17], fill=PAL["metal_dark"], outline=PAL["outline"])
    draw_rect(d, 64 + 12, 64 + 9, 2, 8, PAL["concrete_light"])
    draw_rect(d, 64 + 9, 64 + 12, 8, 2, PAL["concrete_light"])
    draw_rect(d, 64 + 22, 64 + 20, 6, 8, PAL["concrete_dark"], outline=PAL["outline"])

    # (3,2) 2.5D Brick facade (south-facing wall)
    draw_rect(d, 96, 64, 32, 32, PAL["brick_base"])
    for by in range(64, 96, 4):
        draw_rect(d, 96, by, 32, 1, PAL["brick_mortar"])
        offset = 0 if (by // 4) % 2 == 0 else 4
        for bx in range(96 + offset, 128, 8):
            draw_rect(d, bx, by, 1, 4, PAL["brick_mortar"])
    draw_rect(d, 96, 64, 32, 3, PAL["roof_dark"]) # Roof overhang shadow
    draw_rect(d, 96, 93, 32, 3, PAL["outline"])

    # (4,2) Concrete facade with glowing amber windows (GTA 2 night vibe)
    fill_noise(img, 128, 64, 32, 32, PAL["concrete_dark"], PAL["curb_shadow"], PAL["concrete_base"], 0.15, 0.1)
    draw_rect(d, 128, 64, 32, 3, PAL["roof_dark"])
    for wx in [133, 147]:
        for wy in [70, 82]:
            draw_rect(d, wx, wy, 8, 7, PAL["amber_glow"], outline=PAL["outline"])
            draw_rect(d, wx + 1, wy + 1, 6, 2, PAL["amber_dark"])
            draw_rect(d, wx + 4, wy + 1, 1, 5, PAL["outline"])

    # (5,2) Warehouse roll-up garage door (production lab entrance)
    fill_noise(img, 160, 64, 32, 32, PAL["concrete_dark"], PAL["curb_shadow"], PAL["concrete_base"])
    draw_rect(d, 164, 68, 24, 28, PAL["metal_dark"], outline=PAL["outline"])
    for gy in range(71, 94, 3):
        draw_rect(d, 165, gy, 22, 1, PAL["concrete_light"])
    # Small green neon indicator light above door
    draw_rect(d, 173, 65, 6, 2, PAL["neon_green"])

    # (6,2) Shipping container (rust red, top-down)
    draw_rect(d, 193, 66, 30, 28, PAL["rust_base"], outline=PAL["outline"])
    for cx in range(196, 221, 4):
        draw_rect(d, cx, 68, 2, 24, PAL["rust_dark"])
        draw_rect(d, cx + 2, 68, 1, 24, PAL["rust_light"])
    draw_rect(d, 194, 67, 28, 2, PAL["rust_light"])

    # (7,2) Shipping container (industrial teal, top-down)
    draw_rect(d, 225, 66, 30, 28, PAL["teal_base"], outline=PAL["outline"])
    for cx in range(228, 253, 4):
        draw_rect(d, cx, 68, 2, 24, PAL["teal_dark"])
        draw_rect(d, cx + 2, 68, 1, 24, PAL["teal_light"])
    draw_rect(d, 226, 67, 28, 2, PAL["teal_light"])

    # --- ROW 3: PROPS & INTERACTABLES (TRANSPARENT BG) ---
    # (0,3) Street lamp (top-down warm glow)
    d.ellipse([6, 102, 25, 121], fill=(255, 196, 68, 55))
    d.ellipse([10, 106, 21, 117], fill=(255, 196, 68, 110))
    draw_rect(d, 14, 109, 4, 4, PAL["metal_light"], outline=PAL["outline"])
    draw_rect(d, 15, 110, 2, 2, PAL["amber_glow"])

    # (1,3) Dumpster (green industrial)
    draw_rect(d, 36, 102, 24, 18, PAL["green_dark"], outline=PAL["outline"])
    draw_rect(d, 38, 104, 10, 14, PAL["green_mid"], outline=PAL["outline"])
    draw_rect(d, 48, 104, 10, 14, PAL["green_mid"], outline=PAL["outline"])
    draw_rect(d, 39, 105, 8, 2, PAL["neon_green"])

    # (2,3) Wooden crates / pallet
    draw_rect(d, 68, 100, 14, 14, PAL["wood_base"], outline=PAL["outline"])
    draw_rect(d, 70, 102, 10, 10, PAL["wood_light"], outline=PAL["wood_dark"])
    d.line([(70, 102), (79, 111)], fill=PAL["wood_dark"])
    draw_rect(d, 78, 110, 13, 13, PAL["wood_base"], outline=PAL["outline"])
    draw_rect(d, 80, 112, 9, 9, PAL["wood_light"], outline=PAL["wood_dark"])

    # (3,3) Fire hydrant (red)
    d.ellipse([96 + 11, 96 + 11, 96 + 20, 96 + 20], fill=PAL["crimson_base"], outline=PAL["outline"])
    draw_rect(d, 96 + 14, 96 + 14, 4, 4, PAL["crimson_bright"])
    draw_rect(d, 96 + 9, 96 + 14, 2, 4, PAL["metal_light"])
    draw_rect(d, 96 + 21, 96 + 14, 2, 4, PAL["metal_light"])

    # (4,3) Production workbench (Schedule I station: table + green flasks + sealed packs)
    draw_rect(d, 131, 102, 26, 20, PAL["wood_dark"], outline=PAL["outline"])
    draw_rect(d, 133, 104, 22, 16, PAL["concrete_light"])
    # Flasks / product vials
    draw_rect(d, 135, 106, 5, 6, PAL["neon_green"], outline=PAL["outline"])
    draw_rect(d, 142, 106, 5, 6, PAL["amber_glow"], outline=PAL["outline"])
    # Packaging scale / brick
    draw_rect(d, 148, 112, 6, 6, PAL["white"], outline=PAL["outline"])
    draw_rect(d, 135, 114, 8, 4, PAL["green_mid"], outline=PAL["outline"])

    # (5,3) Delivery drop zone marker (glowing neon green brackets)
    d.ellipse([164, 100, 187, 123], fill=(66, 232, 128, 45), outline=PAL["neon_green"])
    d.ellipse([170, 106, 181, 117], fill=(66, 232, 128, 90), outline=PAL["white"])
    draw_rect(d, 175, 110, 2, 4, PAL["white"])

    # (6,3) Police roadblock / traffic cone
    draw_rect(d, 196, 106, 24, 8, PAL["amber_glow"], outline=PAL["outline"])
    for sx in range(198, 218, 6):
        draw_rect(d, sx, 107, 3, 6, PAL["outline"])
    draw_rect(d, 198, 114, 3, 5, PAL["metal_dark"])
    draw_rect(d, 215, 114, 3, 5, PAL["metal_dark"])

    # (7,3) Urban tree / bush top-down
    d.ellipse([228, 100, 251, 123], fill=PAL["shadow"])
    d.ellipse([227, 99, 250, 121], fill=PAL["green_dark"], outline=PAL["outline"])
    d.ellipse([230, 101, 246, 116], fill=PAL["green_mid"])
    d.ellipse([233, 103, 241, 110], fill=(86, 196, 110, 255))

    path = os.path.join(OUT, "tiles", "docas_velhas_tileset.png")
    img.save(path)
    return path

# ============================================================
# 2. CHARACTER SPRITES (facing RIGHT +X for Godot rotation=0)
# ============================================================
def draw_topdown_person(img, ox, coat_main, coat_dark, hair_c, hat_c=None, step=0, carry=False):
    d = ImageDraw.Draw(img)
    # Soft drop shadow
    d.ellipse([ox + 7, 8, ox + 24, 25], fill=PAL["shadow"])

    # Feet (animated with step: -1, 0, +1)
    if step != 0:
        draw_rect(d, ox + 14 + step * 3, 9, 5, 4, PAL["outline"])
        draw_rect(d, ox + 14 - step * 3, 19, 5, 4, PAL["outline"])

    # Shoulders / Torso (oriented facing right +X)
    d.rounded_rectangle([ox + 9, 7, ox + 21, 24], radius=4, fill=coat_main, outline=PAL["outline"])
    draw_rect(d, ox + 10, 8, 4, 15, coat_dark)

    # Arms / Hands
    if carry:
        # Holding a green product crate in front (+X)
        draw_rect(d, ox + 18, 9, 5, 4, coat_main, outline=PAL["outline"])
        draw_rect(d, ox + 18, 19, 5, 4, coat_main, outline=PAL["outline"])
        draw_rect(d, ox + 22, 10, 7, 12, PAL["green_mid"], outline=PAL["outline"])
        draw_rect(d, ox + 23, 11, 5, 10, PAL["neon_green"])
    else:
        arm_shift = step * 2
        draw_rect(d, ox + 16 + arm_shift, 7, 5, 4, coat_main, outline=PAL["outline"])
        px(img, ox + 21 + arm_shift, 8, PAL["skin_base"])
        px(img, ox + 21 + arm_shift, 9, PAL["skin_base"])
        draw_rect(d, ox + 16 - arm_shift, 21, 5, 4, coat_main, outline=PAL["outline"])
        px(img, ox + 21 - arm_shift, 22, PAL["skin_base"])
        px(img, ox + 21 - arm_shift, 23, PAL["skin_base"])

    # Head
    d.ellipse([ox + 10, 10, ox + 21, 21], fill=PAL["skin_base"], outline=PAL["outline"])
    if hat_c:
        # Cap / police hat with visor pointing right
        d.ellipse([ox + 10, 10, ox + 20, 21], fill=hat_c, outline=PAL["outline"])
        draw_rect(d, ox + 19, 12, 4, 8, PAL["outline"])
        draw_rect(d, ox + 15, 14, 2, 4, PAL["amber_glow"]) # badge
    else:
        # Hair on back/top of head, face peeking right
        d.pieslice([ox + 10, 10, ox + 21, 21], start=70, end=290, fill=hair_c, outline=PAL["outline"])
        px(img, ox + 19, 13, PAL["outline"])
        px(img, ox + 19, 18, PAL["outline"])

def make_characters():
    # Player: 128x32 (4 frames: Idle, Walk1, Walk2, Carry)
    p = Image.new("RGBA", (128, 32), PAL["transparent"])
    draw_topdown_person(p, 0,  PAL["amber_dark"], (140, 84, 20, 255), PAL["hair_dark"], step=0)
    draw_topdown_person(p, 32, PAL["amber_dark"], (140, 84, 20, 255), PAL["hair_dark"], step=1)
    draw_topdown_person(p, 64, PAL["amber_dark"], (140, 84, 20, 255), PAL["hair_dark"], step=-1)
    draw_topdown_person(p, 96, PAL["amber_dark"], (140, 84, 20, 255), PAL["hair_dark"], step=0, carry=True)
    p_path = os.path.join(OUT, "sprites", "player_topdown.png")
    p.save(p_path)

    # NPC Client: 64x32 (2 frames: Idle, Wave/Order)
    c = Image.new("RGBA", (64, 32), PAL["transparent"])
    draw_topdown_person(c, 0,  PAL["teal_base"], PAL["teal_dark"], (92, 64, 42, 255), step=0)
    draw_topdown_person(c, 32, PAL["teal_base"], PAL["teal_dark"], (92, 64, 42, 255), step=1)
    c_path = os.path.join(OUT, "sprites", "npc_client.png")
    c.save(c_path)

    # NPC Police: 64x32 (2 frames: Patrol 1, Patrol 2)
    pol = Image.new("RGBA", (64, 32), PAL["transparent"])
    draw_topdown_person(pol, 0,  PAL["police_navy"], PAL["police_dark"], PAL["hair_dark"], hat_c=PAL["police_navy"], step=1)
    draw_topdown_person(pol, 32, PAL["police_navy"], PAL["police_dark"], PAL["hair_dark"], hat_c=PAL["police_navy"], step=-1)
    pol_path = os.path.join(OUT, "sprites", "npc_police.png")
    pol.save(pol_path)

    return p_path, c_path, pol_path

# ============================================================
# 3. VEHICLES (64x32 per frame, facing RIGHT +X)
# ============================================================
def draw_car(img, ox, body_main, body_light, body_dark, damage=0, police_siren=0):
    d = ImageDraw.Draw(img)
    # Shadow
    d.rounded_rectangle([ox + 5, 5, ox + 60, 29], radius=5, fill=PAL["shadow"])

    # Wheels (4 corners)
    for wx in [ox + 12, ox + 46]:
        draw_rect(d, wx, 3, 9, 3, PAL["outline"])
        draw_rect(d, wx, 26, 9, 3, PAL["outline"])

    # Main chassis
    d.rounded_rectangle([ox + 4, 5, ox + 59, 26], radius=5, fill=body_main, outline=PAL["outline"])
    # Highlight strip along top edge & hood
    draw_rect(d, ox + 7, 7, 49, 2, body_light)
    draw_rect(d, ox + 7, 23, 49, 2, body_dark)

    # Police white doors/hood stripe
    if police_siren != 0:
        draw_rect(d, ox + 20, 6, 20, 20, PAL["white"])
        draw_rect(d, ox + 20, 6, 20, 1, PAL["outline"])
        draw_rect(d, ox + 20, 25, 20, 1, PAL["outline"])

    # Rear & Front windshields
    draw_rect(d, ox + 13, 8, 7, 16, PAL["glass_dark"], outline=PAL["outline"])
    draw_rect(d, ox + 14, 9, 2, 14, PAL["glass_light"])
    draw_rect(d, ox + 38, 8, 8, 16, PAL["glass_dark"], outline=PAL["outline"])
    draw_rect(d, ox + 43, 9, 2, 14, PAL["glass_light"])

    # Roof (2.5D raised center)
    roof_c = PAL["white"] if police_siren != 0 else body_light
    draw_rect(d, ox + 20, 9, 18, 14, roof_c, outline=PAL["outline"])

    # Hood lines
    draw_rect(d, ox + 47, 10, 9, 1, body_dark)
    draw_rect(d, ox + 47, 21, 9, 1, body_dark)

    # Headlights (front = right) & Taillights (rear = left)
    draw_rect(d, ox + 57, 7, 3, 5, PAL["amber_glow"], outline=PAL["outline"])
    draw_rect(d, ox + 57, 20, 3, 5, PAL["amber_glow"], outline=PAL["outline"])
    draw_rect(d, ox + 3, 7, 2, 5, PAL["crimson_bright"])
    draw_rect(d, ox + 3, 20, 2, 5, PAL["crimson_bright"])

    # Police lightbar
    if police_siren != 0:
        draw_rect(d, ox + 28, 10, 4, 12, PAL["metal_dark"], outline=PAL["outline"])
        if police_siren == 1:
            draw_rect(d, ox + 29, 11, 2, 5, PAL["crimson_bright"])
            draw_rect(d, ox + 29, 16, 2, 5, (30, 50, 90, 255))
            d.ellipse([ox + 25, 7, ox + 34, 16], fill=(228, 58, 68, 90))
        else:
            draw_rect(d, ox + 29, 11, 2, 5, (90, 24, 30, 255))
            draw_rect(d, ox + 29, 16, 2, 5, PAL["police_blue"])
            d.ellipse([ox + 25, 15, ox + 34, 24], fill=(46, 124, 246, 90))

    # Damage overlays
    if damage >= 1:
        # Scratches & dented front hood
        d.line([(ox + 48, 8), (ox + 55, 14)], fill=PAL["outline"], width=1)
        d.line([(ox + 49, 14), (ox + 54, 11)], fill=PAL["metal_light"], width=1)
        draw_rect(d, ox + 55, 18, 4, 6, PAL["metal_dark"])
    if damage >= 2:
        # Cracked windshield & scorched hood
        d.line([(ox + 39, 10), (ox + 44, 18)], fill=PAL["white"], width=1)
        d.line([(ox + 41, 14), (ox + 45, 12)], fill=PAL["white"], width=1)
        d.ellipse([ox + 46, 10, ox + 57, 21], fill=(28, 28, 32, 210))
        d.ellipse([ox + 49, 13, ox + 54, 18], fill=PAL["amber_glow"])

def make_vehicles():
    # Player Sedan: 192x32 (3 states: intact, damaged, critical)
    sedan = Image.new("RGBA", (192, 32), PAL["transparent"])
    draw_car(sedan, 0,   PAL["crimson_base"], PAL["crimson_bright"], PAL["crimson_dark"], damage=0)
    draw_car(sedan, 64,  PAL["crimson_base"], PAL["crimson_bright"], PAL["crimson_dark"], damage=1)
    draw_car(sedan, 128, PAL["crimson_base"], PAL["crimson_bright"], PAL["crimson_dark"], damage=2)
    s_path = os.path.join(OUT, "vehicles", "car_sedan_player.png")
    sedan.save(s_path)

    # Police Cruiser: 128x32 (2 frames: siren red / siren blue)
    pol = Image.new("RGBA", (128, 32), PAL["transparent"])
    draw_car(pol, 0,  PAL["police_dark"], PAL["police_navy"], PAL["outline"], police_siren=1)
    draw_car(pol, 64, PAL["police_dark"], PAL["police_navy"], PAL["outline"], police_siren=2)
    p_path = os.path.join(OUT, "vehicles", "car_police.png")
    pol.save(p_path)

    return s_path, p_path

# ============================================================
# 4. HUD ICONS: hud_icons.png (160x32 = 5 icons of 32x32)
# ============================================================
def draw_star(draw, cx, cy, r_out, r_in, fill, outline):
    import math
    pts = []
    for i in range(10):
        ang = math.radians(-90 + i * 36)
        r = r_out if i % 2 == 0 else r_in
        pts.append((cx + r * math.cos(ang), cy + r * math.sin(ang)))
    draw.polygon(pts, fill=fill, outline=outline)

def make_hud_icons():
    img = Image.new("RGBA", (160, 32), PAL["transparent"])
    d = ImageDraw.Draw(img)

    # (0) Cash stack
    draw_rect(d, 4, 10, 24, 14, PAL["green_dark"], outline=PAL["outline"])
    draw_rect(d, 4, 8,  24, 13, PAL["green_mid"], outline=PAL["outline"])
    draw_rect(d, 6, 10, 20, 9,  PAL["neon_green"])
    draw_rect(d, 13, 8, 6,  13, PAL["amber_glow"], outline=PAL["outline"]) # money band

    # (1) Product package (Schedule I sealed brick)
    draw_rect(d, 32 + 6, 6, 20, 20, PAL["white"], outline=PAL["outline"])
    draw_rect(d, 32 + 8, 8, 16, 16, PAL["concrete_light"])
    draw_rect(d, 32 + 10, 10, 12, 12, PAL["neon_green"], outline=PAL["green_dark"])
    draw_rect(d, 32 + 6, 14, 20, 4, PAL["amber_glow"], outline=PAL["outline"]) # tape strip

    # (2) Wanted star ACTIVE
    draw_star(d, 64 + 16, 16, 12, 5, PAL["amber_glow"], PAL["outline"])

    # (3) Wanted star INACTIVE
    draw_star(d, 96 + 16, 16, 12, 5, PAL["roof_dark"], PAL["outline"])

    # (4) Client Phone / Burner phone notification
    d.rounded_rectangle([128 + 8, 4, 128 + 23, 27], radius=3, fill=PAL["metal_dark"], outline=PAL["outline"])
    draw_rect(d, 128 + 10, 7, 12, 14, PAL["neon_green"], outline=PAL["outline"])
    draw_rect(d, 128 + 14, 23, 4, 2, PAL["metal_light"])
    # Red notification badge
    d.ellipse([128 + 18, 3, 128 + 26, 11], fill=PAL["crimson_bright"], outline=PAL["outline"])

    path = os.path.join(OUT, "ui", "hud_icons.png")
    img.save(path)
    return path

# ============================================================
# 5. PREVIEW CONTACT SHEET (3x nearest-neighbor for review)
# ============================================================
def make_preview(tiles_p, player_p, client_p, pol_npc_p, sedan_p, pol_car_p, hud_p):
    scale = 3
    w, h = 256 * scale + 40, 265 * scale
    sheet = Image.new("RGBA", (w, h), (22, 24, 30, 255))
    d = ImageDraw.Draw(sheet)

    def paste_scaled(path, x, y, label):
        im = Image.open(path)
        im_s = im.resize((im.width * scale, im.height * scale), Image.NEAREST)
        d.text((x, y - 16), label, fill=(220, 226, 236, 255))
        # Subtle checker backdrop for transparency clarity
        d.rectangle([x - 2, y - 2, x + im_s.width + 1, y + im_s.height + 1], fill=(34, 38, 48, 255), outline=(72, 78, 92, 255))
        sheet.alpha_composite(im_s, (x, y))

    paste_scaled(tiles_p,   20, 24,  "docas_velhas_tileset.png (256x128 | 8x4 tiles @ 32x32)")
    paste_scaled(player_p,  20, 434, "player_topdown.png (128x32)")
    paste_scaled(client_p,  424, 434, "npc_client.png (64x32)")
    paste_scaled(pol_npc_p, 636, 434, "npc_police.png (64x32)")
    paste_scaled(sedan_p,   20, 560, "car_sedan_player.png (192x32 | 3 damage states)")
    paste_scaled(pol_car_p, 20, 686, "car_police.png (128x32 | 2 siren frames)")
    paste_scaled(hud_p,     424, 686, "hud_icons.png (160x32 | 5 HUD icons)")

    prev_path = os.path.join(OUT, "sprint1_preview.png")
    sheet.save(prev_path)
    return prev_path

if __name__ == "__main__":
    t = make_tileset()
    p, c, pn = make_characters()
    s, pc = make_vehicles()
    h = make_hud_icons()
    prev = make_preview(t, p, c, pn, s, pc, h)
    print("Generated:", t, p, c, pn, s, pc, h, prev)
