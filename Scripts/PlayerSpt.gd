extends KinematicBody2D

export var speed := 100
export var life := 1

var pos := Vector2.ZERO
var screen_size

signal player_death


func _ready() -> void:
	screen_size = get_viewport_rect().size


func _physics_process(delta) -> void:
	death()
	animation()
	
	pos.x = 0
	pos.y = 0
	
	var direction_x = int(Input.is_action_pressed("ui_right")) -int(Input.is_action_pressed("ui_left"))
	var direction_y = int(Input.is_action_pressed("ui_down")) -int(Input.is_action_pressed("ui_up"))

	pos.x = direction_x * speed 
	pos.y = direction_y * speed
	pos = move_and_slide(pos)
	
	if direction_x != 0:
		$Sprite.scale.x = direction_x
		
	position += pos * delta
	position.x = clamp(position.x, 0, position.x)
	position.y = clamp(position.y, 0, position.y)
	

func animation() -> void:
	var anim = "idle"
	
	if pos.x != 0 or pos.y != 0:
		anim = "walk"
		
		
	if $Anim.assigned_animation != anim:
		$Anim.play(anim)


func death() -> void: 
	if life <= 0:
		emit_signal("player_death")
		hide()
		$Col.set_deferred('disabled', true)


func start_position(init_pos) -> void:
	position = init_pos
	show()
	$Col.set_deferred('disabled', false)
	

func _on_Colisor_body_entered(body) -> void:
	if body: 
		$HittedFX.play()
		life -= 1

