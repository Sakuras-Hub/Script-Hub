-- demo for SakuraHubUI (key: sakura, K opens/closes)

local SakuraHubUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Sakuras-Hub/Script-Hub/refs/heads/main/SakuraHubUI.lua"))()

local WEBSITE = "sakuras-hub.github.io/Sakuras-Hub/"
local LINKS = {
  directory = "https://sakuras-hub.github.io/Sakuras-Hub/directory.html",
  monitor = "https://sakuras-hub.github.io/Sakuras-Hub/directory.html#monitor",
  guides = "https://sakuras-hub.github.io/Sakuras-Hub/directory.html#guides",
  suit = "https://sakuras-hub.github.io/Sakuras-Hub/products.html#suit",
  scripthub = "https://sakuras-hub.github.io/Sakuras-Hub/products.html#script-hub",
  products = "https://sakuras-hub.github.io/Sakuras-Hub/products.html",
  faq = "https://sakuras-hub.github.io/Sakuras-Hub/faq.html",
  disclaimer = "https://sakuras-hub.github.io/Sakuras-Hub/disclaimer.html",
  donate = "https://sakuras-hub.github.io/Sakuras-Hub/donate.html",
  discord = "https://discord.gg/8xVxy8Hc6v",
  github = "https://github.com/Sakuras-Hub",
  launcher = "https://github.com/Sakuras-Hub/Sakruas-Launcher/releases/download/1.10/SakruasLauncher.exe",
  stream = "https://github.com/Sakuras-Hub/Streaming-App/releases/download/1.0.5/Sakura-Setup-1.0.5.exe",
  onion = "https://github.com/Sakuras-Hub/Sakura-Onion-windows-/releases/download/1.00/SakuraOnion.exe",
}

local Win = SakuraHubUI:CreateWindow({
  Title = "Sakura's Hub",
  Tagline = "Where the free journey begins.",
  Size = Vector2.new(620, 500),
  Background = "petals",
  ConfigFile = "SakuraHubUI_Demo.json",
  Loading = { Duration = 1.6, Subtitle = "Loading your hub…" },
  KeySystem = {
    Keys = { "sakura" },
    Title = "Welcome",
    Note = "This demo is locked. Demo key: sakura",
  },
})

if not Win then
  warn("SakuraHubUI demo: the window could not be created. See SakuraUI_errors.log.")
  return nil
end

local function copyLink(url, title)
  local ok = false
  if type(setclipboard) == "function" then ok = pcall(setclipboard, url) end
  Win:Notify({
    Title = title or "Link copied",
    Description = ok and ("On your clipboard: " .. url) or url,
    Type = "success",
    Duration = 6,
  })
end

local Home = Win:CreateTab("Home")
Home:CreateHero({
  Title = "Sakura's Hub",
  Tagline = "Where the free journey begins.",
  Pills = {
    { dot = true, text = "Online" },
    { tag = "New", text = "Sakura Hub v1.2" },
  },
})
Home:CreateButton({
  Name = "Directory",
  Sub = "Streaming, reading, gaming, and privacy sites",
  Icon = "🌐",
  Callback = function() Win:OpenPage("Directory") end,
})
Home:CreateButton({
  Name = "Products",
  Sub = "What I've made and still update",
  Icon = "📦",
  Callback = function() Win:OpenPage("Products") end,
})
Home:CreateButton({
  Name = "About Me",
  Sub = "About me and my work",
  Icon = "👤",
  Callback = function() Win:OpenPage("About Me") end,
})
Home:CreateButton({
  Name = "FAQ",
  Sub = "Quick answers to common questions",
  Icon = "❓",
  Callback = function() Win:OpenPage("FAQ") end,
})
Home:CreateButton({
  Name = "Support Me",
  Sub = "Free, no ads, no keys. Donations keep it running.",
  Icon = "💗",
  Callback = function() Win:OpenPage("Support") end,
})

local function backButton(page)
  page:CreateButton({ Name = "Back to the hub", Icon = "←", Callback = function() Win:Back() end })
end

