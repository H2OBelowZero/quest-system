class_name QuestManager extends Node

@onready var QuestBox: CanvasLayer = GameManager.get_node('QuestPanel')
@onready var QuestTitle: Label = GameManager.get_node('QuestPanel').get_node('QuestTitle')
@onready var QuestDesc: Label = GameManager.get_node('QuestPanel').get_node('QuestDesc')

@export_group("Quest Settings")
@export var quest_name: String
@export var quest_desc: String
@export var reached_goal_text: String

enum QuestStatus {
	available,
	started,
	reached_goal,
	finished,
}

@export var quest_status: QuestStatus = QuestStatus.available

@export_group("Reward Settings")
@export var xp_amount: int
