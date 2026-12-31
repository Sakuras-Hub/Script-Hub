-- SakuraHubUI 1.4.5
-- local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Sakuras-Hub/Script-Hub/refs/heads/main/SakuraHubUI.lua"))()
-- local win = UI:CreateWindow({ Title = "Sakura's Hub" })
-- local tab = win:CreateTab("Home")
-- tab:CreateToggle({ Name = "Auto Farm", Flag = "autoFarm", Callback = print })

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local LP = Players.LocalPlayer

local Lib = {
  Name = "SakuraHubUI",
  Version = "1.4.5",
}
getgenv().SakuraHubUI = Lib

local THEMES = {
  dark = {
    bg = Color3.fromRGB(6, 6, 13),
    surface = Color3.fromRGB(23, 19, 38),
    surface2 = Color3.fromRGB(30, 24, 48),
    surface3 = Color3.fromRGB(42, 33, 69),
    text = Color3.fromRGB(232, 234, 246),
    muted = Color3.fromRGB(158, 148, 192),
    muted2 = Color3.fromRGB(130, 119, 166),
    accent = Color3.fromRGB(255, 95, 175),
    accentText = Color3.fromRGB(255, 158, 196),
    pink = Color3.fromRGB(255, 183, 197),
    purple = Color3.fromRGB(185, 140, 255),
    ok = Color3.fromRGB(62, 207, 142),
    warn = Color3.fromRGB(255, 184, 107),
    error = Color3.fromRGB(255, 107, 129),
    onAccent = Color3.fromRGB(23, 18, 38),
    border = Color3.fromRGB(158, 148, 192),
    borderHover = Color3.fromRGB(255, 158, 196),
    grad = {
      Color3.fromRGB(255, 209, 220),
      Color3.fromRGB(255, 158, 196),
      Color3.fromRGB(255, 95, 175),
      Color3.fromRGB(185, 140, 255),
    },
    cardTransparency = 0.08,
  },
  light = {
    bg = Color3.fromRGB(227, 223, 235),
    surface = Color3.fromRGB(239, 236, 246),
    surface2 = Color3.fromRGB(231, 227, 240),
    surface3 = Color3.fromRGB(219, 213, 232),
    text = Color3.fromRGB(23, 18, 38),
    muted = Color3.fromRGB(87, 80, 109),
    muted2 = Color3.fromRGB(125, 116, 149),
    accent = Color3.fromRGB(208, 31, 122),
    accentText = Color3.fromRGB(168, 17, 95),
    pink = Color3.fromRGB(224, 80, 143),
    purple = Color3.fromRGB(116, 54, 204),
    ok = Color3.fromRGB(62, 207, 142),
    warn = Color3.fromRGB(255, 184, 107),
    error = Color3.fromRGB(255, 107, 129),
    onAccent = Color3.fromRGB(255, 255, 255),
    border = Color3.fromRGB(24, 18, 40),
    borderHover = Color3.fromRGB(24, 18, 40),
    grad = {
      Color3.fromRGB(224, 80, 143),
      Color3.fromRGB(208, 31, 122),
      Color3.fromRGB(155, 63, 208),
    },
    cardTransparency = 0.10,
  },
  midnight = {
    bg = Color3.fromRGB(5, 8, 22),
    surface = Color3.fromRGB(15, 21, 41),
    surface2 = Color3.fromRGB(21, 28, 52),
    surface3 = Color3.fromRGB(30, 39, 69),
    text = Color3.fromRGB(230, 235, 255),
    muted = Color3.fromRGB(140, 151, 189),
    muted2 = Color3.fromRGB(107, 119, 158),
    accent = Color3.fromRGB(91, 140, 255),
    accentText = Color3.fromRGB(143, 176, 255),
    pink = Color3.fromRGB(143, 176, 255),
    purple = Color3.fromRGB(155, 123, 255),
    ok = Color3.fromRGB(62, 207, 142),
    warn = Color3.fromRGB(255, 184, 107),
    error = Color3.fromRGB(255, 107, 129),
    onAccent = Color3.fromRGB(10, 15, 30),
    border = Color3.fromRGB(140, 151, 189),
    borderHover = Color3.fromRGB(143, 176, 255),
    grad = {
      Color3.fromRGB(159, 193, 255),
      Color3.fromRGB(109, 155, 255),
      Color3.fromRGB(91, 140, 255),
      Color3.fromRGB(155, 123, 255),
    },
    cardTransparency = 0.08,
  },
  ocean = {
    bg = Color3.fromRGB(3, 18, 26),
    surface = Color3.fromRGB(10, 31, 43),
    surface2 = Color3.fromRGB(15, 42, 56),
    surface3 = Color3.fromRGB(22, 58, 76),
    text = Color3.fromRGB(226, 246, 255),
    muted = Color3.fromRGB(134, 179, 196),
    muted2 = Color3.fromRGB(98, 142, 159),
    accent = Color3.fromRGB(25, 182, 217),
    accentText = Color3.fromRGB(99, 217, 242),
    pink = Color3.fromRGB(99, 217, 242),
    purple = Color3.fromRGB(79, 156, 255),
    ok = Color3.fromRGB(62, 207, 142),
    warn = Color3.fromRGB(255, 184, 107),
    error = Color3.fromRGB(255, 107, 129),
    onAccent = Color3.fromRGB(4, 20, 27),
    border = Color3.fromRGB(134, 179, 196),
    borderHover = Color3.fromRGB(99, 217, 242),
    grad = {
      Color3.fromRGB(155, 232, 255),
      Color3.fromRGB(67, 205, 235),
      Color3.fromRGB(25, 182, 217),
      Color3.fromRGB(79, 156, 255),
    },
    cardTransparency = 0.08,
  },
  purple = {
    bg = Color3.fromRGB(12, 6, 24),
    surface = Color3.fromRGB(26, 16, 48),
    surface2 = Color3.fromRGB(34, 21, 64),
    surface3 = Color3.fromRGB(47, 31, 87),
    text = Color3.fromRGB(239, 232, 255),
    muted = Color3.fromRGB(169, 156, 209),
    muted2 = Color3.fromRGB(132, 119, 173),
    accent = Color3.fromRGB(162, 89, 255),
    accentText = Color3.fromRGB(199, 155, 255),
    pink = Color3.fromRGB(199, 155, 255),
    purple = Color3.fromRGB(125, 92, 255),
    ok = Color3.fromRGB(62, 207, 142),
    warn = Color3.fromRGB(255, 184, 107),
    error = Color3.fromRGB(255, 107, 129),
    onAccent = Color3.fromRGB(21, 10, 38),
    border = Color3.fromRGB(169, 156, 209),
    borderHover = Color3.fromRGB(199, 155, 255),
    grad = {
      Color3.fromRGB(224, 199, 255),
      Color3.fromRGB(199, 155, 255),
      Color3.fromRGB(162, 89, 255),
      Color3.fromRGB(125, 92, 255),
    },
    cardTransparency = 0.08,
  },
  red = {
    bg = Color3.fromRGB(18, 5, 8),
    surface = Color3.fromRGB(35, 16, 21),
    surface2 = Color3.fromRGB(45, 21, 28),
    surface3 = Color3.fromRGB(61, 30, 39),
    text = Color3.fromRGB(255, 233, 236),
    muted = Color3.fromRGB(199, 154, 163),
    muted2 = Color3.fromRGB(158, 111, 121),
    accent = Color3.fromRGB(255, 77, 94),
    accentText = Color3.fromRGB(255, 143, 155),
    pink = Color3.fromRGB(255, 143, 155),
    purple = Color3.fromRGB(255, 122, 89),
    ok = Color3.fromRGB(62, 207, 142),
    warn = Color3.fromRGB(255, 184, 107),
    error = Color3.fromRGB(255, 107, 129),
    onAccent = Color3.fromRGB(28, 7, 11),
    border = Color3.fromRGB(199, 154, 163),
    borderHover = Color3.fromRGB(255, 143, 155),
    grad = {
      Color3.fromRGB(255, 194, 200),
      Color3.fromRGB(255, 143, 155),
      Color3.fromRGB(255, 77, 94),
      Color3.fromRGB(255, 122, 89),
    },
    cardTransparency = 0.08,
  },
  emerald = {
    bg = Color3.fromRGB(4, 18, 12),
    surface = Color3.fromRGB(12, 34, 24),
    surface2 = Color3.fromRGB(17, 45, 32),
    surface3 = Color3.fromRGB(24, 61, 44),
    text = Color3.fromRGB(227, 255, 240),
    muted = Color3.fromRGB(143, 192, 164),
    muted2 = Color3.fromRGB(103, 152, 126),
    accent = Color3.fromRGB(46, 204, 128),
    accentText = Color3.fromRGB(111, 230, 171),
    pink = Color3.fromRGB(111, 230, 171),
    purple = Color3.fromRGB(56, 189, 248),
    ok = Color3.fromRGB(62, 207, 142),
    warn = Color3.fromRGB(255, 184, 107),
    error = Color3.fromRGB(255, 107, 129),
    onAccent = Color3.fromRGB(5, 22, 14),
    border = Color3.fromRGB(143, 192, 164),
    borderHover = Color3.fromRGB(111, 230, 171),
    grad = {
      Color3.fromRGB(181, 245, 211),
      Color3.fromRGB(111, 230, 171),
      Color3.fromRGB(46, 204, 128),
      Color3.fromRGB(56, 189, 248),
    },
    cardTransparency = 0.08,
  },
  rose = {
    bg = Color3.fromRGB(21, 7, 16),
    surface = Color3.fromRGB(39, 16, 32),
    surface2 = Color3.fromRGB(51, 21, 43),
    surface3 = Color3.fromRGB(69, 28, 58),
    text = Color3.fromRGB(255, 233, 246),
    muted = Color3.fromRGB(207, 160, 189),
    muted2 = Color3.fromRGB(165, 115, 147),
    accent = Color3.fromRGB(255, 95, 162),
    accentText = Color3.fromRGB(255, 156, 197),
    pink = Color3.fromRGB(255, 183, 209),
    purple = Color3.fromRGB(217, 140, 255),
    ok = Color3.fromRGB(62, 207, 142),
    warn = Color3.fromRGB(255, 184, 107),
    error = Color3.fromRGB(255, 107, 129),
    onAccent = Color3.fromRGB(31, 8, 22),
    border = Color3.fromRGB(207, 160, 189),
    borderHover = Color3.fromRGB(255, 156, 197),
    grad = {
      Color3.fromRGB(255, 209, 228),
      Color3.fromRGB(255, 156, 197),
      Color3.fromRGB(255, 95, 162),
      Color3.fromRGB(217, 140, 255),
    },
    cardTransparency = 0.08,
  },
}
Lib.Themes = THEMES
local THEME_ORDER = { "dark", "light", "midnight", "ocean", "purple", "red", "emerald", "rose" }
local THEME_LABELS = {
  dark = "Dark", light = "Light", midnight = "Midnight", ocean = "Ocean",
  purple = "Purple", red = "Red", emerald = "Emerald", rose = "Rose",
}

local P = THEMES.dark
local themeName = "dark"
local accentOverride = nil
local allPainters = {}
local windows = {}

local function buildPalette()
  local base = THEMES[themeName] or THEMES.dark
  local p = {}
  for k, v in pairs(base) do p[k] = v end
  local c = accentOverride
  if not c then return p end
  local h, s, val = Color3.toHSV(c)
  local lum = 0.299 * c.R + 0.587 * c.G + 0.114 * c.B
  p.accent = c
  p.accentText = Color3.fromHSV(h, math.max(0, s * 0.66), math.min(1, val * 1.16 + 0.04))
  p.pink = Color3.fromHSV(h, math.max(0, s * 0.5), 1)
  p.purple = Color3.fromHSV((h + 0.11) % 1, math.max(0.3, s * 0.75), math.min(1, val + 0.08))
  p.onAccent = (lum > 0.5) and Color3.fromRGB(20, 16, 30) or Color3.fromRGB(255, 255, 255)
  p.borderHover = p.accentText
  p.grad = { Color3.fromHSV(h, math.max(0, s * 0.32), 1), p.accentText, c, p.purple }
  return p
end
local function refreshPalette()
  P = buildPalette()
  for _, w in ipairs(windows) do
    if not w.destroyed and w.bgMode == "ascii" then
      P.cardTransparency = 0
      break
    end
  end
end

local function fontOr(name, fallback)
  local ok, f = pcall(function() return Enum.Font[name] end)
  if ok and f then return f end
  return fallback
end
local FONT_DEFS = {
  Gotham = { "Gotham", "GothamMedium", "GothamBold" },
  SourceSans = { "SourceSans", "SourceSansSemibold", "SourceSansBold" },
  Roboto = { "Roboto", "Roboto", "Roboto" },
  BuilderSans = { "BuilderSans", "BuilderSansMedium", "BuilderSansBold" },
  Ubuntu = { "Ubuntu", "Ubuntu", "Ubuntu" },
  Mono = { "RobotoMono", "RobotoMono", "RobotoMono" },
}
local FONT_ORDER = { "Gotham", "SourceSans", "Roboto", "BuilderSans", "Ubuntu", "Mono" }
Lib.Fonts = FONT_ORDER
local F = {
  reg = Enum.Font.Gotham,
  med = Enum.Font.GothamMedium,
  bold = Enum.Font.GothamBold,
  name = "Gotham",
}
local function fontSet(name)
  local d = FONT_DEFS[name] or FONT_DEFS.Gotham
  return {
    reg = fontOr(d[1], Enum.Font.Gotham),
    med = fontOr(d[2], Enum.Font.GothamMedium),
    bold = fontOr(d[3], Enum.Font.GothamBold),
  }
