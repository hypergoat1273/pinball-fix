extends RigidBody2D

@onready var cash = 1
@onready var moneyindic = preload("res://Pin/moneyindicator.tscn")
@onready var bounceamount = 500
signal moolah

func _on_body_entered(body):
	if body.is_in_group("ball"):
		$AnimationPlayer.play("Collide")
		var anglewangle = self.global_position.direction_to(body.global_position)
		body.apply_impulse(anglewangle*bounceamount)
		var indicator = moneyindic.instantiate()
		indicator.global_rotation = (self.global_position.angle_to_point(body.global_position))+PI/2
		add_child(indicator)
		body.stonks += cash
		moolah.emit(cash)
		
