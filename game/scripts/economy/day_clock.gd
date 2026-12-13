extends Node
## Autoload "DayClock": in-game calendar helpers on top of GameState's day/night timer.
## 1 in-game day = 480 real s (day 06:00-21:00 = 300 s, night 21:00-06:00 = 180 s), 1 in-game hour = 20 s
## (docs/design/SYSTEM_ECONOMY_MARKET.md "Time units"). now() is the absolute game time used by every
## timer that must survive save/load (grow pots, orders, saturation decay, events).
## SAVE: group "saveable", save_key "day_clock".

const EconomyData := preload("res://scripts/economy/economy_data.gd")
const BANDS: Array[String] = ["morning", "afternoon", "evening", "night"]

signal day_started(day: int)
signal band_changed(band: String)

var save_key := "day_clock"
var _last_day: int = 1
var _last_band: String = ""


func _ready() -> void:
	add_to_group("saveable")
	_last_day = GameState.day_count
	_last_band = band()


func _process(_delta: float) -> void:
	poll()


## Emits day_started / band_changed when the GameState timer crossed a boundary.
func poll() -> void:
	while _last_day < GameState.day_count:
		_last_day += 1
		day_started.emit(_last_day)
	if _last_day > GameState.day_count:
		_last_day = GameState.day_count # loaded an earlier day
	var b := band()
	if b != _last_band:
		_last_band = b
		band_changed.emit(b)


func seconds_per_day() -> float:
	return GameState.DAY_LENGTH + GameState.NIGHT_LENGTH


func seconds_per_hour() -> float:
	return float(EconomyData.section(EconomyData.market(), "time").get("seconds_per_hour", 20.0))


## Absolute game time in seconds since day 1, 06:00 (pauses with the game).
func now() -> float:
	return float(GameState.day_count - 1) * seconds_per_day() + GameState.day_time


func hour_of_day() -> float:
	var start := float(EconomyData.section(EconomyData.market(), "time").get("day_start_hour", 6.0))
	return fposmod(start + GameState.day_time / seconds_per_hour(), 24.0)


func band() -> String:
	return band_for_hour(hour_of_day())


func band_index() -> int:
	return BANDS.find(band())


## Morning 06-12, afternoon 12-18, evening 18-21, night 21-06 (ECONOMY §2.2).
static func band_for_hour(hour: float) -> String:
	var h := fposmod(hour, 24.0)
	if h >= 6.0 and h < 12.0:
		return "morning"
	if h >= 12.0 and h < 18.0:
		return "afternoon"
	if h >= 18.0 and h < 21.0:
		return "evening"
	return "night"


func get_save_state() -> Dictionary:
	return {"day_count": GameState.day_count, "day_time": GameState.day_time}


func load_save_state(d: Dictionary) -> void:
	GameState.day_count = maxi(int(d.get("day_count", GameState.day_count)), 1)
	GameState.day_time = clampf(float(d.get("day_time", GameState.day_time)), 0.0, seconds_per_day() - 0.001)
	_last_day = GameState.day_count
	_last_band = band()
