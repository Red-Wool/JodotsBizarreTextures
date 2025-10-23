extends Area2D

@onready var cool_sfx : AudioStreamPlayer2D = $Cool

func _on_area_entered(area):
	if area is PlayerTextureNode:
		cool_sfx.play()
	pass # Replace with function body.