end
local function applyFont(name)
  if not FONT_DEFS[name] then name = "Gotham" end
  local old = { reg = F.reg, med = F.med, bold = F.bold }
  local new = fontSet(name)
  F.reg, F.med, F.bold, F.name = new.reg, new.med, new.bold, name
  if old.reg == new.reg and old.med == new.med and old.bold == new.bold then return end
  for _, w in ipairs(windows) do
    if not w.destroyed and w.gui then
      pcall(function()
        for _, d in ipairs(w.gui:GetDescendants()) do
          if (d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox")) and d.Name ~= "AsciiText" and d.Name ~= "AsciiWash" then
            local f = d.Font
            if f == old.reg then d.Font = new.reg
            elseif f == old.med then d.Font = new.med
            elseif f == old.bold then d.Font = new.bold end
          end
        end
      end)
    end
  end
end

local function new(class, props, parent)
  local o = Instance.new(class)
  for k, v in pairs(props or {}) do o[k] = v end
  if parent then o.Parent = parent end
  return o
end

local function corner(obj, radius)
  return new("UICorner", { CornerRadius = radius or UDim.new(0, 12) }, obj)
end

local function stroke(obj, color, thick, trans)
  return new("UIStroke", {
    Color = color or P.border,
    Thickness = thick or 1,
    Transparency = trans or 0.84,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
  }, obj)
end

local function tw(obj, time, props)
  local t = TweenService:Create(obj, TweenInfo.new(time or 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
  t:Play()
  return t
end

local function gradSeq(colors)
  local keys = {}
  for i, c in ipairs(colors) do
    local of = (#colors > 1) and (i - 1) / (#colors - 1) or 0
    keys[#keys + 1] = ColorSequenceKeypoint.new(of, c)
  end
  return ColorSequence.new(keys)
end

local function hexColor(c)
  return string.format("#%02x%02x%02x", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
end

local function parseColor(v)
  if typeof(v) == "Color3" then return v end
  if type(v) == "string" then
    local s = string.lower(v)
    if string.sub(s, 1, 1) == "#" then s = string.sub(s, 2) end
    if #s == 3 then s = string.gsub(s, "(.)", "%1%1") end
    if #s == 6 and not string.find(s, "[^%x]") then
      return Color3.fromRGB(tonumber(string.sub(s, 1, 2), 16), tonumber(string.sub(s, 3, 4), 16), tonumber(string.sub(s, 5, 6), 16))
    end
    return nil
  end
  if type(v) == "table" then
    local r, g, b = tonumber(v[1] or v.r), tonumber(v[2] or v.g), tonumber(v[3] or v.b)
    if not (r and g and b) then return nil end
    if r > 1 or g > 1 or b > 1 then r, g, b = r / 255, g / 255, b / 255 end
    return Color3.new(clamp(r, 0, 1), clamp(g, 0, 1), clamp(b, 0, 1))
  end
  return nil
end

local function richText(s)
  s = tostring(s or "")
  s = string.gsub(s, "&", "&amp;")
  s = string.gsub(s, "<", "&lt;")
  s = string.gsub(s, ">", "&gt;")
  return s
end

local function clamp(v, a, b)
  if v < a then return a end
  if v > b then return b end
  return v
end

local function fmtValue(v)
  if math.abs(v - math.floor(v + 0.5)) < 0.0001 then return tostring(math.floor(v + 0.5)) end
  return string.format("%.2f", v)
end

local ERR_LOG = "SakuraUI_errors.log"
local function logError(context, err)
  local line = os.date("[%Y-%m-%d %H:%M:%S] ") .. tostring(context or "error") .. ": " .. tostring(err) .. "\n"
  pcall(function()
    if type(readfile) == "function" and type(writefile) == "function" then
      local old = ""
      local ok, r = pcall(readfile, ERR_LOG)
      if ok and type(r) == "string" then old = r end
      if #old > 24000 then old = string.sub(old, -14000) end
      writefile(ERR_LOG, old .. line)
    elseif type(appendfile) == "function" then
      appendfile(ERR_LOG, line)
    elseif type(writefile) == "function" then
      writefile(ERR_LOG, line)
    end
  end)
  warn("[SakuraHubUI] " .. tostring(context or "error") .. ": " .. tostring(err))
end

local function safeCall(fn, ...)
  if type(fn) ~= "function" then return end
  local ok, err = pcall(fn, ...)
  if not ok then
    logError("callback", err)
  end
end

local function guard(context, fn, ...)
  local res = table.pack(pcall(fn, ...))
  if not res[1] then
    logError(context, res[2])
    return nil
  end
  return table.unpack(res, 2, res.n)
end

local function paint(win, fn)
  allPainters[#allPainters + 1] = { win = win, fn = fn }
end

local function applyPainters()
  local i = 1
  while i <= #allPainters do
    local p = allPainters[i]
    if p.win.destroyed then
      table.remove(allPainters, i)
    else
      if pcall(p.fn) then
        i = i + 1
      else
        table.remove(allPainters, i)
      end
    end
  end
end

local function initialFlag(win, o, default)
  local v = default
  if o.Flag then
    local sv = win.flags[o.Flag]
    if sv ~= nil and type(sv) == type(default) then
      v = sv
    elseif sv == nil and default ~= nil then
      if type(default) == "table" then
        local c = {}
        for i, x in ipairs(default) do c[i] = x end
        win.flags[o.Flag] = c
      else
        win.flags[o.Flag] = default
      end
    end
  end
  return v
end

local function storeFlag(win, o, value)
  if o.Flag then
    win.flags[o.Flag] = value
    win:Save()
  end
end

local A_newState, A_frame, A_setCtl = (function()
local PI2=6.283185
local function Ah(i,k) local s=math.sin(i*127.1+k*311.7)*43758.5453 return s-math.floor(s) end
local function Amod(a,n) return a-math.floor(a/n)*n end
local function Acl(v,a,b) if v<a then return a elseif v>b then return b end return v end
local function Asm(x) x=Acl(x,0,1) return x*x*(3-2*x) end
local function Asgn(v) if v<0 then return -1 end return 1 end
local mfloor=math.floor
local msqrt=math.sqrt

local A_ctl=nil
local function A_slice()
  local c=A_ctl
  if not c then return true end
  if c.aborted then return false end
  local now=os.clock()
  if now-c.t<c.budget then return true end
  c.work=c.work+(now-c.t)
  c.slices=(c.slices or 0)+1
  task.wait()
  c.t=os.clock()
  local stop=c.stop
  if stop and stop() then c.aborted=true return false end
  return true
end

local RAMP=" .,:;+*oxO%#&"
local GLYPH_IDX={}
for gi=0,563 do
  local gl=gi*0.5
  local gv=2+math.floor((gl/256)^0.7*11)
  if gv>12 then gv=12 end
  GLYPH_IDX[gi]=gv
end
local GLYPH={}
for idx=2,12 do
  local ch=RAMP:sub(idx+1,idx+1)
  if ch=="&" then ch="&amp;" end
  GLYPH[idx]=ch
end

local DEF_HAZE={150,70,130}
local DEF_GLOW={255,150,60}
local DEF_GATE={196,38,40}
local DEF_LEAF={255,158,196}
local PAL_NIGHT={
  paper={6,6,13}, fog={50,24,70},
  sky={{5,5,12},{26,11,43}},
  ground={{90,44,102},{52,25,74},{13,7,22}},
  stone={128,98,164}, lane={{84,64,110},{42,29,62}}, seam={8,4,18,0.6},
  pinks={{255,183,197},{255,158,196},{255,95,175},{255,209,220},{214,80,150}},
  blooms={{170,134,144},{164,120,136},{160,104,132},{176,150,160},{160,62,112}},
  petalSite={{255,209,220},{255,183,197},{255,158,196},{255,95,175}},
  eyeSite={185,140,255}, bloomShade={28,6,28}, bloomEye={52,10,40},
  canopy={92,34,92}, trunk={48,20,36}, twig={34,14,28},
}
local PAL_DAY={
  paper={241,236,246}, fog={226,214,238},
  sky={{169,194,238},{217,208,240}},
  ground={{195,166,207},{220,203,226},{241,236,246}},
  stone={146,116,172}, lane={{187,163,205},{151,126,178}}, seam={84,56,112,0.55},
  pinks={{240,140,182},{224,80,143},{208,31,122},{250,180,210},{168,17,95}},
  blooms={{255,186,216},{240,120,170},{224,80,143},{255,214,232},{208,31,122}},
  petalSite={{255,170,205},{240,120,170},{224,80,143},{208,31,122}},
  eyeSite={155,63,208}, bloomShade={190,84,136}, bloomEye={146,32,92},
  canopy={192,84,142}, trunk={96,56,70}, twig={110,70,90},
}
local FOG=PAL_NIGHT.fog

local OUT_TAG={}
local function tagFor(kr,kg,kb)
  local kk=kr*64+kg*8+kb
  local t=OUT_TAG[kk]
  if not t then
    local r=kr*64+32 if r>255 then r=255 end
    local g=kg*64+32 if g>255 then g=255 end
    local b=kb*64+32 if b>255 then b=255 end
    t=string.format('<font color="#%02X%02X%02X">',r,g,b)
    OUT_TAG[kk]=t
  end
  return t,kk
end

local WASH_L=24
local WASH_Q=WASH_L/255
local WASH_STEP=255/WASH_L
local WASH_MAX=WASH_L-1
local WASH_KK=WASH_L*WASH_L
local WASH_TAG={}
local function washTag(kr,kg,kb)
  local kk=kr*WASH_KK+kg*WASH_L+kb
  local t=WASH_TAG[kk]
  if not t then
    local r=mfloor((kr+0.5)*WASH_STEP) if r>255 then r=255 end
    local g=mfloor((kg+0.5)*WASH_STEP) if g>255 then g=255 end
    local b=mfloor((kb+0.5)*WASH_STEP) if b>255 then b=255 end
    t=string.format('<font color="#%02X%02X%02X">',r,g,b)
    WASH_TAG[kk]=t
  end
  return t
end

local FOGK={}
for i=0,256 do FOGK[i+1]=(i/256)^0.85 end
local function mix3(r,g,b,z,fk)
  local k=z*(fk or 1)/30
  if k<=0 then return r,g,b end
  if k>=1 then k=1 else k=FOGK[mfloor(k*256)+1] end
  return r+(FOG[1]-r)*k,g+(FOG[2]-g)*k,b+(FOG[3]-b)*k
end

local STARS={}
for i=0,69 do STARS[i+1]={Ah(i,11),Ah(i,12)*0.5,Ah(i,13)} end

local GPET={}
for i=0,1599 do
  local x=(Ah(i,21)-0.5)*44
  GPET[i+1]={sgn=Asgn(x),z=Ah(i,22)*34-2,c=math.floor(Ah(i,23)*5)+1,h9=Ah(i,9)^2*5}
end

local PET={}
for r=0,259 do
  PET[r+1]={x=(Ah(r,1)-0.5)*14,y=-3.8+Ah(r,2)*5,z=Ah(r,3)*26,ph=Ah(r,4)*6.28,v=0.004+Ah(r,8)*0.006,h500=Ah(r,500)}
end

local VEIN={}
for v=0,5 do
  local t={}
  for i=0,24 do
    for j=0,24 do
      local ax=i*0.36267+v
      local ay=j*0.35533-0.7*v
      t[i*25+j+1]=(math.sin(ax)*math.sin(ay)>0.45) and 1 or 0
    end
  end
  VEIN[v+1]=t
end

local function mkCluster(X,Y,r,seed,detail)
  local cl={X=X,Y=Y,r=r,seed=seed,detail=detail,v=seed%6+1,dots={},clump={}}
  for k=0,15 do
    cl.dots[k+1]={ox=(Ah(seed,k+1)-0.5)*r*2,oy=(Ah(seed,k+9)-0.5)*r*1.7,ci=math.floor(Ah(seed,k+20)*5)+1,rr=r*(0.13+Ah(seed,k+30)*0.17)}
  end
  for k=0,7 do
    local ang=Ah(seed,k+301)*PI2
    local rad=math.sqrt(Ah(seed,k+311))
    cl.clump[k+1]={dx=math.cos(ang)*rad*r*0.95,dy=math.sin(ang)*rad*r*0.78,ci=math.floor(Ah(seed,k+321)*5)+1,sz=r*(0.15+Ah(seed,k+331)*0.14)}
  end
  return cl
end

local LTREE={}
for i3=0,15 do
  for _,s in ipairs({-1,1}) do
    local i=i3*2+(s>0 and 1 or 0)
    local x0=s*(3.3+Ah(i,7)*1.6)
    local t={i=i,s=s,x0=x0,canopy={},branches={},clusters={},twigs={}}
    for c=0,5 do
      local X=s*(0.9+Ah(i,c+90)*2)
      local Y=-2.8-Ah(i,c+95)*1
      local r=0.8+Ah(i,c+100)*0.6
      t.canopy[c+1]=mkCluster(X,Y,r,i*9+c,true)
    end
    for b=0,2 do
      local ex=x0-s*(1+b*0.7+Ah(i,b+3))
      local ey=-1.9-b*0.65-Ah(i,b+5)*0.5
      t.branches[b+1]={ax=x0,ay=-0.7-b*0.4,cx=x0-s*0.3,cy=ey-0.3,bx=ex,by=ey,w=0.11-b*0.02}
    end
    for j=0,14 do
      local X=x0-s*(Ah(i,j+10)*2.6-0.5)
      local Y=-1.2-Ah(i,j+30)*2.3
      local r=0.45+Ah(i,j+50)*0.4
      t.clusters[j+1]=mkCluster(X,Y,r,i*31+j,Ah(i,j+120)>0.22)
    end
    for k=0,3 do
      local tx0=x0-s*Ah(i,k+80)*3
      local ty0=-1.5-Ah(i,k+84)*2.3
      t.twigs[k+1]={x0=tx0,y0=ty0,dx=-s*(0.5+Ah(i,k+88)),dy=-0.3-Ah(i,k+92)*0.7}
    end
    t.lan=Ah(i,50)>0.4
    t.lanX=s*2.3
    t.lanY=-0.35-Ah(i,51)*0.3
    LTREE[i]=t
  end
end

local LBUSH={}
for i4=0,8 do
  for _,s in ipairs({-1,1}) do
    local plus=s>0 and 1 or 0
    local i=950+i4*2+plus
    local vx=s*(2.1+Ah(i4*2+plus,721)*0.7)
    local R=0.8+Ah(i4+s,722)*0.25
    local b={i=i,vx=vx,R=R,dots={}}
    for k=0,55 do
      local ii=i+k
      local ang=Ah(ii,801)*math.pi
      local rad=math.sqrt(Ah(ii,802))*R
      local bud=Ah(ii,803)<0.25
      b.dots[k+1]={dx=math.cos(ang)*rad*1.15,dy=-R*0.22-math.sin(ang)*rad*0.78,bud=bud,ddf=(bud and 0.2 or 0.4)*(0.8+Ah(ii,804)*0.6),fidx=(ii%8),rot=Ah(ii,805)*PI2}
    end
    LBUSH[#LBUSH+1]=b
  end
end

local A_TS=game:GetService("TextService")
local A_ADV={}
local function A_textAdv(size,ch)
  local key=size..ch
  local v=A_ADV[key]
  if v then return v end
  local ok,sz=pcall(function() return A_TS:GetTextSize(string.rep(ch,40),size,Enum.Font.RobotoMono,Vector2.new(100000,100000)) end)
  if ok and sz and sz.X and sz.X>0 then v=sz.X/40 end
  A_ADV[key]=v
  return v
end

local function A_newState(wpx,hpx,adv,lh,prev)
  local st={}
  st.cols=math.max(40,math.floor((wpx-6)/adv))
  st.rows=math.max(24,math.floor((hpx-4)/lh))
  st.asp=lh/adv
  st.wpx=wpx
  st.gadv=adv
  st.lh=lh
  local wts=lh
  st.wts=wts
  st.badv=A_textAdv(wts,"█") or wts*0.65
  st.wcols=math.max(10,math.floor(wpx/st.badv))
  st.wrows=st.rows
  st.wcol={}
  for c=1,st.wcols do
    local g=mfloor((c-0.5)*st.badv/adv)+1
    if g<1 then g=1 elseif g>st.cols then g=st.cols end
    st.wcol[c]=g
  end
  st.wrowK={}
  local cols,rows,asp=st.cols,st.rows,st.asp
  st.VH=rows*asp
  local portrait=(cols*adv)/(rows*lh)<0.8
  st.S=portrait and cols*1.75 or math.min(st.VH*0.85,cols*1.35)
  st.cx=cols/2
  st.cy=st.VH*(portrait and 0.5 or 0.52)
  local n=cols*rows
  st.R={}
  st.G={}
  st.B={}
  for i=1,n do st.R[i]=0 st.G[i]=0 st.B[i]=0 end
  st.noise={}
  st.sh1={}
  st.sh05={}
  st.dsh1={}
  st.dsh05={}
  st.glr={}
  st.glg={}
  st.glb={}
  st.gday={}
  for i=0,n-1 do
    local nz=Ah(i,77)
    st.noise[i+1]=nz
    local s1=0.45+1.70*nz
    st.sh1[i+1]=s1
    st.sh05[i+1]=s1*0.55
    st.dsh1[i+1]=0.72+0.46*nz
    st.dsh05[i+1]=(0.72+0.46*nz)*0.7
    local ga=1.8+0.4*nz
    st.glr[i+1]=0.3*ga
    st.glg[i+1]=0.59*ga
    st.glb[i+1]=0.11*ga
    st.gday[i+1]=236*ga
  end
  st.xs={}
  st.boost=1.1
  st.tA=0
  st.petX={}
  st.petY={}
  for r=1,#PET do st.petX[r]=PET[r].x st.petY[r]=PET[r].y end
  st.cam=-1.7
  if prev then
    st.cam=prev.cam or st.cam
    st.boost=(prev.boost or 0)*0.5
    st.tA=prev.tA or 0
    for r=1,#PET do
      if prev.petX and prev.petX[r] then st.petX[r]=prev.petX[r] end
      if prev.petY and prev.petY[r] then st.petY[r]=prev.petY[r] end
    end
  end
  st.items={}
  return st
end

local function disc(st,px,py,rad,cr,cg,cb,alpha)
  if rad<=0.05 or alpha<=0.004 then return end
  local cols,rows,asp,VH=st.cols,st.rows,st.asp,st.VH
  if px+rad<0 or px-rad>cols or py+rad<0 or py-rad>VH then return end
  if rad<0.5 then
    local col=mfloor(px+0.5)
    local row=mfloor(py/asp+0.5)
    if col<1 or col>cols or row<1 or row>rows then return end
    local i=(row-1)*cols+col
    local a=alpha*(3.14159*rad*rad+0.08)
    if a>1 then a=1 end
    local na=1-a
    local R,G,B=st.R,st.G,st.B
    R[i]=R[i]*na+cr*a
    G[i]=G[i]*na+cg*a
    B[i]=B[i]*na+cb*a
    return
  end
  local R,G,B=st.R,st.G,st.B
  local r0=math.ceil((py-rad)/asp+0.5) if r0<1 then r0=1 end
  local r1=math.floor((py+rad)/asp+0.5) if r1>rows then r1=rows end
  local c0=math.ceil(px-rad+0.5) if c0<1 then c0=1 end
  local c1=math.floor(px+rad+0.5) if c1>cols then c1=cols end
  local lim=(rad+0.5)*(rad+0.5)
  if rad<1 then
    for row=r0,r1 do
      local yc=(row-0.5)*asp
      local dy=yc-py
      local dy2=dy*dy
      local base=(row-1)*cols
      for col=c0,c1 do
        local dx=(col-0.5)-px
        local d2=dx*dx+dy2
        if d2<lim then
          local cov=rad-math.sqrt(d2)+0.5
          if cov>1 then cov=1 end
          if cov>0 then
            local i=base+col
            local a=alpha*cov
            local na=1-a
            R[i]=R[i]*na+cr*a
            G[i]=G[i]*na+cg*a
            B[i]=B[i]*na+cb*a
          end
        end
      end
    end
    return
  end
  local inv=1/(2*rad)
  local limIn=lim-2*rad
  local crA,cgA,cbA=cr*alpha,cg*alpha,cb*alpha
  local naA=1-alpha
  for row=r0,r1 do
    local yc=(row-0.5)*asp
    local dy=yc-py
    local dy2=dy*dy
    if dy2<lim then
      local base=(row-1)*cols
      local xo=msqrt(lim-dy2)
      local ca=math.ceil(px-xo+0.5) if ca<1 then ca=1 end
      local cbx=math.floor(px+xo+0.5) if cbx>cols then cbx=cols end
      if ca<=cbx then
        local ia,ib=1,0
        if dy2<=limIn then
          local xi=msqrt(limIn-dy2)
          ia=math.ceil(px-xi+0.5) if ia<ca then ia=ca end
          ib=math.floor(px+xi+0.5) if ib>cbx then ib=cbx end
        end
        for col=ca,ia-1 do
          local dx=(col-0.5)-px
          local cov=(lim-(dx*dx+dy2))*inv
          if cov>0 then
            if cov>1 then cov=1 end
            local i=base+col
            local a=alpha*cov
            local na=1-a
            R[i]=R[i]*na+cr*a
            G[i]=G[i]*na+cg*a
            B[i]=B[i]*na+cb*a
          end
        end
        if ia<=ib then
          for col=ia,ib do
            local i=base+col
            R[i]=R[i]*naA+crA
            G[i]=G[i]*naA+cgA
            B[i]=B[i]*naA+cbA
          end
        end
        local eb=ib
        if eb<ia then eb=ia-1 end
        for col=eb+1,cbx do
          local dx=(col-0.5)-px
          local cov=(lim-(dx*dx+dy2))*inv
          if cov>0 then
            if cov>1 then cov=1 end
            local i=base+col
            local a=alpha*cov
            local na=1-a
            R[i]=R[i]*na+cr*a
            G[i]=G[i]*na+cg*a
            B[i]=B[i]*na+cb*a
          end
        end
      end
    end
  end
end

local function ellipse(st,px,py,rx,ry,cr,cg,cb,alpha,grain)
  if rx<=0.05 or ry<=0.05 or alpha<=0.004 then return end
  local cols,rows,asp,VH=st.cols,st.rows,st.asp,st.VH
  if px+rx<0 or px-rx>cols or py+ry<0 or py-ry>VH then return end
  local R,G,B,NZ=st.R,st.G,st.B,st.noise
  local mn=rx if ry<mn then mn=ry end
  local r0=math.ceil((py-ry)/asp+0.5) if r0<1 then r0=1 end
  local r1=math.floor((py+ry)/asp+0.5) if r1>rows then r1=rows end
  local c0=math.ceil(px-rx+0.5) if c0<1 then c0=1 end
  local c1=math.floor(px+rx+0.5) if c1>cols then c1=cols end
  for row=r0,r1 do
    local yc=(row-0.5)*asp
    local dy=(yc-py)/ry
    local base=(row-1)*cols
    for col=c0,c1 do
      local dx=((col-0.5)-px)/rx
      local d=math.sqrt(dx*dx+dy*dy)
      local cov=(1-d)*mn+0.5
      if cov>1 then cov=1 end
      if cov>0 then
        local i=base+col
        local a=alpha*cov
        local na=1-a
        local gr=1
        if grain then gr=1+grain*(NZ[i]-0.5) end
        R[i]=R[i]*na+cr*gr*a
        G[i]=G[i]*na+cg*gr*a
        B[i]=B[i]*na+cb*gr*a
      end
    end
  end
end

local function rectFill(st,x0,y0,x1,y1,cr,cg,cb,alpha,grain)
  if alpha<=0.004 then return end
  if x1<x0 then x0,x1=x1,x0 end
  if y1<y0 then y0,y1=y1,y0 end
  local cols,rows,asp,VH=st.cols,st.rows,st.asp,st.VH
  if x1<=0 or y1<=0 or x0>=cols or y0>=VH then return end
  local c0=math.ceil(x0+0.5) if c0<1 then c0=1 end
  local c1=math.floor(x1+0.5) if c1>cols then c1=cols end
  local r0=math.ceil(y0/asp+0.5) if r0<1 then r0=1 end
  local r1=math.floor(y1/asp+0.5) if r1>rows then r1=rows end
  local R,G,B,NZ=st.R,st.G,st.B,st.noise
  for row=r0,r1 do
    local yA=(row-1)*asp
    local oy=math.min(y1,row*asp)-math.max(y0,yA)
    if oy>asp then oy=asp end
    if oy>0 then
      local ay=alpha*oy/asp
      local base=(row-1)*cols
      for col=c0,c1 do
        local ox=math.min(x1,col)-math.max(x0,col-1)
        if ox>1 then ox=1 end
        if ox>0 then
          local i=base+col
          local a=ay*ox
          local na=1-a
          local gr=1
          if grain then gr=1+grain*(NZ[i]-0.5) end
          R[i]=R[i]*na+cr*gr*a
          G[i]=G[i]*na+cg*gr*a
          B[i]=B[i]*na+cb*gr*a
        end
      end
    end
  end
end

local function polyFill(st,pts,cr,cg,cb,alpha,c2r,c2g,c2b,gy0,gy1,grain)
  if alpha<=0.004 then return end
  local cols,rows,asp,VH=st.cols,st.rows,st.asp,st.VH
  local n=#pts
  local miny,maxy=pts[1][2],pts[1][2]
  for k=2,n do local y=pts[k][2] if y<miny then miny=y end if y>maxy then maxy=y end end
  if maxy<=0 or miny>=VH then return end
  local r0=math.ceil(miny/asp+0.5) if r0<1 then r0=1 end
  local r1=math.floor(maxy/asp+0.5) if r1>rows then r1=rows end
  local R,G,B,NZ,XS=st.R,st.G,st.B,st.noise,st.xs
  local inv=0
  if c2r then inv=1/(gy1-gy0) end
  for row=r0,r1 do
    local yc=(row-0.5)*asp
    local m=0
    for k=1,n do
      local a=pts[k]
      local b=pts[k%n+1]
      local y1=a[2]
      local y2=b[2]
      if (y1<=yc and y2>yc) or (y2<=yc and y1>yc) then
        local x=a[1]+(yc-y1)*(b[1]-a[1])/(y2-y1)
        m=m+1
        XS[m]=x
      end
    end
    if m>=2 then
      local done=false
      while not done do
        done=true
        for k=1,m-1 do
          if XS[k]>XS[k+1] then XS[k],XS[k+1]=XS[k+1],XS[k] done=false end
        end
      end
      local rr,gg,bb=cr,cg,cb
      if c2r then
        local tt=(yc-gy0)*inv
        tt=Acl(tt,0,1)
        rr=cr+(c2r-cr)*tt
        gg=cg+(c2g-cg)*tt
        bb=cb+(c2b-cb)*tt
      end
      local base=(row-1)*cols
      local q=1
      while q<m do
        local xa,xb=XS[q],XS[q+1]
        q=q+2
        if xb>0 and xa<cols then
          local ca=math.ceil(xa+0.5) if ca<1 then ca=1 end
          local cbx=math.floor(xb+0.5) if cbx>cols then cbx=cols end
          for col=ca,cbx do
            local ox=math.min(xb,col)-math.max(xa,col-1)
            if ox>1 then ox=1 end
            if ox>0 then
              local i=base+col
              local a=alpha*ox
              local na=1-a
              local gr=1
              if grain then gr=1+grain*(NZ[i]-0.5) end
              R[i]=R[i]*na+rr*gr*a
              G[i]=G[i]*na+gg*gr*a
              B[i]=B[i]*na+bb*gr*a
            end
          end
        end
      end
    end
  end
end

local function hline(st,yc,x0,x1,thick,cr,cg,cb,alpha)
  if x1<x0 then x0,x1=x1,x0 end
  rectFill(st,x0,yc-thick*0.5,x1,yc+thick*0.5,cr,cg,cb,alpha)
end

local function vline(st,xc,y0,y1,thick,cr,cg,cb,alpha)
  if y1<y0 then y0,y1=y1,y0 end
  rectFill(st,xc-thick*0.5,y0,xc+thick*0.5,y1,cr,cg,cb,alpha)
end

local function radialBlend(st,px,py,R0,R1,cr,cg,cb,a0,a1)
  if R1<=0 then return end
  local cols,rows,asp,VH=st.cols,st.rows,st.asp,st.VH
  if px+R1<0 or px-R1>cols or py+R1<0 or py-R1>VH then return end
  local R,G,B=st.R,st.G,st.B
  local r0=math.ceil((py-R1)/asp+0.5) if r0<1 then r0=1 end
  local r1=math.floor((py+R1)/asp+0.5) if r1>rows then r1=rows end
  local c0=math.ceil(px-R1+0.5) if c0<1 then c0=1 end
  local c1=math.floor(px+R1+0.5) if c1>cols then c1=cols end
  local inv=1/(R1-R0)
  for row=r0,r1 do
    local yc=(row-0.5)*asp
    local dy=yc-py
    local base=(row-1)*cols
    for col=c0,c1 do
      local dx=(col-0.5)-px
      local d=math.sqrt(dx*dx+dy*dy)
      if d<R1 then
        local t=(d-R0)*inv
        if t<0 then t=0 elseif t>1 then t=1 end
        local a=a0+(a1-a0)*t
        if a>0.004 then
          local i=base+col
          local na=1-a
          R[i]=R[i]*na+cr*a
          G[i]=G[i]*na+cg*a
          B[i]=B[i]*na+cb*a
        end
      end
    end
  end
end

local function domeFill(st,px,py,rx,ry,c1r,c1g,c1b,c2r,c2g,c2b,c3r,c3g,c3b,alpha)
  if rx<=0.05 or ry<=0.05 or alpha<=0.004 then return end
  local cols,rows,asp,VH=st.cols,st.rows,st.asp,st.VH
  local lip=ry*0.18
  if px+rx<0 or px-rx>cols or py+ry<0 or py-ry>VH then return end
  local R,G,B=st.R,st.G,st.B
  local r0=math.ceil((py-ry)/asp+0.5) if r0<1 then r0=1 end
  local r1=math.floor((py+lip)/asp+0.5) if r1>rows then r1=rows end
  local c0=math.ceil(px-rx+0.5) if c0<1 then c0=1 end
  local c1=math.floor(px+rx+0.5) if c1>cols then c1=cols end
  local gir=ry*0.1
  local gcy=py-ry*0.35
  local gout=rx
  if ry>gout then gout=ry end
  local ginv=1/(gout-gir)
  for row=r0,r1 do
    local yc=(row-0.5)*asp
    local dyr=(yc-py)/ry
    local gyc=yc-gcy
    local base=(row-1)*cols
    for col=c0,c1 do
      local dx=((col-0.5)-px)/rx
      local cov
      if dyr<=0 then
        local d=math.sqrt(dx*dx+dyr*dyr)
        cov=(1-d)*ry+0.5
      else
        local d2=dyr/0.18
        local d=math.sqrt(dx*dx+d2*d2)
        cov=(1-d)*lip+0.5
      end
      if cov>1 then cov=1 end
      if cov>0 then
        local gdx=col-0.5-px
        local gt=(math.sqrt(gdx*gdx+gyc*gyc)-gir)*ginv
        if gt<0 then gt=0 elseif gt>1 then gt=1 end
        local rr,gg,bb
        if gt<0.8 then
          local u=gt/0.8
          rr=c1r+(c2r-c1r)*u gg=c1g+(c2g-c1g)*u bb=c1b+(c2b-c1b)*u
        else
          local u=(gt-0.8)/0.2
          rr=c2r+(c3r-c2r)*u gg=c2g+(c3g-c2g)*u bb=c2b+(c3b-c2b)*u
        end
        local i=base+col
        local a=alpha*cov
        local na=1-a
        R[i]=R[i]*na+rr*a
        G[i]=G[i]*na+gg*a
        B[i]=B[i]*na+bb*a
      end
    end
  end
end

local function strokeSeg(st,x0,y0,x1,y1,w,cr,cg,cb,alpha)
  local dx,dy=x1-x0,y1-y0
  local len=math.sqrt(dx*dx+dy*dy)
  if len<0.01 then return end
  local step=math.max(0.5,w*0.8)
  local n=math.ceil(len/step)
  if n<1 then n=1 end
  local rad=w*0.5
  for k=0,n do
    local u=k/n
    disc(st,x0+dx*u,y0+dy*u,rad,cr,cg,cb,alpha)
  end
end

local function makePalette(st,gate,leaf,day,glow,haze)
  local pal=day and PAL_DAY or PAL_NIGHT
  FOG=pal.fog
  st.pal=pal
  st.day=day
  st.sky=pal.sky
  st.ground=pal.ground
  st.lane=pal.lane
  st.seam=pal.seam
  st.trunk=pal.trunk
  st.twig=pal.twig
  st.gate={gate[1],gate[2],gate[3]}
  local gl=glow or DEF_GLOW
  local hz=haze or DEF_HAZE
  st.glow={gl[1],gl[2],gl[3]}
  st.haze={hz[1],hz[2],hz[3]}
  local defLeaf=math.abs(leaf[1]-DEF_LEAF[1])<0.5 and math.abs(leaf[2]-DEF_LEAF[2])<0.5 and math.abs(leaf[3]-DEF_LEAF[3])<0.5
  if defLeaf then
    st.pinks=pal.pinks
    st.petalSite=pal.petalSite
    st.canopy=pal.canopy
    st.blooms=pal.blooms
    st.bloomShade=pal.bloomShade
    st.bloomEye=pal.bloomEye
    st.eyeSite=pal.eyeSite
  else
    local lc=Color3.fromRGB(math.floor(leaf[1]+0.5),math.floor(leaf[2]+0.5),math.floor(leaf[3]+0.5))
    local hh,ss,vv=lc:ToHSV()
    local function clampHSV(h,s,v)
      return Color3.fromHSV(h%1,Acl(s,0,1),Acl(v,0,1))
    end
    local function toRGB(c) return {c.R*255,c.G*255,c.B*255} end
    local p1=toRGB(clampHSV(hh+0.032,ss*0.74,math.min(1,vv+0.0)))
    local p2={leaf[1],leaf[2],leaf[3]}
    local p3=toRGB(clampHSV(hh-0.018,ss*1.65,vv))
    local p4=toRGB(clampHSV(hh+0.032,ss*0.47,math.min(1,vv+0.02)))
    local p5=toRGB(clampHSV(hh-0.008,ss*1.65,vv*0.84))
    st.pinks={p1,p2,p3,p4,p5}
    st.petalSite={p4,p1,p2,p3}
    st.canopy=toRGB(clampHSV(hh-0.10,ss*1.25+0.15,vv*0.36))
    st.bloomShade=toRGB(clampHSV(hh-0.10,ss*1.2+0.35,vv*0.11))
    st.bloomEye=toRGB(clampHSV(hh-0.08,0.82,vv*0.20))
    st.blooms={
      toRGB(clampHSV(hh+0.02,ss*0.55+0.04,vv*0.67)),
      toRGB(clampHSV(hh+0.007,ss*0.70+0.04,vv*0.64)),
      toRGB(clampHSV(hh-0.02,ss*0.92+0.04,vv*0.63)),
      toRGB(clampHSV(hh+0.012,ss*0.39+0.04,vv*0.69)),
      toRGB(clampHSV(hh-0.017,ss*1.6+0.04,vv*0.63))
    }
    st.eyeSite={185,140,255}
  end
  local bl=st.blooms
  local sh=st.bloomShade
  local ey=st.bloomEye
  local function mt(a,wa,b,wb,c,wc)
    local r=(a[1]*wa+b[1]*wb+c[1]*wc)*0.70+sh[1]*0.17+ey[1]*0.13
    local g=(a[2]*wa+b[2]*wb+c[2]*wc)*0.70+sh[2]*0.17+ey[2]*0.13
    local b2=(a[3]*wa+b[3]*wb+c[3]*wc)*0.70+sh[3]*0.17+ey[3]*0.13
    return {r,g,b2}
  end
  st.clumpTop=mt(bl[2],0.3,bl[1],0.4,bl[4],0.3)
  st.clumpBot=mt(bl[5],0.4,bl[3],0.4,bl[2],0.2)
end

local function drawLantern(st,z,a,t,idx,px,py,r,lc,fk)
  fk=fk or 1
  local fl=0.88+0.12*math.sin(t*1.6+idx*3)
  local gr,gg,gb=lc[1],lc[2]*0.9,lc[3]*0.5
  disc(st,px,py,r*2.6,gr,gg,gb,a*0.2*fl)
  disc(st,px,py,r*1.6,gr,gg,gb,a*0.22*fl)
  local cr,cg,cb=mix3(70,25,20,z*0.5,fk)
  rectFill(st,px-r*0.7,py-r*1.15,px+r*0.7,py-r*0.9,cr,cg,cb,a)
  rectFill(st,px-r*0.7,py+r*0.9,px+r*0.7,py+r*1.15,cr,cg,cb,a)
  local br,bg,bb=mix3(lc[1],lc[2],lc[3],z*0.5,fk)
  ellipse(st,px,py,r*0.85,r,br,bg,bb,a)
  local ir,ig,ib=mix3(255,240,190,z*0.5,fk)
  ellipse(st,px,py,r*0.45,r*0.65,ir,ig,ib,a*fl)
  rectFill(st,px-r*0.06,py-r,px+r*0.06,py+r,110,40,20,a*0.7)
end

local function drawGate(st,z,a,t,glow)
  local cx,cy,S=st.cx,st.cy,st.S
  local sx=S/z
  local function X(v) return cx+v*sx end
  local function Y(v) return cy+v*sx end
  local tg=st.gate
  local gfk=st.day and 0.5 or 1
  local kd=st.day and 0.78 or 1
  local base={tg[1]*kd,tg[2]*kd,tg[3]*kd}
  local gr=math.min(255,base[1]+36*glow)
  local gg=math.min(255,base[2]+36*glow)
  local gb=math.min(255,base[3]+36*glow)
  local dkr,dkg,dkb=base[1]*0.6,base[2]*0.6,base[3]*0.6
  local hir,hig,hib=math.min(255,tg[1]*1.3+40),math.min(255,tg[2]*1.3+40),math.min(255,tg[3]*1.3+40)
  local function R(x0,y0,x1,y1,cr,cg,cb,al)
    local mr,mg,mb=mix3(cr,cg,cb,z,gfk)
    rectFill(st,X(x0),Y(y0),X(x1),Y(y1),mr,mg,mb,al)
  end
  local function P4(x0,y0,x1,y1,x2,y2,x3,y3,cr,cg,cb,al)
    local mr,mg,mb=mix3(cr,cg,cb,z,gfk)
    polyFill(st,{{X(x0),Y(y0)},{X(x1),Y(y1)},{X(x2),Y(y2)},{X(x3),Y(y3)}},mr,mg,mb,al)
  end
  local rr,gg2,bb=mix3(gr,gg,gb,z,gfk)
  for q=0,1 do
    local s=q==1 and 1 or -1
    local px=s*1.62
    polyFill(st,{{X(px-0.11),Y(-1.25)},{X(px+0.11),Y(-1.25)},{X(px+0.16),Y(1.2)},{X(px-0.16),Y(1.2)}},rr,gg2,bb,a)
    R(px-0.09,-1.25,px-0.05,1.1,hir,hig,hib,a*0.8)
    R(px-0.17,0.85,px+0.17,1.25,26,10,16,a)
  end
  R(-2.15,-1.14,2.15,-0.92,gr,gg,gb,a)
  R(-2.15,-0.92,2.15,-0.88,dkr,dkg,dkb,a)
  R(-0.1,-1.85,0.1,-1.14,dkr,dkg,dkb,a)
  R(-0.3,-1.62,0.3,-1.16,dkr,dkg,dkb,a)
  R(-0.26,-1.58,0.26,-1.2,150,100,48,a*0.8)
  R(-2.6,-2.02,2.6,-1.78,gr,gg,gb,a)
  P4(-3.15,-2.45,3.15,-2.45,2.7,-2.02,-2.7,-2.02,26,10,16,a)
  R(-2.7,-2.06,2.7,-2.0,dkr,dkg,dkb,a)
  local lr=.2*S/math.max(z,2.2)
  drawLantern(st,z,a,t,1,X(-1.25),Y(-0.7),lr,st.glow,gfk)
  drawLantern(st,z,a,t,2,X(1.25),Y(-0.7),lr,st.glow,gfk)
  if glow>0.05 then
    local rr2=3.4*S/z
    radialBlend(st,X(0),Y(-0.3),rr2*0.1,rr2,st.glow[1],st.glow[2],st.glow[3],0.28*glow*a,0)
  end
end

local function drawCluster(st,cl,z,a,t,ox,darkness)
  local cx,cy,S=st.cx,st.cy,st.S
  local sx=S/z
  local px=cx+(ox+cl.X)*sx
  local py=cy+cl.Y*sx
  local pr=cl.r*sx
  local cols,VH=st.cols,st.VH
  if px+pr*1.3<0 or px-pr*1.3>cols or py+pr*1.3<0 or py-pr*1.3>VH then return end
  local tp=st.pinks
  local can=st.canopy
  local cr,cg,cb=mix3(can[1]-darkness,can[2],can[3]-darkness,z,1)
  disc(st,px,py,pr*0.8,cr,cg,cb,a*0.95)
  local n
  if st.light then
    n=darkness>8 and 0 or (z>24 and 0 or (z>14 and 1 or (z>8 and 3 or 5)))
  else
    n=z>14 and 3 or 16
  end
  local da=a*(cl.detail and z<22 and 0.3 or 1)
  for k=1,n do
    local d=cl.dots[k]
    local rr=d.rr*sx
    if rr>=0.55 or not st.light then
      local c=tp[d.ci]
      local mr,mg,mb=mix3(c[1],c[2],c[3],z,1)
      disc(st,px+d.ox*sx,py+d.oy*sx,rr,mr,mg,mb,da)
    end
  end
  if cl.detail and z<(st.light and 13 or 22) and (not st.light or darkness<=8) then
    local w=2.1*cl.r*sx
    if w>=3 then
      local bl=st.blooms
      local top,bot=st.clumpTop,st.clumpBot
      local mr,mg,mb=mix3(top[1],top[2],top[3],z,1)
      local dr,dg,db=mix3(bot[1],bot[2],bot[3],z,1)
      local rx,ry=pr*1.05,pr*0.85
      local r0=math.ceil((py-ry)/st.asp+0.5) if r0<1 then r0=1 end
      local r1=math.floor((py+ry)/st.asp+0.5) if r1>st.rows then r1=st.rows end
      local c0=math.ceil(px-rx+0.5) if c0<1 then c0=1 end
      local c1=math.floor(px+rx+0.5) if c1>cols then c1=cols end
      local R,G,B,NZ=st.R,st.G,st.B,st.noise
      local dens=0.56*(1-0.3*Acl((z-6)/16,0,1))
      local densGap=dens*0.35
      local vt=VEIN[cl.v]
      local asp2=st.asp
      local aa=a*0.95
      local na=1-aa
      local irx=1/rx
      local qstep=12*irx
      local SH1,SH05=st.sh1,st.sh05
      if st.day then SH1,SH05=st.dsh1,st.dsh05 end
      for row=r0,r1 do
        local yc=(row-0.5)*asp2
        local ny=(yc-py)/ry
        local ny2=ny*ny
        if ny2<=1 then
          local vy=0.5+0.5*ny
          local pr0=mr+(dr-mr)*vy
          local pg0=mg+(dg-mg)*vy
          local pb0=mb+(db-mb)*vy
          local qj=mfloor((ny+1)*12+0.5)
          if qj<0 then qj=0 elseif qj>24 then qj=24 end
          local vrow=qj+1
          local base=(row-1)*cols
          local sp=rx*msqrt(1-ny2)
          local ca=math.ceil(px+0.5-sp) if ca<c0 then ca=c0 end
          local cbx=math.floor(px+0.5+sp) if cbx>c1 then cbx=c1 end
          if ca<=cbx then
            local qf=(((ca-0.5)-px)*irx+1)*12+0.5
            for col=ca,cbx do
              local nzi=NZ[base+col]
              if nzi<dens then
                local qi=mfloor(qf)
                if qi<0 then qi=0 elseif qi>24 then qi=24 end
                local i=base+col
                local sh=nil
                if vt[qi*25+vrow]==0 then
                  sh=SH1[i]*aa
                elseif nzi<densGap then
                  sh=SH05[i]*aa
                end
                if sh then
                  R[i]=R[i]*na+pr0*sh
                  G[i]=G[i]*na+pg0*sh
                  B[i]=B[i]*na+pb0*sh
                end
              end
              qf=qf+qstep
            end
          end
        end
      end
      if z<=10 then
        for k=1,(st.light and 4 or 8) do
          local q=cl.clump[k]
          local c=bl[q.ci]
          local qr,qg,qb=mix3(c[1],c[2],c[3],z,1)
          disc(st,px+q.dx*sx,py+q.dy*sx,q.sz*sx*0.7,qr,qg,qb,a*0.8)
        end
      end
    end
  end
end

local function drawTree(st,tr,z,a,t)
  local cx,cy,S=st.cx,st.cy,st.S
  local sx=S/z
  local x0=tr.x0
  local function X(v) return cx+v*sx end
  local function Y(v) return cy+v*sx end
  local nc
  if st.light then
    nc=z>14 and 1 or 2
  else
    nc=6
  end
  for c=1,nc do
    drawCluster(st,tr.canopy[c],z,a,t,0,30)
    if A_ctl and A_ctl.aborted then return end
  end
  local trk=st.trunk
  local trr,trg,trb=mix3(trk[1],trk[2],trk[3],z,1)
  polyFill(st,{{X(x0-0.14),Y(-1.3)},{X(x0+0.14),Y(-1.3)},{X(x0+0.26),Y(1.2)},{X(x0-0.26),Y(1.2)}},trr,trg,trb,a)
  for b=1,3 do
    local br=tr.branches[b]
    local w=math.max(0.5,br.w*sx)
    local ax,ay=X(br.ax),Y(br.ay)
    local qx2,qy2=X(br.cx),Y(br.cy)
    local bx,by=X(br.bx),Y(br.by)
    local px,py=ax,ay
    local seg=z<10 and 4 or 2
    for i=1,seg do
      local u=i/seg
      local v=1-u
      local nx=v*v*ax+2*u*v*qx2+u*u*bx
      local ny=v*v*ay+2*u*v*qy2+u*u*by
      strokeSeg(st,px,py,nx,ny,w,trr,trg,trb,a)
      px,py=nx,ny
    end
  end
  local n
  if st.light then
    n=z>24 and 1 or (z>12 and 3 or 6)
  else
    n=z>24 and 5 or 15
  end
  for j=1,n do
    drawCluster(st,tr.clusters[j],z,a,t,0,0)
    if A_ctl and A_ctl.aborted then return end
  end
  if z<12 then
    local twg=st.twig
    local wr,wg,wb=mix3(twg[1],twg[2],twg[3],z,1)
    local w=math.max(0.4,0.02*sx)
    for k=1,4 do
      local tw=tr.twigs[k]
      strokeSeg(st,X(tw.x0),Y(tw.y0),X(tw.x0+tw.dx),Y(tw.y0+tw.dy),w,wr,wg,wb,a*0.85)
    end
  end
  if tr.lan then
    local lr=.2*S/math.max(z,2.2)
    drawLantern(st,z,a,t,tr.i,X(tr.lanX),Y(tr.lanY),lr,st.glow,1)
  end
end

local function drawBlossom(st,px,py,d,fidx,rot,alpha,sq)
  local ps=st.petalSite
  local DK=st.day and 1 or 0.62
  local eyeC=st.eyeSite
  local v=fidx%8
  local base=ps[v%4+1]
  local tip=ps[(v+2)%4+1]
  if (v%4)~=3 then
    if d<3.2 then
      disc(st,px,py,d*0.38,(base[1]+tip[1])*0.5*DK,(base[2]+tip[2])*0.5*DK,(base[3]+tip[3])*0.5*DK,alpha)
      return
    end
    sq=sq or 1
    local pr=d*0.2
    local off=d*0.27
    local tr,tg,tb=tip[1]*DK,tip[2]*DK,tip[3]*DK
    for q=0,4 do
      local an=rot+q*PI2/5
      disc(st,px+math.cos(an)*off,py+math.sin(an)*off*sq,pr,tr,tg,tb,alpha)
    end
    local br,bg,bb=base[1]*DK,base[2]*DK,base[3]*DK
    disc(st,px,py,d*0.26,br,bg,bb,alpha)
    disc(st,px,py,d*0.11,br*0.5,bg*0.5,bb*0.5,alpha)
    disc(st,px,py,d*0.08,eyeC[1]*DK,eyeC[2]*DK,eyeC[3]*DK,alpha*0.95)
  else
    if d<3.2 then
      disc(st,px,py,d*0.3,base[1]*DK,base[2]*DK,base[3]*DK,alpha)
      return
    end
    sq=sq or 1
    local ca,sa=math.cos(rot),math.sin(rot)*sq
    disc(st,px-ca*d*0.02,py-sa*d*0.02,d*0.15,base[1]*DK,base[2]*DK,base[3]*DK,alpha)
    disc(st,px+ca*d*0.07,py+sa*d*0.07,d*0.1,tip[1]*DK,tip[2]*DK,tip[3]*DK,alpha)
  end
end

local function drawBush(st,b,z,a,t)
  local cx,cy,S=st.cx,st.cy,st.S
  local sx=S/z
  local ox=b.vx
  local R0=b.R
  local px=cx+ox*sx
  local py=cy+(1.2-R0*0.28)*sx
  local rx=R0*1.25*sx
  local ry=R0*0.8*sx
  local c1r,c1g,c1b,c2r,c2g,c2b,c3r,c3g,c3b
  if st.day then
    local mc=st.blooms[3]
    c1r,c1g,c1b=mix3(mc[1],mc[2],mc[3],z,1)
    c2r,c2g,c2b=mix3(mc[1]*0.9,mc[2]*0.9,mc[3]*0.9,z,1)
    c3r,c3g,c3b=mix3(mc[1]*0.75,mc[2]*0.75,mc[3]*0.75,z,1)
  else
    local can=st.canopy
    c1r,c1g,c1b=mix3(can[1]*1.7,can[2]*1.7,can[3]*1.7,z,1)
    c2r,c2g,c2b=mix3(can[1]*1.05,can[2]*1.05,can[3]*1.05,z,1)
    c3r,c3g,c3b=mix3(can[1]*0.6,can[2]*0.6,can[3]*0.6,z,1)
  end
  domeFill(st,px,py,rx,ry,c1r,c1g,c1b,c2r,c2g,c2b,c3r,c3g,c3b,a)
  local n
  if st.light then
    n=z>22 and 4 or (z>12 and 8 or 14)
  else
    n=z>22 and 14 or (z>12 and 30 or 56)
  end
  local totA=a*(1-0.45*Acl(z/30,0,1))
  local sway=math.sin(t*0.5+b.i)*0.02
  for k=1,n do
    if (k%6)==0 and A_ctl and A_ctl.aborted then return end
    local d=b.dots[k]
    local fpx=cx+(ox+d.dx+sway)*sx
    local fpy=cy+(1.2+d.dy)*sx
    local dd=Acl(d.ddf*sx,1.6,9)
    drawBlossom(st,fpx,fpy,dd,d.fidx,d.rot,totA,1)
  end
end

local function A_frame(st,dt,gateC,leafC,day,glowC,hazeC)
  dt=Acl(dt,0.004,0.34)
  st.tA=st.tA+dt
  local t=st.tA
  local dts=dt*30
  local v=(0.45+(st.boost or 0)*math.exp(-t*1.9))*0.96
  st.cam=st.cam+v*dt
  local cam=st.cam
  makePalette(st,gateC,leafC,day==true,glowC,hazeC)
  local isDay=st.day
  local pal=st.pal
  local cols,rows,asp,VH,S,cx,cy=st.cols,st.rows,st.asp,st.VH,st.S,st.cx,st.cy
  local R,G,B,NZ=st.R,st.G,st.B,st.noise

  local hz=st.haze
  local hzR,hzG,hzB
  if isDay then
    hzR=hz[1]*0.2+205 hzG=hz[2]*0.2+180 hzB=hz[3]*0.2+180
  else
    hzR=hz[1]*0.55+34 hzG=hz[2]*0.5+12 hzB=hz[3]*0.55+30
  end
  local SKY0,SKY1=pal.sky[1],pal.sky[2]
  local g0,g1,g2=pal.ground[1],pal.ground[2],pal.ground[3]
  for row=1,rows do
    local yc=(row-0.5)*asp
    local r,g,b
    if yc<cy then
      local tt=yc/cy
      if tt<0.62 then
        local k=tt/0.62
        r=SKY0[1]+(SKY1[1]-SKY0[1])*k
        g=SKY0[2]+(SKY1[2]-SKY0[2])*k
        b=SKY0[3]+(SKY1[3]-SKY0[3])*k
      else
        local k=(tt-0.62)/0.38
        r=SKY1[1]+(hzR-SKY1[1])*k
        g=SKY1[2]+(hzG-SKY1[2])*k
        b=SKY1[3]+(hzB-SKY1[3])*k
      end
    else
      local tt=(yc-cy)/(VH-cy)
      if tt<0.35 then
        local k=tt/0.35
        r=g0[1]+(g1[1]-g0[1])*k
        g=g0[2]+(g1[2]-g0[2])*k
        b=g0[3]+(g1[3]-g0[3])*k
      else
        local k=(tt-0.35)/0.65
        r=g1[1]+(g2[1]-g1[1])*k
        g=g1[2]+(g2[2]-g1[2])*k
        b=g1[3]+(g2[3]-g1[3])*k
      end
    end
    local base=(row-1)*cols
    for col=1,cols do
      local i=base+col
      R[i]=r G[i]=g B[i]=b
    end
  end

  for q=1,(isDay and 0 or #STARS) do
    local star=STARS[q]
    local x0=star[1]*cols
    local y0=star[2]*cy
    local sa=(0.35+0.5*star[3]*(0.6+0.4*math.sin(t*0.7+star[3]*20)))/asp
    local x1=x0+0.8
    local y1=y0+0.6
    local c0=math.floor(x0)+1
    local c1=math.floor(x1)+1
    if c1>cols then c1=cols end
    local r0=math.floor(y0/asp)+1
    local r1=math.floor(y1/asp)+1
    if r1>rows then r1=rows end
    for row=r0,r1 do
      local oy=math.min(y1,row*asp)-math.max(y0,(row-1)*asp)
      if oy>0 then
        local base=(row-1)*cols
        for col=c0,c1 do
          local ox=math.min(x1,col)-math.max(x0,col-1)
          if ox>0 then
            local a=sa*ox*oy
            if a>0.004 then
              local i=base+col
              local na=1-a
              R[i]=R[i]*na+255*a
              G[i]=G[i]*na+255*a
              B[i]=B[i]*na+255*a
            end
          end
        end
      end
    end
  end

  local mxp=cx
  local myp=cy-VH*0.17
  local mr=math.min(VH*0.11,cols*0.13)
  if isDay then
    radialBlend(st,mxp,myp,mr*0.7,mr*3.4,255,184,120,0.5,0)
    disc(st,mxp,myp,mr,255,184,102,1)
  else
    radialBlend(st,mxp,myp,mr*0.7,mr*3.4,255,205,232,0.5,0)
    disc(st,mxp,myp,mr,255,244,250,1)
    local craters={{-0.3,-0.2,0.22},{0.25,0.15,0.3},{-0.1,0.4,0.16},{0.4,-0.35,0.13}}
    for q=1,4 do
      local c=craters[q]
      disc(st,mxp+c[1]*mr,myp+c[2]*mr,c[3]*mr,190,160,205,0.38)
    end
  end

  do
    local y0=cy-VH*0.12
    local y1=cy+VH*0.06
    local r0=math.ceil(y0/asp+0.5) if r0<1 then r0=1 end
    local r1=math.floor(y1/asp+0.5) if r1>rows then r1=rows end
    local hr1,hg1,hb1=hz[1]*1.05,hz[2]*1.1,hz[3]*1.05
    local hzER,hzEG,hzEB=isDay and 195 or 60,isDay and 166 or 25,isDay and 207 or 80
    for row=r0,r1 do
      local yc=(row-0.5)*asp
      local tt=(yc-y0)/(y1-y0)
      local cr,cg,cb,al
      if tt<0.7 then
        local k=tt/0.7
        cr=hz[1]+(hr1-hz[1])*k
        cg=hz[2]+(hg1-hz[2])*k
        cb=hz[3]+(hb1-hz[3])*k
        al=0.55*k
      else
        local k=(tt-0.7)/0.3
        cr=hr1+(hzER-hr1)*k
        cg=hg1+(hzEG-hg1)*k
        cb=hb1+(hzEB-hb1)*k
        al=0.55+(0.1-0.55)*k
      end
      if al>0.004 then
        local base=(row-1)*cols
        local na=1-al
        for col=1,cols do
          local i=base+col
          R[i]=R[i]*na+cr*al
          G[i]=G[i]*na+cg*al
          B[i]=B[i]*na+cb*al
        end
      end
    end
  end

  do
    local rh=math.max(0.5,VH*0.006)
    local reach=VH*0.3
    local rfR,rfG,rfB
    if isDay then rfR,rfG,rfB=255,246,228 else rfR,rfG,rfB=255,230,242 end
    local y=cy+1
    while y<cy+reach do
      local f=(y-cy)/reach
      local w=mr*(0.25+f*0.55)*(0.55+0.45*math.sin(y*1.7+t*0.8))
      local al=0.3*(1-f)*(0.5+0.5*math.sin(y*2.3-t*0.6))
      if w>0.05 and al>0.01 then
        rectFill(st,mxp-w/2,y,mxp+w/2,y+rh,rfR,rfG,rfB,al)
      end
      y=y+rh*1.9
    end
  end

  if not A_slice() then return nil end
  local pw=1.4
  do
    local ln0,ln1=pal.lane[1],pal.lane[2]
    local Q1,Q2,Q3,Q4={cx-pw*S/45,cy+1.2*S/45},{cx+pw*S/45,cy+1.2*S/45},{cx+pw*S/0.35,cy+1.2*S/0.35},{cx-pw*S/0.35,cy+1.2*S/0.35}
    polyFill(st,{Q1,Q2,Q3,Q4},ln0[1],ln0[2],ln0[3],1,ln1[1],ln1[2],ln1[3],cy,VH)
  end
  do
    local sm=pal.seam
    local sr,sg,sb,smA=sm[1],sm[2],sm[3],sm[4]
    local k2=0
    while k2<34 do
      local z=Amod(k2*1.05-cam,35.7)+0.45
      if z<22 then
        local sa=Acl((22-z)/10,0,1)*smA
        local yc=cy+1.2*S/z
        local xa=cx-pw*S/z
        local xb=cx+pw*S/z
        hline(st,yc,xa,xb,0.35,sr,sg,sb,sa)
        local sxv=(k2%2==1) and -0.45 or 0.5
        local xc2=cx+sxv*S/z
        local y2=cy+1.2*S/(z+1.05)
        vline(st,xc2,yc,y2,0.35,sr,sg,sb,sa)
      end
      k2=k2+1
    end
  end

  if not A_slice() then return nil end
  do
    local pk=st.pinks
    for p=1,#GPET,(st.light and 2 or 1) do
      local gp=GPET[p]
      local zz=Amod(gp.z-cam,28)+0.6
      if zz<17 then
        local xx=gp.sgn*(1.2+gp.h9)
        local px=cx+xx*S/zz
        local py=cy+1.2*S/zz
        local w=math.max(0.8,0.11*S/zz)
        local h=math.max(0.5,0.055*S/zz)
        local c=pk[gp.c]
        local cr,cg,cb=mix3(c[1],c[2],c[3],zz*0.7,1)
        local pa=Acl((17-zz)/8,0,1)*0.9
        if w<0.95 and h<0.95 then
          local col=mfloor(px+0.5)
          local row=mfloor(py/asp+0.5)
          if col>=1 and col<=cols and row>=1 and row<=rows then
            local i=(row-1)*cols+col
            local a=pa*w*h
            local na=1-a
            R[i]=R[i]*na+cr*a
            G[i]=G[i]*na+cg*a
            B[i]=B[i]*na+cb*a
          end
        else
          rectFill(st,px,py,px+w,py+h,cr,cg,cb,pa)
        end
      end
    end
  end

  if not A_slice() then return nil end
  local items=st.items
  local n=0
  local gz={}
  for kk=0,2 do
    gz[kk+1]=Amod(kk*14-cam,42)+0.55
    n=n+1
    items[n]={z=gz[kk+1],f=1,b=0,t=0}
  end
  for i4=0,8 do
    for s4=-1,1,2 do
      local bzv=Amod(i4*5.6+(s4>0 and 2.5 or 0)-cam,50)+0.55
      local fade=1
      for kk=1,3 do
        local f2=Asm((math.abs(bzv-gz[kk])-3.5)/3)
        if f2<fade then fade=f2 end
      end
      if fade>=0.02 then
        local plus=s4>0 and 1 or 0
        local idx=i4+1
        n=n+1
        items[n]={z=bzv,f=2,b=LBUSH[i4*2+plus+1],fade=fade,t=0}
      end
    end
  end
  for i3=0,15 do
    for s3=-1,1,2 do
      local z=Amod(i3*3-cam+(s3>0 and 1.4 or 0),48)+0.45
      n=n+1
      items[n]={z=z,f=3,b=0,t=LTREE[i3*2+(s3>0 and 1 or 0)]}
    end
  end
  for i=2,n do
    local it=items[i]
    local j=i-1
    while j>=1 and items[j].z<it.z do
      items[j+1]=items[j]
      j=j-1
    end
    items[j+1]=it
  end
  for i=1,n do
    local it=items[i]
    local z=it.z
    local isG=it.f==1
    if z>=0.55 then
      local al=Acl((34-z)/14,0,1)*Acl((z-(isG and 0.7 or 2.2))/(isG and 0.8 or 1.6),0,1)
      if al>0 then
        if isG then
          drawGate(st,z,al,t,0.35)
        elseif it.f==2 then
          local ba=al*Acl((z-0.9)/1.4,0,1)*it.fade
          if ba>0.005 then
            drawBush(st,it.b,z,ba,t)
          end
        else
          drawTree(st,it.t,z,al,t)
        end
      end
    end
    if not A_slice() then return nil end
  end
  for i=n+1,#items do items[i]=nil end

  if not A_slice() then return nil end
  local pdraw=st.light and 56 or 171
  for pass=0,1 do
    local near=pass==1
    for r=1,#PET do
      local pt=PET[r]
      if not near then
        st.petY[r]=st.petY[r]+pt.v*dts
        st.petX[r]=st.petX[r]+math.sin(t*0.8+pt.ph)*0.003*dts
        if st.petY[r]>1.2 then st.petY[r]=-3.8 end
      end
      if r<=pdraw then
        local zz2=Amod(pt.z-cam,26)+0.5
        if (zz2<5)==near then
          local dens=1-0.8*Asm((zz2-4)/16)
          local al2=Acl((dens-pt.h500)/0.2,0,1)
          if al2>0 then
            local py0=st.petY[r]
            al2=al2*Asm((py0+3.8)/0.7)*Asm((1.2-py0)/0.9)*Asm((26.5-zz2)/7)*Asm((zz2-0.5)/2.2)
            if al2>=0.02 then
              local px=cx+st.petX[r]*S/zz2
              local py=cy+py0*S/zz2
              local d=Acl(0.3*S/zz2,3.4,9)
              local fidx=(r-1)%8
              local r0i=r-1
              local rot=pt.ph+t*(0.3+(r0i%5)*0.12)*(r0i%2==1 and 1 or -1)
              local sq=0.6+0.4*math.abs(math.cos(t*0.9+pt.ph*3))
              drawBlossom(st,px,py,d,fidx,rot,al2*0.95,sq)
            end
          end
        end
      end
    end
  end

  if not A_slice() then return nil end
  local out=table.create(mfloor(cols*rows*1.5))
  local m=0
  local gi=GLYPH_IDX
  local gch=GLYPH
  local tags=OUT_TAG
  local srep=string.rep
  local mfl=mfloor
  local CLOSE="</font>"
  local NL="\n"
  local glr,glg,glb=st.glr,st.glg,st.glb
  local gday=st.gday
  local day=isDay
  local curKR,curKG,curKB=0,0,0
  for row=1,rows do
    local base=(row-1)*cols
    local curKey=-1
    local sp=0
    local i=base
    local col=0
    local blk=-1
    local bk=0
    while col<cols do
      col=col+1
      i=i+1
      local r,g,b=R[i],G[i],B[i]
      local l=glr[i]*r+glg[i]*g+glb[i]*b
      if day then
        l=gday[i]-l
        if l<0 then l=0 end
      end
      if l<24 then
        sp=sp+1
      else
        local bi
        if day then bi=mfl((col-1)*0.5) else bi=mfl((col-1)/3) end
        if bi~=blk then
          blk=bi
          if day then
            local j0=base+bi*2+1
            local j1=j0+1
            if j1>base+cols then j1=j0 end
            local inv=j1==j0 and 1 or 0.5
            local kr=mfl((R[j0]+R[j1])*inv*0.74*WASH_Q) if kr>WASH_MAX then kr=WASH_MAX end
            local kg=mfl((G[j0]+G[j1])*inv*0.74*WASH_Q) if kg>WASH_MAX then kg=WASH_MAX end
            local kb=mfl((B[j0]+B[j1])*inv*0.74*WASH_Q) if kb>WASH_MAX then kb=WASH_MAX end
            curKR,curKG,curKB=kr,kg,kb
            bk=kr*WASH_KK+kg*WASH_L+kb
          else
            local cm=bi*3+2
            if cm>cols then cm=cols end
            local j=base+cm
            local rr=R[j]*1.7+10 if rr>255 then rr=255 end
            local gg=G[j]*1.7+6 if gg>255 then gg=255 end
            local bb=B[j]*1.7+10 if bb>255 then bb=255 end
            local kr=mfl(rr*0.015625) if kr>3 then kr=3 end
            local kg=mfl(gg*0.015625) if kg>3 then kg=3 end
            local kb=mfl(bb*0.015625) if kb>3 then kb=3 end
            curKR,curKG,curKB=kr,kg,kb
            bk=kr*64+kg*8+kb
          end
        end
        local kk=bk
        if kk~=curKey then
          if curKey>=0 then m=m+1 out[m]=CLOSE end
          if sp>0 then m=m+1 out[m]=srep(" ",sp) sp=0 end
          local tg
          if day then
            tg=washTag(curKR,curKG,curKB)
          else
            tg=tags[kk]
            if not tg then tg=tagFor(curKR,curKG,curKB) end
          end
          m=m+1 out[m]=tg
          curKey=kk
        elseif sp>0 then
          m=m+1 out[m]=srep(" ",sp) sp=0
        end
        m=m+1 out[m]=gch[gi[mfl(l+0.5)]]
      end
    end
    if sp>0 then m=m+1 out[m]=srep(" ",sp) end
    if curKey>=0 then m=m+1 out[m]=CLOSE end
    if row<rows then m=m+1 out[m]=NL end
    if row%4==0 and not A_slice() then return nil end
  end
  local text=table.concat(out)
  if not day then return text, "" end
  local wcols=st.wcols
  local wrows=st.wrows
  local wcol=st.wcol
  local wk=st.wrowK
  local wout=table.create(mfloor(wcols*wrows*2.5))
  local wm=0
  local BLOCK="\u{2588}"
  local pr,pg,pb=pal.paper[1],pal.paper[2],pal.paper[3]
  for row=1,wrows do
    local base=(row-1)*cols
    for c=1,wcols do
      local i=base+wcol[c]
      local r,g,b=R[i],G[i],B[i]
      local kr=mfl((pr+(r-pr)*0.76)*WASH_Q) if kr>WASH_MAX then kr=WASH_MAX end
      local kg=mfl((pg+(g-pg)*0.76)*WASH_Q) if kg>WASH_MAX then kg=WASH_MAX end
      local kb=mfl((pb+(b-pb)*0.76)*WASH_Q) if kb>WASH_MAX then kb=WASH_MAX end
      wk[c]=washTag(kr,kg,kb)
    end
    for c=2,wcols-1 do
      local a=wk[c-1]
      if wk[c]~=a and wk[c+1]==a then wk[c]=a end
    end
    for c=2,wcols-2 do
      local a=wk[c-1]
      local k=wk[c]
      if k~=a and wk[c+1]==k and wk[c+2]==a then wk[c]=a wk[c+1]=a end
    end
    local curT=nil
    local run=0
    for c=1,wcols do
      local t=wk[c]
      if t==curT then
        run=run+1
      else
        if curT then
          wm=wm+1 wout[wm]=srep(BLOCK,run)
          wm=wm+1 wout[wm]=CLOSE
        end
        curT=t
        wm=wm+1 wout[wm]=t
        run=1
      end
    end
    if curT then
      wm=wm+1 wout[wm]=srep(BLOCK,run)
      wm=wm+1 wout[wm]=CLOSE
    end
    if row<wrows then wm=wm+1 wout[wm]=NL end
    if row%2==0 and not A_slice() then return nil end
  end
  return text, table.concat(wout)
end
return A_newState, A_frame, function(c) A_ctl = c end
end)()
local ASCII_GATE = { 196, 38, 40 }
local ASCII_LEAF = { 255, 158, 196 }
local ASCII_SIZES = { 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18 }
local function asciiPickLevel(wpx, hpx)
  local est = math.sqrt(wpx * hpx / 6000)
  local best = 1
  local bd = math.abs(ASCII_SIZES[1] - est)
  for i = 2, #ASCII_SIZES do
    local d = math.abs(ASCII_SIZES[i] - est)
    if d < bd then
      bd = d
      best = i
    end
  end
  return best
end
local ASCII_MET = {}
local function asciiMetrics(size)
  local a = ASCII_MET[size]
  if not a then
    local ok, sz = pcall(function()
      return game:GetService("TextService"):GetTextSize(string.rep("x", 40), size, Enum.Font.RobotoMono, Vector2.new(100000, 100000))
    end)
    if ok and sz and sz.X and sz.X > 0 then a = sz.X / 40 else a = 3.6 * size / 7 end
    ASCII_MET[size] = a
  end
  return a, 1.0 * size
end

local PETAL_OUTLINE = {
  { 0.0, -0.7 }, { 0.3, -0.92 }, { 0.62, -0.55 }, { 0.66, 0.05 }, { 0.4, 0.62 },
  { 0.0, 0.95 }, { -0.4, 0.62 }, { -0.66, 0.05 }, { -0.62, -0.55 }, { -0.3, -0.92 },
}
local PETAL_INK = {
  { Color3.fromRGB(255, 183, 197), 236 / 255 },
  { Color3.fromRGB(255, 209, 220), 230 / 255 },
  { Color3.fromRGB(244, 148, 176), 242 / 255 },
  { Color3.fromRGB(255, 228, 235), 224 / 255 },
  { Color3.fromRGB(255, 158, 196), 240 / 255 },
}
local PETAL_BAYER = { 0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5 }
local PETAL_COVERS = { 0.375, 0.5, 0.625 }
local PETAL_SCALE = 1.13
local PETAL_SPEED = 0.47
local PETAL_TAU = math.pi * 2
local PETAL_PIX = 2.5
local PETAL_VARIANTS = 12

local function petalInside(ux, uy)
  local ins = false
  local j = #PETAL_OUTLINE
  for i = 1, #PETAL_OUTLINE do
    local xi, yi = PETAL_OUTLINE[i][1], PETAL_OUTLINE[i][2]
    local xj, yj = PETAL_OUTLINE[j][1], PETAL_OUTLINE[j][2]
    if (yi > uy) ~= (yj > uy) and ux < (xj - xi) * (uy - yi) / (yj - yi) + xi then
      ins = not ins
    end
    j = i
  end
  return ins
end

local function petalRaster(R, rot, cover)
  local ca, sa = math.cos(rot), math.sin(rot)
  local thr = math.floor(cover * 16 + 0.5)
  local lim = math.ceil(R * 1.02) + 1
  local cells = {}
  for gy = -lim, lim - 1 do
    local by = (gy % 4) * 4
    for gx = -lim, lim - 1 do
      if PETAL_BAYER[by + (gx % 4) + 1] < thr then
        local dx = (gx + 0.5) / R
        local dy = (gy + 0.5) / R
        local ux = dx * ca + dy * sa
        local uy = -dx * sa + dy * ca
        if petalInside(ux, uy) then
          cells[#cells + 1] = { gx, gy }
        end
      end
    end
  end
  return cells
end

local function petalCount(width)
  return clamp(math.floor(31 * width / 1100 + 0.5), 10, 31)
end

local function petalSetVariant(p, v)
  local cells = p.variants[v]
  local n = cells and #cells or 0
  for i = 1, p.maxCells do
    local f = p.frames[i]
    if i <= n then
      local c = cells[i]
      f.Position = UDim2.fromOffset((c[1] + p.R) * PETAL_PIX, (c[2] + p.R) * PETAL_PIX)
      if not f.Visible then f.Visible = true end
    elseif f.Visible then
      f.Visible = false
    end
  end
  p.variant = v
end

local function petalRespawn(p, W, H, initial)
  p.x = math.random() * W
  p.y = initial and math.random() * H or (-p.half - math.random() * 80)
  p.rot = math.random() * PETAL_TAU
  petalSetVariant(p, math.floor((p.rot % PETAL_TAU) / (PETAL_TAU / PETAL_VARIANTS)) + 1)
  p.frame.Position = UDim2.fromOffset(p.x - p.half, p.y - p.half)
end

local function makePetalField(layer, width, height)
  local petals = {}
  local count = petalCount(width)
  local cellSize = PETAL_PIX + 0.5
  for _ = 1, count do
    local base = 10 + math.random() * 16
    local R = 4.6 + (base - 10) / 16 * 2.6
    local depth = 0.85 + 0.3 * (base - 10) / 16
    local half = R * PETAL_PIX
    local ink = PETAL_INK[math.random(1, #PETAL_INK)]
    local cover = PETAL_COVERS[math.random(1, #PETAL_COVERS)]
    local variants = {}
    local maxCells = 0
    for v = 1, PETAL_VARIANTS do
      local cells = petalRaster(R, (v - 1) * PETAL_TAU / PETAL_VARIANTS, cover)
      variants[v] = cells
      if #cells > maxCells then maxCells = #cells end
    end
    local frame = new("Frame", {
      Name = "Petal",
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      Size = UDim2.fromOffset(half * 2, half * 2),
      ZIndex = 3,
    }, layer)
    local frames = {}
    for i = 1, maxCells do
      frames[i] = new("Frame", {
        Name = "Px",
        Size = UDim2.fromOffset(cellSize, cellSize),
        BackgroundColor3 = ink[1],
        BackgroundTransparency = 1 - ink[2],
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 3,
      }, frame)
    end
    petals[#petals + 1] = {
      frame = frame, frames = frames, variants = variants, maxCells = maxCells,
      R = R, half = half, variant = 0, placed = false,
      x = 0, y = 0,
      vy = (26 + math.random() * 48) * PETAL_SCALE * depth * PETAL_SPEED,
      sway = (18 + math.random() * 37) * PETAL_SCALE * depth * PETAL_SPEED,
      spd = (0.5 + math.random() * 1.1) * PETAL_SPEED,
      phase = math.random() * PETAL_TAU,
      drift = (-14 + math.random() * 38) * PETAL_SCALE * depth * PETAL_SPEED,
      rot = math.random() * PETAL_TAU,
      vrot = (-1.6 + math.random() * 3.2) * PETAL_SPEED,
    }
  end
  return petals
end

local function viewportSize()
  local cam = workspace.CurrentCamera
  local vp = cam and cam.ViewportSize
  if vp and vp.X > 0 and vp.Y > 0 then return vp end
  return Vector2.new(1280, 720)
end
local function guiInset()
  local ok, v = pcall(function() return game:GetService("GuiService"):GetGuiInset() end)
  if ok and typeof(v) == "Vector2" then return v end
  return Vector2.new(0, 0)
end
local function screenSpace(gui)
  if gui then
    local ok, sz = pcall(function() return gui.AbsoluteSize end)
    if ok and sz and sz.X > 0 and sz.Y > 0 then return sz.X, sz.Y end
  end
  local vp = viewportSize()
  return vp.X, vp.Y + guiInset().Y
end
local MIN_WIN_W, MIN_WIN_H = 430, 340
local function topEdge(gui)
  local _, SH = screenSpace(gui)
  local gy = guiInset().Y
  if gy <= 0 then return 0 end
  return math.min(gy, math.max(0, SH - MIN_WIN_H))
end
local function clampTopLeft(x, y, w, h, gui)
  local SW, SH = screenSpace(gui)
  local minY = topEdge(gui)
  return clamp(x, 0, math.max(0, SW - w)), clamp(y, minY, math.max(minY, SH - h))
end
local function maxSizeAt(x, y, gui)
  local SW, SH = screenSpace(gui)
  return math.max(MIN_WIN_W, SW - x), math.max(MIN_WIN_H, SH - y)
end
local asciiBusy = false
local function normBackground(v)
  if type(v) ~= "string" then return nil end
  v = string.lower(v)
  if v == "petals" or v == "petal" or v == "blossoms" or v == "blossom" then return "petals" end
  if v == "ascii" or v == "ascii path" or v == "ascii_path" or v == "asciipath" or v == "path" then return "ascii" end
  if v == "none" or v == "off" or v == "false" then return "none" end
  return nil
end

local SITE_ICON_B64 = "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"
local function isImageIcon(icon)
  if type(icon) ~= "string" then return false end
  return string.sub(icon, 1, 10) == "rbxassetid"
    or string.sub(icon, 1, 11) == "rbxasset://"
    or string.sub(icon, 1, 4) == "http"
end
local function siteIconUrl()
  local g = (type(getgenv) == "function" and getgenv()) or {}
  if type(g.SakuraHubUI_SiteIcon) == "string" and g.SakuraHubUI_SiteIcon ~= "" then return g.SakuraHubUI_SiteIcon end
  if type(getcustomasset) ~= "function" or type(writefile) ~= "function" then return nil end
  local ok, url = pcall(function()
    local have = false
    if type(isfile) == "function" then
      local okf, f = pcall(isfile, "SakuraHubUI_icon.png")
      have = okf and f == true
    end
    if not have then
      local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
      local map = {}
      for i = 1, #chars do map[string.sub(chars, i, i)] = i - 1 end
      local src = SITE_ICON_B64
      local out, n, i = table.create(math.floor(#src * 3 / 4)), 0, 1
      while i + 1 <= #src do
        local c1, c2 = map[string.sub(src, i, i)], map[string.sub(src, i + 1, i + 1)]
        if not c1 or not c2 then break end
        local s3, s4 = string.sub(src, i + 2, i + 2), string.sub(src, i + 3, i + 3)
        local c3, c4 = map[s3] or 0, map[s4] or 0
        local v = c1 * 262144 + c2 * 4096 + c3 * 64 + c4
        n = n + 1; out[n] = string.char(math.floor(v / 65536) % 256)
        if s3 ~= "=" and s3 ~= "" then n = n + 1; out[n] = string.char(math.floor(v / 256) % 256) end
        if s4 ~= "=" and s4 ~= "" then n = n + 1; out[n] = string.char(v % 256) end
        i = i + 4
      end
      writefile("SakuraHubUI_icon.png", table.concat(out, "", 1, n))
    end
    return tostring(getcustomasset("SakuraHubUI_icon.png"))
  end)
  if ok and type(url) == "string" and #url > 4 then
    g.SakuraHubUI_SiteIcon = url
    return url
  end
  return nil
end
local function makeIcon(parent, icon, size)
  local circle = new("Frame", {
    Name = "Icon",
    Size = UDim2.fromOffset(size, size),
    BackgroundColor3 = P.surface3,
    BorderSizePixel = 0,
    ZIndex = 16,
  }, parent)
  corner(circle, UDim.new(1, 0))
  local ist = stroke(circle, P.border, 1, 0.84)
  local glyph
  local isImg = isImageIcon(icon)
  if isImg then
    glyph = new("ImageLabel", {
      Name = "Glyph",
      BackgroundTransparency = 1,
      Image = icon,
      Size = UDim2.new(1, -14, 1, -14),
      Position = UDim2.fromOffset(7, 7),
      ZIndex = 17,
    }, circle)
    corner(glyph, UDim.new(1, 0))
  else
    glyph = new("TextLabel", {
      Name = "Glyph",
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 1, 0),
      Text = tostring(icon or "✨"),
      Font = F.med,
      TextSize = math.floor(size * 0.5),
      TextColor3 = P.text,
      ZIndex = 17,
    }, circle)
  end
  return circle, ist, glyph, isImg
end

local function makeChevron(parent, color, z)
  z = z or 17
  local box = new("Frame", {
    Name = "Chevron",
    BackgroundTransparency = 1,
    Size = UDim2.fromOffset(12, 9),
    ZIndex = z,
  }, parent)
  local a = new("Frame", {
    Name = "BarA",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromOffset(3.8, 4),
    Size = UDim2.fromOffset(2, 8),
    Rotation = -45,
    BackgroundColor3 = color or P.muted,
    BorderSizePixel = 0,
    ZIndex = z,
  }, box)
  local b = new("Frame", {
    Name = "BarB",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromOffset(8.2, 4),
    Size = UDim2.fromOffset(2, 8),
    Rotation = 45,
    BackgroundColor3 = color or P.muted,
    BorderSizePixel = 0,
    ZIndex = z,
  }, box)
  return box, a, b
end

local function makeMiniSlider(win, parent, opt)
  local hit = new("Frame", {
    Name = opt.Name or "Slider",
    Position = UDim2.fromOffset(opt.X or 0, opt.Y or 0),
    Size = UDim2.fromOffset(opt.W or 120, 16),
    BackgroundTransparency = 1,
    ZIndex = opt.ZIndex or 243,
  }, parent)
  local track = new("Frame", {
    Name = "Track",
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0, 0, 0.5, 0),
    Size = UDim2.new(1, 0, 0, 4),
    BackgroundColor3 = P.surface3,
    BorderSizePixel = 0,
    ZIndex = (opt.ZIndex or 243) + 1,
  }, hit)
  corner(track, UDim.new(1, 0))
  local fill = new("Frame", {
    Name = "Fill",
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = P.accent,
    BorderSizePixel = 0,
    ZIndex = (opt.ZIndex or 243) + 2,
  }, track)
  corner(fill, UDim.new(1, 0))
  local knob = new("Frame", {
    Name = "Knob",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0, 0, 0.5, 0),
    Size = UDim2.fromOffset(12, 12),
    BackgroundColor3 = P.text,
    BorderSizePixel = 0,
    ZIndex = (opt.ZIndex or 243) + 3,
  }, track)
  corner(knob, UDim.new(1, 0))
  paint(win, function()
    track.BackgroundColor3 = P.surface3
    fill.BackgroundColor3 = P.accent
    knob.BackgroundColor3 = P.text
  end)
  local minV, maxV = tonumber(opt.Min) or 0, tonumber(opt.Max) or 100
  local api = { value = clamp(tonumber(opt.Value) or minV, minV, maxV) }
  local function draw()
    local rel = 0
    if maxV > minV then rel = clamp((api.value - minV) / (maxV - minV), 0, 1) end
    fill.Size = UDim2.new(rel, 0, 1, 0)
    knob.Position = UDim2.new(rel, 0, 0.5, 0)
  end
  local function fromX(px, live)
    local rel = clamp((px - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
    api.value = minV + rel * (maxV - minV)
    draw()
    if opt.OnChange then opt.OnChange(api.value, live) end
  end
  local dragging = false
  hit.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
      dragging = true
      fromX(input.Position.X, true)
    end
  end)
  win.conns[#win.conns + 1] = UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
      fromX(input.Position.X, true)
    end
  end)
  win.conns[#win.conns + 1] = UserInputService.InputEnded:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
      dragging = false
      if opt.OnRelease then opt.OnRelease(api.value) end
    end
  end)
  api.Set = function(v, silent)
    api.value = clamp(tonumber(v) or api.value, minV, maxV)
    draw()
    if not silent and opt.OnChange then opt.OnChange(api.value, false) end
  end
  api.Get = function() return api.value end
  api.Track = track
  api.Hit = hit
  draw()
  return api
end

local function buildCard(tab, o, height, clickable, rightInset)
  local win = tab.Window
  tab.Order = tab.Order + 1
  local radius = (height <= 68) and UDim.new(1, 0) or UDim.new(0, 18)
  local cls = clickable and "TextButton" or "Frame"
  local props = {
    Name = "Card_" .. tostring(o.Name or "item"),
    Size = UDim2.new(1, 0, 0, height),
    BackgroundColor3 = P.surface,
    BackgroundTransparency = P.cardTransparency,
    BorderSizePixel = 0,
    LayoutOrder = tab.Order,
    ZIndex = 15,
  }
  if clickable then
    props.AutoButtonColor = false
    props.Text = ""
  end
  local card = new(cls, props, tab.Page)
  if win._index then win:_index(tab, o, card) end
  corner(card, radius)
  local st = stroke(card, P.border, 1, 0.84)
  paint(win, function()
    card.BackgroundColor3 = P.surface
    card.BackgroundTransparency = P.cardTransparency
    st.Color = P.border
    st.Transparency = 0.84
  end)
  card.MouseEnter:Connect(function()
    st.Color = P.borderHover
    st.Transparency = 0.7
    if clickable then card.BackgroundColor3 = P.surface2 end
  end)
  card.MouseLeave:Connect(function()
    st.Color = P.border
    st.Transparency = 0.84
    if clickable then card.BackgroundColor3 = P.surface end
  end)
  local glyph, isImg
  if o.Icon ~= false then
    local circle, ist, g, img = makeIcon(card, o.Icon or "✨", 36)
    circle.Position = UDim2.new(0, 12, 0.5, -18)
    glyph, isImg = g, img
    if not img then paint(win, function() glyph.TextColor3 = P.text end) end
    paint(win, function()
      circle.BackgroundColor3 = P.surface3
      ist.Color = P.border
    end)
  end
  local reserve = rightInset or 16
  local title = new("TextLabel", {
    Name = "Title",
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 58, 0, 0),
    Size = UDim2.new(1, -(58 + reserve), 1, 0),
    Text = tostring(o.Name or o.Text or ""),
    Font = F.med,
    TextSize = 14,
    TextColor3 = P.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 16,
  }, card)
  paint(win, function() title.TextColor3 = P.text end)
  local sub
  local subText = o.Sub or o.Description
  if subText and subText ~= "" then
    title.Position = UDim2.new(0, 58, 0, 11)
    title.Size = UDim2.new(1, -(58 + reserve), 0, 18)
    sub = new("TextLabel", {
      Name = "Sub",
      BackgroundTransparency = 1,
      Position = UDim2.new(0, 58, 0, 30),
      Size = UDim2.new(1, -(58 + reserve), 0, 16),
      Text = tostring(subText),
      Font = F.reg,
      TextSize = 12,
      TextColor3 = P.muted,
      TextXAlignment = Enum.TextXAlignment.Left,
      TextTruncate = Enum.TextTruncate.AtEnd,
      ZIndex = 16,
    }, card)
    paint(win, function() sub.TextColor3 = P.muted end)
  end
  return card, st, title, sub
end

local function buildButton(tab, o)
  local win = tab.Window
  local card, st = buildCard(tab, o, (o.Sub and o.Sub ~= "") and 62 or 54, true, 44)
  local arrow = new("TextLabel", {
    Name = "Arrow",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -18, 0.5, 0),
    Size = UDim2.fromOffset(22, 22),
    Text = "→",
    Font = F.med,
    TextSize = 16,
    TextColor3 = P.muted,
    ZIndex = 16,
  }, card)
  paint(win, function() arrow.TextColor3 = P.muted end)
  card.MouseEnter:Connect(function() arrow.TextColor3 = P.accentText end)
  card.MouseLeave:Connect(function() arrow.TextColor3 = P.muted end)
  card.MouseButton1Click:Connect(function()
    safeCall(o.Callback)
  end)
  return { Frame = card }
end

local function buildToggle(tab, o)
  local win = tab.Window
  local savedHit = o.Flag ~= nil and win.flags[o.Flag] ~= nil
  local on = initialFlag(win, o, (o.CurrentValue == true) or (o.Default == true))
  local card, st = buildCard(tab, o, (o.Sub and o.Sub ~= "") and 62 or 54, true, 66)
  local track = new("Frame", {
    Name = "Switch",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -14, 0.5, 0),
    Size = UDim2.fromOffset(46, 26),
    BackgroundColor3 = P.surface3,
    BorderSizePixel = 0,
    ZIndex = 16,
  }, card)
  corner(track, UDim.new(1, 0))
  local tst = stroke(track, P.border, 1, 0.84)
  local thumb = new("Frame", {
    Name = "Thumb",
    Position = UDim2.fromOffset(3, 3),
    Size = UDim2.fromOffset(20, 20),
    BackgroundColor3 = P.text,
    BorderSizePixel = 0,
    ZIndex = 17,
  }, track)
  corner(thumb, UDim.new(1, 0))
  local handle = {}
  local function draw(animate)
    local trackColor = on and P.accent or P.surface3
    local pos = on and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3)
    if animate then
      tw(track, 0.16, { BackgroundColor3 = trackColor })
      tw(thumb, 0.16, { Position = pos })
    else
      track.BackgroundColor3 = trackColor
      thumb.Position = pos
    end
    thumb.BackgroundColor3 = on and P.onAccent or P.text
    tst.Color = on and P.accentText or P.border
  end
  paint(win, function() draw(false) end)
  local function apply(v, silent)
    on = v == true
    draw(true)
    storeFlag(win, o, on)
    if not silent then safeCall(o.Callback, on) end
  end
  card.MouseButton1Click:Connect(function() apply(not on, false) end)
  handle.Frame = card
  handle.Get = function() return on end
  handle.Set = function(self, v, silent) apply(v == true, silent == true) end
  handle._silentSet = function(v) apply(v == true, true) end
  if o.Flag then win.flagEls[o.Flag] = handle end
  draw(false)
  if savedHit and on ~= (o.CurrentValue == true) then
    task.defer(function() safeCall(o.Callback, on) end)
  end
  return handle
end

local function buildSlider(tab, o)
  local win = tab.Window
  local range = type(o.Range) == "table" and o.Range or {}
  local minV = tonumber(o.Min or range[1] or range.min) or 0
  local maxV = tonumber(o.Max or range[2] or range.max) or 100
  local step = tonumber(o.Step) or 1
  if step <= 0 then step = 1 end
  local suffix = o.Suffix or o.SuffixText or ""
  local value = initialFlag(win, o, tonumber(o.CurrentValue or o.Value or o.Default) or minV)
  local card, st = buildCard(tab, o, 70, false, 96)
  local valueLbl = new("TextLabel", {
    Name = "Value",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -16, 0, 11),
    Size = UDim2.new(0, 84, 0, 18),
    Text = "",
    Font = F.med,
    TextSize = 13,
    TextColor3 = P.accentText,
    TextXAlignment = Enum.TextXAlignment.Right,
    ZIndex = 16,
  }, card)
  paint(win, function() valueLbl.TextColor3 = P.accentText end)
  local track = new("Frame", {
    Name = "Track",
    Position = UDim2.new(0, 58, 1, -23),
    Size = UDim2.new(1, -(58 + 16), 0, 6),
    BackgroundColor3 = P.surface3,
    BorderSizePixel = 0,
    ZIndex = 16,
  }, card)
  corner(track, UDim.new(1, 0))
  local fill = new("Frame", {
    Name = "Fill",
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = P.accent,
    BorderSizePixel = 0,
    ZIndex = 17,
  }, track)
  corner(fill, UDim.new(1, 0))
  local fgrad = new("UIGradient", { Color = gradSeq(P.grad) }, fill)
  local thumb = new("Frame", {
    Name = "Thumb",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0, 0, 0.5, 0),
    Size = UDim2.fromOffset(16, 16),
    BackgroundColor3 = P.text,
    BorderSizePixel = 0,
    ZIndex = 18,
  }, track)
  corner(thumb, UDim.new(1, 0))
  local tst = stroke(thumb, P.accent, 2, 0)
  paint(win, function()
    track.BackgroundColor3 = P.surface3
    fgrad.Color = gradSeq(P.grad)
    thumb.BackgroundColor3 = P.text
    tst.Color = P.accent
  end)
  local handle = {}
  local function draw()
    local rel = 0
    if maxV > minV then rel = clamp((value - minV) / (maxV - minV), 0, 1) end
    fill.Size = UDim2.new(rel, 0, 1, 0)
    thumb.Position = UDim2.new(rel, 0, 0.5, 0)
    valueLbl.Text = fmtValue(value) .. suffix
  end
  local function apply(v, silent, live)
    v = tonumber(v) or minV
    v = minV + math.floor((v - minV) / step + 0.5) * step
    v = clamp(v, minV, maxV)
    value = v
    draw()
    if live then
      if o.Flag then win.flags[o.Flag] = value end
    else
      storeFlag(win, o, value)
    end
    if not silent then safeCall(o.Callback, value) end
  end
  local dragging = false
  local function fromPointer(x, live)
    local rel = (x - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X)
    if rel >= 1 then
      apply(maxV, false, live)
      return
    end
    apply(minV + clamp(rel, 0, 1) * (maxV - minV), false, live)
  end
  card.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
      dragging = true
      fromPointer(input.Position.X, true)
    end
  end)
  win:AddConnection(UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
      fromPointer(input.Position.X, true)
    end
  end))
  win:AddConnection(UserInputService.InputEnded:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
      dragging = false
      storeFlag(win, o, value)
    end
  end))
  handle.Frame = card
  handle.Get = function() return value end
  handle.Set = function(self, v, silent) apply(v, silent == true) end
  handle._silentSet = function(v) apply(v, true) end
  if o.Flag then win.flagEls[o.Flag] = handle end
  value = minV + math.floor((value - minV) / step + 0.5) * step
  value = clamp(value, minV, maxV)
  draw()
  return handle
end

local function buildDropdown(tab, o)
  local win = tab.Window
  local options = {}
  for i, v in ipairs(o.Options or {}) do
    if type(v) == "table" then
      options[i] = tostring(v.Name or v.name or v.Value or v.value or v[1] or "")
    else
      options[i] = tostring(v)
    end
  end
  local multi = o.Multi == true or o.MultiSelect == true
  local multiSel = {}
  local function listCopy()
    local c = {}
    for i, x in ipairs(multiSel) do c[i] = x end
    return c
  end
  local function isSel(opt)
    for _, x in ipairs(multiSel) do if x == opt then return true end end
    return false
  end
  local function toList(v)
    local list = {}
    local function add(x)
      x = tostring(x)
      for _, opt in ipairs(options) do
        if opt == x then
          for _, y in ipairs(list) do if y == x then return end end
          list[#list + 1] = x
          return
        end
      end
    end
    if type(v) == "table" then
      for _, x in ipairs(v) do add(x) end
    elseif v ~= nil then
      add(v)
    end
    local ordered = {}
    for _, opt in ipairs(options) do
      for _, x in ipairs(list) do if x == opt then ordered[#ordered + 1] = opt end end
    end
    return ordered
  end
  local current = nil
  if multi then
    if o.Flag and type(win.flags[o.Flag]) == "table" then
      multiSel = toList(win.flags[o.Flag])
    else
      multiSel = toList(o.CurrentOption or o.Default or o.Value)
      if o.Flag and win.flags[o.Flag] == nil then
        local c = {}
        for i, x in ipairs(multiSel) do c[i] = x end
        win.flags[o.Flag] = c
      end
    end
  else
    current = initialFlag(win, o, tostring(o.CurrentOption or o.Default or o.Value or options[1] or ""))
    if current == nil or current == "" then current = options[1] end
  end
  local titleText = tostring(o.Name or o.Text or "")
  local subText = o.Sub or o.Description
  local hasSub = (subText and subText ~= "") and true or false
  tab.Order = tab.Order + 1
  local container = new("Frame", {
    Name = "Dropdown_" .. tostring(o.Name or "item"),
    Size = UDim2.new(1, 0, 0, hasSub and 62 or 54),
    BackgroundTransparency = 1,
    AutomaticSize = Enum.AutomaticSize.Y,
    LayoutOrder = tab.Order,
    ZIndex = 15,
  }, tab.Page)
  local list = new("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
    FillDirection = Enum.FillDirection.Vertical,
  }, container)
  local header = new("TextButton", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, hasSub and 62 or 54),
    BackgroundColor3 = P.surface,
    BackgroundTransparency = P.cardTransparency,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "",
    LayoutOrder = 1,
    ZIndex = 16,
  }, container)
  corner(header, UDim.new(1, 0))
  local hst = stroke(header, P.border, 1, 0.84)
  paint(win, function()
    header.BackgroundColor3 = P.surface
    header.BackgroundTransparency = P.cardTransparency
    hst.Color = P.border
    hst.Transparency = 0.84
  end)
  header.MouseEnter:Connect(function()
    hst.Color = P.borderHover
    hst.Transparency = 0.7
    header.BackgroundColor3 = P.surface2
  end)
  header.MouseLeave:Connect(function()
    if not listFrame.Visible then
      hst.Color = P.border
      hst.Transparency = 0.84
      header.BackgroundColor3 = P.surface
    end
  end)
  if o.Icon ~= false then
    local circle, ist, glyph, isImg = makeIcon(header, o.Icon or "📋", 36)
    circle.Position = UDim2.new(0, 12, 0.5, -18)
    if not isImg then paint(win, function() glyph.TextColor3 = P.text end) end
    paint(win, function()
      circle.BackgroundColor3 = P.surface3
      ist.Color = P.border
    end)
  end
  local title = new("TextLabel", {
    Name = "Title",
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 58, 0, 0),
    Size = UDim2.new(1, -58 - 150, 1, 0),
    Text = titleText,
    Font = F.med,
    TextSize = 14,
    TextColor3 = P.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 17,
  }, header)
  paint(win, function() title.TextColor3 = P.text end)
  if hasSub then
    title.Position = UDim2.new(0, 58, 0, 11)
    title.Size = UDim2.new(1, -58 - 150, 0, 18)
    local sub = new("TextLabel", {
      Name = "Sub",
      BackgroundTransparency = 1,
      Position = UDim2.new(0, 58, 0, 30),
      Size = UDim2.new(1, -58 - 150, 0, 16),
      Text = tostring(subText),
      Font = F.reg,
      TextSize = 12,
      TextColor3 = P.muted,
      TextXAlignment = Enum.TextXAlignment.Left,
      TextTruncate = Enum.TextTruncate.AtEnd,
      ZIndex = 17,
    }, header)
    paint(win, function() sub.TextColor3 = P.muted end)
  end

  local valueLbl = new("TextLabel", {
    Name = "Value",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -32, 0.5, 0),
    Size = UDim2.new(0, 112, 0, 20),
    Text = "",
    Font = F.med,
    TextSize = 12,
    TextColor3 = P.accentText,
    TextXAlignment = Enum.TextXAlignment.Right,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 17,
  }, header)
  local chev, chevA, chevB = makeChevron(header, P.muted, 17)
  chev.AnchorPoint = Vector2.new(1, 0.5)
  chev.Position = UDim2.new(1, -13, 0.5, 0)
  paint(win, function()
    valueLbl.TextColor3 = P.accentText
    chevA.BackgroundColor3 = P.muted
    chevB.BackgroundColor3 = P.muted
  end)
  local rows = #options
  local listH = math.min(rows, 6) * 37 + 7
  local listFrame = new("ScrollingFrame", {
    Name = "List",
    Size = UDim2.new(1, 0, 0, listH),
    BackgroundColor3 = P.surface,
    BackgroundTransparency = P.cardTransparency,
    BorderSizePixel = 0,
    CanvasSize = UDim2.new(0, 0, 0, rows * 37 + 7),
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = P.muted2,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    Visible = false,
    LayoutOrder = 2,
    ZIndex = 16,
  }, container)
  corner(listFrame, UDim.new(0, 16))
  local lst = stroke(listFrame, P.border, 1, 0.84)
  new("UIPadding", {
    PaddingTop = UDim.new(0, 5),
    PaddingBottom = UDim.new(0, 5),
    PaddingLeft = UDim.new(0, 5),
    PaddingRight = UDim.new(0, 5),
  }, listFrame)
  new("UIListLayout", {
    Padding = UDim.new(0, 3),
    SortOrder = Enum.SortOrder.LayoutOrder,
  }, listFrame)
  paint(win, function()
    listFrame.BackgroundColor3 = P.surface
    listFrame.BackgroundTransparency = P.cardTransparency
    lst.Color = P.border
    listFrame.ScrollBarImageColor3 = P.muted2
  end)
  local handle = {}
  local itemRows = {}
  local function rowPaintAll()
    for _, r in ipairs(itemRows) do
      if r.paint then r.paint() end
    end
  end
  paint(win, rowPaintAll)
  local function drawValue()
    if multi then
      local n = #multiSel
      if n == 0 then
        valueLbl.Text = "None"
      elseif n <= 2 then
        valueLbl.Text = table.concat(multiSel, ", ")
      else
        valueLbl.Text = multiSel[1] .. " +" .. tostring(n - 1)
      end
    else
      valueLbl.Text = (current ~= nil and current ~= "") and tostring(current) or ""
    end
  end
  local function refreshRows()
    for _, r in ipairs(itemRows) do r.btn:Destroy() end
    itemRows = {}
    for i, opt in ipairs(options) do
      local btn = new("TextButton", {
        Name = "Item_" .. i,
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = P.surface,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
        LayoutOrder = i,
        ZIndex = 17,
      }, listFrame)
      corner(btn, UDim.new(1, 0))
      local lbl = new("TextLabel", {
        Name = "Text",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 14, 0, 0),
        Size = UDim2.new(1, -28, 1, 0),
        Text = opt,
        Font = F.med,
        TextSize = 13,
        TextColor3 = P.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 18,
      }, btn)
      local chk = nil
      if multi then
        chk = new("TextLabel", {
          Name = "Check",
          BackgroundTransparency = 1,
          AnchorPoint = Vector2.new(1, 0.5),
          Position = UDim2.new(1, -12, 0.5, 0),
          Size = UDim2.fromOffset(16, 16),
          Text = "✓",
          Font = F.bold,
          TextSize = 13,
          TextColor3 = P.accentText,
          ZIndex = 18,
        }, btn)
        lbl.Size = UDim2.new(1, -44, 1, 0)
      end
      local row = { btn = btn, lbl = lbl, opt = opt, multi = multi }
      row.paint = function()
        local sel
        if row.multi then
          local yes = false
          for _, x in ipairs(multiSel) do if x == opt then yes = true end end
          sel = yes
        else
          sel = (opt == current)
        end
        row.sel = sel
        btn.BackgroundTransparency = sel and 0.86 or 1
        btn.BackgroundColor3 = P.accent
        lbl.TextColor3 = sel and P.accentText or P.muted
        if chk then
          chk.TextColor3 = P.accentText
          chk.Visible = sel
        end
      end
      itemRows[#itemRows + 1] = row
      btn.MouseEnter:Connect(function()
        if not row.sel then
          btn.BackgroundColor3 = P.surface3
          btn.BackgroundTransparency = 0
        end
      end)
      btn.MouseLeave:Connect(function() row.paint() end)
      btn.MouseButton1Click:Connect(function()
        if row.multi then
          local opt2 = row.opt
          local idx = nil
          for i2, x in ipairs(multiSel) do if x == opt2 then idx = i2 end end
          if idx then
            table.remove(multiSel, idx)
          else
            local rebuilt = {}
            local added = false
            for _, x in ipairs(options) do
              if x == opt2 and not added then
                rebuilt[#rebuilt + 1] = opt2
                added = true
              elseif isSel(x) then
                rebuilt[#rebuilt + 1] = x
              end
            end
            if not added then rebuilt[#rebuilt + 1] = opt2 end
            multiSel = rebuilt
          end
          drawValue()
          rowPaintAll()
          storeFlag(win, o, listCopy())
          safeCall(o.Callback, listCopy())
        else
          handle.Set(handle, opt)
          handle.Close()
        end
      end)
    end
    rowPaintAll()
  end

  handle.Frame = container
  handle.Get = function()
    if multi then return listCopy() end
    return current
  end
  handle.Set = function(self, v, silent)
    if multi then
      multiSel = toList(v)
      drawValue()
      rowPaintAll()
      storeFlag(win, o, listCopy())
      if not (silent == true) then safeCall(o.Callback, listCopy()) end
      return
    end
    if v == nil then return end
    v = tostring(v)
    current = v
    drawValue()
    rowPaintAll()
    storeFlag(win, o, current)
    if not (silent == true) then safeCall(o.Callback, current) end
  end
  handle._silentSet = function(v) handle.Set(handle, v, true) end
  handle.Open = function()
    if win.openList and win.openList ~= handle then win.openList.Close() end
    listFrame.Visible = true
    hst.Color = P.accentText
    win.openList = handle
  end
  handle.Close = function()
    listFrame.Visible = false
    hst.Color = P.border
    if win.openList == handle then win.openList = nil end
  end
  handle.Refresh = function(newOptions, keepCurrent)
    options = {}
    for i, v in ipairs(newOptions or {}) do
      if type(v) == "table" then
        options[i] = tostring(v.Name or v.name or v.Value or v.value or v[1] or "")
      else
        options[i] = tostring(v)
      end
    end
    if multi then
      multiSel = toList(multiSel)
      storeFlag(win, o, listCopy())
    else
      if keepCurrent ~= true then
        local found = nil
        for _, v in ipairs(options) do if v == current then found = v end end
        current = found or options[1]
      end
      storeFlag(win, o, current)
    end
    rows = #options
    listFrame.CanvasSize = UDim2.new(0, 0, 0, rows * 37 + 7)
    listFrame.Size = UDim2.new(1, 0, 0, math.min(rows, 6) * 37 + 7)
    drawValue()
    refreshRows()
  end
  header.MouseButton1Click:Connect(function()
    if listFrame.Visible then handle.Close() else handle.Open() end
  end)
  if o.Flag then win.flagEls[o.Flag] = handle end
  if win._index then win:_index(tab, o, container) end
  drawValue()
  refreshRows()
  return handle
end

local function buildInput(tab, o)
  local win = tab.Window
  local numbersOnly = o.NumbersOnly == true or o.Numeric == true
  local allowDecimal = o.Decimal == true or o.AllowDecimal == true
  local function filter(s)
    s = tostring(s or "")
    if numbersOnly then
      if allowDecimal then
        s = string.gsub(s, "[^%d%.%-]", "")
      else
        s = string.gsub(s, "[^%d%-]", "")
      end
    end
    return s
  end
  local text = filter(initialFlag(win, o, tostring(o.CurrentValue or o.Value or o.Default or "")))
  local card = buildCard(tab, o, 62, false, 196)
  local box = new("TextBox", {
    Name = "Box",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -14, 0.5, 0),
    Size = UDim2.fromOffset(176, 34),
    BackgroundColor3 = P.surface3,
    BorderSizePixel = 0,
    Text = text,
    PlaceholderText = tostring(o.Placeholder or o.PlaceholderText or "Type here"),
    PlaceholderColor3 = P.muted2,
    TextColor3 = P.text,
    Font = F.reg,
    TextSize = 13,
    ClearTextOnFocus = false,
    ZIndex = 17,
  }, card)
  corner(box, UDim.new(1, 0))
  local bst = stroke(box, P.border, 1, 0.84)
  paint(win, function()
    box.BackgroundColor3 = P.surface3
    box.TextColor3 = P.text
    box.PlaceholderColor3 = P.muted2
    bst.Color = P.border
  end)
  local handle = {}
  local function commit(v, silent)
    text = numbersOnly and filter(v) or tostring(v or "")
    if box.Text ~= text then box.Text = text end
    storeFlag(win, o, text)
    if not silent then safeCall(o.Callback, text) end
  end
  box:GetPropertyChangedSignal("Text"):Connect(function()
    if numbersOnly then
      local f = filter(box.Text)
      if f ~= box.Text then box.Text = f end
    end
  end)
  box.FocusLost:Connect(function()
    commit(box.Text, false)
    bst.Color = P.border
  end)
  box.Focused:Connect(function()
    bst.Color = P.accentText
  end)
  card.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
      pcall(function() box:CaptureFocus() end)
    end
  end)
  handle.Frame = card
  handle.Get = function() return box.Text end
  handle.Set = function(self, v, silent)
    text = numbersOnly and filter(v) or tostring(v or "")
    box.Text = text
    commit(text, silent == true)
  end
  handle._silentSet = function(v) handle.Set(handle, v, true) end
  if o.Flag then win.flagEls[o.Flag] = handle end
  return handle
end

local function keyName(key)
  if typeof(key) == "string" then return key end
  if key == nil or key == Enum.KeyCode.Unknown then return "None" end
  return tostring(key.Name)
end

local function buildKeybind(tab, o)
  local win = tab.Window
  local cur = initialFlag(win, o, keyName(o.CurrentKey or o.Default or o.Key or Enum.KeyCode.Unknown))
  local keyCb = o.Callback or o.ChangedCallback
  local card = buildCard(tab, o, (o.Sub and o.Sub ~= "") and 62 or 54, true, 130)
  local chip = new("Frame", {
    Name = "Key",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -14, 0.5, 0),
    Size = UDim2.new(0, 0, 0, 28),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundColor3 = P.surface2,
    BorderSizePixel = 0,
    ZIndex = 16,
  }, card)
  corner(chip, UDim.new(1, 0))
  local cp = new("UIPadding", {
    PaddingLeft = UDim.new(0, 10),
    PaddingRight = UDim.new(0, 10),
  }, chip)
  local cst = stroke(chip, P.border, 1, 0.84)
  local keyLbl = new("TextLabel", {
    Name = "KeyName",
    BackgroundTransparency = 1,
    Size = UDim2.new(0, 0, 1, 0),
    AutomaticSize = Enum.AutomaticSize.X,
    Text = cur,
    Font = F.med,
    TextSize = 12,
    TextColor3 = P.accentText,
    ZIndex = 17,
  }, chip)
  paint(win, function()
    chip.BackgroundColor3 = P.surface2
    cst.Color = P.border
    keyLbl.TextColor3 = P.accentText
  end)
  local handle = {}
  local function draw()
    keyLbl.Text = win.listening == handle and "Press a key…" or cur
    cst.Color = win.listening == handle and P.accentText or P.border
  end
  local function apply(key, silent)
    cur = keyName(key)
    if win.listening == handle then win.listening = nil end
    draw()
    storeFlag(win, o, cur)
    if not silent then safeCall(keyCb, cur) end
  end
  handle.Frame = card
  handle.Get = function() return cur end
  handle.Set = function(self, key, silent) apply(key, silent == true) end
  handle._silentSet = function(v) apply(v, true) end
  handle._apply = apply
  card.MouseButton1Click:Connect(function()
    if win.listening == handle then
      win.listening = nil
    else
      local prev = win.listening
      win.listening = handle
      if prev and prev._draw then prev._draw() end
    end
    draw()
  end)
  handle._draw = draw
  if o.Flag then win.flagEls[o.Flag] = handle end
  return handle
end

local function buildParagraph(tab, o)
  local win = tab.Window
  tab.Order = tab.Order + 1
  local card = new("Frame", {
    Name = "Paragraph_" .. tostring(o.Name or "text"),
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundColor3 = P.surface,
    BackgroundTransparency = P.cardTransparency,
    BorderSizePixel = 0,
    LayoutOrder = tab.Order,
    ZIndex = 15,
  }, tab.Page)
  corner(card, UDim.new(0, 18))
  local st = stroke(card, P.border, 1, 0.84)
  if win._index then win:_index(tab, o, card) end
  paint(win, function()
    card.BackgroundColor3 = P.surface
    card.BackgroundTransparency = P.cardTransparency
    st.Color = P.border
  end)
  local pad = new("UIPadding", {
    PaddingTop = UDim.new(0, 12),
    PaddingBottom = UDim.new(0, 12),
    PaddingLeft = UDim.new(0, 16),
    PaddingRight = UDim.new(0, 16),
  }, card)
  local lay = new("UIListLayout", {
    Padding = UDim.new(0, 3),
    SortOrder = Enum.SortOrder.LayoutOrder,
  }, card)
  if o.Name and o.Name ~= "" then
    local t = new("TextLabel", {
      Name = "Title",
      Size = UDim2.new(1, 0, 0, 18),
      BackgroundTransparency = 1,
      Text = tostring(o.Name or o.Title or ""),
      Font = F.med,
      TextSize = 13,
      TextColor3 = P.text,
      TextXAlignment = Enum.TextXAlignment.Left,
      LayoutOrder = 1,
      ZIndex = 16,
    }, card)
    paint(win, function() t.TextColor3 = P.text end)
  end
  local body = new("TextLabel", {
    Name = "Content",
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    Text = tostring(o.Content or o.Text or ""),
    Font = F.reg,
    TextSize = 12,
    TextColor3 = P.muted,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    LayoutOrder = 2,
    ZIndex = 16,
  }, card)
  paint(win, function() body.TextColor3 = P.muted end)
  return {
    Frame = card,
    Set = function(self, text)
      local t = tostring(text or "")
      if win._clean then t = win:_clean(t) end
      body.Text = t
    end,
  }
end

local function buildColorPicker(tab, o)
  local win = tab.Window
  local defCol = parseColor(o.CurrentValue or o.Default or o.Color or o.Value) or Color3.fromRGB(255, 95, 175)
  local col = defCol
  if o.Flag and type(win.flags[o.Flag]) == "string" then
    col = parseColor(win.flags[o.Flag]) or defCol
  elseif o.Flag and win.flags[o.Flag] == nil then
    win.flags[o.Flag] = hexColor(col)
  end
  local titleText = tostring(o.Name or o.Text or "")
  local subText = o.Sub or o.Description
  local hasSub = (subText and subText ~= "") and true or false
  tab.Order = tab.Order + 1
  local container = new("Frame", {
    Name = "ColorPicker_" .. tostring(o.Name or "color"),
    Size = UDim2.new(1, 0, 0, hasSub and 62 or 54),
    BackgroundTransparency = 1,
    AutomaticSize = Enum.AutomaticSize.Y,
    LayoutOrder = tab.Order,
    ZIndex = 15,
  }, tab.Page)
  new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = Enum.FillDirection.Vertical }, container)
  local header = new("TextButton", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, hasSub and 62 or 54),
    BackgroundColor3 = P.surface,
    BackgroundTransparency = P.cardTransparency,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "",
    LayoutOrder = 1,
    ZIndex = 16,
  }, container)
  corner(header, UDim.new(1, 0))
  local hst = stroke(header, P.border, 1, 0.84)
  paint(win, function()
    header.BackgroundColor3 = P.surface
    header.BackgroundTransparency = P.cardTransparency
    hst.Color = P.border
  end)
  header.MouseEnter:Connect(function() hst.Color = P.borderHover hst.Transparency = 0.7 end)
  header.MouseLeave:Connect(function()
    if not panel.Visible then hst.Color = P.border hst.Transparency = 0.84 end
  end)
  if o.Icon ~= false then
    local circle, ist, glyph, isImg = makeIcon(header, o.Icon or "🎨", 36)
    circle.Position = UDim2.new(0, 12, 0.5, -18)
    if not isImg then paint(win, function() glyph.TextColor3 = P.text end) end
    paint(win, function() circle.BackgroundColor3 = P.surface3 ist.Color = P.border end)
  end
  local title = new("TextLabel", {
    Name = "Title",
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(58, hasSub and 11 or 0),
    Size = UDim2.new(1, -58 - 78, hasSub and 18 or 54),
    Text = titleText,
    Font = F.med,
    TextSize = 14,
    TextColor3 = P.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = hasSub and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 17,
  }, header)
  paint(win, function() title.TextColor3 = P.text end)
  if hasSub then
    local sub = new("TextLabel", {
      Name = "Sub",
      BackgroundTransparency = 1,
      Position = UDim2.fromOffset(58, 30),
      Size = UDim2.new(1, -58 - 78, 0, 16),
      Text = tostring(subText),
      Font = F.reg,
      TextSize = 12,
      TextColor3 = P.muted,
      TextXAlignment = Enum.TextXAlignment.Left,
      TextTruncate = Enum.TextTruncate.AtEnd,
      ZIndex = 17,
    }, header)
    paint(win, function() sub.TextColor3 = P.muted end)
  end
  local swatch = new("Frame", {
    Name = "Swatch",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -40, 0.5, 0),
    Size = UDim2.fromOffset(28, 22),
    BackgroundColor3 = col,
    BorderSizePixel = 0,
    ZIndex = 17,
  }, header)
  corner(swatch, UDim.new(0, 6))
  local swst = stroke(swatch, P.border, 1, 0.3)
  local chev, chevA, chevB = makeChevron(header, P.muted, 17)
  chev.AnchorPoint = Vector2.new(1, 0.5)
  chev.Position = UDim2.new(1, -13, 0.5, 0)
  paint(win, function() swst.Color = P.border chevA.BackgroundColor3 = P.muted chevB.BackgroundColor3 = P.muted end)
  local panel = new("Frame", {
    Name = "Panel",
    Size = UDim2.new(1, 0, 0, 178),
    BackgroundColor3 = P.surface,
    BackgroundTransparency = P.cardTransparency,
    BorderSizePixel = 0,
    Visible = false,
    LayoutOrder = 2,
    ZIndex = 16,
  }, container)
  corner(panel, UDim.new(0, 16))
  local pst = stroke(panel, P.border, 1, 0.84)
  new("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, panel)
  new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = Enum.FillDirection.Vertical }, panel)
  paint(win, function()
    panel.BackgroundColor3 = P.surface
    panel.BackgroundTransparency = P.cardTransparency
    pst.Color = P.border
  end)
  local grid = new("Frame", { Name = "Presets", Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1, LayoutOrder = 1, ZIndex = 17 }, panel)
  new("UIGridLayout", { CellSize = UDim2.fromOffset(22, 22), CellPadding = UDim2.fromOffset(4, 4), SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = Enum.FillDirection.Horizontal }, grid)
  local PRESETS = {
    Color3.fromRGB(255, 95, 175), Color3.fromRGB(255, 183, 197), Color3.fromRGB(185, 140, 255), Color3.fromRGB(124, 92, 255),
    Color3.fromRGB(91, 140, 255), Color3.fromRGB(25, 182, 217), Color3.fromRGB(46, 204, 192), Color3.fromRGB(46, 204, 128),
    Color3.fromRGB(154, 219, 74), Color3.fromRGB(255, 206, 79), Color3.fromRGB(255, 179, 71), Color3.fromRGB(255, 122, 89),
    Color3.fromRGB(255, 77, 94), Color3.fromRGB(255, 255, 255), Color3.fromRGB(158, 148, 192), Color3.fromRGB(27, 20, 46),
  }
  local presetBtns = {}
  local applyCol
  for i, pc in ipairs(PRESETS) do
    local b = new("TextButton", { Name = "Col_" .. i, BackgroundColor3 = pc, BorderSizePixel = 0, AutoButtonColor = false, Text = "", LayoutOrder = i, ZIndex = 18 }, grid)
    corner(b, UDim.new(0, 6))
    local s = stroke(b, P.border, 1, 0.4)
    presetBtns[#presetBtns + 1] = { btn = b, st = s, col = pc }
    b.MouseButton1Click:Connect(function()
      if applyCol then applyCol(pc, false, false) end
    end)
  end

  local function drawPresets()
    for _, pb in ipairs(presetBtns) do
      local same = math.abs(pb.col.R - col.R) < 0.02 and math.abs(pb.col.G - col.G) < 0.02 and math.abs(pb.col.B - col.B) < 0.02
      pb.st.Color = same and P.text or P.border
      pb.st.Thickness = same and 2 or 1
    end
  end
  local sliders = {}
  local function chanRow(letter, idx, order)
    local row = new("Frame", { Name = "Row_" .. letter, Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, LayoutOrder = order, ZIndex = 17 }, panel)
    local l = new("TextLabel", { Name = "L", BackgroundTransparency = 1, Position = UDim2.fromOffset(2, 0), Size = UDim2.fromOffset(14, 18), Text = letter, Font = F.med, TextSize = 11, TextColor3 = P.muted, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 18 }, row)
    paint(win, function() l.TextColor3 = P.muted end)
    local num = new("TextLabel", { Name = "Num", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(32, 18), Text = "0", Font = F.med, TextSize = 11, TextColor3 = P.text, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 18 }, row)
    paint(win, function() num.TextColor3 = P.text end)
    local cur = idx == 1 and math.floor(col.R * 255 + 0.5) or (idx == 2 and math.floor(col.G * 255 + 0.5) or math.floor(col.B * 255 + 0.5))
    local sl = makeMiniSlider(win, row, {
      Name = "Slider", X = 20, Y = 1, W = 100, Min = 0, Max = 255, Value = cur, ZIndex = 243,
      OnChange = function(v, live)
        local iv = math.floor(v + 0.5)
        local r, g, b = math.floor(col.R * 255 + 0.5), math.floor(col.G * 255 + 0.5), math.floor(col.B * 255 + 0.5)
        if idx == 1 then r = iv elseif idx == 2 then g = iv else b = iv end
        num.Text = tostring(iv)
        if applyCol then applyCol(Color3.fromRGB(r, g, b), false, live, idx) end
      end,
      OnRelease = function() storeFlag(win, o, hexColor(col)) end,
    })
    sl.Hit.Size = UDim2.new(1, -(20 + 44), 0, 16)
    sliders[idx] = { sl = sl, num = num }
  end
  chanRow("R", 1, 2)
  chanRow("G", 2, 3)
  chanRow("B", 3, 4)
  local hexRow = new("Frame", { Name = "HexRow", Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, LayoutOrder = 5, ZIndex = 17 }, panel)
  local hexBox = new("TextBox", {
    Name = "HexBox",
    Size = UDim2.new(1, -44, 1, 0),
    BackgroundColor3 = P.surface3,
    BorderSizePixel = 0,
    Text = "",
    PlaceholderText = "#ff5faf",
    PlaceholderColor3 = P.muted2,
    TextColor3 = P.text,
    Font = F.reg,
    TextSize = 12,
    ClearTextOnFocus = false,
    ZIndex = 18,
  }, hexRow)
  corner(hexBox, UDim.new(1, 0))
  local hbst = stroke(hexBox, P.border, 1, 0.84)
  local preview = new("Frame", { Name = "Preview", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(34, 26), BackgroundColor3 = col, BorderSizePixel = 0, ZIndex = 18 }, hexRow)
  corner(preview, UDim.new(0, 8))
  local prst = stroke(preview, P.border, 1, 0.3)
  paint(win, function()
    hexBox.BackgroundColor3 = P.surface3
    hexBox.TextColor3 = P.text
    hexBox.PlaceholderColor3 = P.muted2
    hbst.Color = P.border
    prst.Color = P.border
  end)
  local function syncFromCol(skipIdx)
    local r, g, b = math.floor(col.R * 255 + 0.5), math.floor(col.G * 255 + 0.5), math.floor(col.B * 255 + 0.5)
    swatch.BackgroundColor3 = col
    preview.BackgroundColor3 = col
    local hx = hexColor(col)
    if hexBox.Text ~= hx then hexBox.Text = hx end
    for i = 1, 3 do
      local s = sliders[i]
      if s then
        local v = i == 1 and r or (i == 2 and g or b)
        if i ~= skipIdx then s.sl.Set(v, true) end
        s.num.Text = tostring(v)
      end
    end
    drawPresets()
  end
  applyCol = function(newCol, silent, live, skipIdx)
    col = newCol
    syncFromCol(skipIdx)
    if not live then storeFlag(win, o, hexColor(col)) end
    if not silent then safeCall(o.Callback, col) end
  end
  hexBox.FocusLost:Connect(function()
    local c = parseColor(hexBox.Text)
    if c then
      applyCol(c, false, false)
    else
      hexBox.Text = hexColor(col)
    end
  end)
  local handle = {}
  handle.Frame = container
  handle.Get = function() return col end
  handle.Set = function(self, v, silent)
    local c = parseColor(v)
    if not c then return end
    applyCol(c, silent == true, false)
  end
  handle._silentSet = function(v) handle.Set(handle, v, true) end
  handle.Open = function()
    if win.openList and win.openList ~= handle then win.openList.Close() end
    panel.Visible = true
    hst.Color = P.accentText
    win.openList = handle
  end
  handle.Close = function()
    panel.Visible = false
    hst.Color = P.border
    if win.openList == handle then win.openList = nil end
  end
  header.MouseButton1Click:Connect(function()
    if panel.Visible then handle.Close() else handle.Open() end
  end)
  if o.Flag then win.flagEls[o.Flag] = handle end
  if win._index then win:_index(tab, o, container) end
  syncFromCol()
  return handle
end

local function buildSegmented(tab, o)
  local win = tab.Window
  local options = {}
  for i, v in ipairs(o.Options or {}) do
    if type(v) == "table" then
      options[i] = tostring(v.Name or v.name or v.Value or v[1] or "")
    else
      options[i] = tostring(v)
    end
  end
  local current = initialFlag(win, o, tostring(o.CurrentOption or o.Default or o.Value or options[1] or ""))
  if current == nil or current == "" then current = options[1] end
  local subText = o.Sub or o.Description
  local hasSub = (subText and subText ~= "") and true or false
  tab.Order = tab.Order + 1
  local card = new("Frame", {
    Name = "Segmented_" .. tostring(o.Name or "item"),
    Size = UDim2.new(1, 0, 0, hasSub and 94 or 84),
    BackgroundColor3 = P.surface,
    BackgroundTransparency = P.cardTransparency,
    BorderSizePixel = 0,
    LayoutOrder = tab.Order,
    ZIndex = 15,
  }, tab.Page)
  corner(card, UDim.new(0, 18))
  local st = stroke(card, P.border, 1, 0.84)
  paint(win, function()
    card.BackgroundColor3 = P.surface
    card.BackgroundTransparency = P.cardTransparency
    st.Color = P.border
  end)
  local title = new("TextLabel", {
    Name = "Title",
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(16, hasSub and 10 or 9),
    Size = UDim2.new(1, -32, 0, 18),
    Text = tostring(o.Name or o.Text or ""),
    Font = F.med,
    TextSize = 14,
    TextColor3 = P.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 16,
  }, card)
  paint(win, function() title.TextColor3 = P.text end)
  if hasSub then
    local sub = new("TextLabel", {
      Name = "Sub",
      BackgroundTransparency = 1,
      Position = UDim2.fromOffset(16, 28),
      Size = UDim2.new(1, -32, 0, 15),
      Text = tostring(subText),
      Font = F.reg,
      TextSize = 12,
      TextColor3 = P.muted,
      TextXAlignment = Enum.TextXAlignment.Left,
      TextTruncate = Enum.TextTruncate.AtEnd,
      ZIndex = 16,
    }, card)
    paint(win, function() sub.TextColor3 = P.muted end)
  end
  local row = new("Frame", {
    Name = "Options",
    Position = UDim2.new(0, 12, 0, hasSub and 52 or 42),
    Size = UDim2.new(1, -24, 0, 30),
    BackgroundTransparency = 1,
    ZIndex = 16,
  }, card)
  new("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 5),
    SortOrder = Enum.SortOrder.LayoutOrder,
    VerticalAlignment = Enum.VerticalAlignment.Center,
  }, row)
  local handle = {}
  local btns = {}
  local n = math.max(1, #options)
  local function draw()
    for _, it in ipairs(btns) do it.paint() end
  end
  for i, opt in ipairs(options) do
    local b = new("TextButton", {
      Name = "Seg_" .. i,
      Size = UDim2.new(1 / n, -(5 * (n - 1) / n), 1, 0),
      BackgroundColor3 = P.surface2,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = opt,
      Font = F.med,
      TextSize = 12,
      TextColor3 = P.muted,
      LayoutOrder = i,
      ZIndex = 17,
    }, row)
    corner(b, UDim.new(1, 0))
    local bst = stroke(b, P.border, 1, 0.84)
    local function paintBtn()
      local sel = opt == current
      b.BackgroundColor3 = sel and P.accent or P.surface2
      b.TextColor3 = sel and P.onAccent or P.muted
      bst.Color = sel and P.accent or P.border
    end
    b.MouseButton1Click:Connect(function() handle.Set(handle, opt) end)
    btns[#btns + 1] = { btn = b, paint = paintBtn }
    paint(win, paintBtn)
  end
  local function apply(v, silent)
    if v == nil then return end
    current = tostring(v)
    draw()
    storeFlag(win, o, current)
    if not silent then safeCall(o.Callback, current) end
  end
  handle.Frame = card
  handle.Get = function() return current end
  handle.Set = function(self, v, silent) apply(v, silent == true) end
  handle._silentSet = function(v) apply(v, true) end
  if o.Flag then win.flagEls[o.Flag] = handle end
  if win._index then win:_index(tab, o, card) end
  draw()
  return handle
end

local function buildNote(tab, o)
  local win = tab.Window
  tab.Order = tab.Order + 1
  local kind = string.lower(tostring(o.Type or "info"))
  local card = new("Frame", {
    Name = "Note_" .. tostring(o.Name or "note"),
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundColor3 = P.surface,
    BackgroundTransparency = P.cardTransparency,
    BorderSizePixel = 0,
    LayoutOrder = tab.Order,
    ZIndex = 15,
  }, tab.Page)
  corner(card, UDim.new(0, 16))
  local st = stroke(card, P.accent, 1, 0.55)
  new("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, card)
  new("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = Enum.FillDirection.Vertical }, card)
  local function kindColor()
    if kind == "warn" or kind == "warning" then return P.warn end
    if kind == "error" then return P.error end
    if kind == "success" or kind == "ok" then return P.ok end
    return P.accent
  end
  local head = new("TextLabel", {
    Name = "Title",
    Size = UDim2.new(1, 0, 0, 18),
    BackgroundTransparency = 1,
    RichText = true,
    Text = "",
    Font = F.med,
    TextSize = 13,
    TextColor3 = P.accentText,
    TextXAlignment = Enum.TextXAlignment.Left,
    LayoutOrder = 1,
    ZIndex = 16,
  }, card)
  local body = new("TextLabel", {
    Name = "Content",
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    Text = tostring(o.Content or o.Text or ""),
    Font = F.reg,
    TextSize = 12,
    TextColor3 = P.muted,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    LayoutOrder = 2,
    ZIndex = 16,
  }, card)
  local function draw()
    local kc = kindColor()
    local icon = o.Icon or ((kind == "error" and "❌") or ((kind == "warn" or kind == "warning") and "⚠️") or (kind == "success" and "✅") or "ℹ️")
    head.Text = '<font color="' .. hexColor(kc) .. '">' .. richText(icon) .. "</font>  " .. richText(o.Title or o.Name or "Note")
    head.TextColor3 = kc
    st.Color = kc
    body.TextColor3 = P.muted
    card.BackgroundColor3 = P.surface
    card.BackgroundTransparency = P.cardTransparency
  end
  paint(win, draw)
  draw()
  local handle = { Frame = card }
  handle.Set = function(self, text) body.Text = tostring(text or "") end
  if win._index then win:_index(tab, o, card) end
  return handle
end

local function buildProgress(tab, o)
  local win = tab.Window
  local minV = tonumber(o.Min) or 0
  local maxV = tonumber(o.Max) or 100
  if maxV <= minV then maxV = minV + 1 end
  local value = clamp(tonumber(o.CurrentValue or o.Value or o.Default) or minV, minV, maxV)
  if o.Flag and type(win.flags[o.Flag]) == "number" then
    value = clamp(win.flags[o.Flag], minV, maxV)
  elseif o.Flag and win.flags[o.Flag] == nil then
    win.flags[o.Flag] = value
  end
  local suffix = o.Suffix or ""
  tab.Order = tab.Order + 1
  local card = new("Frame", {
    Name = "Progress_" .. tostring(o.Name or "bar"),
    Size = UDim2.new(1, 0, 0, 66),
    BackgroundColor3 = P.surface,
    BackgroundTransparency = P.cardTransparency,
    BorderSizePixel = 0,
    LayoutOrder = tab.Order,
    ZIndex = 15,
  }, tab.Page)
  corner(card, UDim.new(0, 18))
  local st = stroke(card, P.border, 1, 0.84)
  paint(win, function()
    card.BackgroundColor3 = P.surface
    card.BackgroundTransparency = P.cardTransparency
    st.Color = P.border
  end)
  local title = new("TextLabel", {
    Name = "Title",
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(16, 10),
    Size = UDim2.new(1, -140, 0, 18),
    Text = tostring(o.Name or o.Text or ""),
    Font = F.med,
    TextSize = 14,
    TextColor3 = P.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 16,
  }, card)
  paint(win, function() title.TextColor3 = P.text end)
  local valueLbl = new("TextLabel", {
    Name = "Value",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -16, 0, 11),
    Size = UDim2.new(0, 110, 0, 18),
    Text = "",
    Font = F.med,
    TextSize = 13,
    TextColor3 = P.accentText,
    TextXAlignment = Enum.TextXAlignment.Right,
    ZIndex = 16,
  }, card)
  paint(win, function() valueLbl.TextColor3 = P.accentText end)
  local track = new("Frame", {
    Name = "Track",
    Position = UDim2.new(0, 16, 0, 42),
    Size = UDim2.new(1, -32, 0, 8),
    BackgroundColor3 = P.surface3,
    BorderSizePixel = 0,
    ZIndex = 16,
  }, card)
  corner(track, UDim.new(1, 0))
  local fill = new("Frame", {
    Name = "Fill",
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = P.accent,
    BorderSizePixel = 0,
    ZIndex = 17,
  }, track)
  corner(fill, UDim.new(1, 0))
  local fgrad = new("UIGradient", { Color = gradSeq(P.grad) }, fill)
  paint(win, function()
    track.BackgroundColor3 = P.surface3
    fgrad.Color = gradSeq(P.grad)
  end)
  local handle = {}
  local function draw()
    local rel = clamp((value - minV) / (maxV - minV), 0, 1)
    fill.Size = UDim2.new(rel, 0, 1, 0)
    if o.Percent == true or o.ShowPercent == true then
      valueLbl.Text = tostring(math.floor(rel * 100 + 0.5)) .. "%"
    else
      valueLbl.Text = fmtValue(value) .. suffix .. " / " .. fmtValue(maxV) .. suffix
    end
  end
  local function apply(v, silent)
    value = clamp(tonumber(v) or value, minV, maxV)
    draw()
    storeFlag(win, o, value)
    if not silent then safeCall(o.Callback, value) end
  end
  handle.Frame = card
  handle.Get = function() return value end
  handle.Set = function(self, v, silent) apply(v, silent == true) end
  handle._silentSet = function(v) apply(v, true) end
  handle.SetMax = function(self, m)
    maxV = tonumber(m) or maxV
    if maxV <= minV then maxV = minV + 1 end
    value = clamp(value, minV, maxV)
    draw()
  end
  if o.Flag then win.flagEls[o.Flag] = handle end
  if win._index then win:_index(tab, o, card) end
  draw()
  return handle
end

local function buildDashboard(tab, o)
  local win = tab.Window
  tab.Order = tab.Order + 1
  local wrap = new("Frame", {
    Name = "Dashboard_" .. tostring(o.Title or o.Name or "board"),
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    LayoutOrder = tab.Order,
    ZIndex = 15,
  }, tab.Page)
  new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = Enum.FillDirection.Vertical }, wrap)
  local function clean(t) return win:_clean(tostring(t or "")) end
  local header = new("Frame", { Name = "Header", Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, LayoutOrder = 1, ZIndex = 15 }, wrap)
  local title = new("TextLabel", {
    Name = "Title",
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(6, 4),
    Size = UDim2.new(1, -130, 0, 22),
    Text = clean(o.Title or o.Name or "Dashboard"),
    Font = F.bold,
    TextSize = 15,
    TextColor3 = P.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 16,
  }, header)
  paint(win, function() title.TextColor3 = P.text end)
  local badge, badgeLbl = nil, nil
  if o.Badge ~= nil then
    badge = new("Frame", {
      Name = "Badge",
      AnchorPoint = Vector2.new(1, 0.5),
      Position = UDim2.new(1, -6, 0.5, 0),
      Size = UDim2.new(0, 0, 0, 22),
      AutomaticSize = Enum.AutomaticSize.X,
      BackgroundColor3 = P.accent,
      BorderSizePixel = 0,
      ZIndex = 16,
    }, header)
    corner(badge, UDim.new(1, 0))
    new("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9) }, badge)
    badgeLbl = new("TextLabel", {
      Name = "Text",
      BackgroundTransparency = 1,
      Size = UDim2.new(0, 0, 1, 0),
      AutomaticSize = Enum.AutomaticSize.X,
      Text = clean(o.Badge),
      Font = F.bold,
      TextSize = 11,
      TextColor3 = P.onAccent,
      ZIndex = 17,
    }, badge)
    paint(win, function()
      badge.BackgroundColor3 = P.accent
      badgeLbl.TextColor3 = P.onAccent
    end)
  end
  local handle = { Frame = wrap }
  handle.SetBadge = function(self, text)
    if badgeLbl then badgeLbl.Text = clean(text) end
  end
  local tiles = o.Tiles or {}
  local tileEls = {}
  if #tiles > 0 then
    local row = new("Frame", { Name = "Tiles", Size = UDim2.new(1, 0, 0, 62), BackgroundTransparency = 1, LayoutOrder = 2, ZIndex = 15 }, wrap)
    new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, row)
    local n = #tiles
    for i, t in ipairs(tiles) do
      local tile = new("Frame", {
        Name = "Tile_" .. i,
        Size = UDim2.new(1 / n, -(8 * (n - 1) / n), 1, 0),
        BackgroundColor3 = P.surface,
        BackgroundTransparency = P.cardTransparency,
        BorderSizePixel = 0,
        LayoutOrder = i,
        ZIndex = 15,
      }, row)
      corner(tile, UDim.new(0, 16))
      local ts = stroke(tile, P.border, 1, 0.84)
      paint(win, function()
        tile.BackgroundColor3 = P.surface
        tile.BackgroundTransparency = P.cardTransparency
        ts.Color = P.border
      end)
      local icon = new("TextLabel", {
        Name = "Icon",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(10, 7),
        Size = UDim2.fromOffset(18, 18),
        Text = type(t.Icon) == "string" and t.Icon or "",
        Font = F.med,
        TextSize = 13,
        TextColor3 = P.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 16,
      }, tile)
      local val = new("TextLabel", {
        Name = "Value",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(10, 22),
        Size = UDim2.new(1, -20, 0, 22),
        Text = clean(t.Value ~= nil and t.Value or "—"),
        Font = F.bold,
        TextSize = 18,
        TextColor3 = P.accentText,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 16,
      }, tile)
      local label = new("TextLabel", {
        Name = "Name",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(10, 44),
        Size = UDim2.new(1, -20, 0, 14),
        Text = clean(t.Name or ""),
        Font = F.reg,
        TextSize = 11,
        TextColor3 = P.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 16,
      }, tile)
      paint(win, function()
        icon.TextColor3 = P.muted
        val.TextColor3 = P.accentText
        label.TextColor3 = P.muted
      end)
      tileEls[i] = { tile = tile, value = val, name = clean(t.Name or "") }
    end
  end
  handle.SetTile = function(self, key, value)
    for i, te in ipairs(tileEls) do
      if i == key or te.name == tostring(key) then te.value.Text = clean(value) end
    end
  end

  local sections = o.Sections or {}
  local secEls = {}
  local order = 3
  for si, sec in ipairs(sections) do
    local block = new("Frame", {
      Name = "Section_" .. si,
      Size = UDim2.new(1, 0, 0, 0),
      AutomaticSize = Enum.AutomaticSize.Y,
      BackgroundColor3 = P.surface,
      BackgroundTransparency = P.cardTransparency,
      BorderSizePixel = 0,
      LayoutOrder = order,
      ZIndex = 15,
    }, wrap)
    order = order + 1
    corner(block, UDim.new(0, 16))
    local bst = stroke(block, P.border, 1, 0.84)
    paint(win, function()
      block.BackgroundColor3 = P.surface
      block.BackgroundTransparency = P.cardTransparency
      bst.Color = P.border
    end)
    new("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, block)
    new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = Enum.FillDirection.Vertical }, block)
    local slbl = new("TextLabel", {
      Name = "Title",
      Size = UDim2.new(1, 0, 0, 16),
      BackgroundTransparency = 1,
      Text = string.upper(sec.Name or sec.Title or ("Section " .. si)),
      Font = F.bold,
      TextSize = 10,
      TextColor3 = P.muted2,
      TextXAlignment = Enum.TextXAlignment.Left,
      LayoutOrder = 1,
      ZIndex = 16,
    }, block)
    paint(win, function() slbl.TextColor3 = P.muted2 end)
    local items = sec.Items or sec.Rows or {}
    local itemEls = {}
    for ii, it in ipairs(items) do
      local r = new("Frame", { Name = "Row_" .. ii, Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, LayoutOrder = 1 + ii, ZIndex = 16 }, block)
      local rl = new("TextLabel", {
        Name = "Name",
        BackgroundTransparency = 1,
        Size = UDim2.new(0.6, 0, 1, 0),
        Text = clean(it.Name or it.Label or ""),
        Font = F.reg,
        TextSize = 12,
        TextColor3 = P.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 16,
      }, r)
      local rv = new("TextLabel", {
        Name = "Value",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(0.4, 0, 1, 0),
        Text = clean(it.Value ~= nil and it.Value or "—"),
        Font = F.med,
        TextSize = 12,
        TextColor3 = P.accentText,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 16,
      }, r)
      paint(win, function()
        rl.TextColor3 = P.muted
        rv.TextColor3 = P.accentText
      end)
      itemEls[ii] = { row = r, value = rv, name = clean(it.Name or it.Label or "") }
    end
    secEls[si] = { block = block, title = slbl, name = clean(sec.Name or sec.Title or ""), items = itemEls }
  end
  handle.SetItem = function(self, section, item, value)
    for si, se in ipairs(secEls) do
      if si == section or se.name == tostring(section) then
        for ii, ie in ipairs(se.items) do
          if ii == item or ie.name == tostring(item) then ie.value.Text = clean(value) end
        end
      end
    end
  end
  handle.SetSectionTitle = function(self, si, text)
    local se = secEls[si]
    if se then se.title.Text = string.upper(clean(text)) end
  end
  if win._index then win:_index(tab, { Name = o.Title or o.Name or "Dashboard", Sub = o.Sub }, wrap) end
  return handle
