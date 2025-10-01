class_name InputMove1Behaviour extends Behaviour


# Работает но все равно можно улучшить
# Работает но все равно можно улучшить
# Работает но все равно можно улучшить


var camera: Camera3D

# Camera movement settings
@export_category("Camera movement settings")
## Defines the speed of camera movement.
@export var camera_speed: float = 20.0
## Defines how fast the camera can zoom.
@export var camera_zoom_speed: float = 20.0
## Defines how close you can zoom the camera.
@export var camera_zoom_min: float = 10.0
## Defines how far away you can zoom the camera.
@export var camera_zoom_max: float = 50.0

#Edge scrolling settings
@export_category("Edge scrolling settings")
## Defines how close to the edge the mouse has to be for the edge scrolling to trigger.
@export var edge_scroll_margin: float = 20.0
## Defines the speed of the edge scrolling.
@export var edge_scroll_speed: float = 15.0

# Camera rotation settings
@export_category("Camera rotation settings")
## Defines how fast the camera rotates.
@export var rotation_speed: float = 2.0

# Current camera properties
var current_height: float = 20.0
var orbit_center: Vector3 = Vector3.ZERO
var orbit_radius: float = 20.0

var input_vector: Vector2 
var movement: Vector3


func  _init_extra() -> void:
    camera = origin as Camera3D
    camera.rotation_degrees.x = -45
    _update_camera_position()

func physics_process(_delta: float) -> void:
    input_vector = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
    movement = Vector3(input_vector.x, 0, input_vector.y)\
    * origin.ch.components[Component.id.MOVE_SPEED].value
    
    # Move the orbit center
    if movement.length() > 0:
        orbit_center += movement * camera_speed * _delta
        _update_camera_position()

func _update_camera_position():
    # Calculate the camera's position based on its orbit parameters
    var angle = camera.rotation.y
    var offset = Vector3(
        sin(angle) * orbit_radius,
        current_height,
        cos(angle) * orbit_radius
    )
    camera.position = orbit_center + offset
    # Make the camera look at the orbit center
    camera.look_at(orbit_center, Vector3.UP)

# Просто памятка поворота
#func _unhandled_input(event):
    ## Camera zoom with mouse wheel
    #if event is InputEventMouseButton:
        #if event.button_index == MOUSE_BUTTON_WHEEL_UP:
            #current_height = max(camera_zoom_min, current_height - camera_zoom_speed * get_process_delta_time())
            #orbit_radius = current_height * 1.5  # Adjust orbit radius based on height
            #_update_camera_position()
        #elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
            #current_height = min(camera_zoom_max, current_height + camera_zoom_speed * get_process_delta_time())
            #orbit_radius = current_height * 1.5
            #_update_camera_position()
        #
    ## Camera rotation with right mouse button
    #elif event is InputEventMouseMotion and event.button_mask == MOUSE_BUTTON_RIGHT:
        #camera.rotate_y(-event.relative.x * rotation_speed * get_process_delta_time())
        #_update_camera_position()
