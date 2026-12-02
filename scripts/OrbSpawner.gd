extends Node3D
@export var nextWaveTime: float = 0.01
@export var maxOrbs: int = 5
@export var orbs: Array[PackedScene]

@onready var OrbSpawner = $"."
@onready var timer: Timer = $OrbTimer
@onready var collision_shape = $CollisionShape3D
@onready var Player = $"../Player"


var currentOrbs = 0
var randomGenerator = RandomNumberGenerator.new()


const orbsPerWave: int = 1

func _ready() -> void:
	timer.wait_time = nextWaveTime
	timer.start()

func _on_mob_timer_timeout() -> void:
	var OrbsNode = orbs[0].instantiate()
	OrbSpawner.add_child(OrbsNode)
	OrbsNode.global_position = _get_random_point()
	currentOrbs += 1
	if currentOrbs == maxOrbs:
		timer.stop()

func _get_random_point():
	var Scale: Vector3 = collision_shape.scale
	var halfsize: Vector3 = Scale/2
	return collision_shape.global_position + _get_random_point_box_shape(halfsize)
		
func _get_random_point_box_shape(halfsize):
	var xPos = randomGenerator.randf_range(-halfsize.x,halfsize.x) + global_position.x
	var yPos = randomGenerator.randf_range(Player.get_meta("jump_velocity")/2,Player.get_meta("jump_velocity")) + global_position.y
	var zPos = randomGenerator.randf_range(-halfsize.z,halfsize.z) + global_position.z
	return Vector3(xPos,yPos, zPos)
