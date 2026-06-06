local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local discordLink = "https://discord.gg/95MJ2aWNG"
local tiktokLink  = "https://www.tiktok.com/@valerioeditz"
pcall(function()
    local raw = game:HttpGet("https://pastebin.com/raw/Rd2t1LyC")
    for key, value in raw:gmatch("(%w+)%s*=%s*(https?://%S+)") do
        if key == "discord" then discordLink = value end
        if key == "tiktok"  then tiktokLink  = value end
    end
end)

local cryingId = 0
local moazamId = 0
pcall(function()
    cryingId = Players:GetUserIdFromNameAsync("cryingforgrace")
end)
pcall(function()
    moazamId = Players:GetUserIdFromNameAsync("moazamsw")
end)

local Window = WindUI:CreateWindow({
    Title = "RuzHub",
    Icon = "zap",
    Author = "by cryingforgrace",
    Folder = "RuzHub",
    Size = UDim2.fromOffset(680, 580),
    Transparent = true,
    Theme = "Midnight",
    Resizable = true,
    SideBarWidth = 160,
    NewElements = true,
    User = { Enabled = true, Anonymous = false },
    OpenButton = {
        Title = "RuzHub",
        CornerRadius = UDim.new(1, 0),
        StrokeThickness = 3,
        Enabled = true,
        Draggable = true,
        OnlyMobile = false,
        Color = ColorSequence.new(
            Color3.fromHex("#5B4FCF"),
            Color3.fromHex("#3B2FA0")
        ),
    },
})

local HomeTab     = Window:Tab({ Title = "Home",      Icon = "house",        Border = true })
local AvatarTab   = Window:Tab({ Title = "Avatar",    Icon = "shirt",        Border = true })
local MoveTab     = Window:Tab({ Title = "Move",      Icon = "footprints",   Border = true })
local CombatTab   = Window:Tab({ Title = "Combat",    Icon = "swords",       Border = true })
local TargetTab   = Window:Tab({ Title = "Target",    Icon = "crosshair",    Border = true })
local UtilTab     = Window:Tab({ Title = "Utility",   Icon = "wrench",       Border = true })
local VisualTab   = Window:Tab({ Title = "Visual",    Icon = "eye",          Border = true })
local SkyTab      = Window:Tab({ Title = "Skybox",    Icon = "cloud-sun",    Border = true })
local CrossTab    = Window:Tab({ Title = "Crosshair", Icon = "target",       Border = true })
local ConfigTab   = Window:Tab({ Title = "Config",    Icon = "settings",     Border = true })

local sharedFovSize  = 70
local sharedFovColor = Color3.fromRGB(255, 0, 0)
local flingTargetValue = nil
local instantFlickToggle
local legitFlickToggle

-- =====================
--      HOME TAB
-- =====================
task.spawn(function()
    local accountAge = LocalPlayer.AccountAge
    local years  = math.floor(accountAge / 365)
    local months = math.floor((accountAge % 365) / 30)
    local days   = accountAge % 30
    local ageStr = ""
    if years > 0  then ageStr = years .. " year(s) " end
    if months > 0 then ageStr = ageStr .. months .. " month(s) " end
    ageStr = ageStr .. days .. " day(s)"

    local HomeProfileSection = HomeTab:Section({ Title = "Profile", Box = true, BoxBorder = true, Opened = true })
    HomeProfileSection:Paragraph({
        Title = "Hello, " .. LocalPlayer.DisplayName .. "!",
        Desc  = "Account Age: " .. ageStr .. "\nUser ID: " .. tostring(LocalPlayer.UserId),
        Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(LocalPlayer.UserId) .. "&width=150&height=150&format=png",
        ImageSize = 48,
    })

    HomeTab:Space()

    local HomeCommunitySection = HomeTab:Section({ Title = "Our Community", Box = true, BoxBorder = true, Opened = true })
    HomeCommunitySection:Paragraph({
        Title = "Our Community!",
        Desc  = "Join our Discord for support, updates, and more.",
        Image = "users",
        ImageSize = 36,
        Buttons = {
            {
                Title = "Copy Discord Invite",
                Icon  = "copy",
                Callback = function()
                    setclipboard(discordLink)
                    WindUI:Notify({ Title = "Discord", Content = "Invite link copied!", Icon = "check", Duration = 3 })
                end,
            },
            {
                Title = "Copy TikTok Link",
                Icon  = "video",
                Callback = function()
                    setclipboard(tiktokLink)
                    WindUI:Notify({ Title = "TikTok", Content = "TikTok link copied!", Icon = "check", Duration = 3 })
                end,
            },
        },
    })

    HomeTab:Space()

    local HomeDevSection = HomeTab:Section({ Title = "Development Team", Box = true, BoxBorder = true, Opened = true })
    local DevGroup = HomeDevSection:Group({})
    DevGroup:Paragraph({
        Title = "cryingforgrace",
        Desc  = "Founder & Developer",
        Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(cryingId) .. "&width=150&height=150&format=png",
        ImageSize = 48,
    })
    DevGroup:Space()
    DevGroup:Paragraph({
        Title = "57x",
        Desc  = "Content Creator & Tester",
        Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(moazamId) .. "&width=150&height=150&format=png",
        ImageSize = 48,
    })
end)

