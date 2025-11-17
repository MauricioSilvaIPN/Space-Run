extends Node2D

export var monster : PackedScene


func _ready() -> void:
	$StartSong.play()
	start_game()


func _physics_process(delta) -> void:
	$HUD.update_score()


func start_game() -> void:
	Global.score = 0
	$HUD.game_start()
	yield(get_tree().create_timer(2.2), "timeout")
	$SpawnTimer.start()
	$Player.start_position($Position2D.position)


func game_over() -> void:
	$SpawnTimer.stop()
	get_tree().call_group("Enemies", "queue_free")
	

func _on_SpawnTimer_timeout() -> void:
	var new_mob = monster.instance()
	var mob_location = $MobSpawn/MobSpawnLocation

	mob_location.unit_offset = randf()
	
	var direction = mob_location.rotation + PI / 2
	new_mob.position = mob_location.position 
	
	direction += rand_range(-PI /4, PI / 4)
	new_mob.rotation = direction
	
	var velocity = Vector2(rand_range(100.0, 200.0), 0.0)
	new_mob.linear_velocity = velocity.rotated(direction)
	
	add_child(new_mob)


func _on_Player_player_death() -> void:
	game_over()
	$HUD.game_over()
	$HUD.max_score()

