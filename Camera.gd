class_name Camera extends Camera2D

@onready var player : PlayerTextureNode = %Player
@export var player_offset : Vector2

func _process(delta):
	position = lerp(position, (player.global_position*.7 + player.texture_stand.global_position*.3) + player_offset, delta * 10.)
