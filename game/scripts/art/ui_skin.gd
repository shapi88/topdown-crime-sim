extends RefCounted
## UI skin for the Metal Slug 2-style pixel theme (docs/art/ART_DIRECTION.md §10).
## Fills the project theme (res://scenes/ui/theme/game_theme.tres) at startup with:
##   - 9-slice StyleBoxTextures: panels (8 px margins) and buttons (6 px margins; normal / hover+focus / pressed),
##   - the two bitmap fonts as FontFiles (text 6×10 cells, numbers 8×12 cells).
## Art's .tres textures in res://assets/art/ui/ and res://assets/art/fonts/ are used when present; otherwise
## placeholders with exactly the same sizes, margins and charset are generated in code, so swapping in the
## real art never changes a layout. Call UiSkin.ensure_applied() before building UI (HUD and pause menu do).

const SfxLib := preload("res://scripts/audio/sfx_library.gd")
const PANEL_9S := "res://assets/art/ui/panel_metal_9s.tres" # 24×24, margins 8
const PANEL_INSET_9S := "res://assets/art/ui/panel_metal_inset_9s.tres" # 24×24, margins 8
const BUTTON_9S := "res://assets/art/ui/button_9s.tres" # 72×16: 3 states of 24×16, margins 6
const HUD_ICONS_MS2 := "res://assets/art/ui/hud_icons_ms2.tres" # 96×16, 6 icons
const MINIMAP_ICONS := "res://assets/art/ui/minimap_icons.tres" # 80×8, 10 icons
const WEAPON_ICONS := "res://assets/art/ui/weapon_icons.tres" # 128×16, 4 icons
const FONT_TEXT := "res://assets/art/fonts/font_text_6x10.tres" # 96×50, 16 cells per row
const FONT_NUMBERS := "res://assets/art/fonts/font_numbers_8x12.tres" # 120×12, 15 cells

const PANEL_MARGIN := 8
const BUTTON_MARGIN := 6
const TEXT_CELL := Vector2i(6, 10)
const NUM_CELL := Vector2i(8, 12)
const TEXT_SIZE := 10 # font size = cell height: always integer, never scaled
const NUM_SIZE := 12
const TEXT_CHARSET := "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789 .,:!?-+/'()%#><*ÁÀÂÃÉÊÍÓÔÕÚÇ"
const NUM_CHARSET := "0123456789/,x-+"

const ICON_HEART := 0
const ICON_STAR_ON := 1
const ICON_STAR_OFF := 2
const ICON_COIN := 3
const ICON_BULLET := 4
const ICON_PHONE := 5

# Minimap icon frames (minimap_icons.tres).
const MM_PLAYER := 0
const MM_CAR := 1
const MM_POLICE := 2
const MM_SHOP := 3
const MM_CLIENT := 4
const MM_OBJECTIVE := 5
const MM_HOSPITAL := 6
const MM_GUN_SHOP := 7
const MM_LAB := 8
const MM_POLITICS := 9

const OUTLINE := Color8(0x0E, 0x0A, 0x0C)
const STEEL := [Color8(0x3A, 0x3F, 0x4A), Color8(0x55, 0x5C, 0x6A), Color8(0x7A, 0x82, 0x92), Color8(0xA9, 0xB0, 0xBD)]
const YELLOW := Color8(0xFF, 0xD4, 0x3A)
const ORANGE := Color8(0xF4, 0x8A, 0x1E)
const RED := Color8(0xE2, 0x2E, 0x20)

static var _applied: bool = false
static var _text_font: FontFile = null
static var _num_font: FontFile = null
static var _icons: Dictionary = {}
static var using_art: Dictionary = {} # which parts came from Art files (for tests / debug)


static func ensure_applied() -> void:
	if _applied:
		return
	_applied = true
	var theme := ThemeDB.get_project_theme()
	if theme == null:
		theme = Theme.new()
	apply_to(theme)


static func load_tex(path: String) -> Texture2D:
	if not ResourceLoader.exists(path):
		return null
	var r: Resource = load(path)
	return r as Texture2D if r is Texture2D else null


