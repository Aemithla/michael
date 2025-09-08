class_name PlayerStateMachine extends Node
#the below var declares state as an array holding State class objects
var states : Array [State]
var prev_state : State
var current_state : State

# Called when the node enters the scene tree for the first time.
func _ready():
	process_mode = Node.PROCESS_MODE_DISABLED
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	ChangeState( current_state.Process(delta))
	pass
	#the above is basically so that the game can check if the state needs to change.


func _physics_process(delta):
	ChangeState( current_state.Physics(delta))
	pass


func _unhandled_input(_event):
	ChangeState( current_state.HandleInput(_event))
	pass

func Initialize( _player : Player) -> void:
	states = []
	for c in get_children():
		if c is State:
			states.append(c)
			
	
	if states.size() > 0:
		states[0].player = _player
		ChangeState( states[0])
		process_mode = Node.PROCESS_MODE_INHERIT

func ChangeState( new_state : State) -> void:
	
	if new_state == null || current_state == current_state:
		return
	if current_state:
		current_state.Exit()
	#keep in mind that new_state was declared as a variable in the function argument.
	prev_state = current_state
	current_state = new_state
	current_state.Enter()
	
