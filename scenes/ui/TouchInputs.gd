extends CanvasLayer

# Keep touch controls available while the game is paused so the pause menu
# can still be operated on devices without a keyboard or controller.

onready var gameplay_buttons = [
    $LeftButton, $RightButton, $JumpButton,
    $SprintButton, $CrouchButton, $ShootButton, $PauseButton
]
onready var menu_buttons = [
    $MenuUpButton, $MenuDownButton, $MenuLeftButton,
    $MenuRightButton, $MenuSelectButton
]

func _ready() -> void:
    pause_mode = Node.PAUSE_MODE_PROCESS
    EventBus.connect("game_paused", self, "_on_game_paused")
    _on_game_paused(false)

func _on_game_paused(paused: bool) -> void:
    for button in gameplay_buttons:
        button.visible = not paused
    for button in menu_buttons:
        button.visible = paused
