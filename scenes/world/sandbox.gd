extends Node3D

const PLAYER_SCENE: PackedScene = preload("res://scenes/player/player.tscn")

const PLAYER_PALETTE: Array[Color] = [
	Color(0.96, 0.77, 0.33),
	Color(0.41, 0.76, 0.64),
	Color(0.91, 0.47, 0.45),
	Color(0.58, 0.56, 0.89),
]

@onready var players_root: Node3D = $Players
@onready var hud_label: Label = $CanvasLayer/MarginContainer/VBoxContainer/StatusLabel


func _ready() -> void:
	hud_label.text = "%s  |  WASD/Stick: Move  |  Space/A: Dash  |  Q/RB: Emote  |  Esc: Menu" % GameManager.get_phase_label()
	if NetworkManager.is_online:
		if multiplayer.is_server():
			for i in range(NetworkManager.connected_peers.size()):
				_spawn_player(NetworkManager.connected_peers[i], i + 1, InputManager.KEYBOARD_DEVICE)
			multiplayer.peer_connected.connect(_on_online_peer_connected)
	else:
		var count := maxi(1, GameManager.local_player_count)
		for slot in range(1, count + 1):
			var device_id := InputManager.KEYBOARD_DEVICE if slot == 1 else (slot - 2)
			_spawn_player(slot, slot, device_id)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		NetworkManager.disconnect_session()
		get_tree().change_scene_to_file("res://scenes/main/main.tscn")


func _on_online_peer_connected(peer_id: int) -> void:
	var slot := players_root.get_child_count() + 1
	_spawn_player(peer_id, slot, InputManager.KEYBOARD_DEVICE)


func _spawn_player(authority_id: int, slot: int, device_id: int) -> void:
	var player := PLAYER_SCENE.instantiate()
	player.name = "Player_%d" % authority_id
	player.player_slot = slot
	player.input_device_id = device_id
	player.player_color = PLAYER_PALETTE[(slot - 1) % PLAYER_PALETTE.size()]
	player.position = Vector3((slot - 1) * 2.2 - 1.0, 0.5, 0.0)
	players_root.add_child(player, true)
	if NetworkManager.is_online:
		player.set_multiplayer_authority(authority_id)
