-- id=learn.toggle
-- name=按键显示练习
-- category=开发示例
-- description=在游戏中按键切换一行文字。
-- usage=允许绑定动作后给「显示或隐藏」设置空闲键。
-- permissions=game.bind
-- actions=learn.toggle|显示或隐藏

local show = true
if weave.allowed("game.bind") then
    weave.on("game.binding", function(action, pressed)
        if action == "learn.toggle" and pressed then show = not show end
    end)
end

weave.on("hud.draw", function(w, h)
    if show then weave.draw.text(12, 180, 10, "自定义标记", 0xFFFFFFFF) end
end)
