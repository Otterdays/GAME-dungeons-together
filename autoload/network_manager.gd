extends Node

const DEFAULT_PORT: int = 7777
const MAX_PLAYERS: int = 4

signal lobby_updated(peers: Array[int])
signal connection_failed(reason: String)

var is_online: bool = false
var connected_peers: Array[int] = []


func _ready() -> void:
	multiplayer.peer_connected.connect(_on_peer_connected)
	multiplayer.peer_disconnected.connect(_on_peer_disconnected)
	multiplayer.connected_to_server.connect(_on_connected_to_server)
	multiplayer.connection_failed.connect(_on_connection_failed)
	multiplayer.server_disconnected.connect(_on_server_disconnected)


func start_local() -> void:
	disconnect_session()
	is_online = false
	connected_peers = [1]
	lobby_updated.emit(connected_peers)


func host_online(port: int = DEFAULT_PORT) -> Error:
	disconnect_session()
	var peer := ENetMultiplayerPeer.new()
	var err := peer.create_server(port, MAX_PLAYERS)
	if err != OK:
		connection_failed.emit("Failed to host on port %d (err %d)" % [port, err])
		return err
	multiplayer.multiplayer_peer = peer
	is_online = true
	connected_peers = [1]
	lobby_updated.emit(connected_peers)
	return OK


func join_online(address: String, port: int = DEFAULT_PORT) -> Error:
	disconnect_session()
	var peer := ENetMultiplayerPeer.new()
	var err := peer.create_client(address, port)
	if err != OK:
		connection_failed.emit("Failed to connect to %s:%d (err %d)" % [address, port, err])
		return err
	multiplayer.multiplayer_peer = peer
	is_online = true
	return OK


func disconnect_session() -> void:
	if multiplayer.multiplayer_peer != null:
		multiplayer.multiplayer_peer.close()
		multiplayer.multiplayer_peer = null
	is_online = false
	connected_peers.clear()


func _on_peer_connected(peer_id: int) -> void:
	if not connected_peers.has(peer_id):
		connected_peers.append(peer_id)
	lobby_updated.emit(connected_peers)


func _on_peer_disconnected(peer_id: int) -> void:
	connected_peers.erase(peer_id)
	lobby_updated.emit(connected_peers)


func _on_connected_to_server() -> void:
	var my_id := multiplayer.get_unique_id()
	if not connected_peers.has(my_id):
		connected_peers.append(my_id)
	lobby_updated.emit(connected_peers)


func _on_connection_failed() -> void:
	disconnect_session()
	connection_failed.emit("Connection to host failed.")


func _on_server_disconnected() -> void:
	disconnect_session()
	connection_failed.emit("Host disconnected.")
