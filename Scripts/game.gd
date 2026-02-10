extends Node2D
const BALLOON = preload("uid://cn8emjofd7gfh")
const BULLET = preload("uid://bale1pqi6y06m")
var score = 0
var health = 10
@onready var progress_bar: ProgressBar = $CanvasLayer/ProgressBar
@onready var scorelabel: Label = $CanvasLayer/Score
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	progress_bar.value = 10


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("fire"):
		var new_bullet = BULLET.instantiate()
		new_bullet.position = $Gun/Marker2D.global_position
		new_bullet.rotation = $Gun.rotation
		add_child(new_bullet)
		audio_stream_player_2d.play()


func _on_timer_timeout() -> void:
	var new_balloon = BALLOON.instantiate()
	var random_x = randf_range(0,get_viewport_rect().size.x)
	new_balloon.position = Vector2(random_x,-100)
	new_balloon.point_scored.connect(_on_point_scored)
	add_child(new_balloon)
	
func _on_point_scored():
	score += 1
	scorelabel.text = str(score)


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("balloon"):
		health -= 1
		progress_bar.value = health
		if health == 0:
			get_tree().change_scene_to_file("res://Falling Balloon/Scenes/main_menu.tscn")
