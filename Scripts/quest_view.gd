extends Control

#const QUEST_BOX = preload("")

@onready var quest_container: VBoxContainer = $VBoxContainer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#GameManager.quest_changed.connect(refresh)
	#
	#refresh()
	
#func refresh():
	#for child in quest_container.get_children():
		#child.queue_free()
	#
	#for quest:Quest in GameManager.activateQuests:
		#var questBoxNode = QUEST_BOX.instantiate()
		#questBoxNode.quest = quest
		#quest_container.add_child(questBoxNode)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
