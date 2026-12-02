extends Area3D

@onready var timer: Timer = $DirectionChange

var attackDirection
var DirectionChangeTime = 0.01
var Target

func SetTarget(target):
	Target = target
	attackDirection = (Target.position - self.position).normalized()


func _ready() -> void:
	timer.wait_time = DirectionChangeTime
	timer.start()


func _process(delta: float) -> void:
	if attackDirection != null:
		self.position = self.position + attackDirection * delta * 10


func _on_direction_change_timeout() -> void:
	attackDirection = (Target.position - self.position).normalized()
