-- id=learn.badge
-- requires=learn.motion
-- name=运动标签

weave.on("hud.draw", function(w, h)
    local values = weave.learn.motion.read(weave.game.local_id())
    if #values == 0 then return end
    local label = string.format("水平 %+.1f   垂直 %+.1f", values[2], values[3])
    weave.draw.text(12, 122, 10, label, 0xFFFFFFFF)
end)
