class_name FBM extends Node


var behaviour: Behaviour
var behaviours: Dictionary[Behaviour.id, Behaviour] = {Behaviour.id.EMPTY: Behaviour.new()}
var active: bool = true:
    set(value):
        active = value
        if value and behaviour:
            behaviour.on_activate()


func init(behaviours: Dictionary[Behaviour.id, Behaviour]) -> void:
    self.behaviours.merge(behaviours)

func ready() -> void:
    _set_start_behavior()
    
func process(_delta: float) -> void:
    if active:
        behaviour.process(_delta)

func physics_process(_delta: float) -> void:
    if active:
        behaviour.physics_process(_delta)

func switch_behaviour(index: Behaviour.id) -> void:
    if behaviour:
        behaviour.on_exit()
        
    behaviour = behaviours[index]
    behaviour.on_enter()

func _set_start_behavior() -> void:
    var index = behaviours.keys().get(1) if behaviours.keys().get(1) else behaviours.keys()[0]
    switch_behaviour(index)
