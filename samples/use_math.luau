-- id=lesson.consumer
-- requires=lesson.math
-- name=原生服务测试
-- category=开发示例
-- description=用 3 和 4 调用原生向量长度服务。
-- usage=需要启用 Lesson Math。在 F1 里检查 LessonMath 5。

local answer = weave.lesson.math.length(3, 4)
assert(answer == 5, "长度服务应返回 5")
print("LessonMath", answer)

weave.on("hud.draw", function(w, h)
    local p = weave.game.player(weave.game.local_id())
    if p[8] ~= 1 then return end
    local speed = weave.lesson.math.length(p[3], p[4])
    weave.draw.text(12, 160, 10, string.format("原生速度 %.1f", speed), 0xFFD580FF)
end)