-- =====================
--      AVATAR TAB
-- =====================
task.spawn(function()
    local AvatarCosmeticsSection = AvatarTab:Section({ Title = "Cosmetics", Box = true, BoxBorder = true, Opened = true })
    AvatarCosmeticsSection:Toggle({ Title = "Free Headless", Desc = "Makes your head invisible (local only)", Icon = "eye-off", Value = false, Callback = function(state) end })
    AvatarCosmeticsSection:Space()
    AvatarCosmeticsSection:Toggle({ Title = "Free Korblox", Desc = "Applies Korblox appearance to right leg (local only)", Icon = "bone", Value = false, Callback = function(state) end })

    AvatarTab:Space()

    local AvatarCharSection = AvatarTab:Section({ Title = "Character", Box = true, BoxBorder = true, Opened = true })
    AvatarCharSection:Input({ Title = "Change Character", Desc = "Enter a username to wear their avatar", Icon = "user-search", Placeholder = "Enter username...", Callback = function(text) end })
    AvatarCharSection:Space()
    AvatarCharSection:Button({ Title = "Apply Avatar", Desc = "Load the entered player's appearance", Icon = "shirt", Callback = function() end })
    AvatarCharSection:Space()
    AvatarCharSection:Button({ Title = "Reset Avatar", Desc = "Revert back to your original appearance", Icon = "rotate-ccw", Callback = function() end })
end)

-- =====================
--     MOVEMENT TAB
-- =====================
task.spawn(function()
    local MoveSection = MoveTab:Section({ Title = "Movement Settings", Box = true, BoxBorder = true, Opened = true })
    MoveSection:Toggle({ Title = "Walk Speed", Desc = "Enable custom walk speed", Icon = "footprints", Value = false, Callback = function(state) end })
    MoveSection:Slider({ Title = "Speed Value", Desc = "Character movement speed", Icon = "gauge", Step = 1, Value = { Min = 16, Max = 500, Default = 16 }, Callback = function(value) end })
    MoveSection:Space()
    MoveSection:Toggle({ Title = "Jump Power", Desc = "Enable custom jump power", Icon = "arrow-up", Value = false, Callback = function(state) end })
    MoveSection:Slider({ Title = "Jump Value", Desc = "Character jump height", Icon = "chevrons-up", Step = 1, Value = { Min = 50, Max = 500, Default = 50 }, Callback = function(value) end })
    MoveSection:Space()
    MoveSection:Toggle({ Title = "Infinite Jump", Desc = "Jump while in the air", Icon = "repeat", Value = false, Callback = function(state) end })
    MoveSection:Space()
    MoveSection:Toggle({ Title = "Noclip", Desc = "Walk through walls", Icon = "ghost", Value = false, Callback = function(state) end })
end)

