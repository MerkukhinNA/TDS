class_name Tester extends Node


var target: Node


func _physics_process(_delta: float) -> void:
    if Input.is_action_just_pressed('ui_select'):
        target = get_node('/root/Game/Player')  # Получить любым способом и не понятно что вообще за обьект
        
        if target.is_in_group(str(Component.id.HEALTH)):
            #print('target is damageable - ', target)
            (target.ch.components[Component.id.HEALTH] as HealthComponent).apply_damage(1)

    elif  Input.is_action_just_pressed('ui_cancel'):
        target = get_node('/root/Game/Player')  # Получить любым способом и не понятно что вообще за обьект
        
        if target.is_in_group(Groups.ENTITY)\
        and not target.is_in_group(Groups.DEAD):
            #print('target is stunable - ', target)
            target.ch.update(
                Component.id.STUN, Component.type.STATUS_BAD, self, target, 2, true, true, true
            )
