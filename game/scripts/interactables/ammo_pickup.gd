extends Area2D
## Ammo pickup: walking over it adds rounds to the matching weapon's reserve (capped at reserve_max).
## Stays when the weapon is not owned or the reserve is already full; respawns after respawn_time.
## ART HOOK: procedural box until an ammo sprite exists.

const CombatSfx := preload("res://scripts/audio/combat_sfx.gd")

@export var weapon_id: String = "wpn_pistol"
@export var amount: int = 12
@export var respawn_time: float = 90.0

var available: bool = true


func _ready() -> void:
	collision_layer = 0
	collision_mask = 2 # player
	monitoring = true
	if get_node_or_null("Shape") == null:
		var cs := CollisionShape2D.new()
		cs.name = "Shape"
		var c := CircleShape2D.new()
		c.radius = 14.0
		cs.shape = c
		add_child(cs)
	body_entered.connect(_on_body_entered)
	queue_redraw()


func _on_body_entered(body: Node) -> void:
	try_collect(body)


## Returns the rounds taken (0 = left in place).
func try_collect(body: Node) -> int:
	if not available or body == null or not body.is_in_group("player"):
		return 0
	var w := body.get_node_or_null("Weapons")
	if w == null:
		return 0
	var taken: int = w.call("add_ammo", weapon_id, amount)
	if taken <= 0:
		return 0
	available = false
	visible = false
	GameState.push_notification(tr("NOTIF_AMMO_PICKUP") % [taken, tr(str(w.call("weapon_name", weapon_id)))], "info")
	CombatSfx.play_varied(self, CombatSfx.RELOAD, global_position, -6.0, 500.0)
	get_tree().create_timer(respawn_time, false).timeout.connect(func() -> void:
		available = true
		visible = true)
	return taken


func _draw() -> void:
	draw_rect(Rect2(-7, -5, 14, 10), Color8(0x0E, 0x0A, 0x0C))
	draw_rect(Rect2(-6, -4, 12, 8), Color8(0x4A, 0x5A, 0x2A))
	draw_rect(Rect2(-6, -4, 12, 2), Color8(0xFF, 0xD4, 0x3A))
