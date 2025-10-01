extends Node


func _ready() -> void:
    # Пример ретаргетинга
    var model = $Model
    var anim_library: AnimationLibrary = AnimationLibrary.new()
    var anim_player: AnimationPlayer = model.get_node('AnimationPlayer')
    var anim_tree = model.get_node('AnimationTree')
    
    
    #var animation = preload("res://app/graphics/animation/clip/mob/humanoid/walk.res")
    var animation = preload("res://app/graphics/animation/clip/mob/humanoid/attack1.res")
    
    anim_library.add_animation('anim', animation)
    anim_player.add_animation_library('movement', anim_library)
    anim_player.play('movement/anim')
