-- id=learn.preview
-- name=自绘设置练习
-- category=开发示例
-- description=用自绘面板控制右上角标记。
-- usage=打开面板切换标记，再回菜单检查是否显示。

local show = weave.storage.read("visible") ~= "no"
local failed = false

weave.on("settings.draw", function(w, h, mx, my, clicked, held)
    local hover = mx >= 16 and mx < 176 and my >= 20 and my < 56
    if clicked and hover then
        local nextValue = not show
        local ok = weave.storage.write("visible", if nextValue then "yes" else "no")
        failed = not ok
        if ok then show = nextValue end
    end

    local fill = if hover then 0x397769FF else 0x21554EFF
    weave.draw.rect(16, 20, 160, 36, fill, 7)
    local text = if show then "显示标记 · 已开" else "显示标记 · 已关"
    weave.draw.text(26, 29, 15, text, 0xFFFFFFFF)
    if show then
        weave.draw.rect(w - 52, 24, 28, 28, 0x84EACBFF, 14)
    end
    if failed then
        weave.draw.text(16, 66, 13, "没有保存，请检查存储空间", 0xFFA18FFF)
    end
end)

weave.on("overlay.draw", function(w, h)
    if show then weave.draw.rect(w - 32, 12, 18, 18, 0x84EACBFF, 9) end
end)
