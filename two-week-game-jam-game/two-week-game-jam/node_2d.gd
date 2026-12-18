extends Node2D

@onready var player = $Player

func _ready():
	print("PLAYER: ", player,)
	print("HAS SPEED UPGRADE: ", player.has_method("speed_upgrade"))
	$CanvasLayer.process_mode = Node.PROCESS_MODE_ALWAYS
	$CanvasLayer.visible = true
	
	$CanvasLayer/Panel/VBoxContainer/Button.pressed.connect(_on_button_1_pressed)
	$CanvasLayer/Panel/VBoxContainer/Button2.pressed.connect(_on_button_2_pressed)
	$CanvasLayer/Panel/VBoxContainer/Button3.pressed.connect(_on_button_3_pressed)
	
	get_tree().paused = true
	
func _on_button_1_pressed():
	player.speed_upgrade()
	start_game()
	
func _on_button_2_pressed():
	player.jump_upgrade()
	start_game()
	
func _on_button_3_pressed():
	player.gravity_upgrade()
	start_game()
	
func start_game():
	$CanvasLayer.visible = false
	get_tree().paused = false