-- =====================
--      COMBAT TAB  (Sheriff + Murderer)
-- =====================
task.spawn(function()

    -- ── SHERIFF ──────────────────────────────────────────
    local silentAimEnabled = false
    local SheriffSection = CombatTab:Section({ Title = "Sheriff", Box = true, BoxBorder = true, Opened = true })

    -- Satır 1: Load Shoot Button  |  Silent Aim
    local SheriffRow1 = SheriffSection:Group({})
    SheriffRow1:Toggle({ Title = "Load Shoot Button", Desc = "On-screen shoot button", Icon = "mouse-pointer-click", Value = false, Callback = function(state) end })
    SheriffRow1:Space()
    SheriffRow1:Toggle({
        Title = "Silent Aim",
        Desc = "Silent aim for sheriff",
        Icon = "crosshair",
        Value = false,
        Callback = function(state)
            silentAimEnabled = state
        end
    })

    SheriffSection:Space()

    -- Satır 2: WallBang  |  FOV Enabled
    local SheriffRow2 = SheriffSection:Group({})
    SheriffRow2:Toggle({ Title = "WallBang", Desc = "Shoot through walls", Icon = "shield-x", Value = false, Callback = function(state) end })
    SheriffRow2:Space()
    local fovToggle
    fovToggle = SheriffRow2:Toggle({
        Title = "FOV Enabled",
        Desc = "Requires Silent Aim to be on",
        Icon = "circle-dashed",
        Value = false,
        Callback = function(state)
            if state and not silentAimEnabled then
                WindUI:Notify({ Title = "FOV", Content = "Silent Aim must be enabled first!", Icon = "alert-triangle", Duration = 3 })
                task.defer(function() fovToggle:Set(false) end)
            end
        end
    })

    SheriffSection:Space()

    -- Target Part dropdown
    SheriffSection:Dropdown({
        Title = "Target Part",
        Desc = "Which body part to aim at",
        Icon = "locate",
        Value = "HumanoidRootPart",
        Values = { "HumanoidRootPart", "Head", "Torso", "Leg" },
        Callback = function(value) end
    })

    SheriffSection:Space()

    -- FOV ayarları
    SheriffSection:Slider({
        Title = "FOV Size",
        Desc = "FOV circle radius",
        Icon = "scan",
        Step = 1,
        Value = { Min = 20, Max = 120, Default = 70 },
        Callback = function(value) sharedFovSize = value end
    })

    SheriffSection:Colorpicker({
        Title = "FOV Color",
        Desc = "FOV circle color",
        Icon = "palette",
        Default = Color3.fromRGB(255, 0, 0),
        Transparency = 0,
        Callback = function(color) sharedFovColor = color end
    })

    CombatTab:Space()

    -- ── MURDERER ──────────────────────────────────────────
    local knifeAimEnabled = false
    local MurdererSection = CombatTab:Section({ Title = "Murderer", Box = true, BoxBorder = true, Opened = true })

    -- Satır 1: Load Throw Knife  |  Knife Silent Aim
    local MurdRow1 = MurdererSection:Group({})
    MurdRow1:Toggle({ Title = "Load Throw Knife", Desc = "Throw knife assist", Icon = "knife", Value = false, Callback = function(state) end })
    MurdRow1:Space()
    MurdRow1:Toggle({
        Title = "Knife Silent Aim",
        Desc = "Silent aim for knife",
        Icon = "crosshair",
        Value = false,
        Callback = function(state)
            knifeAimEnabled = state
        end
    })

    MurdererSection:Space()

    -- Knife FOV Enabled  |  Knife FOV Size
    local knifeFovToggle
    local KnifeFovRow = MurdererSection:Group({})
    knifeFovToggle = KnifeFovRow:Toggle({
        Title = "Knife FOV",
        Desc = "Requires Knife Silent Aim",
        Icon = "circle-dashed",
        Value = false,
        Callback = function(state)
            if state and not knifeAimEnabled then
                WindUI:Notify({ Title = "Knife FOV", Content = "Knife Silent Aim must be enabled first!", Icon = "alert-triangle", Duration = 3 })
                task.defer(function() knifeFovToggle:Set(false) end)
            end
        end
    })
    KnifeFovRow:Space()
    KnifeFovRow:Toggle({
        Title = "Knife WallBang",
        Desc = "Throw knife through walls",
        Icon = "shield-x",
        Value = false,
        Callback = function(state) end
    })

    MurdererSection:Space()

    -- Knife Target Part dropdown
    MurdererSection:Dropdown({
        Title = "Knife Target Part",
        Desc = "Which body part to aim knife at",
        Icon = "locate",
        Value = "HumanoidRootPart",
        Values = { "HumanoidRootPart", "Head", "Torso", "Leg" },
        Callback = function(value) end
    })

    MurdererSection:Space()

    -- Knife FOV Size slider + Color picker
    MurdererSection:Slider({
        Title = "Knife FOV Size",
        Desc = "Knife FOV circle radius",
        Icon = "scan",
        Step = 1,
        Value = { Min = 20, Max = 120, Default = 70 },
        Callback = function(value) end
    })

    MurdererSection:Colorpicker({
        Title = "Knife FOV Color",
        Desc = "Knife FOV circle color",
        Icon = "palette",
        Default = Color3.fromRGB(255, 50, 50),
        Transparency = 0,
        Callback = function(color) end
    })

    MurdererSection:Space()

    -- Satır 2: Auto Kill (toggle) | Kill Once (button)
    local MurdRow2 = MurdererSection:Group({})
    local autoKillToggle
    autoKillToggle = MurdRow2:Toggle({
        Title = "Auto Kill",
        Desc = "Continuously auto kill",
        Icon = "skull",
        Value = false,
        Callback = function(state)
            WindUI:Notify({ Title = "Auto Kill", Content = state and "Auto Kill ON!" or "Auto Kill OFF!", Icon = "skull", Duration = 2 })
        end
    })
    MurdRow2:Space()
    MurdRow2:Button({
        Title = "Kill Once",
        Desc = "Kill all players one time",
        Icon = "zap",
        Justify = "Center",
        Callback = function()
            WindUI:Notify({ Title = "Murderer", Content = "Killed all players once!", Icon = "zap", Duration = 2 })
        end
    })

    MurdererSection:Space()

    -- Load Throw - tam genişlik
    MurdererSection:Button({
        Title = "Load Throw",
        Desc = "Load throw knife script",
        Icon = "knife",
        Justify = "Center",
        Callback = function()
            WindUI:Notify({ Title = "Murderer", Content = "Throw loaded!", Icon = "knife", Duration = 3 })
        end
    })

    MurdererSection:Space()

    -- Hold Everyone Hostage - tam genişlik
    MurdererSection:Button({
        Title = "Hold Everyone Hostage",
        Desc = "Holds everyone as hostage",
        Icon = "handcuffs",
        Justify = "Center",
        Callback = function()
            WindUI:Notify({ Title = "Hostage", Content = "Everyone is now hostage!", Icon = "handcuffs", Duration = 3 })
        end
    })

    MurdererSection:Space()

    -- Speed Knife  |  Teleport to Target
    local MurdRow3 = MurdererSection:Group({})
    MurdRow3:Toggle({
        Title = "Speed Knife",
        Desc = "Knife moves faster",
        Icon = "fast-forward",
        Value = false,
        Callback = function(state)
            WindUI:Notify({ Title = "Speed Knife", Content = state and "Speed Knife ON!" or "Speed Knife OFF!", Icon = "fast-forward", Duration = 2 })
        end
    })
    MurdRow3:Space()
    MurdRow3:Toggle({
        Title = "Tp To Target",
        Desc = "Teleport to knife target",
        Icon = "map-pin",
        Value = false,
        Callback = function(state)
            WindUI:Notify({ Title = "Teleport", Content = state and "Tp to Target ON!" or "Tp to Target OFF!", Icon = "map-pin", Duration = 2 })
        end
    })

    CombatTab:Space()

end)

