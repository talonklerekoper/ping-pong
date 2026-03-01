extends CanvasLayer
## Covers the screen with an animation upon instantiation.
## Used by SceneTransitionManager to transition between scenes.

@warning_ignore("unused_signal")
## Emitted when the screen is fully covered and ready to transition between scenes.
signal screen_covered
