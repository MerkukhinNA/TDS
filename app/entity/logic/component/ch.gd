class_name CH extends Node  # ComponentHandler


var target: Node
var components: Dictionary[Component.id, Component] = {}


func process(_delta: float) -> void:
    for component in components.values():
        if component: component.process(_delta)

func physics_process(_delta: float) -> void:
    for component in components.values():
        if component: component.physics_process(_delta)

func update(
    id: Component.id,
    type: Component.type,
    origin: Node,
    target: Node,
    value_max: Variant,
    fill_at_start: bool = true,
    countdown: bool = false,
    temporary: bool = false,
) -> void:
    if target.ch.components.get(id):
        if target.ch.components[id].value_max < value_max:
            target.ch.components[id].value_max = value_max
            
            if fill_at_start:
                target.ch.components[id].value = value_max
        
        if countdown == false and target.ch.components[id].countdown == true:
            target.ch.components[id].countdown = false
            target.ch.components[id].origin = origin
        
        target.ch.components[id].temporary = temporary

        return

    var new_component: Variant
    
    match id:
        Component.id.HEALTH: new_component = HealthComponent
        Component.id.MOVE_SPEED: new_component = Component
        Component.id.ROTATE_SPEED: new_component = Component
        Component.id.BUSY: new_component = Component
        Component.id.STUN: new_component = StunComponent
        Component.id.PROTECT: new_component = ProtectComponent
        Component.id.ACTION_CD_1: new_component = Component
        Component.id.ACTION_CD_2: new_component = Component
        Component.id.ACTION_CD_3: new_component = Component
    
    target.ch.components[id] = new_component.new(
        id, type, origin, target, value_max, fill_at_start, countdown, temporary
    )
    target.ch.components[id].on_enter()

func complete(id: Component.id) -> void:
    if components.get(id):
        components[id].on_exit()

func complete_all_type(type: Component.type) -> void:
    for component in components.values():
        if is_instance_valid(component):  # Проверка связана с особеностями очистки памяти
             if component.current_type == type:
                component.on_exit()