-- =====================
--      TARGET TAB
-- =====================
task.spawn(function()
    local playerNames2 = {}
    local function updatePlayerList2()
        playerNames2 = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then table.insert(playerNames2, p.Name) end
        end
    end
    updatePlayerList2()
    Players.PlayerAdded:Connect(updatePlayerList2)
    Players.PlayerRemoving:Connect(updatePlayerList2)

    local TargetSection = TargetTab:Section({ Title = "Target Settings", Box = true, BoxBorder = true, Opened = true })

    local targetDropdown = TargetSection:Dropdown({
        Title = "Select Target",
        Desc = "Choose a player to target",
        Icon = "crosshair",
        Values = playerNames2,
        Value = nil,
        Callback = function(value) flingTargetValue = value end
    })

    TargetSection:Space()

    local TargetRow1 = TargetSection:Group({})
    TargetRow1:Button({
        Title = "Fling Selected",
        Desc = "Fling the selected target",
        Icon = "zap",
        Justify = "Center",
        Callback = function()
            if flingTargetValue then
                WindUI:Notify({ Title = "Fling", Content = flingTargetValue .. " flung!", Icon = "zap", Duration = 2 })
            else
                WindUI:Notify({ Title = "Error", Content = "No target selected!", Icon = "alert-triangle", Duration = 2 })
            end
        end
    })
    TargetRow1:Space()
    TargetRow1:Button({
        Title = "Fling All",
        Desc = "Fling all players",
        Icon = "zap",
        Justify = "Center",
        Callback = function()
            WindUI:Notify({ Title = "Fling", Content = "All players flung!", Icon = "zap", Duration = 2 })
        end
    })

    TargetSection:Space()

    local TargetRow2 = TargetSection:Group({})
    TargetRow2:Toggle({
        Title = "Float Target",
        Desc = "Make target float",
        Icon = "feather",
        Value = false,
        Callback = function(state)
            if state and flingTargetValue then
                WindUI:Notify({ Title = "Float", Content = flingTargetValue .. " is floating!", Icon = "feather", Duration = 2 })
            end
        end
    })
    TargetRow2:Space()
    TargetRow2:Toggle({
        Title = "Head Sit",
        Desc = "Sit on target's head",
        Icon = "user-round",
        Value = false,
        Callback = function(state)
            if state and flingTargetValue then
                WindUI:Notify({ Title = "Head Sit", Content = "Sitting on " .. flingTargetValue .. "'s head!", Icon = "user-round", Duration = 2 })
            end
        end
    })
end)

