-- id=learn.speed
-- name=我的速度表
-- category=开发示例
-- description=显示当前控制角色的移动速度，支持调整外观和位置。
-- usage=进入地图移动角色，用下方参数把速度表放到想要的位置。
-- parameters=字号、距左侧、距顶部、背景不透明度 (%)、文字颜色
-- version=1.0

local options = weave.options
local settings = {
    font = options.slider("font", "字号", 12, 6, 24),
    left = options.slider("left", "距左侧", 12, 0, 500),
    top = options.slider("top", "距顶部", 82, 0, 270),
    opacity = options.slider("opacity", "背景不透明度 (%)", 90, 0, 100),
    theme = options.choice("theme", "文字颜色", 1, "薄荷|琥珀|白色"),
}
local colors = {0x8EF2D7FF, 0xFFD580FF, 0xFFFFFFFF}

weave.on("options.changed", function(key, value)
    settings[key] = value
end)

weave.on("hud.draw", function(width, height)
    local id = weave.game.local_id()
    if id < 0 then return end
    local player = weave.game.player(id)
    if player[8] ~= 1 then return end

    local vx, vy = player[3], player[4]
    local speed = math.sqrt(vx * vx + vy * vy)
    local label = string.format("速度 %.1f u/tick", speed)
    local bounds = weave.draw.measure(settings.font, label)
    local w, h = bounds[1] + 16, bounds[2] + 10
    local x = math.clamp(settings.left, 0, math.max(0, width - w))
    local y = math.clamp(settings.top, 0, math.max(0, height - h))
    local bg = 0x12313A00 + math.round(settings.opacity * 255 / 100)

    weave.draw.rect(x, y, w, h, bg, 5)
    weave.draw.text(x + 8, y + 5, settings.font, label, colors[settings.theme])
end)
