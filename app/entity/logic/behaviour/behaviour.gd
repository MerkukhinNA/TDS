class_name Behaviour extends Node


enum id { EMPTY, IDLE, MOVE, DIE, ACTION_1, ACTION_2, ACTION_3, ACTION_4, ACTION_5 }
var origin: Node
var fbm: FBM
var current_id: id


func _init(origin: Node = null, fbm: FBM = null, current_id = id.EMPTY) -> void:
    self.origin = origin
    self.fbm  = fbm
    self.current_id = current_id
    _init_extra()

func _init_extra() -> void:
    pass

func on_enter() -> void:
    pass
    #print('on_enter - ', get_script().resource_path.get_file())

func on_exit() -> void:
    pass
    #print('on_exit - ',  get_script().resource_path.get_file())

func process(_delta: float) -> void:
    pass
    
func physics_process(_delta: float) -> void:
    pass

func on_activate() -> void:
    pass