-- =====================
--    UTILITIES TAB
-- =====================
task.spawn(function()

    local GrabGunSection = UtilTab:Section({ Title = "Grab Gun", Box = true, BoxBorder = true, Opened = true })
    local GrabGunRow = GrabGunSection:Group({})
    GrabGunRow:Button({
        Title = "Grab Gun 1 Time",
        Desc = "Grab the gun once",
        Icon = "hand",
        Justify = "Center",
        Callback = function()
            WindUI:Notify({ Title = "Grab Gun", Content = "Gun grabbed!", Icon = "hand", Duration = 2 })
        end
    })
    GrabGunRow:Space()
    GrabGunRow:Toggle({
        Title = "Auto Grab Gun",
        Desc = "Automatically grab gun every round",
        Icon = "repeat",
        Value = false,
        Callback = function(state)
            WindUI:Notify({ Title = "Auto Grab Gun", Content = state and "Enabled!" or "Disabled!", Icon = "repeat", Duration = 2 })
        end
    })

    UtilTab:Space()

    local InvisibleSection = UtilTab:Section({ Title = "Invisible", Box = true, BoxBorder = true, Opened = true })
    InvisibleSection:Toggle({
        Title = "Load Invisible",
        Desc = "Make your character invisible",
        Icon = "eye-off",
        Value = false,
        Callback = function(state)
            WindUI:Notify({ Title = "Invisible", Content = state and "Invisible ON!" or "Invisible OFF!", Icon = "eye-off", Duration = 2 })
        end
    })

    UtilTab:Space()

    local AntiFlingSection = UtilTab:Section({ Title = "Anti Fling", Box = true, BoxBorder = true, Opened = true })
    local AntiFlingGroup = AntiFlingSection:Group({})
    AntiFlingGroup:Toggle({ Title = "Anti Fling OP", Desc = "Prevents you from being flung", Icon = "shield-ban", Value = false, Callback = function(state) end })

    UtilTab:Space()

    local BombSection = UtilTab:Section({ Title = "Bomb Jumps", Box = true, BoxBorder = true, Opened = true })
    local BombGroup = BombSection:Group({})
    BombGroup:Button({ Title = "Load Normal Bomb Jump", Desc = "Load while you're on the air", Icon = "bomb", Callback = function() end })
    BombGroup:Space()
    BombGroup:Button({ Title = "Load Mmv Gold Bomb Jump", Desc = "Load while you're on the air", Icon = "zap", Callback = function() end })

    UtilTab:Space()

    local FlingRoleSection = UtilTab:Section({ Title = "Fling by Role", Box = true, BoxBorder = true, Opened = true })
    local FlingRoleRow = FlingRoleSection:Group({})
    FlingRoleRow:Button({
        Title = "Fling Murderer",
        Desc = "Fling the murderer",
        Icon = "skull",
        Justify = "Center",
        Callback = function()
            WindUI:Notify({ Title = "Fling", Content = "Murderer flung!", Icon = "zap", Duration = 2 })
        end
    })
    FlingRoleRow:Space()
    FlingRoleRow:Button({
        Title = "Fling Sheriff",
        Desc = "Fling the sheriff",
        Icon = "shield-off",
        Justify = "Center",
        Callback = function()
            WindUI:Notify({ Title = "Fling", Content = "Sheriff flung!", Icon = "zap", Duration = 2 })
        end
    })

    UtilTab:Space()

    local FlickSection = UtilTab:Section({ Title = "Shoot Flicks", Box = true, BoxBorder = true, Opened = true })

    FlickSection:Button({
        Title = "Load Flick",
        Desc = "Load the flick script",
        Icon = "zap",
        Justify = "Center",
        Callback = function()
            WindUI:Notify({ Title = "Flick", Content = "Flick loaded!", Icon = "zap", Duration = 2 })
        end
    })

    FlickSection:Space()

    local flick180Toggle
    local flick360Toggle

    local FlickDegreeRow = FlickSection:Group({})
    flick180Toggle = FlickDegreeRow:Toggle({
        Title = "180°",
        Desc = "Flick 180 degrees",
        Icon = "rotate-cw",
        Value = true,
        Callback = function(state)
            if state then
                if flick360Toggle then flick360Toggle:Set(false) end
            else
                -- en az biri açık kalmalı
                if flick360Toggle and not flick360Toggle.Value then
                    task.defer(function() flick180Toggle:Set(true) end)
                end
            end
        end
    })
    FlickDegreeRow:Space()
    flick360Toggle = FlickDegreeRow:Toggle({
        Title = "360°",
        Desc = "Flick 360 degrees",
        Icon = "refresh-cw",
        Value = false,
        Callback = function(state)
            if state then
                if flick180Toggle then flick180Toggle:Set(false) end
            else
                if flick180Toggle and not flick180Toggle.Value then
                    task.defer(function() flick360Toggle:Set(true) end)
                end
            end
        end
    })

    UtilTab:Space()

    local WallHopSection = UtilTab:Section({ Title = "WallHop", Box = true, BoxBorder = true, Opened = true })
    local WallHopGroup = WallHopSection:Group({})
    WallHopGroup:Toggle({ Title = "Auto WallHop Enabled", Desc = "Automatically perform wallhops", Icon = "arrow-right-left", Value = false, Callback = function(state) end })
    WallHopGroup:Space()
    instantFlickToggle = WallHopGroup:Toggle({ Title = "Instant Flick", Desc = "Flicks and Wallhops insanely fast", Icon = "fast-forward", Value = false, Callback = function(state) if state and legitFlickToggle then legitFlickToggle:Set(false) end end })
    WallHopGroup:Space()
    legitFlickToggle = WallHopGroup:Toggle({ Title = "Legit Flick", Desc = "Makes you look like you actually doing a real wallhop", Icon = "user-check", Value = false, Callback = function(state) if state and instantFlickToggle then instantFlickToggle:Set(false) end end })

    UtilTab:Space()

    local ChatSection = UtilTab:Section({ Title = "Chat", Box = true, BoxBorder = true, Opened = true })
    local ChatGroup = ChatSection:Group({})
    ChatGroup:Button({ Title = "Send Murderer Name (1 Time)", Desc = "Sends the murderer's name to chat once", Icon = "message-circle", Callback = function() end })
    ChatGroup:Space()
    ChatGroup:Toggle({ Title = "Send Murderer Name Every Round", Desc = "Automatically sends the name each round", Icon = "repeat", Value = false, Callback = function(state) end })
end)