static func apply_to(theme: Theme) -> void:
	var panel_tex := load_tex(PANEL_9S)
	using_art["panel"] = panel_tex != null
	if panel_tex == null:
		panel_tex = ImageTexture.create_from_image(make_panel_image(false))
	var inset_tex := load_tex(PANEL_INSET_9S)
	using_art["panel_inset"] = inset_tex != null
	if inset_tex == null:
		inset_tex = ImageTexture.create_from_image(make_panel_image(true))
	var button_tex := load_tex(BUTTON_9S)
	using_art["button"] = button_tex != null
	if button_tex == null:
		button_tex = ImageTexture.create_from_image(make_button_image())
	var panel := _nine(panel_tex, Rect2(0, 0, 24, 24), PANEL_MARGIN, 6, 4)
	var inset := _nine(inset_tex, Rect2(0, 0, 24, 24), PANEL_MARGIN, 6, 4)
	theme.set_stylebox("panel", "PanelContainer", panel)
	theme.set_stylebox("panel", "Panel", panel)
	theme.set_stylebox("panel", "PanelInset", inset) # type variation of PanelContainer
	theme.set_type_variation("PanelInset", "PanelContainer")
	theme.set_stylebox("panel", "PopupPanel", panel)
	theme.set_stylebox("panel", "AcceptDialog", panel)
	theme.set_stylebox("embedded_border", "Window", panel)
	var normal := _nine(button_tex, Rect2(0, 0, 24, 16), BUTTON_MARGIN, 6, 2)
	var hover := _nine(button_tex, Rect2(24, 0, 24, 16), BUTTON_MARGIN, 6, 2)
	var pressed := _nine(button_tex, Rect2(48, 0, 24, 16), BUTTON_MARGIN, 6, 2)
	var disabled := normal.duplicate() as StyleBoxTexture
	disabled.modulate_color = Color(0.55, 0.55, 0.55)
	var focus := StyleBoxFlat.new() # gamepad focus: yellow 1 px ring (the button also shows its hover state)
	focus.draw_center = false
	focus.border_color = YELLOW
	focus.set_border_width_all(1)
	focus.set_expand_margin_all(1)
	for type_name in ["Button", "MenuButton", "OptionButton"]:
		theme.set_stylebox("normal", type_name, normal)
		theme.set_stylebox("hover", type_name, hover)
		theme.set_stylebox("pressed", type_name, pressed)
		theme.set_stylebox("hover_pressed", type_name, pressed)
		theme.set_stylebox("disabled", type_name, disabled)
		theme.set_stylebox("focus", type_name, focus)
	# Fonts.
	_text_font = build_text_font()
	_num_font = build_number_font(_text_font)
	theme.default_font = _text_font
	theme.default_font_size = TEXT_SIZE
	theme.set_font("font", "MoneyLabel", _num_font)
	theme.set_font_size("font_size", "MoneyLabel", NUM_SIZE)
	theme.set_font("font", "HUDTitle", _num_font)
	theme.set_font_size("font_size", "HUDTitle", NUM_SIZE)
	theme.set_font("font", "AmmoLabel", _num_font)
	theme.set_font_size("font_size", "AmmoLabel", NUM_SIZE)
	# Progress bars (health): flat pixel boxes.
	var bar_bg := StyleBoxFlat.new()
	bar_bg.bg_color = OUTLINE
	bar_bg.set_content_margin_all(1)
	var bar_fill := StyleBoxFlat.new()
	bar_fill.bg_color = RED
	theme.set_stylebox("background", "ProgressBar", bar_bg)
	theme.set_stylebox("fill", "ProgressBar", bar_fill)
	theme.set_font_size("font_size", "ProgressBar", TEXT_SIZE)


static func _nine(tex: Texture2D, region: Rect2, margin: int, content_x: int, content_y: int) -> StyleBoxTexture:
	var sb := StyleBoxTexture.new()
	sb.texture = tex
	sb.region_rect = region
	sb.texture_margin_left = margin
	sb.texture_margin_right = margin
	sb.texture_margin_top = margin
	sb.texture_margin_bottom = margin
	sb.content_margin_left = content_x
	sb.content_margin_right = content_x
	sb.content_margin_top = content_y
	sb.content_margin_bottom = content_y
	sb.axis_stretch_horizontal = StyleBoxTexture.AXIS_STRETCH_MODE_TILE_FIT
	sb.axis_stretch_vertical = StyleBoxTexture.AXIS_STRETCH_MODE_TILE_FIT
	return sb


static func text_font() -> FontFile:
	ensure_applied()
	return _text_font


