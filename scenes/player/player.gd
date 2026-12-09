extends CharacterBody3D

## HD-2D adventurer: pixel sprite sheet built at runtime from
## resources/player/adventurer.gd, tinted per player slot.
## Local authority simulates movement; animation state and facing are
## replicated so remote peers play the same walk/idle cycles.

const Adventurer := preload("res://resources/player/adventurer.gd")

enum Facing { DOWN = 0, UP = 1, LEFT = 2, RIGHT = 3 }
enum AnimState { IDLE = 0, WALK = 1, DASH = 2 }

const WALK_FPS := 9.0
const IDLE_FPS := 2.2
const DASH_FPS := 16.0
const PIXEL_SIZE := 0.08
const PUFF_COUNT := 4
const PUFF_LIFE := 0.38

@export var move_speed: float = 6.5
@export var dash_speed: float = 15.0
@export var dash_duration: float = 0.16
@export var dash_cooldown: float = 0.55
@export var player_color: Color = Color(0.96, 0.77, 0.33)
@export var input_device_id: int = InputManager.KEYBOARD_DEVICE
@export var player_slot: int = 1
@export var facing_row: int = Facing.DOWN
@export var anim_state: int = AnimState.IDLE

@onready var sprite: Sprite3D = $Sprite3D
@onready var emote_label: Label3D = $EmoteLabel
@onready var synchronizer: MultiplayerSynchronizer = $MultiplayerSynchronizer

var _dash_timer: float = 0.0
var _dash_cooldown_timer: float = 0.0
var _dash_dir: Vector3 = Vector3.ZERO
var _emote_timer: float = 0.0
var _gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity", 9.8)
var _anim_timer: float = 0.0
var _last_region := Rect2(-1, -1, -1, -1)
var _was_on_floor := true
var _fall_speed: float = 0.0
var _squash_timer: float = 0.0

var _shadow: MeshInstance3D
var _puffs: Array[Sprite3D] = []
var _puff_timers: Array[float] = []
var _puff_velocities: Array[Vector3] = []


func _ready() -> void:
	add_to_group("players")
	_build_sprite()
	_build_shadow()
	_build_puffs()
	if NetworkManager.is_online:
		_setup_replication()
	emote_label.visible = false
	emote_label.position.y = 2.35


func _physics_process(delta: float) -> void:
	# Short-circuit matters: is_multiplayer_authority() errors when no
	# multiplayer peer is assigned (local/offline mode).
	if not NetworkManager.is_online or is_multiplayer_authority():
		_simulate(delta)
	_animate(delta)
	_update_shadow()
	_update_puffs(delta)


# ------------------------------------------------------------------ sim ---

func _simulate(delta: float) -> void:
	if _emote_timer > 0.0:
		_emote_timer -= delta
		if _emote_timer <= 0.0:
			emote_label.visible = false

	if not is_on_floor():
		_fall_speed = velocity.y
		velocity.y -= _gravity * delta
	else:
		_fall_speed = 0.0
		velocity.y = 0.0

	if _dash_cooldown_timer > 0.0:
		_dash_cooldown_timer -= delta

	var move_2d := InputManager.get_move_vector(input_device_id)
	var move_dir := Vector3(move_2d.x, 0.0, move_2d.y)

	if move_2d.length_squared() > 0.01:
		_facing_from_move(move_2d)

	if _dash_timer > 0.0:
		_dash_timer -= delta
		velocity.x = _dash_dir.x * dash_speed
		velocity.z = _dash_dir.z * dash_speed
	else:
		velocity.x = move_dir.x * move_speed
		velocity.z = move_dir.z * move_speed
		if InputManager.is_action_just_pressed(input_device_id, "dash") and _dash_cooldown_timer <= 0.0:
			_dash_dir = move_dir.normalized() if move_dir.length() > 0.1 else _facing_vector()
			_dash_timer = dash_duration
			_dash_cooldown_timer = dash_cooldown
			_squash_timer = 0.12
			_spawn_puffs(3, -_dash_dir)

	if InputManager.is_action_just_pressed(input_device_id, "emote"):
		trigger_emote("Hi!")

	move_and_slide()

	var on_floor := is_on_floor()
	if on_floor and not _was_on_floor and _fall_speed < -4.0:
		_spawn_puffs(2, Vector3.ZERO)
	_was_on_floor = on_floor

	if _dash_timer > 0.0:
		anim_state = AnimState.DASH
	elif move_2d.length_squared() > 0.01:
		anim_state = AnimState.WALK
	else:
		anim_state = AnimState.IDLE


func _facing_from_move(move_2d: Vector2) -> void:
	if absf(move_2d.x) >= absf(move_2d.y):
		facing_row = Facing.LEFT if move_2d.x < 0.0 else Facing.RIGHT
	else:
		facing_row = Facing.UP if move_2d.y < 0.0 else Facing.DOWN


func _facing_vector() -> Vector3:
	match facing_row:
		Facing.UP:
			return Vector3.FORWARD
		Facing.LEFT:
			return Vector3.LEFT
		Facing.RIGHT:
			return Vector3.RIGHT
		_:
			return Vector3.BACK


# --------------------------------------------------------------- visual ---

