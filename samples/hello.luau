-- id=learn.speed
-- name=我的速度表

print("速度表已经加载")

weave.on("overlay.draw", function(width, height)
    local x = width / 2 - 66
    weave.draw.rect(x, 4, 132, 23, 0x12313AF0, 6)
    weave.draw.text(x + 10, 9, 12, "你好，TeeWeave", 0x8EF2D7FF)
end)
