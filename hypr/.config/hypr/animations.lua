-- animations.lua
-- Animation configuration (modeled after Niri defaults: critically damped springs, no bounce)
-- https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/

hl.config({
    animations = {
        enabled = true,
    },
})

-- Critically damped springs (damping = 2 * sqrt(stiffness * mass), damping-ratio = 1.0 -> zero overshoot)
-- Matches Niri's workspace-switch (stiffness=1000) and window-movement/resize (stiffness=800)
hl.curve("niriWorkspace", { type = "spring", mass = 1, stiffness = 1000, damping = 63.2456 })
hl.curve("niriWindow", { type = "spring", mass = 1, stiffness = 800, damping = 56.5685 })

-- Sharp ease-out beziers matching Niri's window-open (ease-out-expo, 150ms) and window-close (ease-out-quad, 150ms)
hl.curve("easeOutExpo", { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1 } } })
hl.curve("easeOutQuad", { type = "bezier", points = { { 0.25, 0.46 }, { 0.45, 0.94 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

-- Animations (speed is in deciseconds: 1.5 = 150ms)
hl.animation({ leaf = "global", enabled = true, speed = 2.5, bezier = "easeOutExpo" })

hl.animation({ leaf = "windows", enabled = true, speed = 2.5, spring = "niriWindow" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 1.5, bezier = "easeOutExpo", style = "popin 85%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.5, bezier = "easeOutQuad", style = "popin 85%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 2.5, spring = "niriWindow", style = "slide" })

hl.animation({ leaf = "border", enabled = true, speed = 1.5, bezier = "linear" })
-- hl.animation({ leaf = "borderangle", enabled = true, speed = 180, bezier = "linear", style = "loop" }) -- rainbow borders

hl.animation({ leaf = "fade", enabled = true, speed = 1.5, bezier = "easeOutQuad" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.5, bezier = "easeOutExpo" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.5, bezier = "easeOutQuad" })

hl.animation({ leaf = "layers", enabled = true, speed = 2, bezier = "easeOutExpo" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 1.5, bezier = "easeOutExpo", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "easeOutQuad", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.5, bezier = "easeOutExpo" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.5, bezier = "easeOutQuad" })

hl.animation({ leaf = "workspaces", enabled = true, speed = 2, spring = "niriWorkspace", style = "slidevert" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 2, spring = "niriWorkspace", style = "slidevert" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 2, spring = "niriWorkspace", style = "slidevert" })