local Directory = Win:CreatePage("Directory", {
  Sub = "Streaming, reading, gaming and privacy sites, sorted by section. Adult entries stay hidden until you turn on 18+.",
  Ascii = { Gate = { 206, 44, 48 }, Lantern = { 255, 140, 50 }, Haze = { 160, 66, 110 } },
})
Directory:CreateDashboard({
  Title = "Directory at a glance",
  Sub = "The live site list and the Sakura Monitor uptime checks",
  Badge = "7,004 sites",
  Tiles = {
    { Name = "Sites", Value = "7,004", Icon = "🌐" },
    { Name = "Categories", Value = "40", Icon = "🗂️" },
    { Name = "Free", Value = "99.6%", Icon = "🆓" },
  },
  Sections = {
    {
      Name = "Biggest sections",
      Items = {
        { Name = "Manga Reading", Value = "2,018 sites" },
        { Name = "Download", Value = "568 sites" },
        { Name = "Music", Value = "553 sites" },
        { Name = "Movies & TV Streaming", Value = "547 sites" },
        { Name = "Novel Reading", Value = "534 sites" },
        { Name = "Adblocking / Privacy", Value = "520 sites" },
        { Name = "Apps", Value = "430 sites" },
        { Name = "Misc Tools", Value = "418 sites" },
      },
    },
  },
})
Directory:CreateNote({
  Title = "Before you open a site",
  Content = "Many free sites run aggressive ads. Use an ad blocker like uBlock Origin in a browser like Brave or Firefox, and never download \"required\" players or codecs.",
  Type = "warning",
})
Directory:CreateSection("Explore")
Directory:CreateButton({
  Name = "Open the Directory",
  Sub = "Search, filters, favorites and the 18+ toggle on the website",
  Icon = "🌐",
  Callback = function() copyLink(LINKS.directory, "Directory link copied") end,
})
Directory:CreateButton({
  Name = "Sakura Monitor",
  Sub = "Uptime checks for every site, about once every 10 hours",
  Icon = "📡",
  Callback = function() copyLink(LINKS.monitor, "Monitor link copied") end,
})
Directory:CreateButton({
  Name = "Guides",
  Sub = "Tips and guides from the Directory",
  Icon = "🗺️",
  Callback = function() copyLink(LINKS.guides, "Guides link copied") end,
})
Directory:CreateButton({
  Name = "Suggest a site",
  Sub = "Know a site we are missing? Join the Discord and open a ticket",
  Icon = "➕",
  Callback = function() copyLink(LINKS.discord, "Discord link copied") end,
})
backButton(Directory)

local Products = Win:CreatePage("Products", {
  Sub = "Free tools and apps, built by one person. Use the web tools right in your browser, or get an app for Windows, Linux, Android or macOS.",
  Ascii = { Gate = { 222, 164, 44 }, Lantern = { 255, 200, 90 }, Haze = { 160, 110, 70 } },
})
Products:CreateSection("Web tools - use them right now")
Products:CreateButton({
  Name = "Sakura's Suit",
  Sub = "Passwords, usernames, PINs, throwaway inboxes and a local vault",
  Icon = "🔐",
  Callback = function() copyLink(LINKS.suit, "Suit link copied") end,
})
Products:CreateButton({
  Name = "Script Hub",
  Sub = "The Sakura script, supported games, changelog and executors",
  Icon = "📜",
  Callback = function() copyLink(LINKS.scripthub, "Script Hub link copied") end,
})
Products:CreateSection("Apps for your device")
Products:CreateButton({
  Name = "Sakura Launcher",
  Sub = "v1.10 · Windows - save all your Roblox accounts and launch them from one window",
  Icon = "🎮",
  Callback = function() copyLink(LINKS.launcher, "Sakura Launcher download link copied") end,
})
Products:CreateButton({
  Name = "Sakura Stream",
  Sub = "v1.0.5 · New - Windows, Linux and Android streaming app",
  Icon = "🎬",
  Callback = function() copyLink(LINKS.stream, "Sakura Stream download link copied") end,
})
Products:CreateButton({
  Name = "Sakura Onion",
  Sub = "v1.00 · Windows and Linux - a friendly Tor client with a Sakura theme",
  Icon = "🧅",
  Callback = function() copyLink(LINKS.onion, "Sakura Onion download link copied") end,
})
Products:CreateNote({
  Title = "More on the website",
  Content = "The Products page has every platform build, the full feature lists, the roadmap and what comes next.",
  Type = "info",
})
Products:CreateButton({
  Name = "Open the Products page",
  Sub = "products.html",
  Icon = "🌐",
  Callback = function() copyLink(LINKS.products, "Products link copied") end,
})
backButton(Products)

