extends Control

@onready var menuPanel = $%menuPanelContainer
@onready var optionsContainer = $%optionsContainer
@onready var music_slider = $%musicHSlider
@onready var sfx_slider: HSlider = %SFXHSlider

func _ready() -> void:
	music_slider.value = Global.musicVolume
	sfx_slider.value = Global.SFXVolume


func _process(delta: float) -> void:
	if Input.is_action_just_released("show_in_game_menu") or Input.is_action_just_released("back"):
		if optionsContainer.visible:
			optionsContainer.visible = false
			menuPanel.visible = true
		else:
			self.visible = !self.visible

#menu
func _on_exit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/mainmenu.tscn")

func _on_options_button_pressed() -> void:
	menuPanel.visible = false
	optionsContainer.visible = true

func _on_back_button_pressed() -> void:
	menuPanel.visible = true
	optionsContainer.visible = false
#options
func _on_music_h_slider_value_changed(value: float) -> void:
	Global.musicVolume = music_slider.value
func _on_sfxh_slider_value_changed(value: float) -> void:
	Global.SFXVolume = sfx_slider.value
