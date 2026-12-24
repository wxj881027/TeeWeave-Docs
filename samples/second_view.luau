-- id=learn.view
-- name=双视角练习

weave.on("hud.draw", function(width, height)
    local active = weave.game.connection()
    if active < 0 then return end
    local h = 68
    local w = h * 16 / 9
    weave.draw.scene(1 - active, -1, width - w - 16, 10,
        w, h, 1.55, 7.5, 0x34445EFF)
end)
