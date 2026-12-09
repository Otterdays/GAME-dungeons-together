extends Node

const KEYBOARD_DEVICE: int = -1
const JOY_DEADZONE: float = 0.25

var _joy_button_map: Dictionary = {
	"attack": JOY_BUTTON_X,
	"dash": JOY_BUTTON_A,
	"skill": JOY_BUTTON_Y,
	"interact": JOY_BUTTON_B,
	"emote": JOY_BUTTON_RIGHT_SHOULDER,
}

var _prev_joy_pressed: Dictionary = {}


func _physics_process(_delta: float) -> void:
	for device_id in Input.get_connected_joypads():
		if not _prev_joy_pressed.has(device_id):
			_prev_joy_pressed[device_id] = {}
		for action_name in _joy_button_map.keys():
			var btn: JoyButton = _joy_button_map[action_name]
			_prev_joy_pressed[device_id][action_name] = Input.is_joy_button_pressed(device_id, btn)


func get_move_vector(device_id: int) -> Vector2:
	if device_id == KEYBOARD_DEVICE:
		return Input.get_vector("move_left", "move_right", "move_up", "move_down")

	var raw := Vector2(
		Input.get_joy_axis(device_id, JOY_AXIS_LEFT_X),
		Input.get_joy_axis(device_id, JOY_AXIS_LEFT_Y)
	)
	if raw.length() < JOY_DEADZONE:
		return Vector2.ZERO
	return raw.limit_length(1.0)


func is_action_just_pressed(device_id: int, action_name: String) -> bool:
	if device_id == KEYBOARD_DEVICE:
		return Input.is_action_just_pressed(action_name)

	if not _joy_button_map.has(action_name):
		return false

	var btn: JoyButton = _joy_button_map[action_name]
	var now_pressed := Input.is_joy_button_pressed(device_id, btn)
	var was_pressed: bool = _prev_joy_pressed.get(device_id, {}).get(action_name, false)
	return now_pressed and not was_pressed
