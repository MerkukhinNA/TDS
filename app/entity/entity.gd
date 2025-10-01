class_name Entity extends Node


var ah: AH = AH.new()
var ch: CH = CH.new()
var fbms: Array[FBM] = [] 


func  _init() -> void:
    pass

func _ready() -> void:
    add_to_group(Groups.ENTITY)
    
    if ah:  # Не у всех есть модеть для анимации
        ah.ready(self)
    
    for fbms in fbms:
        fbms.ready()
    
func _process(_delta: float) -> void:
    ch.process(_delta)
    
    for fbm in fbms:
        fbm.process(_delta)

func _physics_process(_delta: float) -> void:
    ch.physics_process(_delta)
    
    for fbm in fbms:
        fbm.physics_process(_delta)