local About = Win:CreatePage("About Me", {
  Sub = "About me and my work.",
  Ascii = { Gate = { 150, 96, 226 }, Lantern = { 200, 160, 255 }, Haze = { 112, 74, 160 } },
})
About:CreateParagraph({
  Content = "Hi, I'm Sakura, a solo developer making Roblox scripts, Windows applications and websites.",
})
About:CreateDashboard({
  Title = "At a glance",
  Tiles = {
    { Name = "Developer", Value = "Solo", Icon = "👤" },
    { Name = "Apps built", Value = "6", Icon = "📦" },
    { Name = "Custom work", Value = "Open", Icon = "🛠️" },
    { Name = "Ads", Value = "0", Icon = "🚫" },
  },
})
About:CreateParagraph({
  Name = "Hello",
  Content = "This hub is where my work lives. Some projects are open source and others are for sale.",
})
About:CreateParagraph({
  Name = "What I do",
  Content = "I build the scripts, tools and apps on the Products page and maintain the Directory of streaming, reading, gaming and privacy sites.",
})
About:CreateParagraph({
  Name = "No ads, no keys",
  Content = "Nothing in the hub shows an ad or asks you for a key.",
})
About:CreateParagraph({
  Name = "Things I work with",
  Content = "Lua · Roblox scripting · Windows apps · HTML & CSS · JavaScript · React · Git · Docker · PostgreSQL",
})
About:CreateParagraph({
  Name = "Custom work",
  Content = "I take custom work: Roblox scripts, Windows applications, websites, and changes to ones you already have. To get a quote, join my Discord server and open a ticket. Tell me what you want built, what it should do and when you need it.",
})
About:CreateParagraph({
  Name = "Get in touch",
  Content = "Message me on Discord or Telegram with questions, bug reports, broken links or sites to add. Common questions are answered in the FAQ. My code is on GitHub.",
})
About:CreateSection("More")
About:CreateButton({
  Name = "Request custom work",
  Sub = "Join the Discord and open a ticket",
  Icon = "💬",
  Callback = function() copyLink(LINKS.discord, "Discord link copied") end,
})
About:CreateButton({
  Name = "GitHub",
  Sub = "github.com/Sakuras-Hub - my open source code",
  Icon = "🐙",
  Callback = function() copyLink(LINKS.github, "GitHub link copied") end,
})
About:CreateButton({
  Name = "Products",
  Sub = "What I've made and still update",
  Icon = "📦",
  Callback = function() Win:OpenPage("Products") end,
})
About:CreateButton({
  Name = "Support Me",
  Sub = "Donations keep it running",
  Icon = "💗",
  Callback = function() Win:OpenPage("Support") end,
})
backButton(About)