end

local function buildConfigManager(tab, o)
  local win = tab.Window
  tab.Order = tab.Order + 1
  local wrap = new("Frame", {
    Name = "ConfigManager",
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    LayoutOrder = tab.Order,
    ZIndex = 15,
  }, tab.Page)
  new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = Enum.FillDirection.Vertical }, wrap)
  local card = new("Frame", {
    Name = "Card",
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundColor3 = P.surface,
    BackgroundTransparency = P.cardTransparency,
    BorderSizePixel = 0,
    LayoutOrder = 1,
    ZIndex = 15,
  }, wrap)
  corner(card, UDim.new(0, 18))
  local st = stroke(card, P.border, 1, 0.84)
  paint(win, function()
    card.BackgroundColor3 = P.surface
    card.BackgroundTransparency = P.cardTransparency
    st.Color = P.border
  end)
  new("UIPadding", { PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, card)
  new("UIListLayout", { Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = Enum.FillDirection.Vertical }, card)
  local title = new("TextLabel", {
    Name = "Title",
    Size = UDim2.new(1, 0, 0, 20),
    BackgroundTransparency = 1,
    Text = tostring(o.Title or "Config manager"),
    Font = F.bold,
    TextSize = 15,
    TextColor3 = P.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    LayoutOrder = 1,
    ZIndex = 16,
  }, card)
  paint(win, function() title.TextColor3 = P.text end)
  local subText = o.Sub or ("Save, load and delete named configs. " .. (win.autosave and "Autosave every 30 s." or "Autosave is off.") .. " Controls with flags keep their own values too.")
  if not win.ConfigFile then subText = subText .. " Set ConfigFile in CreateWindow to store configs." end
  local sub = new("TextLabel", {
    Name = "Sub",
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    Text = subText,
    Font = F.reg,
    TextSize = 11,
    TextColor3 = P.muted,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    LayoutOrder = 2,
    ZIndex = 16,
  }, card)
  paint(win, function() sub.TextColor3 = P.muted end)
  local handle = { Frame = wrap, _rows = {}, Card = card }
  local function smallBtn(parent, name, text, accent, w)
    local b = new("TextButton", {
      Name = name,
      Size = UDim2.new(0, w or 50, 0, 26),
      BackgroundColor3 = accent and P.accent or P.surface2,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = text,
      Font = F.med,
      TextSize = 11,
      TextColor3 = accent and P.onAccent or P.text,
      ZIndex = 17,
    }, parent)
    corner(b, UDim.new(1, 0))
    local bs = stroke(b, P.border, 1, 0.84)
    paint(win, function()
      b.BackgroundColor3 = accent and P.accent or P.surface2
      b.TextColor3 = accent and P.onAccent or P.text
      bs.Color = P.border
    end)
    return b
  end
  local function headLabel(text, order)
    local l = new("TextLabel", {
      Name = "Section",
      Size = UDim2.new(1, 0, 0, 16),
      BackgroundTransparency = 1,
      Text = string.upper(text),
      Font = F.bold,
      TextSize = 10,
      TextColor3 = P.muted2,
      TextXAlignment = Enum.TextXAlignment.Left,
      LayoutOrder = order,
      ZIndex = 16,
    }, card)
    paint(win, function() l.TextColor3 = P.muted2 end)
    handle._rows[#handle._rows + 1] = l
    return l
  end
  local function nameRow(order, placeholder, btnText, onSave)
    local row = new("Frame", { Name = "SaveRow", Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, LayoutOrder = order, ZIndex = 16 }, card)
    local box = new("TextBox", {
      Name = "NameBox",
      Size = UDim2.new(1, -70, 1, 0),
      BackgroundColor3 = P.surface3,
      BorderSizePixel = 0,
      Text = "",
      PlaceholderText = placeholder,
      PlaceholderColor3 = P.muted2,
      TextColor3 = P.text,
      Font = F.reg,
      TextSize = 12,
      ClearTextOnFocus = false,
      ZIndex = 17,
    }, row)
    corner(box, UDim.new(1, 0))
    local bst2 = stroke(box, P.border, 1, 0.84)
    paint(win, function()
      box.BackgroundColor3 = P.surface3
      box.TextColor3 = P.text
      box.PlaceholderColor3 = P.muted2
      bst2.Color = P.border
    end)
    local btn = smallBtn(row, "SaveBtn", btnText, true, 62)
    btn.AnchorPoint = Vector2.new(1, 0.5)
    btn.Position = UDim2.new(1, 0, 0.5, 0)
    btn.MouseButton1Click:Connect(function()
      local name = box.Text or ""
      if string.gsub(name, "%s", "") == "" then
        win:Notify({ Title = "Config", Description = "Type a name first.", Type = "warn" })
        return
      end
      onSave(name)
      box.Text = ""
      if handle.Refresh then handle.Refresh() end
    end)
    handle._rows[#handle._rows + 1] = row
    return row, box
  end

  local function addRow(text, order, buttons)
    local reserve = 10
    for _, b in ipairs(buttons) do reserve = reserve + (b.w or 44) + 4 end
    local row = new("Frame", {
      Name = "Row",
      Size = UDim2.new(1, 0, 0, 32),
      BackgroundColor3 = P.surface2,
      BackgroundTransparency = 0.25,
      BorderSizePixel = 0,
      LayoutOrder = order,
      ZIndex = 16,
    }, card)
    corner(row, UDim.new(0, 10))
    local lbl = new("TextLabel", {
      Name = "Label",
      BackgroundTransparency = 1,
      Position = UDim2.fromOffset(10, 0),
      Size = UDim2.new(1, -reserve, 1, 0),
      Text = tostring(text),
      Font = F.med,
      TextSize = 12,
      TextColor3 = P.text,
      TextXAlignment = Enum.TextXAlignment.Left,
      TextTruncate = Enum.TextTruncate.AtEnd,
      ZIndex = 17,
    }, row)
    paint(win, function()
      row.BackgroundColor3 = P.surface2
      lbl.TextColor3 = P.text
    end)
    local bx = -6
    for _, b in ipairs(buttons) do
      local btn = smallBtn(row, b.name, b.text, b.accent, b.w or 44)
      btn.AnchorPoint = Vector2.new(1, 0.5)
      btn.Position = UDim2.new(1, bx, 0.5, 0)
      bx = bx - (b.w or 44) - 4
      btn.MouseButton1Click:Connect(function()
        b.fn()
        if handle.Refresh then handle.Refresh() end
      end)
    end
    handle._rows[#handle._rows + 1] = row
    return row
  end
  local autoLabel = nil
  local function refresh()
    if win.destroyed then return end
    for _, r in ipairs(handle._rows) do r:Destroy() end
    handle._rows = {}
    headLabel("Named configs", 3)
    nameRow(4, "Config name", "Save", function(name) win:SaveConfig(name) end)
    local autoRow = new("Frame", { Name = "AutoRow", Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, LayoutOrder = 5, ZIndex = 16 }, card)
    autoLabel = new("TextLabel", {
      Name = "AutoLabel",
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 1, 0),
      Text = "",
      Font = F.reg,
      TextSize = 11,
      TextColor3 = P.muted,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 17,
    }, autoRow)
    paint(win, function() autoLabel.TextColor3 = P.muted end)
    autoLabel.Text = "Auto-load at startup: " .. tostring(win:GetAutoLoad() or "none") .. "  (tap ☆ on a config)"
    handle._rows[#handle._rows + 1] = autoRow
    if win.ConfigFile then
      local i = 0
      for _, name in ipairs(win:GetConfigs()) do
        i = i + 1
        local isAuto = win:GetAutoLoad() == name
        addRow(name, 20 + i, {
          { name = "Load", text = "Load", w = 42, accent = true, fn = function() win:LoadConfig(name) end },
          { name = "Auto", text = isAuto and "★" or "☆", w = 28, fn = function()
            if win:GetAutoLoad() == name then win:SetAutoLoad(nil) else win:SetAutoLoad(name) end
          end },
          { name = "Del", text = "Del", w = 34, fn = function() win:DeleteConfig(name) end },
        })
      end
    end
    headLabel("UI presets", 500)
    nameRow(501, "Preset name", "Save", function(name) win:SavePreset(name) end)
    local resetRow = new("Frame", { Name = "ResetRow", Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, LayoutOrder = 502, ZIndex = 16 }, card)
    local resetLbl = new("TextLabel", {
      Name = "Label",
      BackgroundTransparency = 1,
      Size = UDim2.new(1, -70, 1, 0),
      Text = "Reset UI settings",
      Font = F.reg,
      TextSize = 12,
      TextColor3 = P.muted,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 17,
    }, resetRow)
    paint(win, function() resetLbl.TextColor3 = P.muted end)
    local resetBtn = smallBtn(resetRow, "ResetBtn", "Reset", false, 58)
    resetBtn.AnchorPoint = Vector2.new(1, 0.5)
    resetBtn.Position = UDim2.new(1, 0, 0.5, 0)
    resetBtn.MouseButton1Click:Connect(function()
      win:ResetSettings()
      if handle.Refresh then handle.Refresh() end
    end)
    handle._rows[#handle._rows + 1] = resetRow
    if win.ConfigFile then
      local j = 0
      for _, name in ipairs(win:GetPresets()) do
        j = j + 1
        addRow(name, 520 + j, {
          { name = "Load", text = "Load", w = 42, accent = true, fn = function() win:LoadPreset(name) end },
          { name = "Del", text = "Del", w = 34, fn = function() win:DeletePreset(name) end },
        })
      end
    end
  end
  handle.Refresh = refresh
  if win._index then win:_index(tab, o, wrap) end
  refresh()
  return handle
end

local function buildSection(tab, name)
  local win = tab.Window
  tab.Order = tab.Order + 1
  local row = new("Frame", {
    Name = "Section",
    Size = UDim2.new(1, 0, 0, 26),
    BackgroundTransparency = 1,
    LayoutOrder = tab.Order,
    ZIndex = 15,
  }, tab.Page)
  local pill = new("Frame", {
    Name = "Pill",
    Position = UDim2.fromOffset(0, 1),
    Size = UDim2.new(0, 0, 0, 24),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundColor3 = P.surface,
    BackgroundTransparency = P.cardTransparency,
    BorderSizePixel = 0,
    ZIndex = 16,
  }, row)
  corner(pill, UDim.new(1, 0))
  local pst = stroke(pill, P.border, 1, 0.84)
  paint(win, function()
    pill.BackgroundColor3 = P.surface
    pill.BackgroundTransparency = P.cardTransparency
    pst.Color = P.border
  end)
  new("UIPadding", { PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 12) }, pill)
  local lbl = new("TextLabel", {
    Name = "Label",
    BackgroundTransparency = 1,
    Size = UDim2.new(0, 0, 1, 0),
    AutomaticSize = Enum.AutomaticSize.X,
    Text = string.upper(tostring(name or "")),
    Font = F.bold,
    TextSize = 11,
    TextColor3 = P.muted2,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 17,
  }, pill)
  paint(win, function() lbl.TextColor3 = P.muted2 end)
  return row
end

local function buildDivider(tab)
  local win = tab.Window
  tab.Order = tab.Order + 1
  local line = new("Frame", {
    Name = "Divider",
    Size = UDim2.new(1, 0, 0, 1),
    BackgroundColor3 = P.border,
    BackgroundTransparency = 0.7,
    BorderSizePixel = 0,
    LayoutOrder = tab.Order,
    ZIndex = 15,
  }, tab.Page)
  paint(win, function()
    line.BackgroundColor3 = P.border
    line.BackgroundTransparency = 0.7
  end)
  return line
end

local function buildHero(tab, o)
  local win = tab.Window
  o = o or {}
  tab.Order = tab.Order + 1
  local hero = new("Frame", {
    Name = "Hero",
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundColor3 = P.surface,
    BackgroundTransparency = P.cardTransparency,
    BorderSizePixel = 0,
    LayoutOrder = tab.Order,
    ZIndex = 15,
  }, tab.Page)
  corner(hero, UDim.new(0, 18))
  local heroSt = stroke(hero, P.border, 1, 0.84)
  paint(win, function()
    hero.BackgroundColor3 = P.surface
    hero.BackgroundTransparency = P.cardTransparency
    heroSt.Color = P.border
  end)
  local lay = new("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
  }, hero)
  new("UIPadding", {
    PaddingTop = UDim.new(0, 14),
    PaddingBottom = UDim.new(0, 14),
  }, hero)
  local iconSize = 86
  local holder = new("Frame", {
    Name = "HeroIcon",
    Size = UDim2.fromOffset(iconSize, iconSize),
    BackgroundColor3 = P.surface2,
    BorderSizePixel = 0,
    LayoutOrder = 1,
    ZIndex = 16,
  }, hero)
  corner(holder, UDim.new(1, 0))
  local ring = new("UIStroke", { Thickness = 2, Color = P.accent, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, holder)
  local rgrad = new("UIGradient", { Color = gradSeq(P.grad), Rotation = 90 }, ring)
  local icon = o.Icon or win.Icon or "🌸"
  local isImg = isImageIcon(icon)
  local heroGlyph
  if isImg then
    heroGlyph = new("ImageLabel", {
      Name = "Glyph",
      BackgroundTransparency = 1,
      Image = icon,
      Size = UDim2.new(1, -10, 1, -10),
      Position = UDim2.fromOffset(5, 5),
      ZIndex = 17,
    }, holder)
    corner(heroGlyph, UDim.new(1, 0))
  else
    heroGlyph = new("TextLabel", {
      Name = "Glyph",
      BackgroundTransparency = 1,
      Size = UDim2.new(1, 0, 1, 0),
      Text = tostring(icon),
      Font = F.med,
      TextSize = 40,
      TextColor3 = P.text,
      ZIndex = 17,
    }, holder)
  end
  paint(win, function()
    holder.BackgroundColor3 = P.surface2
    rgrad.Color = gradSeq(P.grad)
    if heroGlyph:IsA("TextLabel") then heroGlyph.TextColor3 = P.text end
  end)
  local title = new("TextLabel", {
    Name = "HeroTitle",
    Size = UDim2.new(1, 0, 0, 34),
    BackgroundTransparency = 1,
    Text = tostring(o.Title or win.Title or "Sakura's Hub"),
    Font = F.bold,
    TextSize = 27,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    LayoutOrder = 2,
    ZIndex = 16,
  }, hero)
  local tgrad = new("UIGradient", { Color = gradSeq(P.grad), Rotation = 0 }, title)
  paint(win, function() tgrad.Color = gradSeq(P.grad) end)
  local tagline = new("TextLabel", {
    Name = "HeroTagline",
    Size = UDim2.new(1, 0, 0, 20),
    BackgroundTransparency = 1,
    Text = tostring(o.Tagline or win.Tagline or ""),
    Font = F.med,
    TextSize = 14,
    TextColor3 = P.text,
    LayoutOrder = 3,
    ZIndex = 16,
  }, hero)
  paint(win, function() tagline.TextColor3 = P.text end)
  local pills = o.Pills or win.Pills
  if pills and #pills > 0 then
    local row = new("Frame", {
      Name = "Pills",
      Size = UDim2.new(0, 0, 0, 30),
      AutomaticSize = Enum.AutomaticSize.X,
      BackgroundTransparency = 1,
      LayoutOrder = 4,
      ZIndex = 16,
    }, hero)
    new("UIListLayout", {
      Padding = UDim.new(0, 8),
      FillDirection = Enum.FillDirection.Horizontal,
      VerticalAlignment = Enum.VerticalAlignment.Center,
      SortOrder = Enum.SortOrder.LayoutOrder,
    }, row)
    for i, p in ipairs(pills) do
      local pill = new("Frame", {
        Name = "Pill_" .. i,
        Size = UDim2.new(0, 0, 0, 30),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = P.surface2,
        BackgroundTransparency = P.cardTransparency,
        BorderSizePixel = 0,
        LayoutOrder = i,
        ZIndex = 17,
      }, row)
      corner(pill, UDim.new(1, 0))
      local pst = stroke(pill, P.border, 1, 0.84)
      new("UIPadding", {
        PaddingLeft = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 12),
        PaddingTop = UDim.new(0, 5),
        PaddingBottom = UDim.new(0, 5),
      }, pill)
      new("UIListLayout", {
        Padding = UDim.new(0, 6),
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
      }, pill)
      paint(win, function()
        pill.BackgroundColor3 = P.surface2
        pill.BackgroundTransparency = P.cardTransparency
        pst.Color = P.border
      end)
      if p.dot then
        local dot = new("Frame", {
          Name = "Dot",
          Size = UDim2.fromOffset(8, 8),
          BackgroundColor3 = P.ok,
          BorderSizePixel = 0,
          LayoutOrder = 1,
          ZIndex = 18,
        }, pill)
        corner(dot, UDim.new(1, 0))
        paint(win, function() dot.BackgroundColor3 = P.ok end)
      end
      if p.tag then
        local tag = new("Frame", {
          Name = "Tag",
          Size = UDim2.new(0, 0, 0, 18),
          AutomaticSize = Enum.AutomaticSize.X,
          BackgroundColor3 = P.accent,
          BorderSizePixel = 0,
          LayoutOrder = 2,
          ZIndex = 18,
        }, pill)
        corner(tag, UDim.new(1, 0))
        new("UIPadding", {
          PaddingLeft = UDim.new(0, 7),
          PaddingRight = UDim.new(0, 7),
        }, tag)
        local tagLbl = new("TextLabel", {
          Name = "TagText",
          BackgroundTransparency = 1,
          Size = UDim2.new(0, 0, 1, 0),
          AutomaticSize = Enum.AutomaticSize.X,
          Text = tostring(p.tag),
          Font = F.bold,
          TextSize = 10,
          TextColor3 = P.onAccent,
          ZIndex = 19,
        }, tag)
        paint(win, function()
          tag.BackgroundColor3 = P.accent
          tagLbl.TextColor3 = P.onAccent
        end)
      end
      local txt = new("TextLabel", {
        Name = "PillText",
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 0, 1, 0),
        AutomaticSize = Enum.AutomaticSize.X,
        Text = tostring(p.text or ""),
        Font = F.med,
        TextSize = 12,
        TextColor3 = P.muted,
        ZIndex = 18,
      }, pill)
      paint(win, function() txt.TextColor3 = P.muted end)
    end
  end
  return hero
end

local function makeWindowConn(win, conn)
  win.conns[#win.conns + 1] = conn
  return conn
end

local function rgbArr(v, def)
  if type(v) == "table" and type(v[1]) == "number" then
    return {
      clamp(math.floor(v[1] + 0.5), 0, 255),
      clamp(math.floor(v[2] + 0.5), 0, 255),
      clamp(math.floor(v[3] + 0.5), 0, 255),
    }
  end
  local c = parseColor(v)
  if c then
    return {
      math.floor(c.R * 255 + 0.5),
      math.floor(c.G * 255 + 0.5),
      math.floor(c.B * 255 + 0.5),
    }
  end
  return def
end
local function rgbColor(v, def)
  if type(v) == "table" and type(v[1]) == "number" then
    return Color3.fromRGB(clamp(v[1], 0, 255), clamp(v[2], 0, 255), clamp(v[3], 0, 255))
  end
  return parseColor(v) or def
end

local function buildPageHeader(win, tab, o)
  tab.Order = tab.Order + 1
  local header = new("Frame", {
    Name = "PageHeader",
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    LayoutOrder = tab.Order,
    ZIndex = 15,
  }, tab.Page)
  new("UIListLayout", {
    SortOrder = Enum.SortOrder.LayoutOrder,
    FillDirection = Enum.FillDirection.Vertical,
  }, header)
  local banner = new("Frame", {
    Name = "PageBanner",
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundColor3 = P.surface,
    BackgroundTransparency = P.cardTransparency,
    BorderSizePixel = 0,
    LayoutOrder = 1,
    ZIndex = 15,
  }, header)
  corner(banner, UDim.new(0, 18))
  local bnst = stroke(banner, P.border, 1, 0.84)
  paint(win, function()
    banner.BackgroundColor3 = P.surface
    banner.BackgroundTransparency = P.cardTransparency
    bnst.Color = P.border
  end)
  new("UIListLayout", {
    Padding = UDim.new(0, 5),
    SortOrder = Enum.SortOrder.LayoutOrder,
    FillDirection = Enum.FillDirection.Vertical,
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
  }, banner)
  new("UIPadding", {
    PaddingTop = UDim.new(0, 10),
    PaddingBottom = UDim.new(0, 14),
    PaddingLeft = UDim.new(0, 16),
    PaddingRight = UDim.new(0, 16),
  }, banner)
  local row = new("Frame", {
    Name = "BackRow",
    Size = UDim2.new(1, 0, 0, 28),
    BackgroundTransparency = 1,
    LayoutOrder = 1,
    ZIndex = 16,
  }, banner)
  local back = new("TextButton", {
    Name = "Back",
    Size = UDim2.new(0, 0, 0, 28),
    AutomaticSize = Enum.AutomaticSize.X,
    AnchorPoint = Vector2.new(0, 0),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = P.surface2,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "",
    ZIndex = 17,
  }, row)
  corner(back, UDim.new(1, 0))
  new("UIPadding", { PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 13) }, back)
  local bl = new("TextLabel", {
    Name = "Label",
    BackgroundTransparency = 1,
    Size = UDim2.new(0, 0, 1, 0),
    AutomaticSize = Enum.AutomaticSize.X,
    Text = "←  " .. tostring(o.BackLabel or "Back"),
    Font = F.med,
    TextSize = 12,
    TextColor3 = P.text,
    ZIndex = 18,
  }, back)
  local bst = stroke(back, P.border, 1, 0.84)
  paint(win, function()
    back.BackgroundColor3 = P.surface2
    bst.Color = P.border
    bl.TextColor3 = P.text
  end)
  back.MouseEnter:Connect(function() bl.TextColor3 = P.accentText end)
  back.MouseLeave:Connect(function() bl.TextColor3 = P.text end)
  back.MouseButton1Click:Connect(function()
    if not win.destroyed then win:Back() end
  end)
  tab.BackButton = back
  local accent = new("Frame", {
    Name = "PageAccent",
    Size = UDim2.fromOffset(46, 3),
    BackgroundColor3 = P.accent,
    BorderSizePixel = 0,
    LayoutOrder = 2,
    ZIndex = 16,
  }, banner)
  corner(accent, UDim.new(1, 0))
  local agrad = new("UIGradient", { Color = gradSeq(P.grad), Rotation = 0 }, accent)
  paint(win, function()
    accent.BackgroundColor3 = P.accent
    agrad.Color = gradSeq(P.grad)
  end)
  local title = new("TextLabel", {
    Name = "PageTitle",
    Size = UDim2.new(1, 0, 0, 34),
    BackgroundTransparency = 1,
    Text = tostring(o.Title or tab.Name),
    Font = F.bold,
    TextSize = 26,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextXAlignment = Enum.TextXAlignment.Center,
    LayoutOrder = 3,
    ZIndex = 16,
  }, banner)
  local tgrad = new("UIGradient", { Color = gradSeq(P.grad), Rotation = 0 }, title)
  paint(win, function() tgrad.Color = gradSeq(P.grad) end)
  tab.TitleLabel = title
  if o.Sub and o.Sub ~= "" then
    local sub = new("TextLabel", {
      Name = "PageSub",
      Size = UDim2.new(1, 0, 0, 0),
      AutomaticSize = Enum.AutomaticSize.Y,
      BackgroundTransparency = 1,
      Text = tostring(o.Sub),
      Font = F.med,
      TextSize = 13,
      TextColor3 = P.text,
      TextWrapped = true,
      TextXAlignment = Enum.TextXAlignment.Center,
      LayoutOrder = 4,
      ZIndex = 16,
    }, banner)
    paint(win, function() sub.TextColor3 = P.text end)
    tab.SubLabel = sub
  end
end

local function createTab(win, name, tabOpts)
  tabOpts = type(tabOpts) == "table" and tabOpts or {}
  local hidden = tabOpts.Hidden == true
  local tab = { Name = tostring(name), Window = win, Order = 0, Active = false, Hidden = hidden }
  local btn, lbl
  if not hidden then
    btn = new("TextButton", {
      Name = "Tab_" .. tab.Name,
      Size = UDim2.new(0, 0, 0, 32),
      AutomaticSize = Enum.AutomaticSize.X,
      BackgroundColor3 = P.accent,
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = "",
      LayoutOrder = #win.tabs + 1,
      ZIndex = 14,
    }, win.navTabs)
    corner(btn, UDim.new(1, 0))
    new("UIPadding", {
      PaddingLeft = UDim.new(0, 11),
      PaddingRight = UDim.new(0, 11),
    }, btn)
    lbl = new("TextLabel", {
      Name = "Text",
      BackgroundTransparency = 1,
      Size = UDim2.new(0, 0, 1, 0),
      AutomaticSize = Enum.AutomaticSize.X,
      Text = tab.Name,
      Font = F.med,
      TextSize = 13,
      TextColor3 = P.muted,
      ZIndex = 15,
    }, btn)
    tab.Button = btn
    tab.Label = lbl
  end
  local page = new("ScrollingFrame", {
    Name = "Page_" .. tab.Name,
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = P.accent,
    Visible = false,
    ZIndex = 12,
  }, win.content)
  new("UIPadding", {
    PaddingTop = UDim.new(0, 4),
    PaddingBottom = UDim.new(0, 10),
    PaddingLeft = UDim.new(0, 4),
    PaddingRight = UDim.new(0, 10),
  }, page)
  new("UIListLayout", {
    Padding = UDim.new(0, 10),
    SortOrder = Enum.SortOrder.LayoutOrder,
    FillDirection = Enum.FillDirection.Vertical,
  }, page)
  tab.Page = page
  tab.Refresh = function()
    local act = tab.Active
    if btn then
      btn.BackgroundTransparency = act and 0.86 or 1
      btn.BackgroundColor3 = P.accent
      lbl.TextColor3 = act and P.accentText or P.muted
    end
    page.Visible = act
  end
  paint(win, function()
    page.ScrollBarImageColor3 = P.accent
    tab.Refresh()
  end)
  if btn then
    btn.MouseEnter:Connect(function()
      if not tab.Active then lbl.TextColor3 = P.text end
    end)
    btn.MouseLeave:Connect(function() tab.Refresh() end)
    btn.MouseButton1Click:Connect(function() win:SelectTab(tab.Name) end)
  end
  if hidden or tabOpts.Sub or tabOpts.Back ~= nil then
    buildPageHeader(win, tab, tabOpts)
  end
  local asc = type(tabOpts.Ascii) == "table" and tabOpts.Ascii or nil
  if asc then
    local th = {}
    local g = rgbArr(asc.Gate or asc.gate, nil)
    local l = rgbArr(asc.Lantern or asc.lantern or asc.Glow or asc.glow, nil)
    local h = rgbArr(asc.Haze or asc.haze, nil)
    if g then th.Gate = g end
    if l then th.Lantern = l end
    if h then th.Haze = h end
    if th.Gate or th.Lantern or th.Haze then tab.Ascii = th end
  end
  tab.Back = tabOpts.Back
  win.tabs[#win.tabs + 1] = tab
  win.tabByName[tab.Name] = tab

  local function makeMethod(builder, label)
    return function(self, o)
      return guard("Create" .. label, builder, self, o or {})
    end
  end
  tab.CreateButton = makeMethod(buildButton, "Button")
  tab.CreateToggle = makeMethod(buildToggle, "Toggle")
  tab.CreateSlider = makeMethod(buildSlider, "Slider")
  tab.CreateDropdown = makeMethod(buildDropdown, "Dropdown")
  tab.CreateInput = makeMethod(buildInput, "Input")
  tab.CreateTextBox = tab.CreateInput
  tab.CreateKeybind = makeMethod(buildKeybind, "Keybind")
  tab.CreateColorPicker = makeMethod(buildColorPicker, "ColorPicker")
  tab.CreateSegmented = makeMethod(buildSegmented, "Segmented")
  tab.CreateSegmentedSelector = tab.CreateSegmented
  tab.CreateParagraph = makeMethod(buildParagraph, "Paragraph")
  tab.CreateLabel = tab.CreateParagraph
  tab.CreateNote = makeMethod(buildNote, "Note")
  tab.CreateProgressBar = makeMethod(buildProgress, "ProgressBar")
  tab.CreateProgress = tab.CreateProgressBar
  tab.CreateDashboard = makeMethod(buildDashboard, "Dashboard")
  tab.CreateConfigManager = makeMethod(buildConfigManager, "ConfigManager")
  tab.CreateConfigPanel = tab.CreateConfigManager
  tab.CreateConfigs = tab.CreateConfigManager
  tab.CreateHero = function(self, o) return guard("CreateHero", buildHero, self, o or {}) end
  tab.CreateSection = function(self, name) return guard("CreateSection", buildSection, self, name) end
  tab.CreateDivider = function(self) return guard("CreateDivider", buildDivider, self) end
  tab.Select = function(self) win:SelectTab(self.Name) end
  tab.Notify = function(self, o)
    o = o or {}
    local opt = {}
    for k, v in pairs(o) do opt[k] = v end
    if opt.Description == nil then opt.Description = opt.Content end
    return win:Notify(opt)
  end
  return tab
end

local function createWindow(opts)
  opts = opts or {}
  if opts.Title == nil and opts.Name ~= nil then opts.Title = opts.Name end
  if opts.Loading == nil and (opts.LoadingTitle ~= nil or opts.LoadingSubtitle ~= nil) then
    opts.Loading = { Title = opts.LoadingTitle, Subtitle = opts.LoadingSubtitle, Duration = opts.LoadingDuration }
  end
  if opts.ToggleKey == nil and opts.ToggleKeybind ~= nil then opts.ToggleKey = opts.ToggleKeybind end
  local win = {
    opts = opts,
    tabs = {},
    tabByName = {},
    ActiveTab = nil,
    _returnTab = nil,
    _pageHistory = {},
    flags = {},
    flagEls = {},
    conns = {},
    searchIndex = {},
    notifications = {},
    destroyed = false,
    Visible = true,
    unlocked = true,
    ToggleKey = (function()
      local k = opts.ToggleKey
      if k == false then return nil end
      if type(k) == "string" then k = Enum.KeyCode[k] end
      if typeof(k) == "EnumItem" then return k end
      return Enum.KeyCode.K
    end)(),
    ConfigFile = opts.ConfigFile,
    autosave = (opts.ConfigFile ~= nil and type(writefile) == "function") and opts.Autosave ~= false,
    Title = opts.Title or "Sakura's Hub",
    Tagline = opts.Tagline or "",
    Icon = opts.Icon or siteIconUrl() or "🌸",
    Pills = opts.Pills,
    ui = {
      asciiPaused = opts.AsciiPause == true,
      asciiLight = opts.AsciiLight == true,
      asciiGate = rgbArr(opts.AsciiGate, { 196, 38, 40 }),
      asciiLeaf = rgbArr(opts.AsciiLeaf, { 255, 158, 196 }),
      asciiOpacity = clamp(tonumber(opts.AsciiOpacity) or 1, 0.1, 1),
      transparency = clamp(tonumber(opts.Transparency) or 0.04, 0, 0.5),
      glows = opts.Glows ~= false,
      bgImage = type(opts.BackgroundImage) == "string" and opts.BackgroundImage or "",
      streamer = opts.Streamer == true,
    },
  }

  win.saved = {}
  if opts.ConfigFile and type(readfile) == "function" then
    local ok, raw = pcall(readfile, opts.ConfigFile)
    if ok and type(raw) == "string" and #raw > 1 then
      local ok2, data = pcall(function() return HttpService:JSONDecode(raw) end)
      if ok2 and type(data) == "table" then win.saved = data end
    end
  end
  win.configs = type(win.saved.configs) == "table" and win.saved.configs or {}
  win.presets = type(win.saved.presets) == "table" and win.saved.presets or {}
  if type(win.saved.dot) == "table" then
    local dx, dy = tonumber(win.saved.dot[1]), tonumber(win.saved.dot[2])
    if dx and dy then win._dotX, win._dotY = dx, dy end
  end
  local autoName = nil
  if type(opts.AutoLoad) == "string" then
    autoName = opts.AutoLoad
  elseif opts.AutoLoad ~= false and type(win.saved.autoload) == "string" then
    autoName = win.saved.autoload
  end
  win.autoLoad = autoName
  local snap = (autoName and type(win.configs[autoName]) == "table") and win.configs[autoName] or nil
  if snap then
    if type(snap.flags) == "table" then win.saved.flags = snap.flags end
    if snap.theme ~= nil then win.saved.theme = snap.theme end
    if snap.background ~= nil then win.saved.background = snap.background end
    if snap.font ~= nil then win.saved.font = snap.font end
    win.saved.accent = snap.accent
    if type(snap.settings) == "table" then win.saved.settings = snap.settings end
  end
  if type(win.saved.flags) == "table" then
    for k, v in pairs(win.saved.flags) do win.flags[k] = v end
  end
  if win.saved.toggleKey == false then
    win.ToggleKey = nil
  elseif type(win.saved.toggleKey) == "string" and win.saved.toggleKey ~= "" then
    local okK, kcK = pcall(function() return Enum.KeyCode[win.saved.toggleKey] end)
    if okK and kcK then win.ToggleKey = kcK end
  end
  local startFont = nil
  if type(win.saved.font) == "string" and FONT_DEFS[win.saved.font] then
    startFont = win.saved.font
  elseif type(opts.Font) == "string" and FONT_DEFS[opts.Font] then
    startFont = opts.Font
  end
  if startFont then applyFont(startFont) end
  accentOverride = parseColor(win.saved.accent) or parseColor(opts.Accent)
  local startTheme = nil
  local optTheme = type(opts.Theme) == "string" and string.lower(opts.Theme) or nil
  if type(win.saved.theme) == "string" and THEMES[win.saved.theme] then
    startTheme = win.saved.theme
  elseif optTheme and THEMES[optTheme] then
    startTheme = optTheme
  end
  if startTheme then themeName = startTheme end
  refreshPalette()
  applyPainters()
  local ui = win.ui
  local savedUI = type(win.saved.settings) == "table" and win.saved.settings or {}
  if type(savedUI.asciiPaused) == "boolean" then ui.asciiPaused = savedUI.asciiPaused end
  if type(savedUI.asciiLight) == "boolean" then ui.asciiLight = savedUI.asciiLight end
  if savedUI.asciiGate ~= nil then ui.asciiGate = rgbArr(savedUI.asciiGate, ui.asciiGate) end
  if savedUI.asciiLeaf ~= nil then ui.asciiLeaf = rgbArr(savedUI.asciiLeaf, ui.asciiLeaf) end
  if type(savedUI.asciiOpacity) == "number" then ui.asciiOpacity = clamp(savedUI.asciiOpacity, 0.1, 1) end
  if type(savedUI.transparency) == "number" then ui.transparency = clamp(savedUI.transparency, 0, 0.5) end
  if type(savedUI.glows) == "boolean" then ui.glows = savedUI.glows end
  if type(savedUI.bgImage) == "string" then ui.bgImage = savedUI.bgImage end
  if type(savedUI.streamer) == "boolean" then ui.streamer = savedUI.streamer end

  local guiParent = (typeof(gethui) == "function" and gethui()) or LP:WaitForChild("PlayerGui")
  local sg = new("ScreenGui", {
    Name = "SakuraHubUI",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 20000,
  }, guiParent)
  win.gui = sg

  local SW0, SH0 = screenSpace(sg)
  local startW, startH = 600, 470
  if opts.Size then
    startW = tonumber(opts.Size.X) or startW
    startH = tonumber(opts.Size.Y) or startH
  end
  if type(win.saved.size) == "table" then
    local sw0, sh0 = tonumber(win.saved.size[1]), tonumber(win.saved.size[2])
    if sw0 and sh0 and sw0 >= 100 and sh0 >= 100 then startW, startH = sw0, sh0 end
  end
  startW = clamp(startW, MIN_WIN_W, math.max(MIN_WIN_W, SW0 - 16))
  startH = clamp(startH, MIN_WIN_H, math.max(MIN_WIN_H, SH0 - 16))
  local savedPos = nil
  if type(win.saved.pos) == "table" then
    local px, py = tonumber(win.saved.pos[1]), tonumber(win.saved.pos[2])
    if px and py then
      px, py = clampTopLeft(px, py, startW, startH, sg)
      startW = clamp(startW, MIN_WIN_W, math.max(MIN_WIN_W, SW0 - px))
      startH = clamp(startH, MIN_WIN_H, math.max(MIN_WIN_H, SH0 - py))
      savedPos = { px, py }
    end
  end
  if not savedPos then
    local capH = math.max(MIN_WIN_H, SH0 - 2 * topEdge(sg))
    startH = clamp(startH, MIN_WIN_H, capH)
  end
  win._sizeW, win._sizeH = startW, startH

  local root = new("Frame", {
    Name = "Window",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.fromOffset(startW, startH),
    BackgroundColor3 = P.surface,
    BackgroundTransparency = ui.transparency,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ZIndex = 10,
  }, sg)
  win.root = root
  if savedPos then
    win._topLeft = true
    root.AnchorPoint = Vector2.new(0, 0)
    root.Position = UDim2.fromOffset(savedPos[1], savedPos[2])
    win._posX, win._posY = savedPos[1], savedPos[2]
  end
  corner(root, UDim.new(0, 22))
  local rst = stroke(root, P.border, 1, 0.84)
  local topLine = new("Frame", {
    Name = "TopGlow",
    Position = UDim2.new(0, 18, 0, 0),
    Size = UDim2.new(1, -36, 0, 2),
    BackgroundColor3 = P.accent,
    BorderSizePixel = 0,
    ZIndex = 12,
  }, root)
  corner(topLine, UDim.new(1, 0))
  local tlg = new("UIGradient", { Color = gradSeq(P.grad), Rotation = 0 }, topLine)
  paint(win, function()
    root.BackgroundColor3 = P.surface
    root.BackgroundTransparency = ui.transparency
    rst.Color = P.border
    tlg.Color = gradSeq(P.grad)
  end)

  local bgImage = new("ImageLabel", {
    Name = "BackgroundImage",
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Image = ui.bgImage ~= "" and ui.bgImage or "",
    ImageTransparency = 0.2,
    ScaleType = Enum.ScaleType.Crop,
    Visible = ui.bgImage ~= "",
    ZIndex = 1,
  }, root)
  win.bgImage = bgImage

  local glowLayer = new("Frame", {
    Name = "Glows",
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    Visible = ui.glows,
    ZIndex = 1,
  }, root)
  win.glowLayer = glowLayer
  local function makeGlowBlob(name, pos, size, tone)
    local b = new("Frame", {
      Name = name,
      Position = pos,
      Size = size,
      BackgroundColor3 = P.accent,
      BackgroundTransparency = 0.9,
      BorderSizePixel = 0,
      ZIndex = 1,
    }, glowLayer)
    corner(b, UDim.new(1, 0))
    local core = new("Frame", {
      Name = "Core",
      Position = UDim2.new(0.2, 0, 0.2, 0),
      Size = UDim2.new(0.6, 0, 0.6, 0),
      BackgroundColor3 = P.accent,
      BackgroundTransparency = 0.84,
      BorderSizePixel = 0,
      ZIndex = 2,
    }, b)
    corner(core, UDim.new(1, 0))
    paint(win, function()
      local c = P.accent
      if tone == 2 then c = P.purple elseif tone == 3 then c = P.pink end
      b.BackgroundColor3 = c
      core.BackgroundColor3 = c
    end)
  end
  makeGlowBlob("GlowA", UDim2.new(0, -70, 0, -90), UDim2.fromOffset(300, 240), 1)
  makeGlowBlob("GlowB", UDim2.new(1, -240, 1, -180), UDim2.fromOffset(310, 250), 2)
  makeGlowBlob("GlowC", UDim2.new(0.5, -120, 0, -130), UDim2.fromOffset(240, 200), 3)

  local bgMode = normBackground(win.saved.background) or normBackground(opts.Background)
  if not bgMode then
    if opts.Background ~= nil then
      bgMode = normBackground(opts.Background) or "petals"
    elseif opts.Petals == false then
      bgMode = "none"
    else
      bgMode = "petals"
    end
  end
  win.bgMode = bgMode
  win.petalsOn = bgMode == "petals"
  win.asciiOn = bgMode == "ascii"
  if win.glowLayer then win.glowLayer.Visible = ui.glows and bgMode ~= "ascii" end

  local petalLayer = new("Frame", {
    Name = "Petals",
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    ZIndex = 2,
    Visible = bgMode == "petals",
  }, root)
  win.petalLayer = petalLayer
  local petals = bgMode == "petals" and makePetalField(petalLayer, startW, startH) or {}
  win.petals = petals

  local sceneLayer = new("Frame", {
    Name = "AsciiScene",
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    ZIndex = 2,
    Visible = bgMode == "ascii",
  }, root)
  win.sceneLayer = sceneLayer
  local asciiWash = new("TextLabel", {
    Name = "AsciiWash",
    BackgroundTransparency = 1,
    Font = Enum.Font.RobotoMono,
    TextSize = 11,
    Text = "",
    TextColor3 = Color3.new(1, 1, 1),
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    TextWrapped = false,
    RichText = true,
    TextTransparency = 1 - (tonumber(ui.asciiOpacity) or 1),
    Position = UDim2.fromOffset(0, 0),
    Size = UDim2.new(1, 0, 1, 0),
    ZIndex = 2,
  }, sceneLayer)
  win.asciiWash = asciiWash
  local asciiLabel = new("TextLabel", {
    Name = "AsciiText",
    BackgroundTransparency = 1,
    Font = Enum.Font.RobotoMono,
    TextSize = 11,
    Text = "",
    TextColor3 = Color3.new(1, 1, 1),
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    TextWrapped = false,
    RichText = true,
    TextTransparency = 1 - (tonumber(ui.asciiOpacity) or 1),
    Position = UDim2.fromOffset(0, 0),
    Size = UDim2.new(1, 0, 1, 0),
    ZIndex = 3,
  }, sceneLayer)
  win.asciiLabel = asciiLabel

  makeWindowConn(win, RunService.Heartbeat:Connect(function(dt)
    if win.destroyed then return end
    if not win.Visible or win.bgMode ~= "petals" then return end
    local area = petalLayer.AbsoluteSize
    local W, H = area.X, area.Y
    if W <= 0 or H <= 0 then return end
    local wantCount = petalCount(W)
    if #petals ~= wantCount then
      for _, p in ipairs(petals) do p.frame:Destroy() end
      petals = makePetalField(petalLayer, W, H)
      win.petals = petals
    end
    dt = math.min(dt, 0.05)
    for _, p in ipairs(petals) do
      if not p.placed then
        p.placed = true
        petalRespawn(p, W, H, true)
      end
      p.phase = p.phase + dt * p.spd
      p.x = p.x + (p.drift + math.sin(p.phase) * p.sway) * dt
      p.y = p.y + p.vy * dt
      p.rot = p.rot + p.vrot * dt
      if p.y > H + p.half * 1.6 or p.x < -30 * PETAL_SCALE or p.x > W + 30 * PETAL_SCALE then
        petalRespawn(p, W, H, false)
      else
        local v = math.floor(((p.rot % PETAL_TAU) / PETAL_TAU) * PETAL_VARIANTS) + 1
        if v ~= p.variant then petalSetVariant(p, v) end
        p.frame.Position = UDim2.fromOffset(p.x - p.half, p.y - p.half)
      end
    end
  end))

  local navBg = new("Frame", {
    Name = "NavBg",
    Position = UDim2.fromOffset(8, 8),
    Size = UDim2.new(1, -16, 0, 44),
    BackgroundColor3 = P.surface,
    BackgroundTransparency = P.cardTransparency,
    BorderSizePixel = 0,
    ZIndex = 11,
  }, root)
  corner(navBg, UDim.new(1, 0))
  local navBgSt = stroke(navBg, P.border, 1, 0.84)
  paint(win, function()
    navBg.BackgroundColor3 = P.surface
    navBg.BackgroundTransparency = P.cardTransparency
    navBgSt.Color = P.border
  end)

  local nav = new("Frame", {
    Name = "Nav",
    Position = UDim2.new(0, 0, 0, 8),
    Size = UDim2.new(1, 0, 0, 44),
    BackgroundTransparency = 1,
    ZIndex = 12,
  }, root)
  local dragZone = new("Frame", {
    Name = "DragZone",
    Active = true,
    Position = UDim2.new(0, 0, 0, 0),
    Size = UDim2.new(1, 0, 0, 44),
    BackgroundTransparency = 1,
    ZIndex = 13,
  }, nav)
  local brand = new("Frame", {
    Name = "Brand",
    Position = UDim2.new(0, 14, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    Size = UDim2.new(0, 0, 0, 30),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundTransparency = 1,
    ZIndex = 14,
  }, dragZone)
  new("UIListLayout", {
    Padding = UDim.new(0, 8),
    FillDirection = Enum.FillDirection.Horizontal,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder,
  }, brand)
  local bIsImg = isImageIcon(win.Icon)
  local bIcon = new("TextLabel", {
    Name = "BrandIcon",
    Size = UDim2.fromOffset(30, 30),
    BackgroundColor3 = P.surface3,
    BorderSizePixel = 0,
    Text = (not bIsImg and type(win.Icon) == "string") and win.Icon or "🌸",
    Font = F.med,
    TextSize = 15,
    TextColor3 = P.text,
    LayoutOrder = 1,
    ZIndex = 15,
  }, brand)
  corner(bIcon, UDim.new(1, 0))
  local bst = stroke(bIcon, P.border, 1, 0.84)
  if bIsImg then
    bIcon.Text = ""
    bIcon.BackgroundTransparency = 1
    bst.Transparency = 0.84
    local img = new("ImageLabel", {
      Name = "Image",
      BackgroundTransparency = 1,
      Image = win.Icon,
      Size = UDim2.new(1, 0, 1, 0),
      ZIndex = 16,
    }, bIcon)
    corner(img, UDim.new(1, 0))
  end
  local bTitle = new("TextLabel", {
    Name = "BrandTitle",
    Size = UDim2.new(0, 0, 1, 0),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundTransparency = 1,
    Text = win.Title,
    Font = F.bold,
    TextSize = 15,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    LayoutOrder = 2,
    ZIndex = 15,
  }, brand)
  local bgrad = new("UIGradient", { Color = gradSeq(P.grad) }, bTitle)
  paint(win, function()
    bIcon.BackgroundColor3 = P.surface3
    bIcon.TextColor3 = P.text
    bst.Color = P.border
    bTitle.Text = win.Title
    bgrad.Color = gradSeq(P.grad)
  end)

  local navTabs = new("Frame", {
    Name = "Tabs",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 0, 0, 32),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundTransparency = 1,
    ZIndex = 14,
  }, nav)
  new("UIListLayout", {
    Padding = UDim.new(0, 4),
    FillDirection = Enum.FillDirection.Horizontal,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder,
  }, navTabs)
  win.navTabs = navTabs

  local chips = new("Frame", {
    Name = "Chips",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -12, 0.5, 0),
    Size = UDim2.new(0, 0, 0, 30),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundTransparency = 1,
    ZIndex = 14,
  }, nav)
  new("UIListLayout", {
    Padding = UDim.new(0, 6),
    FillDirection = Enum.FillDirection.Horizontal,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder,
  }, chips)
  local function makeChip(name, glyph, order, tip)
    local c = new("TextButton", {
      Name = name,
      Size = UDim2.fromOffset(30, 30),
      BackgroundColor3 = P.surface2,
      BackgroundTransparency = 0,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = glyph,
      Font = F.med,
      TextSize = 14,
      TextColor3 = P.muted,
      LayoutOrder = order,
      ZIndex = 15,
    }, chips)
    corner(c, UDim.new(1, 0))
    local cst = stroke(c, P.border, 1, 0.84)
    paint(win, function()
      c.BackgroundColor3 = P.surface2
      cst.Color = P.border
    end)
    c.MouseEnter:Connect(function() cst.Color = P.borderHover cst.Transparency = 0.7 end)
    c.MouseLeave:Connect(function() cst.Color = P.border cst.Transparency = 0.84 end)
    return c, cst
  end
  local searchBtn, searchSt = makeChip("Search", "🔍", 0)
  local themeBtn, themeSt = makeChip("Theme", "🌙", 1)
  local gearBtn = makeChip("Settings", "⚙", 2)
  local minBtn = makeChip("Minimize", "–", 3)
  local closeBtn = makeChip("Close", "", 4)
  local closeA = new("Frame", {
    Name = "BarA", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(15, 15),
    Size = UDim2.fromOffset(2, 11), Rotation = 45, BackgroundColor3 = P.muted, BorderSizePixel = 0, ZIndex = 16,
  }, closeBtn)
  local closeB = new("Frame", {
    Name = "BarB", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(15, 15),
    Size = UDim2.fromOffset(2, 11), Rotation = -45, BackgroundColor3 = P.muted, BorderSizePixel = 0, ZIndex = 16,
  }, closeBtn)
  paint(win, function()
    themeBtn.Text = themeName == "dark" and "🌙" or "☀️"
    themeBtn.TextColor3 = P.accentText
    searchBtn.TextColor3 = (win.searchPanel and win.searchPanel.Visible) and P.accentText or P.muted
    gearBtn.TextColor3 = (win.settingsPanel and win.settingsPanel.Visible) and P.accentText or P.muted
    minBtn.TextColor3 = P.muted
    closeA.BackgroundColor3 = P.muted
    closeB.BackgroundColor3 = P.muted
  end)

  local content = new("Frame", {
    Name = "Content",
    Position = UDim2.new(0, 0, 0, 56),
    Size = UDim2.new(1, 0, 1, -56),
    BackgroundTransparency = 1,
    ZIndex = 12,
  }, root)
  win.content = content
  paint(win, function()
    content.Size = UDim2.new(1, 0, 1, -56)
  end)

  local settingsPanel = new("Frame", {
    Name = "SettingsPanel",
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -12, 0, 56),
    Size = UDim2.new(0, 288, 0, 300),
    BackgroundColor3 = P.surface,
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Active = true,
    Visible = false,
    ZIndex = 240,
  }, root)
  win.settingsPanel = settingsPanel
  corner(settingsPanel, UDim.new(0, 16))
  local spst = stroke(settingsPanel, P.border, 1, 0.55)
  new("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, settingsPanel)
  paint(win, function()
    settingsPanel.BackgroundColor3 = P.surface
    spst.Color = P.border
  end)
  local setScroll = new("ScrollingFrame", {
    Name = "SettingsScroll",
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = P.muted2,
    ScrollingEnabled = true,
    ZIndex = 241,
  }, settingsPanel)
  new("UIListLayout", { Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = Enum.FillDirection.Vertical }, setScroll)
  paint(win, function() setScroll.ScrollBarImageColor3 = P.muted2 end)
  local setOrder = 0
  local function nextSetOrder() setOrder = setOrder + 1 return setOrder end
  local function setLabel(text)
    local l = new("TextLabel", {
      Name = "Label",
      Size = UDim2.new(1, 0, 0, 14),
      BackgroundTransparency = 1,
      Text = string.upper(text),
      Font = F.bold,
      TextSize = 10,
      TextColor3 = P.muted2,
      TextXAlignment = Enum.TextXAlignment.Left,
      LayoutOrder = nextSetOrder(),
      ZIndex = 242,
    }, setScroll)
    paint(win, function() l.TextColor3 = P.muted2 end)
    return l
  end
  local function setRow(label, h, labelFrac)
    local row = new("Frame", {
      Name = "Row_" .. tostring(label or "row"),
      Size = UDim2.new(1, 0, 0, h or 28),
      BackgroundTransparency = 1,
      LayoutOrder = nextSetOrder(),
      ZIndex = 242,
    }, setScroll)
    if label and label ~= "" then
      local lbl = new("TextLabel", {
        Name = "Label",
        BackgroundTransparency = 1,
        Size = UDim2.new(labelFrac or 0.42, 0, 1, 0),
        Text = label,
        Font = F.med,
        TextSize = 12,
        TextColor3 = P.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 243,
      }, row)
      paint(win, function() lbl.TextColor3 = P.text end)
    end
    return row
  end
  local function pillBtn(parent, name, order)
    local b = new("TextButton", {
      Name = name,
      Size = UDim2.new(0, 0, 0, 24),
      AutomaticSize = Enum.AutomaticSize.X,
      BackgroundColor3 = P.surface2,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = "",
      Font = F.med,
      TextSize = 11,
      TextColor3 = P.accentText,
      LayoutOrder = order or 1,
      ZIndex = 244,
    }, parent)
    corner(b, UDim.new(1, 0))
    new("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9) }, b)
    local bst = stroke(b, P.border, 1, 0.84)
    paint(win, function()
      b.BackgroundColor3 = P.surface2
      b.TextColor3 = P.accentText
      bst.Color = P.border
    end)
    return b, bst
  end
  local spSync = {}
  local function addSync(fn)
    spSync[#spSync + 1] = fn
    fn()
  end
  setLabel("Theme")
  local themeGrid = new("Frame", {
    Name = "Themes",
    Size = UDim2.new(1, 0, 0, 54),
    BackgroundTransparency = 1,
    LayoutOrder = nextSetOrder(),
    ZIndex = 242,
  }, setScroll)
  new("UIGridLayout", {
    CellSize = UDim2.new(0.25, -3, 0, 25),
    CellPadding = UDim2.fromOffset(4, 4),
    SortOrder = Enum.SortOrder.LayoutOrder,
    FillDirection = Enum.FillDirection.Horizontal,
  }, themeGrid)
  local themeBtnEls = {}
  for i, tname in ipairs(THEME_ORDER) do
    local b = new("TextButton", {
      Name = "Theme_" .. tname,
      BackgroundColor3 = P.surface2,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = THEME_LABELS[tname] or tname,
      Font = F.med,
      TextSize = 10,
      TextColor3 = P.muted,
      LayoutOrder = i,
      ZIndex = 243,
    }, themeGrid)
    corner(b, UDim.new(0, 8))
    local bst = stroke(b, P.border, 1, 0.84)
    b.MouseButton1Click:Connect(function()
      if not win.destroyed then win:SetTheme(tname) end
    end)
    local function paintThemeBtn()
      local sel = themeName == tname
      b.BackgroundColor3 = sel and P.accent or P.surface2
      b.TextColor3 = sel and P.onAccent or P.muted
      bst.Color = sel and P.accent or P.border
    end
    themeBtnEls[#themeBtnEls + 1] = paintThemeBtn
    paint(win, paintThemeBtn)
  end
  addSync(function()
    for _, f in ipairs(themeBtnEls) do f() end
  end)

  local accRow = setRow("Accent", 26, 0.28)
  local accBox = new("Frame", {
    Name = "Accents",
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0.28, 0, 0.5, 0),
    Size = UDim2.new(0.72, 0, 1, 0),
    BackgroundTransparency = 1,
    ZIndex = 243,
  }, accRow)
  new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, accBox)
  local autoBtn = new("TextButton", {
    Name = "AccentAuto",
    Size = UDim2.fromOffset(34, 22),
    BackgroundColor3 = P.surface2,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "Auto",
    Font = F.med,
    TextSize = 10,
    TextColor3 = P.muted,
    LayoutOrder = 1,
    ZIndex = 244,
  }, accBox)
  corner(autoBtn, UDim.new(1, 0))
  local abSt = stroke(autoBtn, P.border, 1, 0.84)
  paint(win, function()
    autoBtn.BackgroundColor3 = P.surface2
    autoBtn.TextColor3 = P.muted
    abSt.Color = P.border
  end)
  autoBtn.MouseButton1Click:Connect(function()
    if not win.destroyed then win:SetAccent(nil) end
  end)
  local ACCENTS = {
    Color3.fromRGB(255, 95, 175), Color3.fromRGB(162, 89, 255), Color3.fromRGB(25, 182, 217),
    Color3.fromRGB(46, 204, 128), Color3.fromRGB(255, 77, 94), Color3.fromRGB(255, 179, 71),
  }
  local accSwEls = {}
  for i, c in ipairs(ACCENTS) do
    local b = new("TextButton", {
      Name = "Accent_" .. i,
      Size = UDim2.fromOffset(20, 20),
      BackgroundColor3 = c,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = "",
      LayoutOrder = 1 + i,
      ZIndex = 244,
    }, accBox)
    corner(b, UDim.new(1, 0))
    local s = stroke(b, P.border, 1, 0.4)
    b.MouseButton1Click:Connect(function()
      if not win.destroyed then win:SetAccent(c) end
    end)
    accSwEls[#accSwEls + 1] = { btn = b, st = s, col = c }
  end
  addSync(function()
    for _, e in ipairs(accSwEls) do
      local same = accentOverride ~= nil
        and math.abs(e.col.R - accentOverride.R) < 0.03
        and math.abs(e.col.G - accentOverride.G) < 0.03
        and math.abs(e.col.B - accentOverride.B) < 0.03
      e.st.Color = same and P.text or P.border
      e.st.Thickness = same and 2 or 1
    end
    abSt.Color = (not accentOverride) and P.accentText or P.border
    autoBtn.TextColor3 = (not accentOverride) and P.accentText or P.muted
  end)
  local hexRow = setRow("Custom", 28, 0.28)
  local accHex = new("TextBox", {
    Name = "AccentHex",
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0.28, 0, 0.5, 0),
    Size = UDim2.new(0.46, 0, 0, 24),
    BackgroundColor3 = P.surface3,
    BorderSizePixel = 0,
    Text = "",
    PlaceholderText = "#ff5faf",
    PlaceholderColor3 = P.muted2,
    TextColor3 = P.text,
    Font = F.reg,
    TextSize = 11,
    ClearTextOnFocus = false,
    ZIndex = 244,
  }, hexRow)
  corner(accHex, UDim.new(1, 0))
  local ahSt = stroke(accHex, P.border, 1, 0.84)
  local accApply = new("TextButton", {
    Name = "AccentApply",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, 0, 0.5, 0),
    Size = UDim2.new(0.24, -4, 0, 24),
    BackgroundColor3 = P.accent,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "Use",
    Font = F.med,
    TextSize = 11,
    TextColor3 = P.onAccent,
    ZIndex = 244,
  }, hexRow)
  corner(accApply, UDim.new(1, 0))
  paint(win, function()
    accHex.BackgroundColor3 = P.surface3
    accHex.TextColor3 = P.text
    accHex.PlaceholderColor3 = P.muted2
    ahSt.Color = P.border
    accApply.BackgroundColor3 = P.accent
    accApply.TextColor3 = P.onAccent
  end)
  local function applyHexAccent()
    local c = parseColor(accHex.Text or "")
    if c then
      win:SetAccent(c)
      accHex.Text = ""
    end
  end
  accApply.MouseButton1Click:Connect(applyHexAccent)
  accHex.FocusLost:Connect(function(enter) if enter then applyHexAccent() end end)
  addSync(function()
    if accentOverride and accHex.Text == "" then accHex.PlaceholderText = hexColor(accentOverride) end
  end)
  local fontRow = setRow("Font", 28)
  local fontBtn = pillBtn(fontRow, "FontValue", 1)
  fontBtn.AnchorPoint = Vector2.new(1, 0.5)
  fontBtn.Position = UDim2.new(1, 0, 0.5, 0)
  fontBtn.MouseButton1Click:Connect(function()
    if win.destroyed then return end
    local idx = table.find(FONT_ORDER, F.name) or 1
    win:SetFont(FONT_ORDER[idx % #FONT_ORDER + 1])
  end)
  addSync(function() fontBtn.Text = F.name end)

  setLabel("Background")
  local bgSeg = new("Frame", {
    Name = "BackgroundOptions",
    Size = UDim2.new(1, 0, 0, 28),
    BackgroundTransparency = 1,
    LayoutOrder = nextSetOrder(),
    ZIndex = 242,
  }, setScroll)
  new("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
    VerticalAlignment = Enum.VerticalAlignment.Center,
  }, bgSeg)
  local BG_OPTIONS = { { "petals", "Blossoms" }, { "ascii", "ASCII path" }, { "none", "Off" } }
  local bgBtns = {}
  for i, item in ipairs(BG_OPTIONS) do
    local b = new("TextButton", {
      Name = "Bg_" .. item[1],
      Size = UDim2.new(1 / 3, -4, 1, 0),
      BackgroundColor3 = P.surface2,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = item[2],
      Font = F.med,
      TextSize = 12,
      TextColor3 = P.muted,
      LayoutOrder = i,
      ZIndex = 242,
    }, bgSeg)
    corner(b, UDim.new(1, 0))
    local bst = stroke(b, P.border, 1, 0.84)
    b.MouseButton1Click:Connect(function()
      if not win.destroyed then win:SetBackground(item[1]) end
    end)
    local function paintBgBtn()
      local sel = win.bgMode == item[1]
      b.BackgroundColor3 = sel and P.accent or P.surface2
      b.TextColor3 = sel and P.onAccent or P.muted
      bst.Color = sel and P.accent or P.border
    end
    bgBtns[#bgBtns + 1] = { btn = b, paint = paintBgBtn }
    paint(win, paintBgBtn)
  end
  local transRow = setRow("Transparency", 26)
  local transVal = new("TextLabel", {
    Name = "Value",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, 0, 0.5, 0),
    Size = UDim2.fromOffset(34, 26),
    Text = "",
    Font = F.med,
    TextSize = 11,
    TextColor3 = P.accentText,
    TextXAlignment = Enum.TextXAlignment.Right,
    ZIndex = 244,
  }, transRow)
  paint(win, function() transVal.TextColor3 = P.accentText end)
  local transSlider = makeMiniSlider(win, transRow, {
    Name = "TransparencySlider", X = 100, Y = 5, W = 100, Min = 0, Max = 100, Value = math.floor(ui.transparency * 200 + 0.5), ZIndex = 243,
    OnChange = function(v, live)
      transVal.Text = tostring(math.floor(v + 0.5)) .. "%"
      win:_applyTransparency((v / 100) * 0.5)
      if not live then win:Save() end
    end,
    OnRelease = function() win:Save() end,
  })
  transSlider.Hit.Size = UDim2.new(1, -(100 + 38), 0, 16)
  addSync(function()
    transSlider.Set(math.floor(ui.transparency * 200 + 0.5), true)
    transVal.Text = tostring(math.floor(ui.transparency * 200 + 0.5)) .. "%"
  end)
  local glowRow = setRow("Ambient glows", 26)
  local glowBtn = pillBtn(glowRow, "GlowValue", 1)
  glowBtn.AnchorPoint = Vector2.new(1, 0.5)
  glowBtn.Position = UDim2.new(1, 0, 0.5, 0)
  glowBtn.MouseButton1Click:Connect(function()
    if not win.destroyed then win:SetGlow(not ui.glows) end
  end)
  addSync(function()
    glowBtn.Text = ui.glows and "On" or "Off"
    glowBtn.TextColor3 = ui.glows and P.accentText or P.muted
  end)
  local imgRow = setRow("Custom image", 28, 0.38)
  local imgBox = new("TextBox", {
    Name = "ImageBox",
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0.38, 0, 0.5, 0),
    Size = UDim2.new(1, -(math.floor(258 * 0.38) + 48), 0, 24),
    BackgroundColor3 = P.surface3,
    BorderSizePixel = 0,
    Text = ui.bgImage,
    PlaceholderText = "rbxassetid://...",
    PlaceholderColor3 = P.muted2,
    TextColor3 = P.text,
    Font = F.reg,
    TextSize = 11,
    ClearTextOnFocus = false,
    ZIndex = 244,
  }, imgRow)
  corner(imgBox, UDim.new(1, 0))
  local imSt = stroke(imgBox, P.border, 1, 0.84)
  local imgBtn = new("TextButton", {
    Name = "ImageApply",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, 0, 0.5, 0),
    Size = UDim2.fromOffset(42, 24),
    BackgroundColor3 = P.accent,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "Use",
    Font = F.med,
    TextSize = 11,
    TextColor3 = P.onAccent,
    ZIndex = 244,
  }, imgRow)
  corner(imgBtn, UDim.new(1, 0))
  paint(win, function()
    imgBox.BackgroundColor3 = P.surface3
    imgBox.TextColor3 = P.text
    imgBox.PlaceholderColor3 = P.muted2
    imSt.Color = P.border
    imgBtn.BackgroundColor3 = P.accent
    imgBtn.TextColor3 = P.onAccent
  end)
  imgBtn.MouseButton1Click:Connect(function()
    if not win.destroyed then win:SetBackgroundImage(imgBox.Text or "") end
  end)
  addSync(function()
    if imgBox.Text ~= ui.bgImage then imgBox.Text = ui.bgImage end
  end)
  local classicHint = new("TextLabel", {
    Name = "ClassicHint",
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    Text = "The image sits under the blossoms. Leave the box empty and press Use to remove it.",
    Font = F.reg,
    TextSize = 10,
    TextColor3 = P.muted2,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    LayoutOrder = nextSetOrder(),
    ZIndex = 242,
  }, setScroll)
  paint(win, function() classicHint.TextColor3 = P.muted2 end)

  setLabel("ASCII scene")
  local asciiSeg = new("Frame", {
    Name = "AsciiOptions",
    Size = UDim2.new(1, 0, 0, 28),
    BackgroundTransparency = 1,
    LayoutOrder = nextSetOrder(),
    ZIndex = 242,
  }, setScroll)
  new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, asciiSeg)
  local pauseBtn = new("TextButton", {
    Name = "AsciiPause",
    Size = UDim2.new(0.5, -3, 1, 0),
    BackgroundColor3 = P.surface2,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "Playing",
    Font = F.med,
    TextSize = 12,
    TextColor3 = P.accentText,
    LayoutOrder = 1,
    ZIndex = 243,
  }, asciiSeg)
  corner(pauseBtn, UDim.new(1, 0))
  local pauseSt = stroke(pauseBtn, P.border, 1, 0.84)
  local lightBtn = new("TextButton", {
    Name = "AsciiLight",
    Size = UDim2.new(0.5, -3, 1, 0),
    BackgroundColor3 = P.surface2,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "Full detail",
    Font = F.med,
    TextSize = 12,
    TextColor3 = P.accentText,
    LayoutOrder = 2,
    ZIndex = 243,
  }, asciiSeg)
  corner(lightBtn, UDim.new(1, 0))
  local lightSt = stroke(lightBtn, P.border, 1, 0.84)
  paint(win, function()
    pauseBtn.BackgroundColor3 = P.surface2
    pauseSt.Color = P.border
    lightBtn.BackgroundColor3 = P.surface2
    lightSt.Color = P.border
  end)
  pauseBtn.MouseButton1Click:Connect(function()
    if not win.destroyed then win:SetAsciiPaused(not ui.asciiPaused) end
  end)
  lightBtn.MouseButton1Click:Connect(function()
    if not win.destroyed then win:SetAsciiLight(not ui.asciiLight) end
  end)
  addSync(function()
    pauseBtn.Text = ui.asciiPaused and "Paused" or "Playing"
    pauseBtn.TextColor3 = ui.asciiPaused and P.accentText or P.muted
    lightBtn.Text = ui.asciiLight and "Lite detail" or "Full detail"
    lightBtn.TextColor3 = ui.asciiLight and P.accentText or P.muted
  end)
  local function colorSwatchRow(label, presets, getCur, setCur, els)
    local row = setRow(label, 26, 0.38)
    local box = new("Frame", {
      Name = "Swatches",
      AnchorPoint = Vector2.new(0, 0.5),
      Position = UDim2.new(0.38, 0, 0.5, 0),
      Size = UDim2.new(0.62, 0, 1, 0),
      BackgroundTransparency = 1,
      ZIndex = 243,
    }, row)
    new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, box)
    for i, c in ipairs(presets) do
      local b = new("TextButton", {
        Name = "Sw_" .. i,
        Size = UDim2.fromOffset(22, 22),
        BackgroundColor3 = c,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
        LayoutOrder = i,
        ZIndex = 244,
      }, box)
      corner(b, UDim.new(1, 0))
      local s = stroke(b, P.border, 1, 0.4)
      b.MouseButton1Click:Connect(function() if not win.destroyed then setCur(c) end end)
      els[#els + 1] = { btn = b, st = s, col = c }
    end
    addSync(function()
      local cur = getCur()
      for _, e in ipairs(els) do
        local same = cur and math.abs(e.col.R - cur.R) < 0.04 and math.abs(e.col.G - cur.G) < 0.04 and math.abs(e.col.B - cur.B) < 0.04
        e.st.Color = same and P.text or P.border
        e.st.Thickness = same and 2 or 1
      end
    end)
  end
  local gateEls, leafEls = {}, {}
  colorSwatchRow("Gate color", {
    Color3.fromRGB(196, 38, 40), Color3.fromRGB(60, 120, 255),
    Color3.fromRGB(150, 70, 255), Color3.fromRGB(230, 170, 50),
  }, function() return Color3.fromRGB(ui.asciiGate[1], ui.asciiGate[2], ui.asciiGate[3]) end,
    function(c) win:SetAsciiGate(c) end, gateEls)
  colorSwatchRow("Leaf color", {
    Color3.fromRGB(255, 158, 196), Color3.fromRGB(240, 240, 250),
    Color3.fromRGB(90, 220, 200), Color3.fromRGB(255, 210, 120),
  }, function() return Color3.fromRGB(ui.asciiLeaf[1], ui.asciiLeaf[2], ui.asciiLeaf[3]) end,
    function(c) win:SetAsciiLeaf(c) end, leafEls)
  local opRow = setRow("Scene opacity", 26)
  local opVal = new("TextLabel", {
    Name = "Value",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, 0, 0.5, 0),
    Size = UDim2.fromOffset(34, 26),
    Text = "",
    Font = F.med,
    TextSize = 11,
    TextColor3 = P.accentText,
    TextXAlignment = Enum.TextXAlignment.Right,
    ZIndex = 244,
  }, opRow)
  paint(win, function() opVal.TextColor3 = P.accentText end)
  local opSlider = makeMiniSlider(win, opRow, {
    Name = "OpacitySlider", X = 100, Y = 5, W = 100, Min = 20, Max = 100, Value = math.floor(ui.asciiOpacity * 100 + 0.5), ZIndex = 243,
    OnChange = function(v, live)
      opVal.Text = tostring(math.floor(v + 0.5)) .. "%"
      win:_applyAsciiOpacity(v / 100)
      if not live then win:Save() end
    end,
    OnRelease = function() win:Save() end,
  })
  opSlider.Hit.Size = UDim2.new(1, -(100 + 38), 0, 16)
  addSync(function()
    opSlider.Set(math.floor(ui.asciiOpacity * 100 + 0.5), true)
    opVal.Text = tostring(math.floor(ui.asciiOpacity * 100 + 0.5)) .. "%"
  end)
  setLabel("Streamer")
  local streamRow = setRow("Streamer mode", 26)
  local streamBtn = pillBtn(streamRow, "StreamValue", 1)
  streamBtn.AnchorPoint = Vector2.new(1, 0.5)
  streamBtn.Position = UDim2.new(1, 0, 0.5, 0)
  streamBtn.MouseButton1Click:Connect(function()
    if not win.destroyed then win:SetStreamer(not ui.streamer) end
  end)
  local streamHint = new("TextLabel", {
    Name = "StreamHint",
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    Text = "Shows your name as \"Sakura's Hub\" on your screen: in the menu, above your head, in the player list and in game text.",
    Font = F.reg,
    TextSize = 10,
    TextColor3 = P.muted2,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    LayoutOrder = nextSetOrder(),
    ZIndex = 242,
  }, setScroll)
  paint(win, function() streamHint.TextColor3 = P.muted2 end)
  addSync(function()
    streamBtn.Text = ui.streamer and "On" or "Off"
    streamBtn.TextColor3 = ui.streamer and P.accentText or P.muted
  end)
  local spHint = new("TextLabel", {
    Name = "Hint",
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    Text = "Drag the top bar to move. Drag the corner to resize. Toggle key: " .. keyName(win.ToggleKey),
    Font = F.reg,
    TextSize = 10,
    TextColor3 = P.muted2,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    LayoutOrder = nextSetOrder(),
    ZIndex = 242,
  }, setScroll)
  paint(win, function() spHint.TextColor3 = P.muted2 end)
  local function refreshSettings()
    if win.destroyed then return end
    local avail = math.max(120, (win._sizeH or 470) - 56 - 24)
    settingsPanel.Size = UDim2.new(0, 288, 0, math.min(avail, 440) + 20)
    for _, f in ipairs(spSync) do pcall(f) end
    for _, item in ipairs(bgBtns) do item.paint() end
    spHint.Text = "Drag the top bar to move. Drag the corner to resize. Toggle key: " .. keyName(win.ToggleKey)
    themeBtn.Text = themeName == "dark" and "🌙" or "☀️"
    gearBtn.TextColor3 = settingsPanel.Visible and P.accentText or P.muted
    searchBtn.TextColor3 = (win.searchPanel and win.searchPanel.Visible) and P.accentText or P.muted
  end
  win._refreshSettings = refreshSettings
  refreshSettings()

  local searchPanel = new("Frame", {
    Name = "SearchPanel",
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -12, 0, 56),
    Size = UDim2.new(0, 300, 0, 196),
    BackgroundColor3 = P.surface,
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    Active = true,
    Visible = false,
    ZIndex = 245,
  }, root)
  win.searchPanel = searchPanel
  corner(searchPanel, UDim.new(0, 16))
  local sest = stroke(searchPanel, P.border, 1, 0.55)
  new("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, searchPanel)
  new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = Enum.FillDirection.Vertical }, searchPanel)
  paint(win, function()
    searchPanel.BackgroundColor3 = P.surface
    sest.Color = P.border
  end)
  local searchBox = new("TextBox", {
    Name = "SearchBox",
    Size = UDim2.new(1, 0, 0, 32),
    BackgroundColor3 = P.surface2,
    BorderSizePixel = 0,
    Text = "",
    PlaceholderText = "Search elements…",
    PlaceholderColor3 = P.muted2,
    TextColor3 = P.text,
    Font = F.reg,
    TextSize = 13,
    ClearTextOnFocus = false,
    LayoutOrder = 1,
    ZIndex = 247,
  }, searchPanel)
  corner(searchBox, UDim.new(1, 0))
  local sbst = stroke(searchBox, P.border, 1, 0.84)
  paint(win, function()
    searchBox.BackgroundColor3 = P.surface2
    searchBox.TextColor3 = P.text
    searchBox.PlaceholderColor3 = P.muted2
    sbst.Color = P.border
  end)
  local searchList = new("ScrollingFrame", {
    Name = "SearchResults",
    Size = UDim2.new(1, 0, 0, 136),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = P.muted2,
    LayoutOrder = 2,
    ZIndex = 247,
  }, searchPanel)
  new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, searchList)
  paint(win, function() searchList.ScrollBarImageColor3 = P.muted2 end)
  local searchResults = {}
  local function pickSearch(e)
    searchPanel.Visible = false
    searchResults = {}
    if win._refreshSettings then win._refreshSettings() end
    win:_goToElement(e)
  end
  local function runSearch()
    if win.destroyed then return end
    for _, c in ipairs(searchList:GetChildren()) do
      if c:IsA("TextButton") or c:IsA("TextLabel") then c:Destroy() end
    end
    searchResults = {}
    local q = string.lower(tostring(searchBox.Text or ""))
    q = string.gsub(q, "^%s+", "")
    q = string.gsub(q, "%s+$", "")
    if q == "" then
      new("TextLabel", { Name = "Hint", Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, Text = "Type a name to find an element. Example: farm", Font = F.reg, TextSize = 12, TextColor3 = P.muted2, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 248 }, searchList)
      return
    end
    local shown = 0
    for _, e in ipairs(win.searchIndex or {}) do
      local hay = string.lower(tostring(e.name) .. " " .. tostring(e.sub) .. " " .. tostring(e.tabName))
      if string.find(hay, q, 1, true) then
        shown = shown + 1
        if shown <= 12 then
          searchResults[#searchResults + 1] = e
          local b = new("TextButton", {
            Name = "Result_" .. shown,
            Size = UDim2.new(1, 0, 0, 30),
            BackgroundColor3 = P.surface2,
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            LayoutOrder = shown,
            ZIndex = 248,
          }, searchList)
          corner(b, UDim.new(1, 0))
          local lbl = new("TextLabel", {
            Name = "Text",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(10, 0),
            Size = UDim2.new(1, -20, 1, 0),
            Text = (e.name ~= "" and e.name or "Element") .. "  ·  " .. tostring(e.tabName),
            Font = F.med,
            TextSize = 12,
            TextColor3 = P.text,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 249,
          }, b)
          paint(win, function()
            b.BackgroundColor3 = P.surface2
            lbl.TextColor3 = P.text
          end)
          b.MouseButton1Click:Connect(function() pickSearch(e) end)
        end
      end
    end
    if shown == 0 then
      new("TextLabel", { Name = "Empty", Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, Text = "No elements match.", Font = F.reg, TextSize = 12, TextColor3 = P.muted2, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 248 }, searchList)
    end
  end
  searchBox:GetPropertyChangedSignal("Text"):Connect(runSearch)
  searchBox.FocusLost:Connect(function(enter)
    if enter and searchResults[1] then pickSearch(searchResults[1]) end
  end)
  win._runSearch = runSearch

  local grip = new("TextButton", {
    Name = "Resize",
    AnchorPoint = Vector2.new(1, 1),
    Position = UDim2.new(1, -3, 1, -3),
    Size = UDim2.fromOffset(22, 22),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "◢",
    Font = F.med,
    TextSize = 13,
    TextColor3 = P.muted2,
    Active = true,
    ZIndex = 220,
  }, root)
  paint(win, function() grip.TextColor3 = P.muted2 end)
  grip.MouseEnter:Connect(function() grip.TextColor3 = P.accentText end)
  grip.MouseLeave:Connect(function() grip.TextColor3 = P.muted2 end)
  win.resizeGrip = grip

  local overlay = new("Frame", {
    Name = "Confirm",
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = P.bg,
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0,
    Visible = false,
    Active = true,
    ZIndex = 300,
  }, root)
  corner(overlay, UDim.new(0, 22))
  local ocard = new("Frame", {
    Name = "Card",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.fromOffset(300, 132),
    BackgroundColor3 = P.surface,
    BorderSizePixel = 0,
    ZIndex = 301,
  }, overlay)
  corner(ocard, UDim.new(0, 18))
  local ost = stroke(ocard, P.border, 1, 0.84)
  paint(win, function()
    overlay.BackgroundColor3 = P.bg
    ocard.BackgroundColor3 = P.surface
    ost.Color = P.border
  end)
  local otitle = new("TextLabel", {
    Name = "Title",
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 0, 0, 18),
    Size = UDim2.new(1, 0, 0, 24),
    Text = "Close the menu?",
    Font = F.med,
    TextSize = 15,
    TextColor3 = P.text,
    ZIndex = 302,
  }, ocard)
  paint(win, function() otitle.TextColor3 = P.text end)
  local function overlayBtn(name, text, x, accent)
    local b = new("TextButton", {
      Name = name,
      AnchorPoint = Vector2.new(0.5, 0.5),
      Position = UDim2.new(0.5, x, 0, 98),
      Size = UDim2.fromOffset(118, 36),
      BackgroundColor3 = accent and P.accent or P.surface2,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = text,
      Font = F.med,
      TextSize = 13,
      TextColor3 = accent and P.onAccent or P.text,
      ZIndex = 302,
    }, ocard)
    corner(b, UDim.new(1, 0))
    local s = stroke(b, P.border, 1, 0.84)
    paint(win, function()
      b.BackgroundColor3 = accent and P.accent or P.surface2
      b.TextColor3 = accent and P.onAccent or P.text
      s.Color = P.border
    end)
    return b
  end
  local cancelBtn = overlayBtn("Cancel", "Cancel", -66, false)
  local okBtn = overlayBtn("CloseNow", "Close", 66, true)
  win.overlay = overlay
  cancelBtn.MouseButton1Click:Connect(function() overlay.Visible = false end)
  okBtn.MouseButton1Click:Connect(function() win:Destroy() end)

  local DOT_HALF = 23
  local dotIconUrl = siteIconUrl()
  local floatBtn = new("TextButton", {
    Name = "SakuraButton",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.fromOffset(DOT_HALF * 2, DOT_HALF * 2),
    BackgroundColor3 = P.accent,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = dotIconUrl and "" or "🌸",
    Font = F.med,
    TextSize = 20,
    TextColor3 = P.onAccent,
    Visible = false,
    ZIndex = 60,
  }, sg)
  corner(floatBtn, UDim.new(1, 0))
  local fgrad = new("UIGradient", { Color = gradSeq(P.grad), Rotation = 45 }, floatBtn)
  local fst = stroke(floatBtn, P.accentText, 1, 0.5)
  local fringGrad = nil
  if dotIconUrl then
    floatBtn.BackgroundTransparency = 1
    fst.Thickness = 2
    fst.Transparency = 0.1
    fringGrad = new("UIGradient", { Color = gradSeq(P.grad), Rotation = 45 }, fst)
    local fimg = new("ImageLabel", {
      Name = "Icon",
      BackgroundTransparency = 1,
      Image = dotIconUrl,
      Size = UDim2.new(1, 0, 1, 0),
      ZIndex = 61,
    }, floatBtn)
    corner(fimg, UDim.new(1, 0))
  end
  paint(win, function()
    fgrad.Color = gradSeq(P.grad)
    if fringGrad then fringGrad.Color = gradSeq(P.grad) end
    floatBtn.TextColor3 = P.onAccent
    fst.Color = P.accentText
  end)
  win.floatBtn = floatBtn
  local function dotXY()
    local sw, sh = screenSpace(sg)
    local te = topEdge(sg)
    local dx = win._dotX or (16 + DOT_HALF)
    local dy = win._dotY or (te + 14 + DOT_HALF)
    dx = clamp(dx, DOT_HALF + 4, math.max(DOT_HALF + 4, sw - DOT_HALF - 4))
    dy = clamp(dy, te + DOT_HALF + 4, math.max(te + DOT_HALF + 4, sh - DOT_HALF - 4))
    return dx, dy
  end
  win._dotPos = dotXY
  local dotDrag, dotBaseX, dotBaseY, dotStartX, dotStartY, dotMoved, dotTouch = false, 0, 0, 0, 0, false, nil
  floatBtn.MouseButton1Click:Connect(function()
    if win._dotClickBlock and os.clock() < win._dotClickBlock then return end
    win:SetVisible(true)
  end)
  floatBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
      dotBaseX, dotBaseY = dotXY()
      dotStartX, dotStartY = input.Position.X, input.Position.Y
      dotMoved = false
      dotDrag = true
      dotTouch = input.UserInputType == Enum.UserInputType.Touch and input or nil
    end
  end)
  makeWindowConn(win, UserInputService.InputChanged:Connect(function(input)
    if not dotDrag then return end
    if input.UserInputType == Enum.UserInputType.Touch then
      if input ~= dotTouch then return end
    elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
      return
    end
    local dx, dy = input.Position.X - dotStartX, input.Position.Y - dotStartY
    if not dotMoved and (math.abs(dx) + math.abs(dy)) > 5 then dotMoved = true end
    if not dotMoved then return end
    local sw, sh = screenSpace(sg)
    local te = topEdge(sg)
    local nx = clamp(dotBaseX + dx, DOT_HALF + 4, math.max(DOT_HALF + 4, sw - DOT_HALF - 4))
    local ny = clamp(dotBaseY + dy, te + DOT_HALF + 4, math.max(te + DOT_HALF + 4, sh - DOT_HALF - 4))
    win._dotX, win._dotY = nx, ny
    floatBtn.Position = UDim2.fromOffset(nx, ny)
  end))
  makeWindowConn(win, UserInputService.InputEnded:Connect(function(input)
    if not dotDrag then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
      if dotTouch ~= nil and input ~= dotTouch then return end
      dotDrag = false
      dotTouch = nil
      if dotMoved then
        win._dotClickBlock = os.clock() + 0.3
        pcall(function() win:Save() end)
      end
    end
  end))

  local notif = new("Frame", {
    Name = "Notifications",
    AnchorPoint = Vector2.new(1, 1),
    Position = UDim2.new(1, -14, 1, -32),
    Size = UDim2.new(0, 272, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    ZIndex = 290,
  }, root)
  new("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder,
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
  }, notif)
  win.notif = notif

  if A_newState and A_frame then
    task.spawn(function()
      local sizes = ASCII_SIZES
      local qlevel = 1
      local fitL = 1
      local ts = sizes[qlevel]
      local adv, lh = asciiMetrics(ts)
      asciiLabel.TextSize = ts
      asciiWash.TextSize = ts
      local st, sw, sh
      local winW, winH
      local lastStart = 0
      local rate = 0.11
      local workAvg = 0.015
      local warm = 3
      while not win.destroyed do
        local pausedNow = ui.asciiPaused == true
        local needOne = pausedNow and (win._asciiDirty == true or asciiLabel.Text == "")
        if win.bgMode == "ascii" and win.Visible and (not pausedNow or needOne) then
          local wpx = math.floor(sceneLayer.AbsoluteSize.X)
          local hpx = math.floor(sceneLayer.AbsoluteSize.Y)
          if asciiBusy then
            task.wait(0.01)
          elseif wpx >= 140 and hpx >= 100 then
            local okStep = pcall(function()
              asciiBusy = true
              local now = os.clock()
              local dt = lastStart > 0 and (now - lastStart) or 0.16
              lastStart = now
              if dt < 0.02 then dt = 0.14 end
              if dt > 0.5 then dt = 0.5 end
              if not st or sw ~= wpx or sh ~= hpx then
                if winW ~= wpx or winH ~= hpx then
                  winW, winH = wpx, hpx
                  fitL = asciiPickLevel(wpx, hpx)
                  if fitL ~= qlevel then
                    qlevel = fitL
                    ts = sizes[qlevel]
                    adv, lh = asciiMetrics(ts)
                    asciiLabel.TextSize = ts
                    asciiWash.TextSize = ts
                  end
                  warm = 2
                end
                st = A_newState(wpx, hpx, adv, lh, st)
                sw, sh = wpx, hpx
              end
              st.light = ui.asciiLight == true
              local ctl = { t = os.clock(), budget = 0.007, work = 0, slices = 0 }
              ctl.stop = function()
                if win.destroyed or win.bgMode ~= "ascii" or not win.Visible then return true end
                local as = sceneLayer.AbsoluteSize
                if math.floor(as.X) ~= wpx or math.floor(as.Y) ~= hpx then return true end
                return false
              end
              if ctl.stop() then return end
              A_setCtl(ctl)
              local pa = win.ActiveTab and win.ActiveTab.Ascii
              local gateC = (pa and pa.Gate) or ui.asciiGate
              local okF, textOut, washOut = pcall(A_frame, st, dt, gateC, ui.asciiLeaf, themeName == "light", pa and pa.Lantern, pa and pa.Haze)
              ctl.work = ctl.work + (os.clock() - ctl.t)
              A_setCtl(nil)
              asciiBusy = false
              if okF and type(textOut) == "string" then
                if asciiLabel.Text ~= textOut then asciiLabel.Text = textOut end
                local wtext = type(washOut) == "string" and washOut or ""
                if asciiWash.Text ~= wtext then asciiWash.Text = wtext end
                win._asciiDirty = false
                if warm > 0 then
                  warm = warm - 1
                else
                  local sample = ctl.work + ((wtext ~= "") and 0.030 or 0)
                  if sample > 0.07 then sample = 0.07 end
                  workAvg = workAvg * 0.78 + sample * 0.22
                  if workAvg > 0.032 and qlevel < #sizes then
                    qlevel = qlevel + 1
                    ts = sizes[qlevel]
                    adv, lh = asciiMetrics(ts)
                    asciiLabel.TextSize = ts
                    asciiWash.TextSize = ts
                    sw, sh = nil, nil
                    warm = 3
                    workAvg = 0.020
                  elseif workAvg < 0.020 and qlevel > fitL then
                    qlevel = qlevel - 1
                    ts = sizes[qlevel]
                    adv, lh = asciiMetrics(ts)
                    asciiLabel.TextSize = ts
                    asciiWash.TextSize = ts
                    sw, sh = nil, nil
                    warm = 3
                    workAvg = 0.024
                  end
                  local wantRate = workAvg * 2.4 + 0.004
                  if wantRate < 0.050 then wantRate = 0.050 elseif wantRate > 0.36 then wantRate = 0.36 end
                  rate = wantRate
                end
                local waitFor = rate - (os.clock() - now)
                if waitFor < 0.02 then waitFor = 0.02 end
                task.wait(waitFor)
              else
                task.wait(0.05)
              end
            end)
            asciiBusy = false
            if not okStep then task.wait(0.2) end
          else
            lastStart = 0
            task.wait(0.1)
          end
        else
          lastStart = 0
          task.wait(0.1)
        end
      end
    end)
  end

  windows[#windows + 1] = win
  refreshPalette()
  applyPainters()
  Lib.lastWindow = win
  return win
end

local STREAMER_ALIAS = "Sakura's Hub"
local streamerState = nil

local function replacePlain(s, needle, repl)
  if needle == nil or needle == "" then return s end
  local out, i = {}, 1
  while true do
    local a, b = string.find(s, needle, i, true)
    if not a then break end
    out[#out + 1] = string.sub(s, i, a - 1)
    out[#out + 1] = repl
    i = b + 1
  end
  out[#out + 1] = string.sub(s, i)
  return table.concat(out)
end

local function streamerOriginals()
  local o = streamerState
  local dn = (o and o.dn) or (LP and LP.DisplayName) or ""
  local nm = (o and o.nm) or (LP and LP.Name) or ""
  if dn == STREAMER_ALIAS then dn = "" end
  if nm == STREAMER_ALIAS then nm = "" end
  return dn, nm
end

local function streamerMaskText(s)
  s = tostring(s or "")
  local dn, nm = streamerOriginals()
  if #dn >= 2 then s = replacePlain(s, dn, STREAMER_ALIAS) end
  if #nm >= 2 and nm ~= dn then s = replacePlain(s, nm, STREAMER_ALIAS) end
  return s
end

local function streamerWatchHum(hum)
  local o = streamerState
  if not o or not hum or not hum.Parent then return end
  if o.hums[hum] == nil then o.hums[hum] = hum.DisplayName end
  if hum.DisplayName ~= STREAMER_ALIAS then pcall(function() hum.DisplayName = STREAMER_ALIAS end) end
  if not o.watch[hum] then
    o.watch[hum] = true
    o.conns[#o.conns + 1] = hum:GetPropertyChangedSignal("DisplayName"):Connect(function()
      if streamerState and hum.Parent and hum.DisplayName ~= STREAMER_ALIAS then
        pcall(function() hum.DisplayName = STREAMER_ALIAS end)
      end
    end)
  end
end

local function streamerWatchChar(char)
  local o = streamerState
  if not o or not char then return end
  local hum = char:FindFirstChildOfClass("Humanoid")
  if hum then streamerWatchHum(hum) end
  o.conns[#o.conns + 1] = char.ChildAdded:Connect(function(ch)
    if streamerState and ch:IsA("Humanoid") then streamerWatchHum(ch) end
  end)
end

local function streamerMaskLabel(o, d, t)
  local info = o.texts[d]
  if info then
    if t == info.m then return nil end
    if t ~= info.o then
      local nt = streamerMaskText(t)
      if nt == t then
        o.texts[d] = nil
        return nil
      end
      info.o, info.m = t, nt
      return nt
    end
    return info.m
  end
  local nt = streamerMaskText(t)
  if nt == t then return nil end
  o.texts[d] = { o = t, m = nt }
  return nt
end

local function streamerSweepList(o, list)
  for _, d in ipairs(list) do
    local cls = d.ClassName
    if cls == "TextLabel" or cls == "TextButton" then
      local okT, t = pcall(function() return d.Text end)
      if okT and type(t) == "string" and t ~= "" then
        local nt = streamerMaskLabel(o, d, t)
        if nt and nt ~= t then pcall(function() d.Text = nt end) end
      end
    end
  end
end

local function streamerSweepOnce()
  local o = streamerState
  if not o then return end
  if LP and LP.DisplayName ~= STREAMER_ALIAS then pcall(function() LP.DisplayName = STREAMER_ALIAS end) end
  local ch = LP and LP.Character
  local hum = ch and ch:FindFirstChildOfClass("Humanoid")
  if hum and hum.DisplayName ~= STREAMER_ALIAS then streamerWatchHum(hum) end
  local okc, cg = pcall(function() return game:GetService("CoreGui") end)
  if okc and cg then
    for _, c in ipairs(cg:GetChildren()) do
      if c.Name == "PlayerList" or c.Name == "ExperienceChat" or c.Name == "Chat" then
        local okd, list = pcall(function() return c:GetDescendants() end)
        if okd and list then streamerSweepList(o, list) end
      end
    end
  end
  if LP then
    local own = {}
    for _, w in ipairs(windows) do
      if w.gui then own[w.gui] = true end
    end
    local okp, pg = pcall(function() return LP.PlayerGui end)
    if okp and pg then
      for _, c in ipairs(pg:GetChildren()) do
        if not own[c] then
          local okd, list = pcall(function() return c:GetDescendants() end)
          if okd and list then streamerSweepList(o, list) end
        end
      end
    end
    if ch then
      local okd, list = pcall(function() return ch:GetDescendants() end)
      if okd and list then streamerSweepList(o, list) end
    end
  end
end

local function streamerNamesOn()
  if streamerState or not LP then return end
  local o = { dn = LP.DisplayName, nm = LP.Name, hums = {}, watch = {}, conns = {}, texts = {} }
  streamerState = o
  local okE, en = pcall(function() return StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList) end)
  o.listWas = (okE and en == true)
  if okE and en == false then pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true) end) end
  if o.dn ~= STREAMER_ALIAS then pcall(function() LP.DisplayName = STREAMER_ALIAS end) end
  o.conns[#o.conns + 1] = LP.CharacterAdded:Connect(function(char) streamerWatchChar(char) end)
  if LP.Character then streamerWatchChar(LP.Character) end
  pcall(streamerSweepOnce)
  o.thread = task.spawn(function()
    while streamerState == o do
      task.wait(0.4)
      if streamerState ~= o then break end
      pcall(streamerSweepOnce)
    end
  end)
end

local function streamerNamesOff()
  local o = streamerState
  if not o then return end
  streamerState = nil
  for _, c in ipairs(o.conns) do pcall(function() c:Disconnect() end) end
  for hum, orig in pairs(o.hums) do
    pcall(function()
      if hum and hum.Parent and hum.DisplayName == STREAMER_ALIAS then hum.DisplayName = orig end
    end)
  end
  for d, info in pairs(o.texts) do
    pcall(function()
      if d and d.Parent and d.Text == info.m then d.Text = info.o end
    end)
  end
  pcall(function()
    if LP and o.dn and o.dn ~= STREAMER_ALIAS and LP.DisplayName == STREAMER_ALIAS then LP.DisplayName = o.dn end
  end)
  if o.listWas == false then pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false) end) end
