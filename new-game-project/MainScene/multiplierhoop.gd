extends RigidBody2D

@onready var skibbledeed = 350

func _process(delta):
	self.linear_velocity.x = skibbledeed


func _on_area_2d_body_entered(body):
	if body.is_in_group("ball"):
		body.stonks *= 2
