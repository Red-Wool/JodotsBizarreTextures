@tool
class_name TextureNode extends RigidBody2D

@export var current_texture_type : TextureTypeResource:
	set (new_texture):
		current_texture_type = new_texture
		if Engine.is_editor_hint():
			if new_texture == null:
				_grab_texture()
			else:
				_special_place_texture(new_texture)

@onready var collision : CollisionShape2D = $Collision
@onready var visual : Sprite2D = $Visual
@onready var raycast : RayCast2D = $RayCast

@export var block_texture_grab : bool

@export var area_size : Vector2:
	set (new_area):
		area_size = new_area
		if Engine.is_editor_hint():
			visual.texture.width = new_area.x
			visual.texture.height = new_area.y
			collision.shape.size = new_area

@onready var null_texture : Texture = preload("res://Art/tempjojonull.png")

func _ready():
	_place_texture(current_texture_type)
	visual.texture.width = area_size.x
	visual.texture.height = area_size.y
	collision.shape.size = area_size

func _physics_process(delta):
	if is_instance_valid(current_texture_type):
		if current_texture_type.is_hover:
			raycast.global_rotation = 0
			raycast.target_position = Vector2.DOWN * current_texture_type.hover_distance
			if raycast.get_collider():
				apply_force(Vector2.UP * delta * current_texture_type.hover_force)

func _grab_texture() -> TextureTypeResource:
	var texture_type : TextureTypeResource = current_texture_type
	current_texture_type = null
	
	visual.material.set_shader_parameter("overlayTexture", null_texture)
	visual.material.set_shader_parameter("scroll", true)
	
	collision_layer = 2
	collision_mask = 4
	gravity_scale = 0
	freeze = true
	
	return texture_type

func _place_texture(texture_type : TextureTypeResource):
	current_texture_type = texture_type
	physics_material_override = current_texture_type.physics_material
	
	visual.material.set_shader_parameter("overlayTexture", current_texture_type.texture)
	visual.material.set_shader_parameter("scroll", false)
	
	mass = current_texture_type.mass
	
	collision_layer = 7 if current_texture_type.has_collision else 2
	collision_mask = 5 if current_texture_type.has_collision else 4
	gravity_scale = current_texture_type.gravity_scale
	freeze = !current_texture_type.can_move

func _special_place_texture(texture_type : TextureTypeResource):
	physics_material_override = texture_type.physics_material
	
	visual.material.set_shader_parameter("overlayTexture", texture_type.texture)
	visual.material.set_shader_parameter("scroll", false)
	
	mass = texture_type.mass
	
	collision_layer = 7 if texture_type.has_collision else 2
	collision_mask = 5 if texture_type.has_collision else 4
	gravity_scale = texture_type.gravity_scale
	freeze = !texture_type.can_move
	
