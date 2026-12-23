extends Node3D
## Moves what the cloth and the hair follow: the head goes to and fro, and the wind comes in gusts.

@export var head: Node3D
@export var flag: MeshInstance3D

var _time := 0.0
@onready var _head_at := head.position


func _process(delta: float) -> void:
	_time += minf(delta, 1.0 / 24.0)
	head.position = _head_at + Vector3(0.2 * sin(_time * 5.0) * smoothstep(0.3, 1.0, _time), 0, 0)
	flag.wind = Vector3(7.0 + 3.0 * sin(_time * 4.1), 0.8 * sin(_time * 6.7), 4.5 * sin(_time * 7.9))
