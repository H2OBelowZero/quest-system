extends Area2D

@export var quest: Quest
var item := load("res://Scenes/item.tscn")

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if quest.quest_status == quest.QuestStatus.available:
			quest.start_quest()
			var new_item = item.instantiate()
			add_child(new_item)
			new_item.position = $Marker2D.position
			new_item.quest = quest
		
		if quest.quest_status == quest.QuestStatus.reached_goal:
			quest.finish_quest()
