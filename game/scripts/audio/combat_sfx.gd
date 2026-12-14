extends RefCounted
## Combat sounds (AUDIO_DIRECTION §5c): shots are 2D (SFX bus, max_distance 1200) with ±6 % pitch variation;
## the SMG uses a pool of 3 players so rapid fire never cuts itself off. Every file is optional
## (existence-checked through SfxLibrary.load_stream), so missing audio is silent, never an error.

const SfxLibrary := preload("res://scripts/audio/sfx_library.gd")
const DIR := "res://assets/audio/sfx/"
const SHOT_MAX_DISTANCE := 1200.0
const RELOAD := DIR + "sfx_reload.tres"
const DRY_FIRE := DIR + "sfx_dry_fire.tres"
const PLAYER_HURT := DIR + "sfx_player_hurt.tres"
const SMG_POOL := 3


static func path_for(sfx_id: String) -> String:
	return DIR + sfx_id + ".tres" if sfx_id != "" else ""


## One-shot 2D sound with pitch ±6 % (frees itself). Returns the player (or null when the file is missing).
static func play_varied(parent: Node, path: String, position: Vector2, base_db: float = 0.0, max_distance: float = SHOT_MAX_DISTANCE) -> AudioStreamPlayer2D:
	if parent == null or not parent.is_inside_tree() or path == "":
		return null
	var p := SfxLibrary.make_player_2d(path, SfxLibrary.BUS_SFX)
	if p == null:
		return null
	p.max_distance = max_distance
	parent.add_child(p)
	p.global_position = position
	SfxLibrary.vary(p, base_db, 0.06, 1.5)
	p.finished.connect(p.queue_free)
	p.play()
	return p


## Pool of reusable 2D players (SMG): round-robin, each restarted with fresh variation.
static func make_pool(parent: Node, path: String, count: int = SMG_POOL) -> Array[AudioStreamPlayer2D]:
	var out: Array[AudioStreamPlayer2D] = []
	for i in count:
		var p := SfxLibrary.make_player_2d(path, SfxLibrary.BUS_SFX)
		if p == null:
			return out
		p.max_distance = SHOT_MAX_DISTANCE
		parent.add_child(p)
		out.append(p)
	return out


static func play_pooled(pool: Array[AudioStreamPlayer2D], index: int, position: Vector2, base_db: float = 0.0) -> int:
	if pool.is_empty():
		return index
	var p := pool[index % pool.size()]
	p.global_position = position
	SfxLibrary.vary(p, base_db, 0.06, 1.5)
	p.play()
	return (index + 1) % pool.size()
