class_name InputIdleBehaviour extends Behaviour

func on_enter() -> void:
    super.on_enter()
    origin.ah.play_anim_main('idle', false)
    
func physics_process(_delta: float) -> void:
    var input_vector := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
    
    if input_vector != Vector2.ZERO:
        fbm.switch_behaviour(Behaviour.id.MOVE)

func on_activate() -> void:
    origin.ah.play_anim_main('idle', false, false, true)
