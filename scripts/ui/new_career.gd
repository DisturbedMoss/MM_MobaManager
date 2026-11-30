extends Control

@onready var coach_name_input: LineEdit = $MarginContainer/Content/CoachNameInput
@onready var team_name_input: LineEdit = $MarginContainer/Content/TeamNameInput
@onready var region_option: OptionButton = $MarginContainer/Content/RegionOption

@onready var start_button: Button = $MarginContainer/Content/StartButton
@onready var back_button: Button = $MarginContainer/Content/BackButton

func _ready() -> void:
	region_option.add_item("Brasil")
	region_option.add_item("América do Norte")
	region_option.add_item("Europa")
	region_option.add_item("China")
	region_option.add_item("Coreia do Sul")
	
	start_button.pressed.connect(_on_start_pressed)
	back_button.pressed.connect(_on_back_pressed)

func _on_start_pressed() -> void:
	var coach_name = coach_name_input.text.strip_edges()
	var team_name = team_name_input.text.strip_edges()
	
	if coach_name.is_empty():
		show_error("Digite o nome de treinador")
		return
	if team_name.is_empty():
		show_error("Digite o nome do time")
		return
	
	var selected_region = region_option.get_item_text(
		region_option.selected
		)
	
	print("Nova carreira criada!")
	print("Treinador: ", coach_name)
	print("Equipe: ", team_name)
	print("Região: ", selected_region)

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file(
		"res://scenes/main/Main.tscn"
		)

func show_error(message: String) -> void:
	print("Erro: ", message)
