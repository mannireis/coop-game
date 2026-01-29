class_name PlayerController extends CharacterBody3D

@export var debug : bool = false
@export_category("References")
@export var camera : CameraController
@export var state_chart : StateChart
@export var standing_collision : CollisionShape3D
@export var crouching_collision : CollisionShape3D
@export var crouch_check : ShapeCast3D
@export var state_chart_debugger : Control
@export var interaction_ray_cast : RayCast3D
@export var mesh : MeshInstance3D
@export var ui : Control
@export_category("Movement Settings")
@export_group("Easing")
@export var acceleration : float = 0.2
@export var deceleration : float = 0.5
@export_group("Speed")
@export var default_speed : float = 7.0
@export var sprint_speed : float = 3.0
@export var crouch_speed : float = -5.0
@export_category("Jump Settings")
@export var jump_velocity : float = 5.0

var _input_dir : Vector2 = Vector2.ZERO
var _movement_velocity : Vector3 = Vector3.ZERO
var sprint_modifier : float = 0.0
var crouch_modifier : float = 0.0
var speed : float = 0.0

func _enter_tree() -> void:
	set_multiplayer_authority(name.to_int())

func _physics_process(delta: float) -> void:
	if not is_multiplayer_authority(): return
	
	camera.get_child(0).current = true
	
	if debug:
		state_chart_debugger.show()
	else:
		state_chart_debugger.hide()
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	_input_dir = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var current_velocity = Vector2(_movement_velocity.x, _movement_velocity.z)
	var direction = (transform.basis * Vector3(_input_dir.x, 0, _input_dir.y)).normalized()
	
	var speed_modifier = sprint_modifier + crouch_modifier
	speed = default_speed + speed_modifier
	
	if direction:
		current_velocity = lerp(current_velocity, Vector2(direction.x, direction.z) * speed, acceleration)
	else:
		current_velocity = current_velocity.move_toward(Vector2.ZERO, deceleration)
	
	_movement_velocity = Vector3(current_velocity.x, velocity.y, current_velocity.y)
	
	velocity = _movement_velocity
	
	move_and_slide()


func update_rotation(rotation_input) -> void:
	if not is_multiplayer_authority(): return
	global_transform.basis = Basis.from_euler(rotation_input)


func  sprint() -> void:
	if not is_multiplayer_authority(): return
	sprint_modifier = sprint_speed


func walk() -> void:
	if not is_multiplayer_authority(): return
	sprint_modifier = 0.0


func stand() -> void:
	if not is_multiplayer_authority(): return
	crouch_modifier = 0.0
	mesh.mesh.height = 2
	standing_collision.disabled = false
	crouching_collision.disabled = true
	crouch_check.enabled = false


func crouch() -> void:
	if not is_multiplayer_authority(): return
	mesh.mesh.height = 1.5
	crouch_modifier = crouch_speed
	standing_collision.disabled = true
	crouching_collision.disabled = false
	crouch_check.enabled = true


func jump() -> void:
	if not is_multiplayer_authority(): return
	velocity.y += jump_velocity