local FAQ = Win:CreatePage("FAQ", {
  Sub = "Quick answers to common questions.",
  Ascii = { Gate = { 40, 176, 176 }, Lantern = { 120, 240, 230 }, Haze = { 60, 120, 140 } },
})
local FAQ_ENTRIES = {
  {
    "What is Sakura's Hub?",
    "A personal site with a Directory of links, a Products page with my tools and the Script Hub, and ways to reach me. I build and maintain all of it.",
  },
  {
    "Are the sites in the Directory safe?",
    "Not always. I list them. I don't run or vouch for them. The Online tag means a site answered when the Monitor checked it, not that it is safe. Read the disclaimer and keep an ad blocker on.",
  },
  {
    "What does Online mean?",
    "The Monitor checks every site on a rotation, about once every 10 hours. A site that fails a check is re-checked every few minutes, so a dead site is spotted quickly. Online means the site replied. Down means it errored. Blocked means it refused the check, often behind a challenge page.",
  },
  {
    "A site is missing. Can I suggest it?",
    "Yes. In the Directory tap \"+ Suggest a site\" under the search box, or search for the site and tap the suggest button when nothing is found. I check every suggestion before it is added.",
  },
  {
    "A link is broken. What do I do?",
    "Tap the flag on the site's card, pick what is wrong and send it. I get the report right away and will fix or remove the link. If sending fails, it copies the site name and link and opens my Discord so you can paste it into a ticket.",
  },
  {
    "How do I suggest a site?",
    "Join the Discord and open a ticket with the name and link. I add good ones in the next update.",
  },
  {
    "How do I save sites I use?",
    "Tap the star on a card. Favorites stay in your browser. Use the Favorites filter to see only those.",
  },
  {
    "How do I turn on 18+ entries?",
    "Press the 18+ button in the Directory and confirm your age. Adult sites stay hidden until you do.",
  },
  {
    "Do you track me or use cookies?",
    "No cookies and no analytics. Your browser stores your theme, your favorites, your recently visited sites (adult sites are never saved), a cached copy of the site list and whether you dismissed the safety tip. That data never leaves your device. The site does load data from GitHub and Cloudflare, and site icons from Google's favicon service.",
  },
  {
    "Does it cost anything?",
    "The Directory and the web tools are free, with no ads and no keys. Donations on the Support page cover hosting and my time.",
  },
  {
    "Can you build something for me?",
    "Yes. I take custom work: Roblox scripts, Windows apps and websites. Join the Discord, open a ticket and tell me what you need, what it should do and when you need it.",
  },
  {
    "How do I search faster?",
    "Press / on the Directory to jump to the search box.",
  },
}
for _, qa in ipairs(FAQ_ENTRIES) do
  FAQ:CreateParagraph({ Name = qa[1], Content = qa[2] })
end
FAQ:CreateButton({
  Name = "Disclaimer",
  Sub = "Read the full disclaimer on the website",
  Icon = "📄",
  Callback = function() copyLink(LINKS.disclaimer, "Disclaimer link copied") end,
})
backButton(FAQ)

