class_name SelectUIs
extends MarginContainer

enum Mode {NONE, BEASTIE, PLAY, TRAIT}

signal beastie_selected(beastie : Beastie, side : Global.MySide)
signal plays_selected(plays : Plays)
signal trait_selected(new_trait : Trait, side : Global.MySide)
signal force_closed(mode : Mode, side : Global.MySide)

var my_side : Global.MySide = Global.MySide.LEFT
var mode : Mode = Mode.NONE

@onready var bg_hidden_button: Button = %BGHiddenButton
@onready var beastie_select_ui: BeastieSelectUI = %BeastieSelectUI
@onready var plays_select_ui: PlaysSelectUI = %PlaysSelectUI
@onready var trait_select_ui: TraitSelectUI = %TraitSelectUI


func _ready() -> void:
	bg_hidden_button.pressed.connect(_force_close)
	beastie_select_ui.beastie_selected.connect(_on_beastie_selected)
	plays_select_ui.plays_selected.connect(_on_plays_selected)
	trait_select_ui.trait_selected.connect(_on_trait_selected)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_force_close()


func _force_close() -> void:
	force_closed.emit(mode, my_side)
	reset_and_hide()


func _on_beastie_selected(beastie : Beastie, side : Global.MySide) -> void:
	beastie_selected.emit(beastie, side)
	reset_and_hide()


func _on_plays_selected(plays : Plays) -> void:
	plays_selected.emit(plays)
	reset_and_hide()


func _on_trait_selected(new_trait : Trait, side : Global.MySide) -> void:
	trait_selected.emit(new_trait, side)
	reset_and_hide()


func reset_and_hide() -> void:
	beastie_select_ui.hide()
	plays_select_ui.hide()
	trait_select_ui.hide()
	beastie_select_ui.reset()
	plays_select_ui.reset()
	trait_select_ui.reset()
	hide()
	mode = Mode.NONE


func hide_all_ui() -> void:
	beastie_select_ui.hide()
	plays_select_ui.hide()
	trait_select_ui.hide()


func show_beastie_select_ui(side : Global.MySide) -> void:
	show()
	hide_all_ui()
	my_side = side
	mode = Mode.BEASTIE
	beastie_select_ui.show()
	beastie_select_ui.side = my_side
	beastie_select_ui.update_grid()


func show_plays_select_ui(beastie : Beastie) -> void:
	show()
	hide_all_ui()
	mode = Mode.PLAY
	plays_select_ui.show()
	plays_select_ui.beastie = beastie


func show_trait_select_ui(side : Global.MySide) -> void:
	show()
	hide_all_ui()
	my_side = side
	mode = Mode.TRAIT
	trait_select_ui.show()
	trait_select_ui.side = my_side
