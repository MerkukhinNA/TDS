class_name HealthComponent extends Component


func apply_damage(damage: float) -> void:
    value = clamp(value - damage, 0, value_max)
    
    print()
    print('apply_damage - ', value, ' - ', origin)
    if origin.is_in_group(str(Component.id.PROTECT)):
        print('was protected')
    print()
    
    if value <= 98:
        origin.fbms[0].switch_behaviour(Behaviour.id.DIE)