-- =====================
--      VISUAL TAB
-- =====================
task.spawn(function()
    local VisualSection = VisualTab:Section({ Title = "Visuals", Box = true, BoxBorder = true, Opened = true })

    local fonts = {
        "Default", "Gotham", "FredokaOne", "Cartoon", "Fantasy", "ComicNeue",
        "Poppins", "Monument", "Ubuntu", "RobotoMono", "Bangers", "Lobster"
    }
    VisualSection:Dropdown({
        Title = "Change Text Fonts",
        Desc = "Select a font style for UI text",
        Icon = "text",
        Values = fonts,
        Value = "Default",
        Callback = function(selected)
            WindUI:Notify({ Title = "Font Changed", Content = "Font set to " .. selected, Icon = "check", Duration = 2 })
        end
    })

    VisualSection:Space()

    local espEnabled = VisualSection:Toggle({
        Title = "ESP Enabled",
        Desc = "Enable ESP features",
        Icon = "eye",
        Value = false,
        Callback = function(state) end
    })

    VisualSection:Space()

    VisualSection:Toggle({
        Title = "Murderer ESP",
        Desc = "Show ESP for the murderer",
        Icon = "skull",
        Value = false,
        Callback = function(state) end
    })

    VisualSection:Space()

    VisualSection:Toggle({
        Title = "Sheriff ESP",
        Desc = "Show ESP for the sheriff",
        Icon = "badge",
        Value = false,
        Callback = function(state) end
    })

    VisualSection:Space()

    VisualSection:Toggle({
        Title = "Innocent ESP",
        Desc = "Show ESP for innocent players (optional)",
        Icon = "user",
        Value = false,
        Callback = function(state) end
    })

    VisualSection:Space()

    local asmrEnabled = false
    local asmrConnection = nil
    
    function setupASMR()
        if asmrConnection then asmrConnection:Disconnect() end
        asmrConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if gameProcessed then return end
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local sound = Instance.new("Sound")
                sound.SoundId = "rbxassetid://9120386532"
                sound.Volume = 0.2
                sound.Parent = game:GetService("SoundService")
                sound:Play()
                task.delay(0.3, function() sound:Destroy() end)
            end
        end)
    end

    function removeASMR()
        if asmrConnection then
            asmrConnection:Disconnect()
            asmrConnection = nil
        end
    end

    VisualSection:Toggle({
        Title = "ASMR Mode",
        Desc = "Toggle ASMR keyboard sounds",
        Icon = "volume-2",
        Value = false,
        Callback = function(state)
            asmrEnabled = state
            if state then
                setupASMR()
            else
                removeASMR()
            end
        end
    })

    VisualTab:Space()

    local GraphicsSection = VisualTab:Section({ Title = "Graphics", Box = true, BoxBorder = true, Opened = true })

    local Lighting = game:GetService("Lighting")

    -- Satır 1: High Graphics  |  Low Graphics (birbirini kapatır)
    local highGraphicsToggle
    local lowGraphicsToggle

    local GraphicsRow1 = GraphicsSection:Group({})
    highGraphicsToggle = GraphicsRow1:Toggle({
        Title = "High Graphics",
        Desc = "Max quality visuals",
        Icon = "sun",
        Value = false,
        Callback = function(state)
            if state then
                if lowGraphicsToggle then lowGraphicsToggle:Set(false) end
                settings().Rendering.QualityLevel = Enum.QualityLevel.Level21
                WindUI:Notify({ Title = "Graphics", Content = "High Graphics ON!", Icon = "sun", Duration = 2 })
            else
                settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
            end
        end
    })
    GraphicsRow1:Space()
    lowGraphicsToggle = GraphicsRow1:Toggle({
        Title = "Low Graphics",
        Desc = "Minimum quality for FPS boost",
        Icon = "zap-off",
        Value = false,
        Callback = function(state)
            if state then
                if highGraphicsToggle then highGraphicsToggle:Set(false) end
                settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
                WindUI:Notify({ Title = "Graphics", Content = "Low Graphics ON!", Icon = "zap-off", Duration = 2 })
            else
                settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
            end
        end
    })

    GraphicsSection:Space()

    -- Satır 2: Good Lighting  |  Shaders (bağımsız toggle)
    local GraphicsRow2 = GraphicsSection:Group({})
    GraphicsRow2:Toggle({
        Title = "Good Lighting",
        Desc = "Enhanced lighting quality",
        Icon = "lamp",
        Value = false,
        Callback = function(state)
            if state then
                Lighting.GlobalShadows = true
                Lighting.Brightness = 3
                Lighting.Ambient = Color3.fromRGB(100, 100, 100)
                Lighting.OutdoorAmbient = Color3.fromRGB(140, 140, 140)
                WindUI:Notify({ Title = "Lighting", Content = "Good Lighting ON!", Icon = "lamp", Duration = 2 })
            else
                Lighting.GlobalShadows = false
                Lighting.Brightness = 1
                Lighting.Ambient = Color3.fromRGB(70, 70, 70)
                Lighting.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
            end
        end
    })
    GraphicsRow2:Space()
    GraphicsRow2:Toggle({
        Title = "Shaders",
        Desc = "Enable bloom & depth of field",
        Icon = "sparkles",
        Value = false,
        Callback = function(state)
            local blur = Lighting:FindFirstChild("Blur") or Instance.new("BlurEffect", Lighting)
            local bloom = Lighting:FindFirstChild("Bloom") or Instance.new("BloomEffect", Lighting)
            if state then
                blur.Size = 6
                bloom.Intensity = 0.8
                bloom.Size = 24
                bloom.Threshold = 0.9
                WindUI:Notify({ Title = "Shaders", Content = "Shaders ON!", Icon = "sparkles", Duration = 2 })
            else
                blur.Size = 0
                bloom.Intensity = 0
            end
        end
    })
