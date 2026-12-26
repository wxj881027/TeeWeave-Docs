-- id=learn.threshold
-- name=速度提醒服务
-- category=开发示例
-- description=速度越过阈值时向订阅者发出通知。
-- usage=调整速度阈值，启用速度提醒后进图试跑。
-- parameters=速度阈值

local limit = weave.options.slider("limit", "速度阈值", 5, 1, 30)
local above = false
weave.event("learn.threshold.crossed", "number", "Current speed when crossing the limit.")

weave.on("options.changed", function(key, value)
    if key == "limit" then limit = value end
end)

weave.on("session.reset", function()
    above = false
end)

weave.on("tick", function(tick, switched)
    local p = weave.game.player(weave.game.local_id())
    if p[8] ~= 1 then above = false return end
    local speed = math.sqrt(p[3]^2 + p[4]^2)
    local fast = speed >= limit
    if fast and not above and not switched then
        weave.emit("learn.threshold.crossed", speed)
    end
    above = fast
end)