static func number_font() -> FontFile:
	ensure_applied()
	return _num_font


## Icon frame from one of the icon sheets (null if neither the sheet nor a fallback exists).
static func icon(sheet: String, index: int) -> Texture2D:
	var key := "%s#%d" % [sheet, index]
	if _icons.has(key):
		return _icons[key]
	var tex := load_tex(sheet)
	var frame := Vector2(16, 16)
	if sheet == MINIMAP_ICONS:
		frame = Vector2(8, 8)
	if tex == null:
		tex = ImageTexture.create_from_image(make_icon_sheet(sheet))
	var a := AtlasTexture.new()
	a.atlas = tex
	a.region = Rect2(Vector2(frame.x * index, 0), frame)
	_icons[key] = a
	return a


# --- Fonts ----------------------------------------------------------------------

static func build_text_font() -> FontFile:
	var tex := load_tex(FONT_TEXT)
	using_art["font_text"] = tex != null
	var img: Image = tex.get_image() if tex != null else make_text_atlas()
	var f := _font_from_atlas(img, TEXT_CHARSET, TEXT_CELL, 16, 8, TEXT_SIZE)
	# Lowercase is drawn with the uppercase glyphs (MS2 style), including the PT accented letters.
	var lower := "abcdefghijklmnopqrstuvwxyzáàâãéêíóôõúç"
	var upper := "ABCDEFGHIJKLMNOPQRSTUVWXYZÁÀÂÃÉÊÍÓÔÕÚÇ"
	for i in lower.length():
		_copy_glyph(f, TEXT_SIZE, upper.unicode_at(i), lower.unicode_at(i))
	for pair: Array in [["×", "X"], ["·", "."], ["—", "-"], ["–", "-"], ["«", "<"], ["»", ">"], ["\"", "'"], ["−", "-"], ["[", "("], ["]", ")"], ["…", "."], ["≥", ">"], ["≤", "<"], ["→", ">"], ["_", "-"], ["=", "-"], [";", ","], ["&", "+"], ["@", "*"]]:
		_copy_glyph(f, TEXT_SIZE, String(pair[1]).unicode_at(0), String(pair[0]).unicode_at(0))
	return f


static func build_number_font(fallback: Font) -> FontFile:
	var tex := load_tex(FONT_NUMBERS)
	using_art["font_numbers"] = tex != null
	var img: Image = tex.get_image() if tex != null else make_number_atlas()
	var f := _font_from_atlas(img, NUM_CHARSET, NUM_CELL, 15, 10, NUM_SIZE)
	_copy_glyph(f, NUM_SIZE, "x".unicode_at(0), "X".unicode_at(0))
	f.fallbacks = [fallback] # letters (e.g. "WKC", "M") come from the text font
	return f


static func _font_from_atlas(img: Image, charset: String, cell: Vector2i, per_row: int, ascent: int, size: int) -> FontFile:
	var f := FontFile.new()
	f.antialiasing = TextServer.FONT_ANTIALIASING_NONE
	f.subpixel_positioning = TextServer.SUBPIXEL_POSITIONING_DISABLED
	f.hinting = TextServer.HINTING_NONE
	f.generate_mipmaps = false
	f.fixed_size = size
	f.fixed_size_scale_mode = TextServer.FIXED_SIZE_SCALE_INTEGER_ONLY
	var sz := Vector2i(size, 0)
	if img.get_format() != Image.FORMAT_RGBA8:
		img.convert(Image.FORMAT_RGBA8)
	f.set_texture_image(0, sz, 0, img)
	f.set_cache_ascent(0, size, ascent)
	f.set_cache_descent(0, size, cell.y - ascent)
	for i in charset.length():
		var c := charset.unicode_at(i)
		var rect := Rect2(Vector2((i % per_row) * cell.x, (i / per_row) * cell.y), Vector2(cell))
		f.set_glyph_advance(0, size, c, Vector2(cell.x, 0))
		f.set_glyph_offset(0, sz, c, Vector2(0, -ascent))
		f.set_glyph_size(0, sz, c, Vector2(cell))
		f.set_glyph_uv_rect(0, sz, c, rect)
		f.set_glyph_texture_idx(0, sz, c, 0)
	return f