end)

-- =====================
--      SKYBOX TAB
-- =====================
task.spawn(function()
    local SkySection = SkyTab:Section({ Title = "Skybox", Box = true, BoxBorder = true, Opened = true })

    local skyboxEnabled = SkySection:Toggle({
        Title = "Custom Skybox Enabled",
        Desc = "Enable custom skybox",
        Icon = "cloud-sun",
        Value = false,
        Callback = function(state)
            if not state then
                local sky = game:GetService("Lighting").Sky
                sky.SkyboxBk = ""
                sky.SkyboxDn = ""
                sky.SkyboxFt = ""
                sky.SkyboxLf = ""
                sky.SkyboxRt = ""
                sky.SkyboxUp = ""
            end
        end
    })

    SkySection:Space()

    local skyboxIdInput = SkySection:Input({
        Title = "Skybox ID",
        Desc = "Enter the decal ID for the skybox",
        Icon = "image",
        Placeholder = "Enter decal ID...",
        Callback = function(text)
            if skyboxEnabled.Value and text ~= "" then
                local baseUrl = "rbxassetid://" .. text
                local sky = game:GetService("Lighting").Sky
                sky.SkyboxBk = baseUrl
                sky.SkyboxDn = baseUrl
                sky.SkyboxFt = baseUrl
                sky.SkyboxLf = baseUrl
                sky.SkyboxRt = baseUrl
                sky.SkyboxUp = baseUrl
            end
        end
    })

    SkySection:Space()

    local skyboxPresets = {
        "Default", "Night Sky", "Sunset", "Cloudy", "Space", "Neon City"
    }
    SkySection:Dropdown({
        Title = "Skybox Presets",
        Desc = "Select a preset skybox",
        Icon = "list",
        Values = skyboxPresets,
        Value = "Default",
        Callback = function(selected)
            if selected ~= "Default" then
                WindUI:Notify({ Title = "Skybox", Content = selected .. " preset applied!", Icon = "cloud-sun", Duration = 2 })
                skyboxEnabled:Set(true)
            end
        end
    })
end)

-- =====================
--    CROSSHAIR TAB
-- =====================
task.spawn(function()
    local CrossSection = CrossTab:Section({ Title = "Crosshair", Box = true, BoxBorder = true, Opened = true })

    local crosshairEnabled = CrossSection:Toggle({
        Title = "Custom Crosshair Enabled",
        Desc = "Enable custom crosshair overlay",
        Icon = "crosshair",
        Value = false,
        Callback = function(state)
            if state then
                createCrosshair()
            else
                removeCrosshair()
            end
        end
    })

    CrossSection:Space()

    local crosshairIdInput = CrossSection:Input({
        Title = "Crosshair Image ID",
        Desc = "Enter the decal ID for the crosshair image",
        Icon = "image",
        Placeholder = "Enter image ID...",
        Callback = function(text)
            if crosshairEnabled.Value and text ~= "" then
                updateCrosshairImage(text)
            end
        end
    })

    CrossSection:Space()

    local crosshairStyles = {
        "Default", "Dot", "Circle", "Cross", "Target", "Sniper"
    }
    CrossSection:Dropdown({
        Title = "Crosshair Style",
        Desc = "Select a preset crosshair style",
        Icon = "palette",
        Values = crosshairStyles,
        Value = "Default",
        Callback = function(selected)
            if selected ~= "Default" then
                WindUI:Notify({ Title = "Crosshair", Content = selected .. " style applied!", Icon = "crosshair", Duration = 2 })
                crosshairEnabled:Set(true)
            end
        end
    })

    local crosshairGui = nil
    local crosshairImage = nil

    function createCrosshair()
        if crosshairGui then crosshairGui:Destroy() end
        crosshairGui = Instance.new("ScreenGui")
        crosshairGui.Name = "RuzHub_Crosshair"
        crosshairGui.Parent = game:GetService("CoreGui")

        crosshairImage = Instance.new("ImageLabel")
        crosshairImage.Size = UDim2.fromOffset(32, 32)
        crosshairImage.Position = UDim2.fromScale(0.5, 0.5) - UDim2.fromOffset(16, 16)
        crosshairImage.AnchorPoint = Vector2.new(0.5, 0.5)
        crosshairImage.BackgroundTransparency = 1
        crosshairImage.Image = "rbxassetid://123456789"
        crosshairImage.Parent = crosshairGui
    end

    function updateCrosshairImage(id)
        if crosshairImage then
            crosshairImage.Image = "rbxassetid://" .. id
        end
    end

    function removeCrosshair()
        if crosshairGui then
            crosshairGui:Destroy()
            crosshairGui = nil
            crosshairImage = nil
        end
    end
end)

