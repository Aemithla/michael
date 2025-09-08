class_name State extends Node

static var player : Player


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

#what happens when the player enters state
func Enter() -> void:
	
	pass

func Exit() -> void:
	
	pass
	
	
func Process( _delta : float) -> State:
	
	return
#what happens during _physics_process update in this state?
func Physics( _delta : float) -> State:
	
	return 
#what happens with input events in this state?
func HandleInput( _event : InputEvent) -> State:
	
	return 
