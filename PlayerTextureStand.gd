class_name PlayerTextureStand extends Node2D

@onready var player : PlayerTextureNode = %Player
@onready var visual : Sprite2D = $Visual
@onready var grabbed_texture_visual : Sprite2D = $TextureGrabbed

@onready var grab_sfx : AudioStreamPlayer2D = $GrabTexture
@onready var place_sfx : AudioStreamPlayer2D = $PlaceTexture

@onready var raycast : RayCast2D = $RayCast2D
@onready var area : Area2D = $Area2D

var saved_velocity : Vector2
var saved_torque : float

var has_saved_texture : bool
var saved_texture : TextureTypeResource

var is_summoned : bool = false

func _summon_stand(summoned : bool):
	if is_summoned == summoned:
		return
	
	is_summoned = summoned

func _process(delta):
	var dif : Vector2 = global_position - get_global_mouse_position()
	if (global_position - player.global_position).length() > 200:
		global_position = lerp(global_position, player.global_position+(get_global_mouse_position() - player.global_position).normalized() * 200, delta*10.)
		
	elif dif.length() > 50:
		global_position = lerp(global_position, get_global_mouse_position(), delta*2.)
	
	raycast.target_position = (get_global_mouse_position() - global_position).normalized() * 50
	
	if Input.is_action_just_pressed("grab_texture") and !has_saved_texture:
		var collider = _get_collider()
		
		if collider is TextureNode and !collider.block_texture_grab and is_instance_valid(collider.current_texture_type):
			grab_sfx.play()
			
			saved_texture = collider._grab_texture()
			grabbed_texture_visual.texture = saved_texture.texture
			grabbed_texture_visual.visible = true
			has_saved_texture = true
			saved_velocity = collider.linear_velocity
			saved_torque = collider.angular_velocity
	
	if Input.is_action_just_pressed("punch") and has_saved_texture:
		var collider = _get_collider()
		
		if collider is TextureNode and !collider.block_texture_grab and saved_texture != collider.current_texture_type:
			place_sfx.play()
			
			collider._place_texture(saved_texture)
			grabbed_texture_visual.visible = false
			has_saved_texture = false
			collider.linear_velocity = saved_velocity
			collider.angular_velocity = saved_torque

func _get_collider() -> Object:
	if area.has_overlapping_bodies():
		for b : Node2D in area.get_overlapping_bodies():
			return b
	
	return raycast.get_collider()
