class_name camera_player
extends Node3D

@export var mouse_sensitivity = 0.002
@export var controller_sensitivity = 0.02
@export var controller_resistance = 0.02

var block_cam= false

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
	if not block_cam:
		if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			rotate_y(-event.relative.x * mouse_sensitivity)
			$Camera3D.rotate_x(-event.relative.y * mouse_sensitivity)

func _process(delta):
	if not block_cam:
		var axis_vector = Input.get_vector("camera_left","camera_right","camera_up","camera_down")
		
		if axis_vector.length() >= controller_resistance:
			rotate_camera(axis_vector)
		$Camera3D.rotation.x = clampf($Camera3D.rotation.x, -deg_to_rad(70), deg_to_rad(70))

func cam_direction():
	return rotation.y

func rotate_camera(move):
	rotate_y(-move.x * controller_sensitivity)
	$Camera3D.rotate_x(-move.y * controller_sensitivity)
	$Camera3D.orthonormalize()
