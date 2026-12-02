class_name Attack1Hitbox
extends Area3D

@export var damage = 10

func _init() -> void:
	collision_layer = 4
	collision_mask = 0
