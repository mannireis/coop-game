extends PlayerState


func _on_sprinting_state_processing(delta: float) -> void:
	if stamina.value < 1:
		player_controller.state_chart.send_event("onWalking")


func _on_sprinting_state_entered() -> void:
	player_controller.sprint()


func _on_sprinting_state_physics_processing(delta: float) -> void:
	stamina.value -= 8 * delta
