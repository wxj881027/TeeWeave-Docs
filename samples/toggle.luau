-- id=learn.toggle
-- name=按键显示练习
-- permissions=game.input

local show = true
if weave.allowed("game.input") then
    weave.on("game.action", function(action, pressed)
        if action == "learn.toggle" and pressed then show = not show end
    end)
end

weave.on("hud.draw", function(w, h)
    if show then weave.draw.text(12, 180, 10, "自定义标记", 0xFFFFFFFF) end
end)
