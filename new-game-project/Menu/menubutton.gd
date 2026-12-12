extends Button

@onready var control = $ScrollContainer
@onready var numbero = 0

func _on_toggled(toggled_on: bool) -> void:
	if numbero == 0:
		control.show()
		numbero = 1
	elif numbero == 1:
		control.hide()
		numbero = 0
