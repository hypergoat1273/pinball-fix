extends RigidBody2D

@onready var stonks = 0

func _process(delta):
	$Node2D/ballmoneh.text=str("$",stonks)
	$Node2D.global_rotation = 0
