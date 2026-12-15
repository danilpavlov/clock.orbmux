local clock = {}

function clock.render(format)
  format = format or "%H:%M"
  assert(type(format) == "string" and #format > 0 and #format <= 128,
    "clock format must be a string of 1–128 bytes")
  local text = os.date(format)
  assert(type(text) == "string" and #text > 0 and #text <= 128,
    "clock format must produce 1–128 bytes of text")
  for i = 1, #text do
    local byte = text:byte(i)
    assert(byte >= 32 and byte ~= 127, "clock output must be a single line")
  end
  return text
end

return clock
