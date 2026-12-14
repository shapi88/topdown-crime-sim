extends Node
## Reusable health component: add as a child named "Health" to anything that can be hurt.
## damage() / heal() clamp to [0, max_hp]; died is emitted exactly once until revive().

signal damaged(amount: float, source: Node)
signal healed(amount: float)
signal died(source: Node)

@export var max_hp: float = 100.0
@export var invulnerable: bool = false
var hp: float = 100.0
var dead: bool = false
var last_damage_time: float = -999.0 # seconds (Time.get_ticks_msec based)


func _init(start_max: float = 100.0) -> void:
	max_hp = start_max
	hp = start_max


func damage(amount: float, source: Node = null) -> float:
	if dead or invulnerable or amount <= 0.0:
		return 0.0
	var dealt := minf(amount, hp)
	hp -= dealt
	last_damage_time = Time.get_ticks_msec() / 1000.0
	damaged.emit(dealt, source)
	if hp <= 0.0:
		hp = 0.0
		dead = true
		died.emit(source)
	return dealt


## Heals up to max_hp (or up to cap when cap >= 0, e.g. natural regeneration). Returns the amount healed.
func heal(amount: float, cap: float = -1.0) -> float:
	if dead or amount <= 0.0:
		return 0.0
	var limit := max_hp if cap < 0.0 else minf(cap, max_hp)
	if hp >= limit:
		return 0.0
	var gained := minf(amount, limit - hp)
	hp += gained
	healed.emit(gained)
	return gained


func revive(new_hp: float) -> void:
	dead = false
	hp = clampf(new_hp, 1.0, max_hp)


func ratio() -> float:
	return hp / maxf(max_hp, 1.0)
