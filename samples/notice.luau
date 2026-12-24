-- id=learn.notice
-- requires=learn.threshold
-- name=速度提醒

local remaining = 0
weave.on("learn.threshold.crossed", function(speed)
    remaining = 1
end)
weave.on("frame", function(dt)
    remaining = math.max(0, remaining - dt)
end)
weave.on("session.reset", function()
    remaining = 0
end)
weave.on("hud.draw", function(w, h)
    if remaining > 0 then
        weave.draw.text(12, 140, 10, "到达设定速度", 0xFFD580FF)
    end
end)
