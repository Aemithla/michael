class_name State_Idle extends State

@onready var walk: State = $"../Walk"

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

#what happens when the player enters state
func Enter() -> void:
	player.UpdateAnimation("idle")
	pass

func Exit() -> void:
	
	pass
	
#what happens during _Process update in this State?
func Process( _delta : float) -> State:
	if player.velocity != Vector2.ZERO:
		return walk
	player.velocity = Vector2.ZERO
	return null
#what happens during _physics_process update in this State?
func Physics ( _delta : float) -> State:
	
	return null
#what happens with input events in this State?
func HandleInput( _event : InputEvent) -> State:
	
	return null
