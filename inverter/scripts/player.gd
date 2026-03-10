extends CharacterBody2D

@export var speed = 200
@export var gravity = 900

var gravity_direction = 1

func _physics_process(delta):

	# gerakan kiri kanan
	var direction = Input.get_axis("ui_left","ui_right")
	velocity.x = direction * speed

	# gravitasi
	velocity.y += gravity * gravity_direction * delta

	# tombol membalik gravitasi
	if Input.is_action_just_pressed("ui_accept"):
		invert_gravity()

	move_and_slide()


func invert_gravity():
	gravity_direction *= -1
