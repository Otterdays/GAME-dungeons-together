extends StaticBody3D
## Shared flicker logic for pixel-flame fire props (torch, campfire).
## Cycles flame frames, jitters the flame scale, and flickers the light.

@export var light_energy: float = 1.5
@export var flame_pixel_size: float = 0.045
@export var frame_time: float = 0.09

const FLAME_PATHS: Array[String] = [
	"res://assets/sprites/flames/flame_0.png",
	"res://assets/sprites/flames/flame_1.png",
	"res://assets/sprites/flames/flame_2.png",
	"res://assets/sprites/flames/flame_1.png",
]

@onready var flame: Sprite3D = $Flame
@onready var light: OmniLight3D = $Light

var _time: float = 0.0
var _frame: int = 0
var _frame_timer: float = 0.0


func _ready() -> void:
	flame.pixel_size = flame_pixel_size
	flame.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST


func _process(delta: float) -> void:
	_time += delta
	_frame_timer += delta
	if _frame_timer >= frame_time:
		_frame_timer = 0.0
		_frame = (_frame + 1) % FLAME_PATHS.size()
		flame.texture = load(FLAME_PATHS[_frame])

	var flicker := 0.82 + 0.16 * sin(_time * 11.0) + 0.1 * sin(_time * 23.7) + 0.06 * sin(_time * 41.3)
	light.light_energy = light_energy * flicker
	flame.scale = Vector3.ONE * (0.92 + 0.1 * sin(_time * 17.0 + 1.3))