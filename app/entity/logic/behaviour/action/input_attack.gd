class_name InputAttackBehaviour extends Behaviour


func physics_process(_delta: float) -> void:
    if Input.is_action_just_pressed('ui_focus_next')\
    and not origin.ch.components.get(Component.id.BUSY)\
    and origin.ch.components[Component.id.ACTION_CD_1].check_for_min():
        #print('START attack')
        
        origin.ah.play_anim_extra('attack', 'upper')
        
        origin.ch.update(
            Component.id.BUSY, Component.type.NOT_DEFINED, origin, origin, 0xFFF, true, false, true
        )
        origin.ch.components[Component.id.ACTION_CD_1].refresh()
        
        origin.ch.components[Component.id.MOVE_SPEED].reseters.append(self)
        origin.ah.anim_tree.animation_finished.connect(
            func(animation: String):
                origin.ch.components[Component.id.MOVE_SPEED].reseters.erase(self)
                if origin.ch.components.get(Component.id.BUSY):
                    #print('END ATTACK')
                    origin.ch.components[Component.id.BUSY].reset(),
            CONNECT_ONE_SHOT
        )