end

local function streamerUsedElsewhere(exceptWin)
  for _, w in ipairs(windows) do
    if w ~= exceptWin and not w.destroyed and w.ui and w.ui.streamer then return true end
  end
  return false
end

local function addWindowMethods(win)
  function win:AddConnection(conn)
    return makeWindowConn(self, conn)
  end

  function win:Save()
    if self.destroyed then return end
    if not self.ConfigFile or type(writefile) ~= "function" then return end
    pcall(function()
      local uiCopy = {}
      for k, v in pairs(self.ui) do
        if type(v) == "table" then uiCopy[k] = { v[1], v[2], v[3] } else uiCopy[k] = v end
      end
      local data = {
        theme = themeName,
        tab = self.TabName,
        flags = self.flags,
        background = self.bgMode,
        size = { math.floor(self._sizeW or 0), math.floor(self._sizeH or 0) },
        settings = uiCopy,
        font = F.name,
        accent = accentOverride and hexColor(accentOverride) or nil,
        configs = self.configs,
        presets = self.presets,
        autoload = self.autoLoad,
        toggleKey = self.ToggleKey and tostring(self.ToggleKey.Name) or false,
      }
      if self._topLeft and self._posX then
        data.pos = { math.floor(self._posX), math.floor(self._posY or 0) }
      end
      if self._dotX and self._dotY then
        data.dot = { math.floor(self._dotX), math.floor(self._dotY) }
      end
      writefile(self.ConfigFile, HttpService:JSONEncode(data))
    end)
  end

  function win:SelectTab(key)
    local tab = nil
    if type(key) == "number" then
      local n = 0
      for _, t in ipairs(self.tabs) do
        if not t.Hidden then
          n = n + 1
          if n == key then tab = t break end
        end
      end
    elseif type(key) == "table" then
      tab = key
    else
      tab = self.tabByName[tostring(key)]
    end
    if not tab then return end
    if self.openList then self.openList.Close() end
    if self.listening then
      local l = self.listening
      self.listening = nil
      if l._draw then l._draw() end
    end
    local prev = self.ActiveTab
    if prev and prev ~= tab and not self._navBack then
      if tab.Hidden then
        if prev.Hidden then
          self._pageHistory[#self._pageHistory + 1] = prev.Name
        else
          self._returnTab = prev.Name
          self._pageHistory = {}
        end
      else
        self._pageHistory = {}
      end
    end
    self._navBack = nil
    for _, t in ipairs(self.tabs) do
      t.Active = (t == tab)
      if t.Refresh then t.Refresh() end
    end
    self.ActiveTab = tab
    self.TabName = tab.Name
    self._asciiDirty = true
    self:Save()
  end

  function win:Back()
    if self.destroyed then return end
    local cur = self.ActiveTab
    local target, fromHistory = nil, false
    if cur and type(cur.Back) == "string" then
      target = self.tabByName[cur.Back]
      self._pageHistory = {}
    else
      while #self._pageHistory > 0 do
        local t = self.tabByName[tostring(table.remove(self._pageHistory))]
        if t and t ~= cur and t.Hidden then
          target, fromHistory = t, true
          break
        end
      end
      if not target and self._returnTab then target = self.tabByName[self._returnTab] end
      if not target or (cur and target == cur) then
        target = nil
        for _, t in ipairs(self.tabs) do
          if not t.Hidden then target = t break end
        end
      end
    end
    if target and target ~= cur then
      if not (fromHistory and target.Hidden) then self._pageHistory = {} end
      self._navBack = true
      self:SelectTab(target)
      self._navBack = nil
    end
  end

  function win:OpenPage(key)
    if self.destroyed then return end
    if type(key) == "table" and key.Name then
      self:SelectTab(key)
      return
    end
    local tab = self.tabByName[tostring(key)]
    if tab then self:SelectTab(tab) end
  end

  function win:GetPage()
    local t = self.ActiveTab
    if t and t.Hidden then return t end
    return nil
  end

  function win:SetTheme(name)
    if type(name) == "string" then name = string.lower(name) end
    if not THEMES[name] then return end
    themeName = name
    self._asciiTheme = name
    self._asciiDirty = true
    refreshPalette()
    applyPainters()
    if self._refreshSettings then self._refreshSettings() end
    for _, w in ipairs(windows) do
      if not w.destroyed then w:Save() end
    end
  end

  function win:ToggleTheme()
    self:SetTheme(themeName == "dark" and "light" or "dark")
  end

  function win:_topLeftPos()
    if self._topLeft then
      return self.root.Position.X.Offset, self.root.Position.Y.Offset
    end
    local sw, sh = screenSpace(self.gui)
    local pos, ap = self.root.Position, self.root.AnchorPoint
    local w, h = self._sizeW or 600, self._sizeH or 470
    return pos.X.Scale * sw + pos.X.Offset - ap.X * w,
      pos.Y.Scale * sh + pos.Y.Offset - ap.Y * h
  end

  function win:_toTopLeftAnchor()
    if self._topLeft then return end
    local px, py = self:_topLeftPos()
    self._topLeft = true
    local w, h = self._sizeW or 600, self._sizeH or 470
    px, py = clampTopLeft(px, py, w, h, self.gui)
    local maxW, maxH = maxSizeAt(px, py, self.gui)
    if w > maxW or h > maxH then
      w, h = math.min(w, maxW), math.min(h, maxH)
      self._sizeW, self._sizeH = w, h
      self.root.Size = UDim2.fromOffset(w, h)
      if self._refreshSettings then self._refreshSettings() end
    end
    self.root.AnchorPoint = Vector2.new(0, 0)
    self.root.Position = UDim2.fromOffset(px, py)
    self._posX, self._posY = px, py
  end

  function win:SetVisible(v)
    v = v ~= false
    if self.destroyed then return end
    self.Visible = v
    self.root.Visible = v
    self.petalLayer.Visible = v and self.bgMode == "petals"
    self.sceneLayer.Visible = v and self.bgMode == "ascii"
    self.floatBtn.Visible = not v
    self:_setCursorFree(v)
    if not v then
      if self._dotPos then
        local dx, dy = self._dotPos()
        self.floatBtn.Position = UDim2.fromOffset(dx, dy)
      end
      if self.openList then self.openList.Close() end
      if self.settingsPanel then self.settingsPanel.Visible = false end
      if self.searchPanel then self.searchPanel.Visible = false end
      if self._refreshSettings then self._refreshSettings() end
      if self.listening then
        local l = self.listening
        self.listening = nil
        if l._draw then l._draw() end
      end
    end
  end

  function win:Minimize()
    self:SetVisible(not self.Visible)
  end

  function win:SetBackground(mode)
    if self.destroyed then return end
    if type(mode) == "boolean" then mode = mode and "petals" or "none" end
    mode = normBackground(mode)
    if not mode then return end
    self.bgMode = mode
    self.petalsOn = mode == "petals"
    self.asciiOn = mode == "ascii"
    if self.petalLayer then self.petalLayer.Visible = self.Visible and mode == "petals" end
    if self.sceneLayer then self.sceneLayer.Visible = self.Visible and mode == "ascii" end
    if self.glowLayer then self.glowLayer.Visible = self.ui.glows and mode ~= "ascii" end
    refreshPalette()
    applyPainters()
    if self._refreshSettings then self._refreshSettings() end
    self:Save()
  end

  function win:GetBackground()
    return self.bgMode
  end

  function win:SetPetals(on)
    if on == true then
      if self.bgMode == "none" then self:SetBackground("petals") end
    elseif self.bgMode == "petals" then
      self:SetBackground("none")
    end
  end

  function win:SetAsciiBackground(on)
    if on == true then
      self:SetBackground("ascii")
    elseif self.bgMode == "ascii" then
      self:SetBackground("petals")
    end
  end

  function win:SetSize(w, h)
    if self.destroyed then return end
    w, h = tonumber(w) or self._sizeW, tonumber(h) or self._sizeH
    local px, py = self:_topLeftPos()
    local maxW, maxH = maxSizeAt(px, py, self.gui)
    w = clamp(w, MIN_WIN_W, maxW)
    h = clamp(h, MIN_WIN_H, maxH)
    self._sizeW, self._sizeH = w, h
    self.root.Size = UDim2.fromOffset(w, h)
    self._asciiDirty = true
    if self._topLeft then self._posX, self._posY = px, py end
    if self._refreshSettings then self._refreshSettings() end
    self:Save()
  end

  function win:GetFlag(name)
    return self.flags[name]
  end

  function win:SetFlag(name, value)
    local el = self.flagEls[name]
    if el and el._silentSet then
      el._silentSet(value)
    else
      self.flags[name] = value
      self:Save()
    end
  end

  function win:Destroy()
    if self.destroyed then return end
    pcall(function() self:_setCursorFree(false) end)
    if self.ui and self.ui.streamer then
      local still = streamerUsedElsewhere(self)
      if not still then streamerNamesOff() end
    end
    self.destroyed = true
    for _, c in ipairs(self.conns) do
      pcall(function() c:Disconnect() end)
    end
    self.conns = {}
    pcall(function() self.gui:Destroy() end)
    self.floatBtn = nil
    local idx = nil
    for i, w in ipairs(windows) do if w == self then idx = i end end
    if idx then table.remove(windows, idx) end
    refreshPalette()
    applyPainters()
    Lib.lastWindow = windows[#windows]
  end

  function win:_index(tab, o, frame)
    if self.destroyed or not frame or type(o) ~= "table" then return end
    local raw = o.Name or o.Title or o.Text or o.Content or o.Label
    if raw == nil then return end
    local name = tostring(raw)
    name = string.gsub(name, "\n.*$", "")
    self.searchIndex[#self.searchIndex + 1] = {
      name = name,
      sub = tostring(o.Sub or o.Description or ""),
      tab = tab,
      tabName = tostring(tab.Name),
      frame = frame,
    }
  end

  function win:_goToElement(e)
    if self.destroyed or not e then return end
    if e.tab and e.tab.Page then self:SelectTab(e.tab) end
    task.defer(function()
      if self.destroyed or not e.frame or not e.frame.Parent then return end
      local page = e.tab and e.tab.Page
      if not page then return end
      local y = 0
      pcall(function()
        y = e.frame.AbsolutePosition.Y - page.AbsolutePosition.Y + page.CanvasPosition.Y
      end)
      local maxY = 0
      pcall(function()
        maxY = math.max(0, page.AbsoluteCanvasSize.Y - page.AbsoluteSize.Y)
      end)
      local target = clamp(y - 14, 0, maxY)
      local cur = 0
      pcall(function() cur = page.CanvasPosition.Y end)
      task.spawn(function()
        local steps = 10
        for i = 1, steps do
          if self.destroyed then return end
          local a = i / steps
          local ny = cur + (target - cur) * a
          pcall(function() page.CanvasPosition = Vector2.new(page.CanvasPosition.X, ny) end)
          task.wait(0.015)
        end
      end)
      local okAdd, hl = pcall(function()
        local old = e.frame:FindFirstChild("SearchHighlight")
        if old then old:Destroy() end
        local existing = e.frame:FindFirstChildOfClass("UIStroke")
        if existing then
          local info = { st = existing, own = false, c = existing.Color, th = existing.Thickness, tr = existing.Transparency }
          existing.Color = P.accent
          existing.Thickness = 2
          existing.Transparency = 0
          return info
        end
        local st = new("UIStroke", {
          Name = "SearchHighlight",
          Color = P.accent,
          Thickness = 2,
          Transparency = 0,
          ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }, e.frame)
        return { st = st, own = true }
      end)
      if okAdd and hl and hl.st then
        task.spawn(function()
          task.wait(1.1)
          local s = hl.st
          if s and s.Parent then
            if hl.own then
              pcall(function() tw(s, 0.4, { Transparency = 1 }) end)
              task.wait(0.45)
              pcall(function() s:Destroy() end)
            else
              pcall(function() tw(s, 0.4, { Color = hl.c, Thickness = hl.th, Transparency = hl.tr }) end)
            end
          end
        end)
      end
    end)
  end

  function win:_clean(s)
    s = tostring(s or "")
    if not self.ui.streamer then return s end
    return streamerMaskText(s)
  end

  function win:_applyTransparency(t)
    t = clamp(tonumber(t) or self.ui.transparency, 0, 0.5)
    self.ui.transparency = t
    if self.root then self.root.BackgroundTransparency = t end
    if self._refreshSettings then self._refreshSettings() end
    self:Save()
  end

  function win:_applyAsciiOpacity(a)
    a = clamp(tonumber(a) or self.ui.asciiOpacity, 0.1, 1)
    self.ui.asciiOpacity = a
    if self.asciiLabel then self.asciiLabel.TextTransparency = 1 - a end
    if self.asciiWash then self.asciiWash.TextTransparency = 1 - a end
    if self._refreshSettings then self._refreshSettings() end
    self:Save()
  end

  function win:SetToggleKey(k)
    if self.destroyed then return end
    if k == false or k == nil or k == "none" or k == "None" or k == "" then
      self.ToggleKey = nil
    elseif type(k) == "string" then
      local okk, kc = pcall(function() return Enum.KeyCode[k] end)
      if not okk or not kc or kc == Enum.KeyCode.Unknown then return end
      self.ToggleKey = kc
    elseif typeof(k) == "EnumItem" then
      self.ToggleKey = k
    else
      return
    end
    if self._refreshSettings then self._refreshSettings() end
    self:Save()
  end
  function win:GetToggleKey() return self.ToggleKey end

  function win:SetAccent(c)
    if self.destroyed then return end
    if c == nil or c == "" or c == "auto" or c == "default" then
      accentOverride = nil
    else
      local col = parseColor(c)
      if not col then return end
      accentOverride = col
    end
    refreshPalette()
    applyPainters()
    if self._refreshSettings then self._refreshSettings() end
    for _, w in ipairs(windows) do
      if not w.destroyed then w:Save() end
    end
  end
  function win:GetAccent()
    return accentOverride and hexColor(accentOverride) or nil
  end

  function win:SetFont(name)
    if self.destroyed then return end
    if type(name) ~= "string" or not FONT_DEFS[name] then return end
    applyFont(name)
    if self._refreshSettings then self._refreshSettings() end
    for _, w in ipairs(windows) do
      if not w.destroyed then w:Save() end
    end
  end
  function win:GetFont() return F.name end

  function win:_applyStreamerText()
    local dn, nm = streamerOriginals()
    if dn == "" and nm == "" then return end
    local saved = self._streamerText
    if not saved then saved = {}; self._streamerText = saved end
    local list = {}
    pcall(function()
      for _, d in ipairs(self.gui:GetDescendants()) do
        if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
          if d.Name ~= "AsciiText" and d.Name ~= "AsciiWash" and type(d.Text) == "string" then list[#list + 1] = d end
        end
      end
    end)
    for _, d in ipairs(list) do
      local t = d.Text
      local nt = streamerMaskText(t)
      if nt ~= t then
        saved[d] = { o = t, m = nt }
        d.Text = nt
      end
    end
  end

  function win:SetStreamer(on)
    if self.destroyed then return end
    on = on == true
    self.ui.streamer = on
    if on then
      streamerNamesOn()
      self:_applyStreamerText()
    else
      local saved = self._streamerText
      if saved then
        for d, info in pairs(saved) do
          pcall(function()
            if d and d.Parent and type(info) == "table" and d.Text == info.m then d.Text = info.o end
          end)
        end
        self._streamerText = nil
      end
    end
    local anyOn = on or streamerUsedElsewhere(self)
    if not anyOn then streamerNamesOff() end
    if self._refreshSettings then self._refreshSettings() end
    self:Save()
  end
  function win:GetStreamer() return self.ui.streamer == true end

  function win:SetGlow(on)
    if self.destroyed then return end
    self.ui.glows = on == true
    if self.glowLayer then self.glowLayer.Visible = self.ui.glows and self.bgMode ~= "ascii" end
    if self._refreshSettings then self._refreshSettings() end
    self:Save()
  end

  function win:SetBackgroundImage(src)
    if self.destroyed then return end
    src = type(src) == "string" and src or ""
    src = string.gsub(src, "^%s+", "")
    src = string.gsub(src, "%s+$", "")
    if src ~= "" and not (string.find(src, "^https?://") or string.find(src, "^rbxassetid://") or string.find(src, "^rbxasset://")) then
      return
    end
    self.ui.bgImage = src
    if self.bgImage then
      self.bgImage.Image = src
      self.bgImage.Visible = src ~= ""
    end
    if self._refreshSettings then self._refreshSettings() end
    self:Save()
  end

  function win:SetAsciiPaused(on)
    if self.destroyed then return end
    self.ui.asciiPaused = on == true
    if self._refreshSettings then self._refreshSettings() end
    self:Save()
  end

  function win:SetAsciiLight(on)
    if self.destroyed then return end
    self.ui.asciiLight = on == true
    self._asciiDirty = true
    if self._refreshSettings then self._refreshSettings() end
    self:Save()
  end

  function win:SetAsciiGate(c)
    if self.destroyed then return end
    local arr = rgbArr(c, nil)
    if not arr then return end
    self.ui.asciiGate = arr
    self._asciiDirty = true
    if self._refreshSettings then self._refreshSettings() end
    self:Save()
  end

  function win:SetAsciiLeaf(c)
    if self.destroyed then return end
    local arr = rgbArr(c, nil)
    if not arr then return end
    self.ui.asciiLeaf = arr
    self._asciiDirty = true
    if self._refreshSettings then self._refreshSettings() end
    self:Save()
  end

  function win:_setCursorFree(on)
    pcall(function()
      if on then
        if self._mouseStored == nil then
          self._mouseStored = { icon = UserInputService.MouseIconEnabled, mode = UserInputService.MouseBehavior }
        end
        UserInputService.MouseIconEnabled = true
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
      elseif self._mouseStored ~= nil then
        UserInputService.MouseIconEnabled = self._mouseStored.icon
        UserInputService.MouseBehavior = self._mouseStored.mode
        self._mouseStored = nil
      end
    end)
  end

  local function cleanName(name)
    local n = tostring(name or "")
    n = string.gsub(n, "^%s+", "")
    n = string.gsub(n, "%s+$", "")
    return n
  end
  function win:GetConfigs()
    local out = {}
    for name, v in pairs(self.configs or {}) do
      if type(v) == "table" then out[#out + 1] = tostring(name) end
    end
    table.sort(out)
    return out
  end
  function win:GetPresets()
    local out = {}
    for name, v in pairs(self.presets or {}) do
      if type(v) == "table" then out[#out + 1] = tostring(name) end
    end
    table.sort(out)
    return out
  end
  function win:GetAutoLoad() return self.autoLoad end
  function win:SetAutoLoad(name)
    if self.destroyed then return end
    if name == nil or name == "" then
      self.autoLoad = nil
    else
      name = tostring(name)
      self.autoLoad = (self.configs and self.configs[name]) and name or nil
    end
    self:Save()
  end
  function win:_snapshot()
    local flags = {}
    for k, v in pairs(self.flags) do
      if type(v) == "table" then
        local c = {}
        for i, x in ipairs(v) do c[i] = x end
        flags[k] = c
      else
        flags[k] = v
      end
    end
    local st = {}
    for k, v in pairs(self.ui) do
      if type(v) == "table" then st[k] = { v[1], v[2], v[3] } else st[k] = v end
    end
    return {
      flags = flags,
      theme = themeName,
      font = F.name,
      accent = accentOverride and hexColor(accentOverride) or nil,
      background = self.bgMode,
      settings = st,
      tab = self.TabName,
    }
  end
  function win:SaveConfig(name)
    if self.destroyed then return false end
    name = cleanName(name)
    if name == "" then return false end
    if type(self.configs) ~= "table" then self.configs = {} end
    self.configs[name] = self:_snapshot()
    self:Save()
    return true
  end
  function win:DeleteConfig(name)
    if self.destroyed then return false end
    name = cleanName(name)
    if not (self.configs and self.configs[name]) then return false end
    self.configs[name] = nil
    if self.autoLoad == name then self.autoLoad = nil end
    self:Save()
    return true
  end
  function win:_applySnap(snap)
    if type(snap) ~= "table" then return end
    if type(snap.flags) == "table" then
      for k, v in pairs(snap.flags) do
        local el = self.flagEls[k]
        if el and el._silentSet then
          pcall(function() el._silentSet(v) end)
        else
          self.flags[k] = v
        end
      end
    end
    if type(snap.theme) == "string" and THEMES[snap.theme] then self:SetTheme(snap.theme) end
    if snap.accent ~= nil then self:SetAccent(snap.accent) else self:SetAccent(nil) end
    if type(snap.font) == "string" and FONT_DEFS[snap.font] then self:SetFont(snap.font) end
    if type(snap.settings) == "table" then self:_applyUIState(snap.settings) end
    if snap.background ~= nil then self:SetBackground(snap.background) end
  end
  function win:LoadConfig(name)
    if self.destroyed then return false end
    local snap = self.configs and self.configs[tostring(name)]
    if type(snap) ~= "table" then return false end
    self:_applySnap(snap)
    if type(snap.tab) == "string" and self.tabByName[snap.tab] then self:SelectTab(snap.tab) end
    if self._refreshSettings then self._refreshSettings() end
    self:Save()
    return true
  end
  function win:SavePreset(name)
    if self.destroyed then return false end
    name = cleanName(name)
    if name == "" then return false end
    if type(self.presets) ~= "table" then self.presets = {} end
    local snap = self:_snapshot()
    snap.flags = nil
    snap.tab = nil
    self.presets[name] = snap
    self:Save()
    return true
  end
  function win:DeletePreset(name)
    if self.destroyed then return false end
    name = cleanName(name)
    if not (self.presets and self.presets[name]) then return false end
    self.presets[name] = nil
    self:Save()
    return true
  end
  function win:LoadPreset(name)
    if self.destroyed then return false end
    local snap = self.presets and self.presets[tostring(name)]
    if type(snap) ~= "table" then return false end
    snap.flags = nil
    snap.tab = nil
    self:_applySnap(snap)
    if self._refreshSettings then self:_refreshSettings() end
    self:Save()
    return true
  end
  function win:_applyUIState(src)
    if type(src) ~= "table" then return end
    local ui = self.ui
    if type(src.streamer) == "boolean" and src.streamer ~= ui.streamer then self:SetStreamer(src.streamer) end
    if type(src.asciiPaused) == "boolean" then ui.asciiPaused = src.asciiPaused end
    if type(src.asciiLight) == "boolean" then ui.asciiLight = src.asciiLight end
    if src.asciiGate ~= nil then ui.asciiGate = rgbArr(src.asciiGate, ui.asciiGate) end
    if src.asciiLeaf ~= nil then ui.asciiLeaf = rgbArr(src.asciiLeaf, ui.asciiLeaf) end
    if type(src.transparency) == "number" then ui.transparency = clamp(src.transparency, 0, 0.5) end
    if type(src.glows) == "boolean" then ui.glows = src.glows; if self.glowLayer then self.glowLayer.Visible = ui.glows and self.bgMode ~= "ascii" end end
    if type(src.bgImage) == "string" then
      local s = cleanName(src.bgImage)
      if s == "" or string.find(s, "^https?://") or string.find(s, "^rbxassetid://") or string.find(s, "^rbxasset://") then
        ui.bgImage = s
        if self.bgImage then self.bgImage.Image = s; self.bgImage.Visible = s ~= "" end
      end
    end
    if type(src.asciiOpacity) == "number" then self:_applyAsciiOpacity(src.asciiOpacity) end
    self._asciiDirty = true
    self:_applyTransparency(ui.transparency)
    if self._refreshSettings then self:_refreshSettings() end
    self:Save()
  end
  function win:ResetSettings()
    if self.destroyed then return end
    self:SetAccent(nil)
    self:SetFont("Gotham")
    self:SetTheme("dark")
    self:_applyUIState({
      asciiPaused = false, asciiLight = false,
      asciiGate = { 196, 38, 40 }, asciiLeaf = { 255, 158, 196 },
      asciiOpacity = 1, transparency = 0.04, glows = true, bgImage = "", streamer = false,
    })
    self:SetBackground("petals")
  end

  function win:Notify(o)
    o = o or {}
    if self.destroyed then return nil end
    local kind = string.lower(tostring(o.Type or "info"))
    if kind == "warning" then kind = "warn" end
    local col, glyph = P.accent, "ℹ️"
    if kind == "success" then col, glyph = P.ok, "✅"
    elseif kind == "warn" then col, glyph = P.warn, "⚠️"
    elseif kind == "error" then col, glyph = P.error, "❌" end
    local iconRaw = o.Icon
    local iconIsImage = false
    local iconGlyph = glyph
    if type(iconRaw) == "string" and iconRaw ~= "" then
      if string.find(iconRaw, "^rbxassetid://") or string.find(iconRaw, "^rbxasset://") or string.find(iconRaw, "^https?://") or string.find(iconRaw, "^%d+$") then
        iconIsImage = true
      else
        iconGlyph = iconRaw
      end
    elseif typeof(iconRaw) == "Instance" then
      iconIsImage = true
    end
    self.notifySeq = (self.notifySeq or 0) + 1
    local toast = new("Frame", {
      Name = "Notify_" .. kind,
      Size = UDim2.new(1, 0, 0, 0),
      AutomaticSize = Enum.AutomaticSize.Y,
      BackgroundColor3 = P.surface,
      BackgroundTransparency = 0.04,
      BorderSizePixel = 0,
      LayoutOrder = -self.notifySeq,
      ZIndex = 501,
    }, self.notif)
    corner(toast, UDim.new(0, 14))
    local tst = stroke(toast, P.border, 1, 0.84)
    new("UIPadding", {
      PaddingTop = UDim.new(0, 9),
      PaddingBottom = UDim.new(0, 9),
      PaddingLeft = UDim.new(0, 12),
      PaddingRight = UDim.new(0, 12),
    }, toast)
    new("UIListLayout", {
      Padding = UDim.new(0, 2),
      SortOrder = Enum.SortOrder.LayoutOrder,
    }, toast)
    local header = new("Frame", {
      Name = "Header",
      Size = UDim2.new(1, 0, 0, 18),
      BackgroundTransparency = 1,
      LayoutOrder = 1,
      ZIndex = 502,
    }, toast)
    local titleX, titleW = 18, -18
    local icoImg, icoLbl = nil, nil
    if iconIsImage then
      icoImg = new("ImageLabel", {
        Name = "Icon",
        Size = UDim2.fromOffset(16, 16),
        Position = UDim2.fromOffset(0, 1),
        BackgroundTransparency = 1,
        Image = typeof(iconRaw) == "Instance" and iconRaw.Image or tostring(iconRaw),
        ImageColor3 = col,
        ZIndex = 503,
      }, header)
      titleX, titleW = 22, -22
    else
      icoLbl = new("TextLabel", {
        Name = "Icon",
        Size = UDim2.fromOffset(16, 18),
        Position = UDim2.fromOffset(0, 0),
        BackgroundTransparency = 1,
        Text = iconGlyph,
        Font = F.med,
        TextSize = 12,
        TextColor3 = col,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 503,
      }, header)
    end
    local title = new("TextLabel", {
      Name = "Title",
      Position = UDim2.fromOffset(titleX, 0),
      Size = UDim2.new(1, titleW, 1, 0),
      BackgroundTransparency = 1,
      RichText = true,
      Text = richText(self:_clean(o.Title or "Sakura's Hub")),
      Font = F.med,
      TextSize = 13,
      TextColor3 = P.text,
      TextXAlignment = Enum.TextXAlignment.Left,
      TextTruncate = Enum.TextTruncate.AtEnd,
      ZIndex = 503,
    }, header)
    if o.Description and o.Description ~= "" then
      local desc = new("TextLabel", {
        Name = "Description",
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Text = self:_clean(tostring(o.Description)),
        Font = F.reg,
        TextSize = 12,
        TextColor3 = P.muted,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        LayoutOrder = 2,
        ZIndex = 502,
      }, toast)
      paint(self, function() desc.TextColor3 = P.muted end)
    end
    paint(self, function()
      toast.BackgroundColor3 = P.surface
      tst.Color = P.border
      title.TextColor3 = P.text
      if icoLbl then icoLbl.TextColor3 = col end
      if icoImg then icoImg.ImageColor3 = col end
    end)
    self.notifications[#self.notifications + 1] = toast
    local mobileOnly = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
    local cap = mobileOnly and 2 or 5
    while #self.notifications > cap do
      local old = table.remove(self.notifications, 1)
      pcall(function() old:Destroy() end)
    end
    if self.ui.streamer then
      task.defer(function()
        if not self.destroyed and self.ui.streamer then self:_applyStreamerText() end
      end)
    end
    local dur = tonumber(o.Duration) or 4
    task.delay(dur, function()
      pcall(function() toast:Destroy() end)
      for i, t in ipairs(self.notifications) do
        if t == toast then
          table.remove(self.notifications, i)
          break
        end
      end
    end)
    return toast
  end

  local dragging, dragPos, dragLastX, dragLastY = false, nil, 0, 0
  local dragZoneRef = win.root:FindFirstChild("Nav"):FindFirstChild("DragZone")
  dragZoneRef.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
      win:_toTopLeftAnchor()
      dragging = true
      dragPos = { x = win.root.Position.X.Offset, y = win.root.Position.Y.Offset }
      dragLastX, dragLastY = input.Position.X, input.Position.Y
      if win.settingsPanel then win.settingsPanel.Visible = false end
      if win.searchPanel then win.searchPanel.Visible = false end
      if win._refreshSettings then win._refreshSettings() end
    end
  end)
  makeWindowConn(win, UserInputService.InputChanged:Connect(function(input)
    if not dragging or not dragPos then return end
    if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local dx, dy = input.Position.X - dragLastX, input.Position.Y - dragLastY
    dragLastX, dragLastY = input.Position.X, input.Position.Y
    if dx == 0 and dy == 0 then return end
    dragPos.x = dragPos.x + dx
    dragPos.y = dragPos.y + dy
    dragPos.x, dragPos.y = clampTopLeft(dragPos.x, dragPos.y, win._sizeW or 600, win._sizeH or 470, win.gui)
    win.root.Position = UDim2.fromOffset(dragPos.x, dragPos.y)
  end))
  makeWindowConn(win, UserInputService.InputEnded:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
      dragging = false
      if dragPos then
        win._posX, win._posY = dragPos.x, dragPos.y
        dragPos = nil
        pcall(function() win:Save() end)
      end
    end
  end))
  local resizing, resizeFrom, lastPx, lastPy = false, nil, 0, 0
  local gripRef = win.resizeGrip
  if gripRef then
    gripRef.InputBegan:Connect(function(input)
      if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        win:_toTopLeftAnchor()
        resizing = true
        resizeFrom = {
          w = win._sizeW or 600, h = win._sizeH or 470,
          px = win.root.Position.X.Offset, py = win.root.Position.Y.Offset,
        }
        lastPx, lastPy = input.Position.X, input.Position.Y
      end
    end)
  end
  makeWindowConn(win, UserInputService.InputChanged:Connect(function(input)
    if not resizing or not resizeFrom then return end
    if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local dx = input.Position.X - lastPx
    local dy = input.Position.Y - lastPy
    lastPx, lastPy = input.Position.X, input.Position.Y
    local maxW, maxH = maxSizeAt(resizeFrom.px, resizeFrom.py, win.gui)
    local nw = clamp(resizeFrom.w + dx, MIN_WIN_W, maxW)
    local nh = clamp(resizeFrom.h + dy, MIN_WIN_H, maxH)
    resizeFrom.w, resizeFrom.h = nw, nh
    win._sizeW, win._sizeH = nw, nh
    win.root.Size = UDim2.fromOffset(nw, nh)
    if win._refreshSettings then win._refreshSettings() end
  end))
  makeWindowConn(win, UserInputService.InputEnded:Connect(function(input)
    if resizing and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
      resizing = false
      pcall(function() win:Save() end)
    end
  end))

  makeWindowConn(win, UserInputService.InputBegan:Connect(function(input, gp)
    if win.destroyed then return end
    if win.listening and input.UserInputType ~= Enum.UserInputType.Keyboard then
      local el = win.listening
      win.listening = nil
      if el._draw then el._draw() end
    end
    if win.listening and input.UserInputType == Enum.UserInputType.Keyboard then
      local el = win.listening
      win.listening = nil
      if el._apply and input.KeyCode ~= Enum.KeyCode.Unknown and input.KeyCode ~= Enum.KeyCode.Escape then
        el._apply(input.KeyCode, false)
      elseif el._draw then
        el._draw()
      end
      return
    end
    if not gp and win.ToggleKey and input.KeyCode == win.ToggleKey then
      win:SetVisible(not win.Visible)
    end
  end))

  local ksRaw = win.opts.KeySystem
  local ks = nil
  if type(ksRaw) == "string" then
    ks = { Keys = { ksRaw } }
  elseif type(ksRaw) == "table" then
    ks = ksRaw
    if type(ks.Keys) == "string" then ks.Keys = { ks.Keys } end
    if ks.Keys == nil and ks.URL == nil and ks[1] ~= nil then
      local list = {}
      for _, k in ipairs(ks) do list[#list + 1] = tostring(k) end
      ks = { Keys = list }
    end
  end
  if ks then
    win.unlocked = false
    local gate = new("Frame", {
      Name = "KeyGate",
      Size = UDim2.new(1, 0, 1, 0),
      BackgroundColor3 = P.bg,
      BackgroundTransparency = 0.1,
      BorderSizePixel = 0,
      Active = true,
      ZIndex = 320,
    }, win.root)
    corner(gate, UDim.new(0, 22))
    local gcard = new("Frame", {
      Name = "Card",
      AnchorPoint = Vector2.new(0.5, 0.5),
      Position = UDim2.new(0.5, 0, 0.5, 0),
      Size = UDim2.fromOffset(320, 216),
      BackgroundColor3 = P.surface,
      BorderSizePixel = 0,
      ZIndex = 321,
    }, gate)
    corner(gcard, UDim.new(0, 18))
    local gst = stroke(gcard, P.border, 1, 0.7)
    paint(win, function()
      gate.BackgroundColor3 = P.bg
      gcard.BackgroundColor3 = P.surface
      gst.Color = P.border
    end)
    local kbadge = new("Frame", { Name = "IconBadge", BackgroundColor3 = P.surface3, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 14), Size = UDim2.fromOffset(36, 36), ZIndex = 322 }, gcard)
    corner(kbadge, UDim.new(1, 0))
    local kbst2 = stroke(kbadge, P.border, 1, 0.84)
    local kicon = new("TextLabel", { Name = "Icon", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Text = tostring(ks.Icon or "🔑"), Font = F.med, TextSize = 18, TextColor3 = P.text, ZIndex = 323 }, kbadge)
    paint(win, function()
      kbadge.BackgroundColor3 = P.surface3
      kbst2.Color = P.border
      kicon.TextColor3 = P.text
    end)
    local ktitle = new("TextLabel", { Name = "Title", BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, 56), Size = UDim2.new(1, 0, 0, 24), Text = tostring(ks.Title or "Key required"), Font = F.bold, TextSize = 17, TextColor3 = P.text, ZIndex = 322 }, gcard)
    local knote = new("TextLabel", { Name = "Note", BackgroundTransparency = 1, Position = UDim2.new(0, 24, 0, 82), Size = UDim2.new(1, -48, 0, 32), Text = tostring(ks.Note or "Enter your key to unlock the menu."), Font = F.reg, TextSize = 12, TextColor3 = P.muted, TextWrapped = true, ZIndex = 322 }, gcard)
    local kbox = new("TextBox", {
      Name = "KeyBox",
      Position = UDim2.new(0, 24, 0, 122),
      Size = UDim2.new(1, -124, 0, 34),
      BackgroundColor3 = P.surface3,
      BorderSizePixel = 0,
      Text = "",
      PlaceholderText = tostring(ks.Placeholder or "Key"),
      PlaceholderColor3 = P.muted2,
      TextColor3 = P.text,
      Font = F.reg,
      TextSize = 13,
      ClearTextOnFocus = false,
      ZIndex = 323,
    }, gcard)
    corner(kbox, UDim.new(1, 0))
    local kbst = stroke(kbox, P.border, 1, 0.84)
    local kbtn = new("TextButton", {
      Name = "Check",
      Position = UDim2.new(1, -94, 0, 122),
      Size = UDim2.fromOffset(70, 34),
      BackgroundColor3 = P.accent,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = "Check",
      Font = F.med,
      TextSize = 13,
      TextColor3 = P.onAccent,
      ZIndex = 323,
    }, gcard)
    corner(kbtn, UDim.new(1, 0))
    local kstatus = new("TextLabel", { Name = "Status", BackgroundTransparency = 1, Position = UDim2.new(0, 24, 0, 164), Size = UDim2.new(1, -48, 0, 32), Text = "", Font = F.reg, TextSize = 12, TextColor3 = P.error, TextWrapped = true, ZIndex = 322 }, gcard)
    paint(win, function()
      kicon.TextColor3 = P.text
      ktitle.TextColor3 = P.text
      knote.TextColor3 = P.muted
      kbox.BackgroundColor3 = P.surface3
      kbox.TextColor3 = P.text
      kbox.PlaceholderColor3 = P.muted2
      kbst.Color = P.border
      kbtn.BackgroundColor3 = P.accent
      kbtn.TextColor3 = P.onAccent
    end)

    local function fetchKey(expected)
      local urls = type(ks.URL) == "table" and ks.URL or { ks.URL }
      local got = false
      for _, url in ipairs(urls) do
        if type(url) == "string" and url ~= "" then
          local body = nil
          local ok = pcall(function()
            if type(syn) == "table" and type(syn.request) == "function" then
              local r = syn.request({ Url = url, Method = "GET" })
              body = r and (r.Body or (type(r.body) == "string" and r.body or nil))
            elseif type(http_request) == "function" then
              local r = http_request({ Url = url, Method = "GET" })
              body = r and (r.Body or r.body)
            elseif type(request) == "function" then
              local r = request({ Url = url, Method = "GET" })
              body = r and (r.Body or r.body)
            else
              body = game:HttpGet(url)
            end
          end)
          if ok and type(body) == "string" and #body > 0 then
            got = true
            local t = string.gsub(body, "^%s+", "")
            t = string.gsub(t, "%s+$", "")
            if t == expected then return "ok" end
            local okj, data = pcall(function() return HttpService:JSONDecode(body) end)
            if okj and type(data) == "table" then
              if type(data.key) == "string" and data.key == expected then return "ok" end
              if type(data.keys) == "table" then
                for _, k in ipairs(data.keys) do
                  if tostring(k) == expected then return "ok" end
                end
              end
              if type(data.key) == "string" and data.key ~= expected then return "wrong" end
            end
          end
        end
      end
      if got then return "wrong" end
      return "err"
    end
    local checking = false
    local function unlock()
      win.unlocked = true
      gate.Visible = false
      kstatus.Text = ""
      safeCall(ks.OnSuccess)
    end
    local function check()
      if checking or win.destroyed then return end
      local given = string.gsub(tostring(kbox.Text or ""), "^%s+", "")
      given = string.gsub(given, "%s+$", "")
      if given == "" then
        kstatus.TextColor3 = P.error
        kstatus.Text = "Type a key first."
        return
      end
      local listed = false
      if type(ks.Keys) == "table" then
        for _, k in ipairs(ks.Keys) do
          if tostring(k) == given then listed = true end
        end
      end
      if listed then
        unlock()
        return
      end
      local hasUrl = (type(ks.URL) == "string" and ks.URL ~= "") or (type(ks.URL) == "table" and #ks.URL > 0)
      if not hasUrl then
        kstatus.TextColor3 = P.error
        kstatus.Text = "Wrong key, try again."
        safeCall(ks.OnFail)
        return
      end
      checking = true
      kstatus.TextColor3 = P.muted
      kstatus.Text = "Checking…"
      task.spawn(function()
        local res = fetchKey(given)
        checking = false
        if win.destroyed then return end
        if res == "ok" then
          unlock()
        elseif res == "err" then
          kstatus.TextColor3 = P.error
          kstatus.Text = "Could not check the key (network error)."
          safeCall(ks.OnFail)
        else
          kstatus.TextColor3 = P.error
          kstatus.Text = "Wrong key, try again."
          safeCall(ks.OnFail)
        end
      end)
    end
    kbtn.MouseButton1Click:Connect(check)
    kbox.FocusLost:Connect(function(enter) if enter then check() end end)
    win.keyGate = gate
    win.keyBox = kbox
    win._checkKey = check
  end

  local loadScreen = nil
  if win.opts.Loading then
    local lc = type(win.opts.Loading) == "table" and win.opts.Loading or {}
    local dur = math.max(0.2, tonumber(lc.Duration) or 2.2)
    loadScreen = new("Frame", {
      Name = "LoadingScreen",
      Size = UDim2.new(1, 0, 1, 0),
      BackgroundColor3 = P.surface,
      BackgroundTransparency = 0,
      BorderSizePixel = 0,
      Active = true,
      ZIndex = 330,
    }, win.root)
    corner(loadScreen, UDim.new(0, 22))
    win.loadScreen = loadScreen
    local lgrad = new("UIGradient", {
      Color = gradSeq(P.grad),
      Rotation = 90,
      Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.88),
        NumberSequenceKeypoint.new(0.5, 0.94),
        NumberSequenceKeypoint.new(1, 0.88),
      }),
    }, loadScreen)
    paint(win, function()
      loadScreen.BackgroundColor3 = P.surface
      lgrad.Color = gradSeq(P.grad)
    end)
    local liconSrc = lc.Icon or win.Icon or "🌸"
    local licon
    local lringGrad = nil
    if isImageIcon(liconSrc) then
      licon = new("ImageLabel", { Name = "Icon", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, -78), Size = UDim2.fromOffset(54, 54), Image = liconSrc, ZIndex = 332 }, loadScreen)
      corner(licon, UDim.new(1, 0))
      local lring = stroke(licon, P.accent, 2, 0.1)
      lringGrad = new("UIGradient", { Color = gradSeq(P.grad), Rotation = 90 }, lring)
    else
      licon = new("TextLabel", { Name = "Icon", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, -78), Size = UDim2.fromOffset(54, 54), Text = tostring(liconSrc), Font = F.med, TextSize = 36, TextColor3 = P.text, ZIndex = 332 }, loadScreen)
    end
    local ltitle = new("TextLabel", { Name = "Title", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, -18), Size = UDim2.new(1, -40, 0, 32), Text = tostring(lc.Title or win.Title or "Sakura's Hub"), Font = F.bold, TextSize = 24, TextColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 332 }, loadScreen)
    local ltg = new("UIGradient", { Color = gradSeq(P.grad) }, ltitle)
    local lsub = new("TextLabel", { Name = "Subtitle", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, 16), Size = UDim2.new(1, -40, 0, 18), Text = tostring(lc.Subtitle or "Loading…"), Font = F.med, TextSize = 13, TextColor3 = P.muted, ZIndex = 332 }, loadScreen)
    local ltrack = new("Frame", { Name = "Track", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, 50), Size = UDim2.new(0, 220, 0, 6), BackgroundColor3 = P.surface3, BorderSizePixel = 0, ZIndex = 332 }, loadScreen)
    corner(ltrack, UDim.new(1, 0))
    local lfill = new("Frame", { Name = "Fill", Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = P.accent, BorderSizePixel = 0, ZIndex = 333 }, ltrack)
    corner(lfill, UDim.new(1, 0))
    local lfgrad = new("UIGradient", { Color = gradSeq(P.grad) }, lfill)
    paint(win, function()
      lgrad.Color = gradSeq(P.grad)
      ltg.Color = gradSeq(P.grad)
      if lringGrad then lringGrad.Color = gradSeq(P.grad) end
      if licon:IsA("TextLabel") then licon.TextColor3 = P.text end
      ltitle.TextColor3 = Color3.fromRGB(255, 255, 255)
      lsub.TextColor3 = P.muted
      ltrack.BackgroundColor3 = P.surface3
      lfgrad.Color = gradSeq(P.grad)
    end)
    TweenService:Create(lfill, TweenInfo.new(dur, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = UDim2.new(1, 0, 1, 0) }):Play()
    task.delay(dur + 0.05, function()
      if win.destroyed or not loadScreen then return end
      local ti = TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
      TweenService:Create(loadScreen, ti, { BackgroundTransparency = 1 }):Play()
      if licon:IsA("TextLabel") then
        TweenService:Create(licon, ti, { TextTransparency = 1 }):Play()
      else
        TweenService:Create(licon, ti, { ImageTransparency = 1 }):Play()
      end
      TweenService:Create(ltitle, ti, { TextTransparency = 1 }):Play()
      TweenService:Create(lsub, ti, { TextTransparency = 1 }):Play()
      TweenService:Create(ltrack, ti, { BackgroundTransparency = 1 }):Play()
      task.delay(0.3, function()
        if win.destroyed or not loadScreen then return end
        loadScreen.Visible = false
      end)
    end)
  end

  local nav = win.root:FindFirstChild("Nav")
  local chips = nav:FindFirstChild("Chips")
  local function hidePopovers()
    if win.settingsPanel then win.settingsPanel.Visible = false end
    if win.searchPanel then win.searchPanel.Visible = false end
    if win._refreshSettings then win._refreshSettings() end
  end
  win._hidePopovers = hidePopovers
  chips:FindFirstChild("Theme").MouseButton1Click:Connect(function()
    if not win.destroyed then win:ToggleTheme() end
  end)
  chips:FindFirstChild("Search").MouseButton1Click:Connect(function()
    if win.destroyed or not win.searchPanel then return end
    local p = win.searchPanel
    local show = not p.Visible
    hidePopovers()
    if win.openList then win.openList.Close() end
    p.Visible = show
    if show then
      if win._runSearch then win._runSearch() end
      pcall(function() p.SearchBox:CaptureFocus() end)
    end
    if win._refreshSettings then win._refreshSettings() end
  end)
  chips:FindFirstChild("Settings").MouseButton1Click:Connect(function()
    if win.destroyed or not win.settingsPanel then return end
    local panel = win.settingsPanel
    local show = not panel.Visible
    hidePopovers()
    if win.openList then win.openList.Close() end
    panel.Visible = show
    if win._refreshSettings then win._refreshSettings() end
  end)
  chips:FindFirstChild("Minimize").MouseButton1Click:Connect(function() win:SetVisible(false) end)
  chips:FindFirstChild("Close").MouseButton1Click:Connect(function()
    if win.overlay and not win.overlay.Visible then
      hidePopovers()
      win.overlay.Visible = true
    end
  end)

  if win.autosave then
    task.spawn(function()
      while not win.destroyed do
        task.wait(30)
        if win.destroyed then break end
        pcall(function() win:Save() end)
      end
    end)
  end
