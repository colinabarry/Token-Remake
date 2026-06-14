extends CanvasLayer

@export var player: Player

@onready var token_label := $MarginContainer/HBoxContainer/TokenLabel as Label


func _ready() -> void:
	player.coin_purse.num_jump_tokens_changed.connect(_on_num_jump_tokens_changed)


func _on_num_jump_tokens_changed(num_tokens_remaining: int):
	token_label.text = str(num_tokens_remaining)
	if num_tokens_remaining == 0:
		token_label.modulate = Color.RED
	else:
		token_label.modulate = Color.WHITE
