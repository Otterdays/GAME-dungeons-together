extends Control

const SANDBOX_SCENE: String = "res://scenes/world/sandbox.tscn"

@onready var address_input: LineEdit = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/JoinRow/AddressInput
@onready var status_label: Label = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/StatusLabel


func _ready() -> void:
	NetworkManager.connection_failed.connect(_on_connection_failed)


func _on_play_solo_pressed() -> void:
	GameManager.local_player_count = 1
	NetworkManager.start_local()
	get_tree().change_scene_to_file(SANDBOX_SCENE)


func _on_play_couch_pressed() -> void:
	GameManager.local_player_count = 2
	NetworkManager.start_local()
	get_tree().change_scene_to_file(SANDBOX_SCENE)


func _on_host_online_pressed() -> void:
	var err := NetworkManager.host_online()
	if err == OK:
		get_tree().change_scene_to_file(SANDBOX_SCENE)


func _on_join_online_pressed() -> void:
	var address := address_input.text.strip_edges()
	if address.is_empty():
		address = "127.0.0.1"
	status_label.text = "Connecting to %s..." % address
	var err := NetworkManager.join_online(address)
	if err == OK:
		multiplayer.connected_to_server.connect(_on_joined_server, CONNECT_ONE_SHOT)


func _on_joined_server() -> void:
	get_tree().change_scene_to_file(SANDBOX_SCENE)


func _on_connection_failed(reason: String) -> void:
	status_label.text = reason