static func _copy_glyph(f: FontFile, size: int, from_c: int, to_c: int) -> void:
	var sz := Vector2i(size, 0)
	f.set_glyph_advance(0, size, to_c, f.get_glyph_advance(0, size, from_c))
	f.set_glyph_offset(0, sz, to_c, f.get_glyph_offset(0, sz, from_c))
	f.set_glyph_size(0, sz, to_c, f.get_glyph_size(0, sz, from_c))
	f.set_glyph_uv_rect(0, sz, to_c, f.get_glyph_uv_rect(0, sz, from_c))
	f.set_glyph_texture_idx(0, sz, to_c, 0)


# 5×7 glyphs (rows top to bottom, 5 bits, MSB = left column) for the fallback text atlas.
const GLYPHS_5X7 := {
	"A": [14, 17, 17, 31, 17, 17, 17], "B": [30, 17, 17, 30, 17, 17, 30], "C": [14, 17, 16, 16, 16, 17, 14],
	"D": [30, 17, 17, 17, 17, 17, 30], "E": [31, 16, 16, 30, 16, 16, 31], "F": [31, 16, 16, 30, 16, 16, 16],
	"G": [14, 17, 16, 23, 17, 17, 15], "H": [17, 17, 17, 31, 17, 17, 17], "I": [14, 4, 4, 4, 4, 4, 14],
	"J": [7, 2, 2, 2, 2, 18, 12], "K": [17, 18, 20, 24, 20, 18, 17], "L": [16, 16, 16, 16, 16, 16, 31],
	"M": [17, 27, 21, 21, 17, 17, 17], "N": [17, 17, 25, 21, 19, 17, 17], "O": [14, 17, 17, 17, 17, 17, 14],
	"P": [30, 17, 17, 30, 16, 16, 16], "Q": [14, 17, 17, 17, 21, 18, 13], "R": [30, 17, 17, 30, 20, 18, 17],
	"S": [15, 16, 16, 14, 1, 1, 30], "T": [31, 4, 4, 4, 4, 4, 4], "U": [17, 17, 17, 17, 17, 17, 14],
	"V": [17, 17, 17, 17, 17, 10, 4], "W": [17, 17, 17, 21, 21, 21, 10], "X": [17, 17, 10, 4, 10, 17, 17],
	"Y": [17, 17, 17, 10, 4, 4, 4], "Z": [31, 1, 2, 4, 8, 16, 31],
	"0": [14, 17, 19, 21, 25, 17, 14], "1": [4, 12, 4, 4, 4, 4, 14], "2": [14, 17, 1, 2, 4, 8, 31],
	"3": [31, 2, 4, 2, 1, 17, 14], "4": [2, 6, 10, 18, 31, 2, 2], "5": [31, 16, 30, 1, 1, 17, 14],
	"6": [6, 8, 16, 30, 17, 17, 14], "7": [31, 1, 2, 4, 8, 8, 8], "8": [14, 17, 17, 14, 17, 17, 14],
	"9": [14, 17, 17, 15, 1, 2, 12], " ": [0, 0, 0, 0, 0, 0, 0], ".": [0, 0, 0, 0, 0, 12, 12],
	",": [0, 0, 0, 0, 12, 4, 8], ":": [0, 12, 12, 0, 12, 12, 0], "!": [4, 4, 4, 4, 4, 0, 4],
	"?": [14, 17, 1, 2, 4, 0, 4], "-": [0, 0, 0, 31, 0, 0, 0], "+": [0, 4, 4, 31, 4, 4, 0],
	"/": [1, 2, 2, 4, 8, 8, 16], "'": [4, 4, 8, 0, 0, 0, 0], "(": [2, 4, 8, 8, 8, 4, 2],
	")": [8, 4, 2, 2, 2, 4, 8], "%": [24, 25, 2, 4, 8, 19, 3], "#": [10, 10, 31, 10, 31, 10, 10],
	">": [8, 4, 2, 1, 2, 4, 8], "<": [2, 4, 8, 16, 8, 4, 2], "*": [0, 4, 21, 14, 21, 4, 0],
}
# Accents for rows 0–1 of the cell: [base letter, row 0, row 1].
const ACCENTED := {
	"Á": ["A", 2, 4], "À": ["A", 8, 4], "Â": ["A", 4, 10], "Ã": ["A", 13, 22], "É": ["E", 2, 4], "Ê": ["E", 4, 10],
	"Í": ["I", 2, 4], "Ó": ["O", 2, 4], "Ô": ["O", 4, 10], "Õ": ["O", 13, 22], "Ú": ["U", 2, 4], "Ç": ["C", 0, 0],
}

