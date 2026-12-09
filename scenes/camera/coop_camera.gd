extends Node3D

@export var follow_speed: float = 6.0
@export var zoom_speed: float = 6.0
@export var default_distance: float = 13.5
@export var min_distance: float = 8.0
@export var max_distance: float = 28.0
@export var scroll_step: float = 1.25
@export var spread_padding: float = 1.4
@export var pitch_degrees: float = -48.0

@onready var camera: Camera3D = $Camera3D

var _base_distance: float = 13.5
var _target_distance: float = 13.5


func _ready() -> void:
	rotation_degrees.x = pitch_degrees
	_base_distance = clampf(default_distance, min_distance, max_distance)
	_target_distance = _base_distance
	camera.position = Vector3(0.0, 0.0, _target_distance)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		var mb := event as InputEventMouseButton
		var step := scroll_step * (mb.factor if mb.factor > 0.0 else 1.0)
		if mb.button_index == MOUSE_BUTTON_WHEEL_UP:
			_base_distance = clampf(_base_distance - step, min_distance, max_distance)
		elif mb.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_base_distance = clampf(_base_distance + step, min_distance, max_distance)


func _physics_process(delta: float) -> void:
	var players := get_tree().get_nodes_in_group("players")
	if players.is_empty():
		return

	var sum_pos := Vector3.ZERO
	var valid_count := 0
	for node in players:
		if node is Node3D:
			sum_pos += (node as Node3D).global_position
			valid_count += 1

	if valid_count == 0:
		return

	var center := sum_pos / float(valid_count)
	global_position = global_position.lerp(center, 1.0 - exp(-follow_speed * delta))

	var max_spread := 0.0
	for node in players:
		if node is Node3D:
			var dist := center.distance_to((node as Node3D).global_position)
			max_spread = maxf(max_spread, dist)

	_target_distance = clampf(_base_distance + max_spread * spread_padding, min_distance, max_distance)
	camera.position.z = lerpf(camera.position.z, _target_distance, 1.0 - exp(-zoom_speed * delta))
