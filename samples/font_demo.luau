-- id=learn.font
-- name=可调字号
-- category=开发示例
-- description=用一行文字预览字号变化。
-- usage=拖动字号滑块，收起设置页查看效果。
-- parameters=字号

local font = weave.options.slider("font", "字号", 12, 6, 24)

weave.on("options.changed", function(key, value)
    if key == "font" then font = value end
end)

weave.on("overlay.draw", function(w, h)
    weave.draw.text(14, 42, font, "当前字号 " .. tostring(font), 0x8EF2D7FF)
end)
