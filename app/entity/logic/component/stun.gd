class_name StunComponent extends Component


func on_enter() -> void:
    super.on_enter()
    
    target.ah.play_anim_main('stun', true, true)
    for fbm in target.fbms:
        fbm.active = false
    
func on_exit() -> void:
    for fbm in target.fbms:
        fbm.active = true
    
    super.on_exit()
