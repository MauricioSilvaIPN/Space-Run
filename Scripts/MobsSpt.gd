extends RigidBody2D


func _ready() -> void:
	var mob_types = $Anim.frames.get_animation_names()
	$Anim.play(mob_types[randi() % mob_types.size()])


func _on_VisibilityNotifier2D_screen_exited() -> void:
	Global.score += 1
	$PointsFX.play()


func _on_PointsFX_finished() -> void:
	queue_free()