## Text atlas 96×50 with Art's layout (white glyphs, transparent background).
static func make_text_atlas() -> Image:
	var img := Image.create(96, 50, false, Image.FORMAT_RGBA8)
	img.fill(Color(0, 0, 0, 0))
	for i in TEXT_CHARSET.length():
		var ch := TEXT_CHARSET.substr(i, 1)
		var ox := (i % 16) * TEXT_CELL.x
		var oy := (i / 16) * TEXT_CELL.y
		var rows: Array = []
		var acc := [0, 0]
		if ACCENTED.has(ch):
			var a: Array = ACCENTED[ch]
			rows = GLYPHS_5X7[a[0]]
			acc = [a[1], a[2]]
		elif GLYPHS_5X7.has(ch):
			rows = GLYPHS_5X7[ch]
		else:
			continue
		for r in 2:
			_blit_row(img, ox, oy + r, int(acc[r]), Color.WHITE)
		for r in 7:
			_blit_row(img, ox, oy + 2 + r, int(rows[r]), Color.WHITE)
		if ch == "Ç":
			_blit_row(img, ox, oy + 9, 4, Color.WHITE)
	return img


static func _blit_row(img: Image, ox: int, y: int, bits: int, col: Color) -> void:
	for x in 5:
		if bits & (16 >> x):
			img.set_pixel(ox + x, y, col)


const DIGITS_3X5 := {
	"0": [7, 5, 5, 5, 7], "1": [2, 6, 2, 2, 7], "2": [7, 1, 7, 4, 7], "3": [7, 1, 7, 1, 7], "4": [5, 5, 7, 1, 1],
	"5": [7, 4, 7, 1, 7], "6": [7, 4, 7, 5, 7], "7": [7, 1, 1, 2, 2], "8": [7, 5, 7, 5, 7], "9": [7, 5, 7, 1, 7],
	"/": [1, 1, 2, 4, 4], ",": [0, 0, 0, 2, 4], "x": [0, 5, 2, 5, 0], "-": [0, 0, 7, 0, 0], "+": [0, 2, 7, 2, 0],
}

## Numbers atlas 120×12 (8×12 cells): chunky 3×5 glyphs at 2×, yellow→orange with a dark outline.
static func make_number_atlas() -> Image:
	var img := Image.create(120, 12, false, Image.FORMAT_RGBA8)
	img.fill(Color(0, 0, 0, 0))
	for i in NUM_CHARSET.length():
		var rows: Array = DIGITS_3X5[NUM_CHARSET.substr(i, 1)]
		var ox := i * NUM_CELL.x + 1
		for r in 5:
			for c in 3:
				if int(rows[r]) & (4 >> c):
					var col := YELLOW.lerp(ORANGE, float(r) / 4.0)
					for dy in 2:
						for dx in 2:
							img.set_pixel(ox + c * 2 + dx, 1 + r * 2 + dy, col)
	# 1 px outline around every lit pixel.
	var src := img.duplicate() as Image
	for y in 12:
		for x in 120:
			if src.get_pixel(x, y).a > 0.0:
				continue
			for d: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
				var p := Vector2i(x, y) + d
				if p.x >= 0 and p.y >= 0 and p.x < 120 and p.y < 12 and src.get_pixelv(p).a > 0.0 and src.get_pixelv(p) != OUTLINE:
					img.set_pixel(x, y, OUTLINE)
					break
	return img


# --- Placeholder textures (same sizes/margins as Art's files) ----------------------

