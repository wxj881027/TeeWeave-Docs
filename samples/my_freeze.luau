-- id=learn.freeze
-- name=我的掉水计数
-- category=开发示例
-- description=显示当前角色的进入冻结次数。
-- usage=先启用掉水计数服务，再进入地图观察。
-- requires=freeze.stats

weave.on("hud.draw", function(w, h)
    local values = weave.freeze.stats.current()
    if #values == 0 then return end
    local text = string.format("掉水 %d", values[1])
    local color = if values[2] == 1 then 0x8AE4FFFF else 0xFFFFFFFF
    local size = weave.draw.measure(11, text)
    weave.draw.text((w - size[1]) / 2, h - 32, 11, text, color)
end)
