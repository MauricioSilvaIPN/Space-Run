extends Node


func _ready() -> void:
	$ChangeScene.start()



func _on_ChangeScene_timeout() -> void:
	get_tree().change_scene("res://Scenes/UI.tscn")