end

function Lib:CreateWindow(opts)
  local ok, win = pcall(createWindow, opts)
  if not ok or not win then
    logError("CreateWindow", win)
    return nil
  end
  addWindowMethods(win)
  if win.Visible then win:_setCursorFree(true) end
  if win.ui.streamer then win:SetStreamer(true) end

  function win:_queueStart(fallback)
    if self.TabName or self.selectQueued then return end
    self.selectQueued = true
    task.defer(function()
      if self.destroyed or self.TabName then return end
      local savedTab = type(self.saved.tab) == "string" and self.saved.tab or nil
      local startTab = savedTab and self.tabByName[savedTab] or nil
      if not startTab then
        for _, t in ipairs(self.tabs) do
          if not t.Hidden then startTab = t break end
        end
      end
      startTab = startTab or fallback
      if startTab then self:SelectTab(startTab) end
    end)
  end

  function win:CreateTab(name, tabOpts)
    local tab = createTab(self, name, tabOpts)
    self:_queueStart(nil)
    return tab
  end

  function win:CreatePage(name, pageOpts)
    local o = {}
    if type(pageOpts) == "table" then
      for k, v in pairs(pageOpts) do o[k] = v end
    end
    if o.Hidden == nil then o.Hidden = true end
    local tab = createTab(self, name, o)
    self:_queueStart(tab)
    return tab
  end

  if opts and type(opts.Tabs) == "table" then
    for _, name in ipairs(opts.Tabs) do
      win:CreateTab(name)
    end
    local start = (type(win.saved.tab) == "string" and win.saved.tab) or opts.DefaultTab or 1
    if type(start) == "string" and not win.tabByName[start] then start = 1 end
    win:SelectTab(start)
  end
  return win
