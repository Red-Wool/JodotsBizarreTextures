class_name PlayerTextureNode extends TextureNode

@onready var texture_stand : PlayerTextureStand = %TextureStand

@export var speed : float
@export var jump : float

@export var dialogue : Array[String]
var pointer : int

@onready var dialogue_box : RichTextLabel = $RayCast/Dialogue
@onready var summon_sfx : AudioStreamPlayer2D = $Summon
@onready var cool_sfx : AudioStreamPlayer2D = $Cool

func _ready():
	texture_stand.visible = false

func _physics_process(delta):
	linear_velocity = Vector2(speed * Input.get_axis("left", "right"), linear_velocity.y)
	
	raycast.global_rotation = 0
	if Input.is_action_just_pressed("jump") and raycast.get_collider():
		linear_velocity.y = -jump
	
	if pointer < dialogue.size():
		dialogue_box.text = dialogue[pointer]
	if Input.is_action_just_pressed("next_line"):
		pointer += 1
		if pointer == 4:
			texture_stand.visible = true
			summon_sfx.play()
		if pointer == 14:
			cool_sfx.play()


func _on_body_entered(body):
	if body is TextureNode:
		if body.current_texture_type == load("res://TextureTypeResource/LavaTexture.tres"):
			print("OW")
			get_tree().reload_current_scene()
	pass # Replace with function body.
