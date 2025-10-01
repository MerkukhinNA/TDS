class_name VariantValue extends Node


# Получить минимальное значение для неизвестного типа
static func min(value: Variant) -> Variant:
    match typeof(value):
        TYPE_NIL:
            return null
        TYPE_BOOL:
            return false
        TYPE_INT:
            return 0
        TYPE_FLOAT:
            return 0.0
        TYPE_STRING:
            return ''
        TYPE_VECTOR2:
            return Vector2.ZERO
        TYPE_VECTOR3:
            return Vector3.ZERO
        _:
            return null
            
static func max(value: Variant) -> Variant:
    match typeof(value):
        TYPE_INT:
            return 0xFFF
        TYPE_FLOAT:
            return 0xFFF
        TYPE_VECTOR2:
            return [0xFFF, 0xFFF]
        TYPE_VECTOR3:
            return [0xFFF, 0xFFF, 0xFFF]
        _:
            return null
