-- id=learn.speed
-- name=我的速度表
-- category=开发示例
-- description=显示当前控制角色的移动速度。
-- usage=进入地图移动角色，切换分身后继续观察。

weave.on("hud.draw", function(width, height)
    local id = weave.game.local_id()
    if id < 0 then return end

    local player = weave.game.player(id)
    if player[8] ~= 1 then return end

    local vx, vy = player[3], player[4]
    local speed = math.sqrt(vx * vx + vy * vy)
    local label = string.format("速度 %.1f u/tick", speed)

    weave.draw.rect(12, 82, 144, 24, 0x12313AE8, 6)
    weave.draw.text(20, 87, 12, label, 0x8EF2D7FF)
end)
