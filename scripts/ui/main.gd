extends Control

@onready var new_career_button: Button = $CenterContainer/MenuContainer/NewCareerButton
@onready var continue_button: Button = $CenterContainer/MenuContainer/ContinueButton
@onready var options_button: Button = $CenterContainer/MenuContainer/OptionsButton
@onready var exit_button: Button = $CenterContainer/MenuContainer/ExitButton
@onready var info_dialog: AcceptDialog = $InfoDialog

func _ready() -> void:
	new_career_button.pressed.connect(_on_new_career_pressed)
	continue_button.pressed.connect(_on_continue_pressed)
	options_button.pressed.connect(_on_options_pressed)
	exit_button.pressed.connect(_on_exit_pressed)

func _on_new_career_pressed() -> void:
	get_tree().change_scene_to_file(
		"res://scenes/career/new_career.tscn"
		)

func _on_continue_pressed() -> void:
	show_message("Continuar", "O sistema sera desenvolvido em breve")

func _on_options_pressed() -> void:
	show_message("Opções", "O sistema sera desenvolvido em breve")

func _on_exit_pressed() -> void:
	get_tree().quit()

func show_message(dialog_title: String, message: String) -> void:
	info_dialog.title = dialog_title
	info_dialog.dialog_text = message
	info_dialog.popup_centered()
