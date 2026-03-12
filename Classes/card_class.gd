class_name Card extends Sprite2D

@export var suit : String = "none"
@export var value : String = "none"
@export var points : int = 0

var isMouseIn := false
var isCardLocked := false

var bind_pos := Vector2(0,0)

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if Input.is_action_just_released("click") and !isMouseIn and isCardLocked:
		self.position[1] += 10 
		isCardLocked = false
		turnGlobal.current_card = null
	if Input.is_action_just_released("click") and isMouseIn and !isCardLocked:
		turnGlobal.current_card = self
		isCardLocked = true
	pass

func _on_area_2d_mouse_entered():
	isMouseIn = true
	if !isCardLocked:
		self.position[1] -= 10

func _on_area_2d_mouse_exited():
	isMouseIn = false
	if !isCardLocked:
		self.position[1] += 10
