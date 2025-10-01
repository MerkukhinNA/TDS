class_name Player extends Entity


func  _init() -> void:
    super._init()
    
    fbms = [FBM.new(), FBM.new(), FBM.new()] 
    for index in fbms.size():
        match index:
            0:
                fbms[index].init({
                    Behaviour.id.IDLE: InputIdleBehaviour.new(self, fbms[index], Behaviour.id.IDLE),
                    Behaviour.id.MOVE: InputMoveBehaviour.new(self, fbms[index], Behaviour.id.MOVE),
                    Behaviour.id.DIE: DieAndRebornBehaviour.new(self, fbms[index], Behaviour.id.DIE),
                 })
            1:
                fbms[index].init({
                    Behaviour.id.ACTION_1: InputAttackBehaviour.new(self, fbms[index])
                })

func _ready() -> void:
    add_to_group(Groups.PLAYER)
    
    ch.update(Component.id.HEALTH, Component.type.STAT, self, self, 100)
    ch.update(Component.id.MOVE_SPEED, Component.type.STAT, self, self, 2)
    ch.update(Component.id.ROTATE_SPEED, Component.type.STAT, self, self, 5)
    ch.update(Component.id.ACTION_CD_1, Component.type.STAT, self, self, 1, false, true)
    ch.update(Component.id.ACTION_CD_2, Component.type.STAT, self, self, 1, false, true)
    ch.update(Component.id.ACTION_CD_3, Component.type.STAT, self, self, 1, false, true)
    ch.update(Component.id.PROTECT, Component.type.STATUS_GOOD, self, self, 4, true, true, true)
    
    super._ready()
