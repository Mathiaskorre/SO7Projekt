extends Node3D
@export var nextWaveTime: float = 0.01
@export var maxAttacks :int = 10
@export var attacks: Array[PackedScene]

@onready var AttackSpawner = $"."
@onready var timer: Timer = $AttackTimer
@onready var collision_shape = $CollisionShape3D
@onready var Player = $"../Player"

var currentAttacks = 0
var randomGenerator = RandomNumberGenerator.new()

const attacksPerWave: int = 1

func _ready() -> void:
	timer.wait_time = nextWaveTime
	timer.start()

func _on_attack_timer_timeout() -> void:


	var AttackNode = attacks[0].instantiate()
	AttackSpawner.add_child(AttackNode)
	AttackNode.global_position = _get_random_point()
	AttackNode.SetTarget(Player)
	currentAttacks += 1

	if currentAttacks == maxAttacks:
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
