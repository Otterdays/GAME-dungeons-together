extends Node

enum DayPhase {
	DAY,
	EVENING,
}

signal phase_changed(day: int, phase: DayPhase)

var current_day: int = 1
var current_phase: DayPhase = DayPhase.DAY
var local_player_count: int = 1


func advance_after_dungeon_run() -> void:
	if current_phase == DayPhase.DAY:
		current_phase = DayPhase.EVENING
	else:
		current_phase = DayPhase.DAY
		current_day += 1
	phase_changed.emit(current_day, current_phase)


func get_phase_label() -> String:
	var phase_name := "Day" if current_phase == DayPhase.DAY else "Evening"
	return "Day %d - %s" % [current_day, phase_name]