## 24×24 steel panel: 1 px dark outline, light bevel, 4 px frame, 4×4 rivets in the corners (margins 8).
static func make_panel_image(inset: bool) -> Image:
	var img := Image.create(24, 24, false, Image.FORMAT_RGBA8)
	img.fill(STEEL[1])
	for i in 24:
		for j in 24:
			var edge := mini(mini(i, j), mini(23 - i, 23 - j))
			var col: Color = STEEL[1]
			if edge == 0:
				col = OUTLINE
			elif edge < 4:
				col = STEEL[3] if (i < 4 or j < 4) and edge == 1 else (STEEL[2] if edge <= 2 else STEEL[1])
				if (i > 19 or j > 19) and edge == 1:
					col = STEEL[0]
			elif inset:
				col = Color8(0x16, 0x14, 0x1A) if edge > 4 else OUTLINE
			img.set_pixel(i, j, col)
	img.fill_rect(Rect2i(1, 1, 22, 1), ORANGE) # accent strip on top
	for corner: Vector2i in [Vector2i(2, 2), Vector2i(18, 2), Vector2i(2, 18), Vector2i(18, 18)]:
		img.fill_rect(Rect2i(corner, Vector2i(4, 4)), STEEL[0])
		img.fill_rect(Rect2i(corner + Vector2i(1, 1), Vector2i(2, 2)), STEEL[3])
		img.set_pixelv(corner + Vector2i(1, 1), Color.WHITE)
	return img


## 72×16 button sheet: normal (steel), hover/focus (orange), pressed (darker orange, shifted 1 px). Margins 6.
static func make_button_image() -> Image:
	var img := Image.create(72, 16, false, Image.FORMAT_RGBA8)
	var fills := [STEEL[2], ORANGE, ORANGE.darkened(0.3)]
	for s in 3:
		var ox := s * 24
		for x in 24:
			for y in 16:
				var edge := mini(mini(x, y), mini(23 - x, 15 - y))
				var col: Color = fills[s]
				if edge == 0:
					col = OUTLINE
				elif edge == 1:
					var top := y <= 1 or x <= 1
					col = (fills[s] as Color).lightened(0.35) if (top != (s == 2)) else (fills[s] as Color).darkened(0.35)
				img.set_pixel(ox + x, y, col)
	return img


## Placeholder icon sheets with distinct shapes (not just colours).
static func make_icon_sheet(sheet: String) -> Image:
	if sheet == MINIMAP_ICONS:
		var img := Image.create(80, 8, false, Image.FORMAT_RGBA8)
		img.fill(Color(0, 0, 0, 0))
		for i in 10:
			_draw_mm_shape(img, i * 8, i)
		return img
	var count := 6 if sheet == HUD_ICONS_MS2 else 4
	var im := Image.create(16 * count, 16, false, Image.FORMAT_RGBA8)
	im.fill(Color(0, 0, 0, 0))
	for i in count:
		var ox := i * 16
		if sheet == HUD_ICONS_MS2:
			match i:
				ICON_HEART:
					for p: Vector2i in _pts_heart():
						im.set_pixel(ox + p.x, p.y, RED)
				ICON_STAR_ON, ICON_STAR_OFF:
					for p: Vector2i in _pts_star(16):
						im.set_pixel(ox + p.x, p.y, YELLOW if i == ICON_STAR_ON else STEEL[0])
				ICON_COIN:
					for y in 16:
						for x in 16:
							var d := Vector2(x - 7.5, y - 7.5).length()
							if d < 7.0:
								im.set_pixel(ox + x, y, OUTLINE if d > 6.0 else (YELLOW if d < 4.5 else ORANGE))
				ICON_BULLET:
					im.fill_rect(Rect2i(ox + 6, 3, 4, 10), YELLOW)
					im.fill_rect(Rect2i(ox + 6, 3, 4, 3), ORANGE)
				ICON_PHONE:
					im.fill_rect(Rect2i(ox + 4, 1, 8, 14), OUTLINE)
					im.fill_rect(Rect2i(ox + 5, 3, 6, 8), Color8(0x6C, 0xC0, 0x4A))
		else:
			# Weapons, facing +X: 0 melee, 1 pistol, 2 SMG, 3 shotgun.
			var c := STEEL[3]
			match i:
				0:
					im.fill_rect(Rect2i(ox + 2, 7, 12, 3), Color8(0x9A, 0x6A, 0x3A))
				1:
					im.fill_rect(Rect2i(ox + 3, 5, 10, 3), c)
					im.fill_rect(Rect2i(ox + 4, 8, 3, 5), c)
				2:
					im.fill_rect(Rect2i(ox + 1, 5, 14, 3), c)
					im.fill_rect(Rect2i(ox + 5, 8, 2, 5), c)
					im.fill_rect(Rect2i(ox + 9, 8, 2, 4), c)
				3:
					im.fill_rect(Rect2i(ox + 0, 6, 16, 2), c)
					im.fill_rect(Rect2i(ox + 2, 8, 5, 4), Color8(0x9A, 0x6A, 0x3A))
	return im


