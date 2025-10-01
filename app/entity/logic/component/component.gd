class_name Component extends Node


enum id { 
    HEALTH, MOVE_SPEED, ROTATE_SPEED, ACTION_CD_1, ACTION_CD_2, ACTION_CD_3, ACTION_CD_4, 
    ACTION_CD_5, BUSY, STUN, PROTECT, BURN, FREEZE, ACCELERATION
}
enum type { NOT_DEFINED, STAT, STATUS_GOOD, STATUS_BAD, STATUS_MIXED }
var current_id: id
var current_type: type

var origin: Node
var target: Node

var value: Variant:
    get: return value if reseters.size() == 0 else VariantValue.min(value)
var value_max: Variant
var countdown: bool
var temporary: bool
var reseters: Array = []  # Массив где содержаться все ноды, которые сбрасывают текущее значение, именно массив чтобы логика была гибкая когда несколько сущностей в разное время отключают и включают


func _init(
    current_id: id, current_type: type, origin: Node, target: Node, value_max: Variant, 
    fill_at_start: bool, countdown: bool, temporary: bool, 
) -> void:
    self.origin = origin
    self.target = target
    self.current_id = current_id
    self.current_type = current_type
    self.value_max = value_max
    self.countdown = countdown
    self.temporary = temporary
    self.value = value_max
    if not fill_at_start:
        self.value = VariantValue.min(self.value)  # Именно таким образом чтобы был определен тип

func on_enter() -> void:
    target.add_to_group(str(current_id))
    #print('= UP component = ', get_script().resource_path.get_file())

func on_exit() -> void:
    target.remove_from_group(str(current_id))
    #print('= DOWN component = ', get_script().resource_path.get_file())
    queue_free()

func process(_delta: float) -> void:
    pass

func physics_process(_delta: float) -> void:
    if countdown: 
        value = clamp(value - _delta, 0, value_max)
        
    if temporary and value <= 0:
        on_exit()

func reset() -> void:
    value = VariantValue.min(value)

func refresh() -> void:
    value = value_max

func check_for_min() -> bool:
    return true if value == VariantValue.min(value) else false
    
func check_for_max() -> bool:
    return true if value == value_max else false
