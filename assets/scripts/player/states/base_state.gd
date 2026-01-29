class_name PlayerState extends Node

@export var debug : bool = false

var player_controller : PlayerController
var stamina : Control

func _ready() -> void:
	if %StateMachine and %StateMachine is PlayerStateMachine:
		player_controller = %StateMachine.player_controller
		stamina = player_controller.ui.get_child(0).get_child(0)
