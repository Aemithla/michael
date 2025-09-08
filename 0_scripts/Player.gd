class_name Player extends CharacterBody2D


var cardinal_direction : Vector2 = Vector2.DOWN
var direction : Vector2 = Vector2.ZERO

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite : Sprite2D = $Sprite2D
@onready var state_machine : PlayerStateMachine = $StateMachine



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	state_machine.Initialize(self)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta) -> void:
	direction.x = Input.get_action_strength("right") - Input.get_action_strength("left")
	direction.y = Input.get_action_strength("down") - Input.get_action_strength("up")
	#for checking input. also declares direction.
	
	pass

func _physics_process(_delta): #happens every physics tick, not every frame.
	move_and_slide()


func SetDirection() -> bool:
	var new_direction : Vector2 = cardinal_direction
	if direction == Vector2.ZERO:
		return false
		
	if direction.y == 0:
		new_direction = Vector2.LEFT if direction.x < 0 else Vector2.RIGHT
	elif direction.x == 0:
		new_direction = Vector2.UP if direction.y < 0 else Vector2.DOWN
	
	if new_direction == cardinal_direction:
		return false
	cardinal_direction = new_direction
	sprite.scale.x = -1 if cardinal_direction == Vector2.LEFT else 1
	return true

#func SetState() -> bool:
	#var new_state: String = "idle" if direction == Vector2.ZERO else "walk"
	#it looks like the above is for setting the state if the direction, which implies movement, is not zero.
	#or specifically, it isn't just the direction being faces. Obvious, but good to put into words.
	#if new_state == state:
		#return false
	#now what this does is checks to see if that new variable is what was already is going on. The above checks
	#see if there is movement basically. If true, it can be used to change the animation.
	#state = new_state
	#assumably this function is called conditionally, but this also updates the state now.
#	return true

func UpdateAnimation( state : String) -> void:
	animation_player.play( state + "_" + AnimationDirection())
	pass

func AnimationDirection() -> String:
	if cardinal_direction == Vector2.DOWN:
		return "down"
	elif cardinal_direction == Vector2.UP:
		return "up"
	else:
		return "side"