func _animate(delta: float) -> void:
	_anim_timer += delta
	var row_key := _row_key(facing_row)
	var state: int = anim_state
	var frame := 0
	match state:
		AnimState.DASH:
			frame = int(_anim_timer * DASH_FPS) % 4
		AnimState.WALK:
			frame = int(_anim_timer * WALK_FPS) % 4
		_:
			frame = int(_anim_timer * IDLE_FPS) % 2
	var rect := Adventurer.frame_rect(row_key, frame)
	if rect != _last_region:
		sprite.region_rect = rect
		_last_region = rect

	# dash stretch / landing squash, eased back to neutral
	var target := Vector3.ONE
	if _squash_timer > 0.0:
		_squash_timer -= delta
		target = Vector3(1.16, 0.86, 1.0)
	elif state == AnimState.DASH:
		target = Vector3(1.14, 0.9, 1.0)
	sprite.scale = sprite.scale.lerp(target, 1.0 - exp(-18.0 * delta))


func _row_key(facing: int) -> String:
	match facing:
		Facing.UP:
			return "up_%s" % ("walk" if anim_state != AnimState.IDLE else "idle")
		Facing.LEFT:
			return "left_%s" % ("walk" if anim_state != AnimState.IDLE else "idle")
		Facing.RIGHT:
			return "right_%s" % ("walk" if anim_state != AnimState.IDLE else "idle")
		_:
			return "down_%s" % ("walk" if anim_state != AnimState.IDLE else "idle")


func trigger_emote(text: String) -> void:
	emote_label.text = text
	emote_label.visible = true
	_emote_timer = 1.2


func _build_sprite() -> void:
	sprite.texture = ImageTexture.create_from_image(Adventurer.build_sheet(player_color))
	sprite.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	sprite.pixel_size = PIXEL_SIZE
	sprite.region_enabled = true
	sprite.position = Vector3(0.0, 24.0 * PIXEL_SIZE * 0.5, 0.0)


# --------------------------------------------------------------- shadow ---

func _build_shadow() -> void:
	_shadow = MeshInstance3D.new()
	var quad := QuadMesh.new()
	quad.size = Vector2(1.15, 1.15)
	_shadow.mesh = quad
	_shadow.rotation_degrees.x = -90.0
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.albedo_texture = _blob_texture(Color(0.05, 0.06, 0.08, 0.4))
	_shadow.material_override = mat
	add_child(_shadow)


func _update_shadow() -> void:
	if _shadow == null:
		return
	var from := global_position + Vector3(0.0, 0.4, 0.0)
	var query := PhysicsRayQueryParameters3D.create(from, from + Vector3(0.0, -6.0, 0.0))
	query.exclude = [get_rid()]
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if hit.is_empty():
		_shadow.visible = false
		return
	var height := float(from.y - hit.position.y)
	_shadow.visible = true
	_shadow.global_position = Vector3(global_position.x, hit.position.y + 0.03, global_position.z)
	var fade := clampf(1.0 - height * 0.12, 0.35, 1.0)
	_shadow.scale = Vector3.ONE * lerpf(1.0, 0.7, clampf(height * 0.12, 0.0, 1.0))
	(_shadow.material_override as StandardMaterial3D).albedo_color = Color(1, 1, 1, fade)


# ----------------------------------------------------------------- puffs ---

func _build_puffs() -> void:
	var tex := _blob_texture(Color(0.82, 0.76, 0.64, 0.55))
	for i in range(PUFF_COUNT):
		var puff := Sprite3D.new()
		puff.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		puff.texture = tex
		puff.pixel_size = 0.06
		puff.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
		puff.visible = false
		add_child(puff)
		_puffs.append(puff)
		_puff_timers.append(0.0)
		_puff_velocities.append(Vector3.ZERO)


func _spawn_puffs(count: int, direction: Vector3) -> void:
	var spawned := 0
	for i in range(PUFF_COUNT):
		if spawned >= count:
			break
		if _puff_timers[i] > 0.0:
			continue
		_puff_timers[i] = PUFF_LIFE
		_puff_velocities[i] = Vector3(
			randf_range(-0.6, 0.6) - direction.x * 1.6,
			randf_range(0.4, 0.9),
			randf_range(-0.6, 0.6) - direction.z * 1.6
		)
		_puffs[i].global_position = global_position + Vector3(randf_range(-0.2, 0.2), 0.12, randf_range(-0.2, 0.2))
		_puffs[i].visible = true
		spawned += 1


func _update_puffs(delta: float) -> void:
	for i in range(PUFF_COUNT):
		if _puff_timers[i] <= 0.0:
			continue
		_puff_timers[i] -= delta
		var puff := _puffs[i]
		if _puff_timers[i] <= 0.0:
			puff.visible = false
			continue
		var t := 1.0 - _puff_timers[i] / PUFF_LIFE
		puff.global_position += _puff_velocities[i] * delta
		puff.scale = Vector3.ONE * lerpf(0.5, 1.5, t)
		puff.modulate = Color(1, 1, 1, 1.0 - t)


# ---------------------------------------------------------------- utils ---

func _blob_texture(color: Color) -> ImageTexture:
	var img := Image.create(16, 16, false, Image.FORMAT_RGBA8)
	for y in range(16):
		for x in range(16):
			var d := Vector2(x - 7.5, y - 7.5).length() / 8.0
			var a := clampf(1.0 - d, 0.0, 1.0)
			a = a * a * (3.0 - 2.0 * a)
			img.set_pixel(x, y, Color(color.r, color.g, color.b, color.a * a))
	return ImageTexture.create_from_image(img)


func _setup_replication() -> void:
	if synchronizer.replication_config != null:
		return
	var cfg := SceneReplicationConfig.new()
	cfg.add_property(NodePath(".:position"))
	cfg.add_property(NodePath(".:facing_row"))
	cfg.add_property(NodePath(".:anim_state"))
	synchronizer.replication_config = cfg