static func _draw_mm_shape(img: Image, ox: int, kind: int) -> void:
	var px := func(x: int, y: int, col: Color) -> void:
		if x >= 0 and y >= 0 and x < 8 and y < 8:
			img.set_pixel(ox + x, y, col)
	match kind:
		MM_PLAYER: # arrow pointing +X
			for x in 7:
				for y in range(4 - (x / 2 + 1), 4 + (x / 2 + 1)):
					px.call(6 - x, y, YELLOW)
		MM_CAR: # rectangle
			for x in range(0, 8):
				for y in range(2, 6):
					px.call(x, y, Color(0.75, 0.75, 0.75))
		MM_POLICE: # shield
			for y in 8:
				var w := 3 if y < 5 else 3 - (y - 4)
				for x in range(3 - w, 4 + w + 1):
					px.call(x, y, Color(0.3, 0.5, 1.0))
		MM_SHOP: # bag
			for x in range(1, 7):
				for y in range(3, 8):
					px.call(x, y, Color(0.4, 0.9, 0.4))
			for x in [2, 5]:
				px.call(x, 1, Color(0.4, 0.9, 0.4))
				px.call(x, 2, Color(0.4, 0.9, 0.4))
		MM_CLIENT: # circle
			for y in 8:
				for x in 8:
					if Vector2(x - 3.5, y - 3.5).length() < 3.6:
						px.call(x, y, Color(0.3, 1.0, 0.5))
		MM_OBJECTIVE: # star
			for p: Vector2i in _pts_star(8):
				px.call(p.x, p.y, YELLOW)
		MM_HOSPITAL: # cross
			for i in 8:
				px.call(i, 3, Color.WHITE)
				px.call(i, 4, Color.WHITE)
				px.call(3, i, Color.WHITE)
				px.call(4, i, Color.WHITE)
		MM_GUN_SHOP: # crosshair
			for i in 8:
				if i != 3 and i != 4:
					px.call(i, 3, RED)
					px.call(3, i, RED)
			for y in 8:
				for x in 8:
					var d := Vector2(x - 3.5, y - 3.5).length()
					if d > 2.6 and d < 3.6:
						px.call(x, y, RED)
		MM_LAB: # house
			for y in range(4, 8):
				for x in range(1, 7):
					px.call(x, y, ORANGE)
			for y in 4:
				for x in range(3 - y, 5 + y):
					px.call(x, y, ORANGE)
		MM_POLITICS: # flag
			for y in 8:
				px.call(1, y, Color.WHITE)
			for y in range(0, 4):
				for x in range(2, 7):
					px.call(x, y, Color(0.2, 0.8, 0.8))


static func _pts_heart() -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	for y in 16:
		for x in 16:
			var u := (x - 7.5) / 7.0
			var v := (7.0 - y) / 7.0
			var f := pow(u * u + v * v - 0.6, 3.0) - u * u * v * v * v
			if f < 0.0:
				out.append(Vector2i(x, y))
	return out


static func _pts_star(size: int) -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	var pts := PackedVector2Array()
	var c := Vector2(size, size) * 0.5
	for k in 10:
		var r := (size * 0.5) if k % 2 == 0 else (size * 0.22)
		pts.append(c + Vector2.from_angle(-PI / 2 + k * PI / 5) * r)
	for y in size:
		for x in size:
			if Geometry2D.is_point_in_polygon(Vector2(x + 0.5, y + 0.5), pts):
				out.append(Vector2i(x, y))
	return out


## Menu button feedback: ui_focus on focus (with a yellow ">" cursor for keyboard / gamepad) and ui_click on press.
static func wire_button(button: BaseButton) -> void:
	button.focus_entered.connect(func() -> void:
		if button is Button:
			if not button.has_meta("base_text"):
				button.set_meta("base_text", (button as Button).text)
			(button as Button).text = "> " + str(button.get_meta("base_text"))
		SfxLib.play_ui(button, SfxLib.UI_FOCUS, -8.0))
	button.focus_exited.connect(func() -> void:
		if button is Button and button.has_meta("base_text"):
			(button as Button).text = str(button.get_meta("base_text")))
	button.pressed.connect(func() -> void: SfxLib.play_ui(button, SfxLib.UI_CLICK, -4.0))
