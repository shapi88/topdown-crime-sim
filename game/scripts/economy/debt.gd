extends Node
## Autoload "Debt": the 2,500 WKC debt to Uncle Bertie Bonds (Tio Brito), due at the end of in-game day 5
## (docs/design/SYSTEM_ECONOMY_MARKET.md §9.1). One grace extension: +2 days and +500 WKC. A second miss
## shows the non-graphic "The Estuary" message and emits debt_failed (the reload offer belongs to the save system).
## Numbers come from res://data/market.json ("debt"). SAVE: group "saveable", save_key "debt".

const EconomyData := preload("res://scripts/economy/economy_data.gd")

signal debt_changed(remaining: int)
signal debt_paid
signal deadline_extended(due_day: int)
signal debt_failed

var save_key := "debt"
var remaining: int = 2500
var due_day: int = 5
var grace_used: bool = false
var paid: bool = false
var failed: bool = false


func _ready() -> void:
	add_to_group("saveable")
	reset()
	DayClock.day_started.connect(_on_day_started)


func _config() -> Dictionary:
	return EconomyData.section(EconomyData.market(), "debt")


func reset() -> void:
	var cfg := _config()
	remaining = int(cfg.get("amount", GameState.DEBT_TARGET))
	due_day = int(cfg.get("due_day", 5))
	grace_used = false
	paid = false
	failed = false
	debt_changed.emit(remaining)


## Pays up to max_amount (never more than the cash on hand or the debt). Returns what was paid.
func pay(max_amount: int) -> int:
	if paid or failed:
		return 0
	var amount := mini(mini(max_amount, remaining), GameState.money)
	if amount <= 0:
		return 0
	if not GameState.spend_money(amount):
		return 0
	remaining -= amount
	debt_changed.emit(remaining)
	if remaining <= 0:
		remaining = 0
		paid = true
		GameState.push_notification(tr("NOTIF_DEBT_PAID"), "money")
		debt_paid.emit()
	else:
		GameState.push_notification(tr("NOTIF_DEBT_PAYMENT") % [GameState.format_money(amount), GameState.format_money(remaining)], "money")
	return amount


## Whole in-game days left before the deadline (0 = the deadline is at the end of today).
func days_left() -> int:
	return maxi(due_day - GameState.day_count, 0)


func _on_day_started(day: int) -> void:
	check_deadline(day)


## The deadline is the end of due_day, i.e. the moment day due_day + 1 starts (06:00).
func check_deadline(day: int) -> void:
	if paid or failed or day <= due_day:
		return
	var cfg := _config()
	if not grace_used:
		grace_used = true
		due_day += int(cfg.get("grace_days", 2))
		remaining += int(cfg.get("grace_penalty", 500))
		debt_changed.emit(remaining)
		GameState.push_notification(tr("NOTIF_DEBT_GRACE") % [GameState.format_money(remaining), due_day], "warning")
		deadline_extended.emit(due_day)
	else:
		failed = true
		GameState.push_notification(tr("NOTIF_DEBT_ESTUARY"), "police")
		debt_failed.emit()


func get_save_state() -> Dictionary:
	return {"remaining": remaining, "due_day": due_day, "grace_used": grace_used, "paid": paid, "failed": failed}


func load_save_state(d: Dictionary) -> void:
	remaining = maxi(int(d.get("remaining", remaining)), 0)
	due_day = int(d.get("due_day", due_day))
	grace_used = bool(d.get("grace_used", false))
	paid = bool(d.get("paid", false))
	failed = bool(d.get("failed", false))
	debt_changed.emit(remaining)
