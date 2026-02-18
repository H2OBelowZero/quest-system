extends Panel

@export var quests: Array[Quest]

@onready var HUDlabel: Label = $Label2

var inRange = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	HUDlabel.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _input(event: InputEvent) -> void:
	if not inRange: return
	
	if Input.is_action_just_pressed("SELECT") and not quests.is_empty():
		get_quest()

func get_quest():
	var randomPick = quests.pick_random()
	GameManager.add_quest(randomPick)
	quests.erase(randomPick)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		in_range(false)

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		in_range(false)

func in_range(boolean: bool):
	inRange = boolean
	HUDlabel.visible = not quests.is_empty()
