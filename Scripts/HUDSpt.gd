extends CanvasLayer


func game_start() -> void:
	$Points.visible = true
	$Backbtn.visible = false
	$VBoxContainer/Max_score.visible = false
	$VBoxContainer/Number_maxscore.visible = false
	$VBoxContainer/Text_label.visible = true
	$VBoxContainer/Text_label.text = "Get ready?"
	yield(get_tree().create_timer(1.2), "timeout")
	$VBoxContainer/Text_label.text = "GO"
	yield(get_tree().create_timer(1.0),"timeout")
	$VBoxContainer/Text_label.visible = false


func game_over() -> void:
	$Backbtn.grab_focus()
	$Points.visible = false
	$Backbtn.visible = true
	$VBoxContainer/Text_label.visible = true
	$VBoxContainer/Max_score.visible = true
	$VBoxContainer/Number_maxscore.visible = true
	$VBoxContainer/Text_label.text = "Game Over"


func update_score() -> void:
	$Points.text = String(Global.score)
	

func max_score() -> void:
	Global.max_score = Global.score
	$VBoxContainer/Number_maxscore.text = String(Global.max_score)
	


func _on_Backbtn_pressed() -> void:
	get_tree().change_scene("res://Scenes/UI.tscn")
