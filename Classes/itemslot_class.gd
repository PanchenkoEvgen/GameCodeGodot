class_name ItemSlot extends TextureButton

@export var item : String = "none"
@export var GlDescriptionPos : Vector2
@onready var item_description: ItemDescription = $ItemDescription

func _ready() -> void:
	item_description.position = GlDescriptionPos

func get_item():
	return item

func _add_item():
	var newitem = Global.allItems[RandomNumberGenerator.new().randi_range(0,Global.allItems.size()-1)]
	self.item = newitem.get("itemname")
	self.texture_normal = ResourceLoader.load(newitem.get("itemsprite"))

func _on_mouse_entered() -> void:
	if item == "none":
		print("no item")
	else:
		item_description.visible = true

func _on_mouse_exited() -> void:
	item_description.visible = false

func _on_pressed() -> void:
	if Global.item_used == "none":
		item_effect()
	else:
		pass

func item_effect():
	match self.item:
		"none":
			pass
		"beer":
			turnGlobal.current_card.get_parent()._remove_card(turnGlobal.current_card)
		"wine":
			print(turnGlobal.deckArray[0].get("value"))
	self.item = "none"
	self.texture_normal = ResourceLoader.load("res://assets/sprites/drinkslot.png")
