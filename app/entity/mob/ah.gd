class_name AH extends Node  # AnimationHandler


var origin: Node

var model: Node
var anim_player: AnimationPlayer
var anim_tree: AnimationTree

var node_blend_tree: AnimationNodeBlendTree
var node_anim_extra: AnimationNodeAnimation 
var node_anim_main__1: AnimationNodeAnimation
var node_anim_main_0: AnimationNodeAnimation
var node_anim_main_1: AnimationNodeAnimation

var current_blend_type: String 
var anim_main_blend_amount: int
var library_name: String

var transition_duration = 0.15
var delay_for_next_anim: bool = false  # Нужно чтобы избежать дерганий, тк анимации могут быстро меняться в один и тотже слот


func ready(origin: Node) -> void:
    self.origin = origin
    model = origin.get_node('Model')
    anim_player = model.get_node('AnimationPlayer')
    anim_tree = model.get_node('AnimationTree')
    node_blend_tree = anim_tree.tree_root
    node_anim_extra = node_blend_tree.get_node('extra')
    node_anim_main__1 = node_blend_tree.get_node('main_-1')
    node_anim_main_0 = node_blend_tree.get_node('main_0')
    node_anim_main_1 = node_blend_tree.get_node('main_1')
    library_name = anim_player['libraries'].keys()[0]  # Библиотека должна быть единственная

func play_anim_main(
    anim: String,
    reset: bool = true,
    complete_anim_extra = false,
    delay_for_next_anim: = false
) -> void:
    await _delay(delay_for_next_anim)
    
    if anim_main_blend_amount == 0:
        if reset:
            anim_tree['parameters/seek_main_1/seek_request'] = 0
        
        node_anim_main_1.set_animation(library_name + '/' + anim)
        anim_main_blend_amount = 1
        #print('0 = ', node_anim_main_1.animation)
    else:
        if reset:
            anim_tree['parameters/seek_main_0/seek_request'] = 0
            
        node_anim_main_0.set_animation(library_name + '/' + anim)
        anim_main_blend_amount = 0
        #print('1 = ', node_anim_main_0.animation)
    
    if complete_anim_extra:
        anim_tree['parameters/seek_extra/seek_request'] = 0xFFF  # Это просто больше число, которое гарантирует, что анимация прийдет к своей конечной точке тк она не -1 = 0 = 1 ... а привязано к реальному времени конкретной анимации
    
    # Тут для твина используеться bind_node тк твины привязаны к нодам, которые должны находиться на сцене, если нод не на сцене то твин не запуститься
    create_tween()\
    .bind_node(origin)\
    .tween_property(anim_tree, 'parameters/main/blend_amount', anim_main_blend_amount, transition_duration)

func play_anim_extra(anim: String, blend_type: String = 'upper') -> void:
    if current_blend_type != blend_type:
        current_blend_type = blend_type
        # Отключение (перед подлючением сначало нужно обязательго отключить)
        for node in ['full', 'upper', 'lower']:
            node_blend_tree.disconnect_node(node, 0)
            node_blend_tree.disconnect_node(node, 1)
        # Подключение
        node_blend_tree.connect_node(current_blend_type, 0, 'main')
        node_blend_tree.connect_node(current_blend_type, 1, 'seek_extra')
        node_blend_tree.connect_node('output', 0, current_blend_type)
    
    node_anim_extra.set_animation(library_name + '/' + anim)
    anim_tree['parameters/seek_extra/seek_request'] = 0
    # Активная постоянно переподлкючается поэтому пороще тригер сразу всех
    anim_tree['parameters/upper/request'] = 1
    anim_tree['parameters/full/request'] = 1
    anim_tree['parameters/lower/request'] = 1

func _delay(delay_for_next_anim: bool) -> void:
    if self.delay_for_next_anim:
        await origin.get_tree().create_timer(transition_duration).timeout
        
    self.delay_for_next_anim = delay_for_next_anim