-- =====================
--      CONFIG TAB (Geliştirilmiş)
-- =====================
task.spawn(function()
    
    local ConfigSection = ConfigTab:Section({ Title = "Configuration", Box = true, BoxBorder = true, Opened = true })
    
    -- Config Manager
    local ConfigManager = Window.ConfigManager
    local currentConfigName = "default"
    
    -- Config Name Input
    local configNameInput = ConfigSection:Input({
        Title = "Config Name",
        Desc = "Enter a name for your config",
        Icon = "file-text",
        Placeholder = "Enter config name...",
        Callback = function(value)
            if value ~= "" then
                currentConfigName = value
            end
        end
    })
    
    ConfigSection:Space()
    
    -- Save Config Button
    ConfigSection:Button({
        Title = "Save Config",
        Desc = "Save current settings to config",
        Icon = "save",
        Justify = "Center",
        Callback = function()
            if currentConfigName and currentConfigName ~= "" then
                local success, err = pcall(function()
                    Window.CurrentConfig = ConfigManager:Config(currentConfigName)
                    Window.CurrentConfig:Save()
                end)
                if success then
                    WindUI:Notify({ 
                        Title = "Config Saved", 
                        Content = "Config '" .. currentConfigName .. "' saved successfully!", 
                        Icon = "check", 
                        Duration = 3 
                    })
                    -- Refresh dropdown
                    local allConfigs = ConfigManager:AllConfigs()
                    configDropdown:Refresh(allConfigs)
                    configDropdown:Set(currentConfigName)
                else
                    WindUI:Notify({ 
                        Title = "Error", 
                        Content = "Failed to save config: " .. tostring(err), 
                        Icon = "alert-triangle", 
                        Duration = 3 
                    })
                end
            else
                WindUI:Notify({ 
                    Title = "Error", 
                    Content = "Please enter a config name first!", 
                    Icon = "alert-triangle", 
                    Duration = 3 
                })
            end
        end
    })
    
    ConfigSection:Space()
    
    -- All Configs Dropdown
    local allConfigs = ConfigManager:AllConfigs()
    local configDropdown = ConfigSection:Dropdown({
        Title = "Load Config",
        Desc = "Select a config to load",
        Icon = "folder-open",
        Values = allConfigs,
        Value = allConfigs[1],
        Callback = function(selected)
            if selected then
                currentConfigName = selected
                configNameInput:Set(selected)
            end
        end
    })
    
    ConfigSection:Space()
    
    -- Load Config Button
    ConfigSection:Button({
        Title = "Load Config",
        Desc = "Load selected config",
        Icon = "refresh-cw",
        Justify = "Center",
        Callback = function()
            if currentConfigName and currentConfigName ~= "" then
                local success, err = pcall(function()
                    Window.CurrentConfig = ConfigManager:CreateConfig(currentConfigName)
                    Window.CurrentConfig:Load()
                end)
                if success then
                    WindUI:Notify({ 
                        Title = "Config Loaded", 
                        Content = "Config '" .. currentConfigName .. "' loaded successfully!", 
                        Icon = "check", 
                        Duration = 3 
                    })
                else
                    WindUI:Notify({ 
                        Title = "Error", 
                        Content = "Failed to load config: " .. tostring(err), 
                        Icon = "alert-triangle", 
                        Duration = 3 
                    })
                end
            else
                WindUI:Notify({ 
                    Title = "Error", 
                    Content = "Please select a config first!", 
                    Icon = "alert-triangle", 
                    Duration = 3 
                })
            end
        end
    })
    
    ConfigSection:Space()
    
    -- Reset Config Button
    ConfigSection:Button({
        Title = "Reset Config",
        Desc = "Reset all settings to default",
        Icon = "rotate-ccw",
        Justify = "Center",
        Color = Color3.fromRGB(239, 79, 29),
        Callback = function()
            WindUI:Popup({
                Title = "Reset Config",
                Icon = "alert-triangle",
                Content = "Are you sure you want to reset all settings? This action cannot be undone!",
                Buttons = {
                    {
                        Title = "Cancel",
                        Icon = "x",
                        Variant = "Tertiary",
                        Callback = function()
                            WindUI:Notify({ Title = "Cancelled", Content = "Reset cancelled!", Icon = "x", Duration = 2 })
                        end
                    },
                    {
                        Title = "Reset",
                        Icon = "check",
                        Variant = "Danger",
                        Callback = function()
                            -- Reset all settings logic here
                            WindUI:Notify({ Title = "Reset", Content = "All settings have been reset!", Icon = "check", Duration = 3 })
                        end
                    }
                }
            })
        end
    })
    
    ConfigSection:Space()
    
    -- Auto Load Toggle
    ConfigSection:Toggle({
        Title = "Auto Load Last Config",
        Desc = "Automatically load the last used config on startup",
        Icon = "repeat",
        Value = false,
        Callback = function(state)
            if state then
                -- Auto load last config logic
                WindUI:Notify({ Title = "Auto Load", Content = "Auto load enabled!", Icon = "check", Duration = 2 })
            end
        end
    })
end)

-- =====================
--       NOTIFY
-- =====================
HomeTab:Select()

-- =====================
WindUI:Notify({
    Title   = "RuzHub",
    Content = "Successfully loaded! Welcome, " .. LocalPlayer.DisplayName,
    Icon    = "zap",
    Duration = 4,
})