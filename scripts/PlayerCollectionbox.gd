class_name PlayerCollectionbox
extends Area3D

@onready var OrbSpawner = $"../../OrbSpawner"
@onready var AttackSpawner = $"../../AttackSpawner"

func _init() -> void:
	collision_layer = 0
	collision_mask = 0b10 | 0b100
	area_entered.connect(_on_area_entered)

func _on_area_entered(hit_area) -> void:
	if hit_area.collision_layer == 2 and owner.has_method("bounce"):
		owner.orb_jump_reset()
		hit_area.get_parent().queue_free()
		OrbSpawner.currentOrbs -= 1
		OrbSpawner._ready()

	if hit_area.collision_layer == 4 and owner.has_method("damage_taken"):
		owner.damage_taken(hit_area.damage)
		hit_area.get_parent().queue_free()
		AttackSpawner.currentAttacks -= 1
		AttackSpawner._ready()
