extends Control

@onready var menu : Container = $%menuContainer
@onready var options : Container = $%optionsContainer
@onready var musicPlayer : AudioStreamPlayer = $%musicAudioStreamPlayer
@onready var music_slider : HSlider = $%musicHSlider
@onready var sfx_slider: HSlider = %SFXHSlider

func _ready() -> void:
	music_slider.value = Global.musicVolume
	sfx_slider.value = Global.SFXVolume

func _process(delta: float) -> void:
	#sound
	musicPlayer.volume_db = Global.musicVolume
	#input handler
	if Input.is_action_just_released("back") and !menu.visible:
		menu.visible = true
		options.visible = false

func _on_play_button_pressed() -> void:
	turnGlobal._reset_data()
	get_tree().change_scene_to_file("res://Scenes/blackjack.tscn")

func _on_options_button_pressed() -> void:
	menu.visible = false
	options.visible = true

func _on_back_button_pressed() -> void:
	menu.visible = true
	options.visible = false

func _on_exit_button_pressed() -> void:
	Global.save_data()
	get_tree().quit()

func _on_music_h_slider_value_changed(value: float) -> void:
	Global.musicVolume = music_slider.value

func _on_sfxh_slider_value_changed(value: float) -> void:
	Global.SFXVolume = sfx_slider.value
