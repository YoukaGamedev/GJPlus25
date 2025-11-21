extends Camera3D

@export var target: NodePath
@export var offset: Vector3 = Vector3(5, 3, 0)
@export var smoothing: float = 5.0

var target_node: Node3D

func _ready():
	if target:

func _process(delta):
	if target_node:
		var target_pos = target_node.global_position + offset
		global_position = global_position.lerp(target_pos, smoothing * delta)
		look_at(target_node.global_position, Vector3.UP)