local Support = Win:CreatePage("Support", {
  Sub = "Free, no ads, no keys. Donations keep it running.",
  Ascii = { Gate = { 236, 92, 144 }, Lantern = { 255, 160, 190 }, Haze = { 170, 66, 120 } },
})
Support:CreateParagraph({
  Content = "Donations cover hosting and my time. If you like my products and want to see what else I can do, please consider donating. It's never required.",
})
Support:CreateParagraph({
  Name = "Donor perks",
  Content = "A donor role in the Discord · Access to beta versions · Early access to new products · A say through feedback and ideas",
})
Support:CreateSection("Donation addresses - tap to copy")
local COINS = {
  { "BTC", "Bitcoin", "Accepted almost everywhere", "bc1q93g27pha9ymekw095m5f3qg0mm2vres3qawfl0", "💰" },
  { "LTC", "Litecoin", "Low fees, quick confirmations", "ltc1qhd93zwejcnz2emx7dqnefxu72wv5h94q4x95ut", "💵" },
  { "ETH", "Ethereum", "Send on the Ethereum network", "0x42F32BA4B62486dA79dce7680Fd6e94c46fe3308", "💎" },
  { "XMR", "Monero", "Private by default", "4AzXYVu9MnWgeuygLZc1cShpDXiBX8CJKWvj1wxubo1A8z466wrpUiGDi5utkHhaZgVtg7jnXfEtPB8Xv3e5zf9GGYHGffi", "🔒" },
  { "SOL", "Solana", "Fast and cheap", "HRmXCQ8APU4kEE89X9KPSXLVWd74WZRLqmRAzUEVdrbV", "⚡" },
}
local ADDRESS_LINES = {}
for _, c in ipairs(COINS) do
  ADDRESS_LINES[#ADDRESS_LINES + 1] = c[1] .. "  " .. c[4]
  Support:CreateButton({
    Name = c[2] .. " (" .. c[1] .. ")",
    Sub = c[3] .. " - tap to copy the address",
    Icon = c[5],
    Callback = function()
      local ok = false
      if type(setclipboard) == "function" then ok = pcall(setclipboard, c[4]) end
      Win:Notify({
        Title = c[2] .. " address copied",
        Description = ok and ("On your clipboard: " .. c[4]) or c[4],
        Type = "success",
        Duration = 5,
      })
    end,
  })
end
Support:CreateParagraph({
  Name = "Addresses",
  Content = table.concat(ADDRESS_LINES, "\n"),
})
Support:CreateNote({
  Title = "Check before you send",
  Content = "Send each coin only to its own address. Before you send, check that the first and last few characters of the address match this page. Some malware swaps copied addresses.",
  Type = "warning",
})
Support:CreateButton({
  Name = "Support page on the website",
  Sub = "donate.html",
  Icon = "🌐",
  Callback = function() copyLink(LINKS.donate, "Support link copied") end,
})
backButton(Support)

local function toast(title, text)
  Win:Notify({ Title = title, Description = text, Type = "info", Duration = 2 })
end

local Controls = Win:CreateTab("Controls")
Controls:CreateSection("Inputs")
Controls:CreateToggle({
  Name = "Auto Farm",
  Sub = "Example toggle with a flag",
  Icon = "⚔️",
  Flag = "autoFarm",
  Callback = function(v)
    Win:Notify({ Title = "Auto Farm", Description = v and "ON" or "OFF", Type = v and "success" or "info", Duration = 2 })
  end,
})
Controls:CreateSlider({
  Name = "Kills per quest",
  Sub = "Slider with Range and CurrentValue (Rayfield names)",
  Icon = "💀",
  Range = { 1, 20 },
  Step = 1,
  CurrentValue = 8,
  Suffix = " kills",
  Flag = "kills",
  Callback = function(v)
    toast("Kills per quest", tostring(v))
  end,
})
Controls:CreateDropdown({
  Name = "Target",
  Sub = "Single-select dropdown",
  Icon = "🎯",
  Options = { "Gorilla", "Pirate", "Bandit", "Brute" },
  Flag = "target",
  Callback = function(v)
    toast("Target", tostring(v))
  end,
})
Controls:CreateDropdown({
  Name = "Weapons",
  Sub = "Multi-select dropdown",
  Icon = "🗡️",
  Multi = true,
  Options = { "Katana", "Blaster", "Cursed Dual Katana", "Shark Anchor", "Soul Guitar" },
  Default = { "Katana" },
  Flag = "weapons",
})
Controls:CreateKeybind({
  Name = "Fast Attack key",
  Sub = "Click, then press a key",
  Icon = "⌨️",
  Default = "F",
  Flag = "attackKey",
})
Controls:CreateColorPicker({
  Name = "ESP Color",
  Sub = "Palette, RGB sliders or hex code",
  Default = "#ff5faf",
  Flag = "espColor",
  Callback = function(c)
    toast("ESP Color", tostring(c))
  end,
})
Controls:CreateInput({
  Name = "Webhook URL",
  Icon = "🔗",
  Placeholder = "https://discord.com/api/webhooks/...",
  Flag = "webhook",
  Callback = function(v)
    Win:Notify({ Title = "Webhook saved", Description = #v .. " characters", Type = "success", Duration = 2 })
  end,
})
Controls:CreateInput({
  Name = "Player level",
  Sub = "Text box, numbers only",
  Icon = "🏅",
  NumbersOnly = true,
  Placeholder = "1 - 3000",
  Flag = "level",
  Callback = function(v)
    toast("Player level", v)
  end,
})
Controls:CreateSegmented({
  Name = "Farm mode",
  Sub = "Segmented selector",
  Options = { "Quest", "Boss", "Raid" },
  Default = "Quest",
  Flag = "farmMode",
  Callback = function(v)
    toast("Farm mode", tostring(v))
  end,
})

Controls:CreateDivider()
Controls:CreateSection("Display")
Controls:CreateNote({
  Title = "Info note",
  Content = "Notes show a title and a message with a colored icon.",
  Type = "info",
})
Controls:CreateNote({
  Title = "Warning note",
  Content = "Use notes for tips, warnings or errors inside a tab.",
  Type = "warning",
})
local questBar = Controls:CreateProgressBar({
  Name = "Quest progress",
  Value = 35,
  Max = 100,
  Percent = true,
  Suffix = "",
  Flag = "questProgress",
})
local statsBoard = Controls:CreateDashboard({
  Title = "Session dashboard",
  Sub = "Live stats",
  Badge = "Running",
  Tiles = {
    { Name = "Level", Value = "1,250", Icon = "⭐" },
    { Name = "Money", Value = "2.4M", Icon = "💰" },
    { Name = "Kills", Value = "318", Icon = "⚔️" },
  },
  Sections = {
    {
      Name = "Farming",
      Items = {
        { Name = "Mode", Value = "Quest" },
        { Name = "Speed", Value = "Fast" },
      },
    },
    {
      Name = "Account",
      Items = {
        { Name = "Status", Value = "Safe" },
      },
    },
  },
})
Controls:CreateButton({
  Name = "Send test notifications",
  Sub = "Info, warning and error toasts",
  Icon = "🔔",
  Callback = function()
    Win:Notify({ Title = "Info", Description = "Information toast", Type = "info", Icon = "🌸" })
    Win:Notify({ Title = "Success", Description = "Success toast", Type = "success" })
    Win:Notify({ Title = "Warning", Description = "Warning toast", Type = "warning" })
    Win:Notify({ Title = "Error", Description = "Error toast", Type = "error" })
  end,
})
Controls:CreateButton({
  Name = "Advance quest",
  Sub = "Updates the progress bar and the dashboard",
  Icon = "⏩",
  Callback = function()
    local nextVal = math.min(100, (questBar:Get() or 0) + 15)
    questBar:Set(nextVal)
    statsBoard:SetTile("Kills", tostring(318 + nextVal))
    statsBoard:SetItem("Farming", "Mode", nextVal >= 100 and "Complete" or "Quest")
    statsBoard:SetBadge(nextVal >= 100 and "Done" or "Running")
  end,
})
Controls:CreateParagraph({
  Name = "About this library",
  Content = "SakuraHubUI copies the colours, pill cards, nav tabs, hero and pixel-blossom petals of the Sakura's Hub website. The gear chip opens Settings (themes, accent, font, backgrounds, streamer mode). The magnifier chip searches elements. Drag the top bar to move the window; drag the bottom-right corner to resize it. K opens and closes the menu.",
})

local Configs = Win:CreateTab("Configs")
Configs:CreateSection("Config manager")
Configs:CreateConfigManager({
  Title = "Config manager",
})
Configs:CreateParagraph({
  Name = "How saving works",
  Content = "Named configs store the flags and the look. Presets store only the look (theme, accent, font, background and UI settings). Autosave writes the file every 30 seconds. Pick a config with the star to load it at startup.",
})

local Settings = Win:CreateTab("Settings")
Settings:CreateSection("Look")
local BG_LABEL = { petals = "Blossoms (petals)", ascii = "ASCII path (Sakura lane)", none = "Off" }
Settings:CreateDropdown({
  Name = "Background",
  Sub = "Inside the window: website blossoms or the ASCII Sakura path scene",
  Icon = "🖼️",
  Options = { "Blossoms (petals)", "ASCII path (Sakura lane)", "Off" },
  CurrentOption = BG_LABEL[Win:GetBackground()] or "Blossoms (petals)",
  Callback = function(v)
    if v == "ASCII path (Sakura lane)" then
      Win:SetBackground("ascii")
    elseif v == "Off" then
      Win:SetBackground("none")
    else
      Win:SetBackground("petals")
    end
  end,
})
Settings:CreateButton({
  Name = "Switch theme (dark / light)",
  Sub = "Same as the moon chip in the top bar. All themes are in the gear panel.",
  Icon = "🌙",
  Callback = function() Win:ToggleTheme() end,
})
Settings:CreateToggle({
  Name = "Streamer mode",
  Sub = "Shows your name as Sakura's Hub on your screen: in the menu, above your head, in the player list and in game text.",
  Icon = "🎭",
  Flag = "streamer",
  Callback = function(v) Win:SetStreamer(v == true) end,
})
Win:SetFlag("streamer", Win:GetStreamer())
Settings:CreateButton({
  Name = "Set purple theme",
  Sub = "Win:SetTheme(\"purple\") - also midnight, ocean, red, emerald, rose",
  Icon = "🎨",
  Callback = function() Win:SetTheme("purple") end,
})
Settings:CreateDivider()
Settings:CreateSection("Other")
Settings:CreateButton({
  Name = "Open the website",
  Sub = WEBSITE,
  Icon = "🔗",
  Callback = function() copyLink("https://" .. WEBSITE, "Website link copied") end,
})
Settings:CreateParagraph({
  Name = "SakuraHubUI",
  Content = "v" .. SakuraHubUI.Version .. " - universal GUI for Roblox scripts, based on the Sakura's Hub website.",
})

return Win
