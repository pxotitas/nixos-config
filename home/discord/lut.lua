local colors = dofile(arg[1])
local out = arg[2]
local N = 64

local function rgb(hex)
  return { tonumber(hex:sub(2, 3), 16) / 255, tonumber(hex:sub(4, 5), 16) / 255, tonumber(hex:sub(6, 7), 16) / 255 }
end
local function mix(a, b, t)
  return { a[1] + (b[1] - a[1]) * t, a[2] + (b[2] - a[2]) * t, a[3] + (b[3] - a[3]) * t }
end
local function smooth(a, b, x)
  local t = math.max(0, math.min(1, (x - a) / (b - a)))
  return t * t * (3 - 2 * t)
end

local c = {}
for k, v in pairs(colors) do c[k] = rgb(v) end

-- cinza do discord -> superfície do octopus
local ramp = {
  { 0, c.surface }, { 12, c.low }, { 18, c.container }, { 36, c.high }, { 56, c.highest },
  { 140, c.outline }, { 200, c.variant }, { 222, c.text }, { 255, mix(c.text, { 1, 1, 1 }, 0.6) },
}
local function neutral(v)
  v = v * 255
  for i = 2, #ramp do
    if v <= ramp[i][1] then
      local a, b = ramp[i - 1], ramp[i]
      return mix(a[2], b[2], (v - a[1]) / (b[1] - a[1]))
    end
  end
  return ramp[#ramp][2]
end

local function map(r, g, b)
  local p = { r, g, b }
  local hi, lo = math.max(r, g, b), math.min(r, g, b)
  local d = hi - lo
  local res = mix(p, neutral((r + g + b) / 3), 1 - smooth(0.04, 0.14, d))
  if b == hi and d > 0.1 then
    local hue, sat = 60 * ((r - g) / d + 4), d / hi
    local w = (1 - smooth(5, 11, math.abs(hue - 235))) * smooth(0.25, 0.4, sat)
    local accent = mix(c.primary, c.button, smooth(0.42, 0.6, sat))
    local k = math.min(1, hi / 0.95)
    res = mix(res, { accent[1] * k, accent[2] * k, accent[3] * k }, w)
  end
  return res
end

local f = assert(io.open(out .. ".tmp", "w"))
f:write("LUT_3D_SIZE ", N, "\n")
for b = 0, N - 1 do
  for g = 0, N - 1 do
    for r = 0, N - 1 do
      local m = map(r / (N - 1), g / (N - 1), b / (N - 1))
      f:write(string.format("%.5f %.5f %.5f\n", m[1], m[2], m[3]))
    end
  end
end
f:close()
os.rename(out .. ".tmp", out)
