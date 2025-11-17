extends Control


func _ready() -> void:
	$Backbtn.grab_focus()


func _on_Backbtn_pressed() -> void:
	get_tree().change_scene("res://Scenes/UI.tscn")
