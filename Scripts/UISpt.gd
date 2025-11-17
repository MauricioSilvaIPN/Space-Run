extends Control


func _ready() -> void:
	$MainMenuSong.play()
	$VBoxContainer/Playbtn.grab_focus()


func _on_Playbtn_pressed() -> void:
	get_tree().change_scene("res://Scenes/Planet01.tscn")


func _on_Creditsbtn_pressed() -> void:
	get_tree().change_scene("res://Scenes/About.tscn")
