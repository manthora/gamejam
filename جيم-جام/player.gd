extends CharacterBody2D

@export var speed: float = 300.0  # زيادة السرعة الأساسية
@export var sprint_speed: float = 500.0  # سرعة الركض
@export var jump_velocity: float = -400.0
var gravity: float = 980.0

var is_dead = false
var restart_label: Label

func _ready():
	restart_label = get_node("RestartLabel")
	add_to_group("player")

	var area = get_node("Area2D")
	if area:
		area.connect("body_entered", _on_area_body_entered)
	else:
		push_error("Area2D node not found!")

func _on_area_body_entered(body):
	if body.is_in_group("player"):
		print("Changing scene...")
		get_tree().change_scene_to_file("res://node_2da.tscn")

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta

	# التحكم في القفز
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# حساب الحركة الأفقية
	var direction = Input.get_axis("move_left", "move_right")
	var current_speed = sprint_speed if Input.is_action_pressed("sprint") else speed  # إضافة نظام ركض
	velocity.x = direction * current_speed

	move_and_slide()

	# التحكم في الرسوم المتحركة
	update_animation(direction)

func update_animation(direction):
	if not is_on_floor():
		$AnimatedSprite2D.play("Jump")
	else:
		if direction != 0:
			$AnimatedSprite2D.play("Run")
			$AnimatedSprite2D.flip_h = direction < 0
		else:
			$AnimatedSprite2D.play("Idle")

func respawn():
	print("Respawning player...")
	gravity = 0
	await get_tree().create_timer(0.1).timeout
	gravity = 980
	is_dead = false
	if restart_label:
		restart_label.visible = false
