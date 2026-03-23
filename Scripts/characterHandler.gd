## Base script for any character's stats and behavior, just assign this to any character root node and play with values.
class_name characterHandler
extends CharacterBody3D

@onready var _camera_pivot := $CamPivot as Node3D
@onready var _camera := %Cam as Camera3D
@onready var animPlayer := %AnimationPlayer as AnimationPlayer

var state = "Idle"

var health : int
var cursedEnergy : int
var moveSpeed : int

var fallAcceleration := 50
var targetVelocity = Vector3.ZERO
var gravity : float = 20.0
var facing_angle : float
var controller_sensitivity = 1
@onready var model : MeshInstance3D = $model/Skeleton3D/Cube
@onready var camera : SpringArm3D = $CamPivot/SpringArm3D

@export_group("Main Values 📝")

## Character name, do i really have to doc this???
@export var CharacterName : String = ""
## The profile image you want for your character.
@export var CharacterPortrait : Image
## Max health a character can have, default is 1000.
@export var MaxHP : int = 1000
## Max cursed energy a character can have, default is 8000.
@export var Cursed_Energy_Max : int = 8000
## The cursed technique the character uses, is a resource which contains CT and Moveset data.
@export var Cursed_Technique : CursedTechnique
## Really? Dont you get it by the name? 😭
@export var Cursed_Energy_Color : Color

@export_group("Combat Stats 🏹")

## This value represents how much damage your M1s do.
@export var Punch_Damage : int
## Amount of times this character is allowed to dash before the universal cooldown.
@export var Dash_Amount : int
## Do i really have to explain this to you?
@export var WalkSpeed : int = 100
## The running speed.
@export var RunSpeed : int = 200
## Max posture value you can get to before getting guard-broken.
@export var Max_Posture : int = 500

@export_group("Animation")

@export_subgroup("Main")

@export var Idle_Animation : String
@export var Intro_Animation : String

@export_subgroup("Movement")

@export var Walk_Animation : String
@export var Jump_Animation : String
@export var Run_Animation : String
@export var Fall_Animation : String
@export var Dash_Animation : String

@export_subgroup("Combat")

@export var Block_Animation : Animation
@export var Punch_Animations : Array[Animation]


@export_group("DONT TOUCH, CAMERA STUFF")

@export_range(0.0,1.0) var mouseSensibility
@export var tiltLimit = deg_to_rad(75)



#------------------------------Behavior starts here-----------------------------

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta):
	unlockMouse()
	movementHandler(delta)
	move_and_slide()
	animate()

func movementHandler(delta):
	var direction = Vector3.ZERO
	var forward = _camera.global_basis.z
	var right = _camera.global_basis
	
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_back"):
		direction.z += 1
	if Input.is_action_pressed("move_front"):
		direction.z -= 1
		
	if direction != Vector3.ZERO:
		direction = direction.normalized()
		state = "Walking"
		moveSpeed = WalkSpeed
	else:
		state = "Idle"
	
	if state == "Walking" and Input.is_action_pressed("run"):
		if direction.z == -1:
			state = "Running"
			moveSpeed = RunSpeed
		
	
	targetVelocity.x = direction.x * moveSpeed
	targetVelocity.z = direction.z * moveSpeed

	if not is_on_floor():
		targetVelocity.y = targetVelocity.y - (fallAcceleration * delta)
		state = "Falling"

	velocity = targetVelocity

func _unhandled_input(event: InputEvent) -> void:
	# Mouselook implemented using `screen_relative` for resolution-independent sensitivity.
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		_camera_pivot.rotation.x -= event.screen_relative.y * mouseSensibility
		# Prevent the camera from rotating too far up or down.
		_camera_pivot.rotation.x = clampf(_camera_pivot.rotation.x, -tiltLimit, tiltLimit)
		_camera_pivot.rotation.y += -event.screen_relative.x * mouseSensibility

func unlockMouse():
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED and Input.is_action_just_pressed("mouseLock"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		if Input.is_action_just_pressed("mouseLock"):
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func animate():
	if state == "Idle":
		animPlayer.play(Idle_Animation)
	if state == "Walking":
		animPlayer.play(Walk_Animation)
