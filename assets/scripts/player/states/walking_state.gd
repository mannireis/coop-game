extends PlayerState


func _on_walking_state_processing(delta: float) -> void:
	if stamina.value > 20:
		player_controller.state_chart.send_event("onSprinting")


func _on_walking_state_entered() -> void:
	player_controller.walk()


func _on_walking_state_physics_processing(delta: float) -> void:
	await get_tree().create_timer(3.0).timeout
	stamina.value += 16 * delta
