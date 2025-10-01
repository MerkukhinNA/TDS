class_name Camera extends Entity


func  _init() -> void:
    super._init()
    
    ah = null
    
    fbms = [FBM.new()]
    for index in fbms.size():
        match index:
            0:
                fbms[index].init({
                    Behaviour.id.MOVE: InputMove1Behaviour.new(self, fbms[index], Behaviour.id.MOVE),
                })

func _ready() -> void:
    add_to_group(Groups.CAMERA)
    
    ch.update(Component.id.MOVE_SPEED, Component.type.STAT, self, self, 0.5)
    ch.update(Component.id.ROTATE_SPEED, Component.type.STAT, self, self, 5)
    
    super._ready()