end

function Lib:SetTheme(name)
  if type(name) == "string" then name = string.lower(name) end
  if not THEMES[name] then return end
  themeName = name
  refreshPalette()
  applyPainters()
  for _, w in ipairs(windows) do
    if not w.destroyed then
      if w._refreshSettings then w._refreshSettings() end
      w:Save()
    end
  end
end

function Lib:GetTheme()
  return themeName
end

function Lib:SetAccent(c)
  if c == nil or c == "" or c == "auto" or c == "default" then
    accentOverride = nil
  else
    local col = parseColor(c)
    if not col then return end
    accentOverride = col
  end
  refreshPalette()
  applyPainters()
  for _, w in ipairs(windows) do
    if not w.destroyed then
      if w._refreshSettings then w._refreshSettings() end
      w:Save()
    end
  end
end

function Lib:GetAccent()
  return accentOverride and hexColor(accentOverride) or nil
end

function Lib:SetFont(name)
  if type(name) ~= "string" or not FONT_DEFS[name] then return end
  applyFont(name)
  for _, w in ipairs(windows) do
    if not w.destroyed then
      if w._refreshSettings then w._refreshSettings() end
      w:Save()
    end
  end
end

function Lib:GetFont()
  return F.name
end

function Lib:SetStreamer(on)
  for _, w in ipairs(windows) do
    if not w.destroyed then w:SetStreamer(on == true) end
  end
end

function Lib:GetErrorLog()
  if type(readfile) ~= "function" then return "" end
  local ok, raw = pcall(readfile, ERR_LOG)
  if ok and type(raw) == "string" then return raw end
  return ""
end

function Lib:DestroyAll()
  local copy = {}
  for i, w in ipairs(windows) do copy[i] = w end
  for _, w in ipairs(copy) do
    pcall(function() w:Destroy() end)
  end
end

return Lib
