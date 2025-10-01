class_name DieAndRebornBehaviour extends Behaviour


func on_enter() -> void:
    super.on_enter()
    print('-- DEAD --')
    
    origin.add_to_group(Groups.DEAD)
    
    origin.ch.complete(Component.id.HEALTH)
    origin.ch.complete_all_type(Component.type.STATUS_GOOD)
    origin.ch.complete_all_type(Component.type.STATUS_BAD)
    origin.ch.complete_all_type(Component.type.STATUS_MIXED)
    
    for index in origin.fbms.size():
        if index != 0:
            origin.fbms[index].active = false

    origin.ah.play_anim_main('death', true, true)

func on_exit() -> void:
    origin.remove_from_group(Groups.DEAD)
