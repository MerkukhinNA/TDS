class_name InputMoveBehaviour extends Behaviour


var character: CharacterBody3D
var input_vector: Vector2
var target_look_position: Vector3
var target_look_transform: Transform3D


func _init_extra() -> void:
    character = origin as CharacterBody3D

func on_enter() -> void:
    super.on_enter()
    origin.ah.play_anim_main('walk', false)

func physics_process(_delta: float) -> void:
    input_vector = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
    
    character.velocity = Vector3(input_vector.x, 0, input_vector.y)\
    * origin.ch.components[Component.id.MOVE_SPEED].value
    
    if input_vector.length() > 0:
        _rotate(_delta)
    else:
        fbm.switch_behaviour(Behaviour.id.IDLE)

    character.move_and_slide()
    
func on_activate() -> void:
    origin.ah.play_anim_main('walk', false, false, true)
    
func _rotate(_delta: float) -> void:
    # Плавно
    target_look_position = character.global_position + Vector3(input_vector.x, 0, input_vector.y) * -1
    target_look_transform = character.transform.looking_at(target_look_position, Vector3.UP)
    character.transform = character.transform.interpolate_with(
        target_look_transform, 
        character.ch.components[Component.id.ROTATE_SPEED].value * _delta
    )
    # Резко
    #character.look_at(
        #character.global_position + Vector3(input_vector.x, 0, input_vector.y) * -1, 
        #Vector3.UP
    #)
