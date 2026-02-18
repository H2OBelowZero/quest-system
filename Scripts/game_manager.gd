extends Node2D

signal quest_changed()

enum QUEST_TYPE {GATHER}

#var inventory: Array[Item] = []

#var gold = 0
var exp = 0

#var activeQuest: Array[Quest] = []
#
#func add_quest(quest: Quest):
	#activeQuest.append(quest.duplicate())
	#quest_changed.emit()


func _process(delta: float) -> void:
	$UI/Label.text = str(exp)
