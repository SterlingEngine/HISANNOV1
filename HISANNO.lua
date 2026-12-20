HSN = {}
print("HISANNO | loading...")
if typeof(getgenv) == "function" then
    local ok, err = pcall(getgenv)
    if ok and err and typeof(err.HISANNO_UNLOAD) == "function" then
        pcall(err.HISANNO_UNLOAD)
    end
end
HSN.Players = game:GetService("Players")
HSN.TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
HSN.MarketplaceService = game:GetService("MarketplaceService")
local Workspace = game:GetService("Workspace")
HSN.RunService = game:GetService("RunService")
HSN.ReplicatedStorage = game:GetService("ReplicatedStorage")
HSN.StarterGui = game:GetService("StarterGui")
local LocalPlayer = HSN.Players.LocalPlayer
local CoreGui = nil
pcall(function()
    CoreGui = game:GetService("CoreGui")
end)
local function toast(message)
    local text = tostring(message or "")
    if #text > 150 then
        text = string.sub(text, 1, 150) .. "..."
    end
    task.spawn(function()
        for attempt = 1, 60 do
            local ok = pcall(function()
                HSN.StarterGui:SetCore("SendNotification", {
                    Title = "HISANNO",
                    Text = text,
                    Duration = 8,
                })
            end)
            if ok then
                return
            end
            task.wait(0.5)
        end
    end)
end
local function stage(name)
    if typeof(getgenv) == "function" then
        pcall(function()
            getgenv().HISANNO_BOOT = name
        end)
    end
end
stage("start")
task.spawn(function()
    task.wait(60)
    local now = "?"
    pcall(function()
        now = tostring(getgenv().HISANNO_BOOT or "?")
    end)
    if now ~= "ready" then
        toast("Boot failed - the menu never appeared (stage: " .. now .. ")")
    end
end)
local Config = {
    Version = "2.14.33",
    Build = 13,
    Plan = "Free",
    ToggleKey = Enum.KeyCode.RightShift,
    PlaceName = nil,
    Discord = "discord.gg/qDYTj6ykD",
    GitHub = "github.com/SterlingEngine/HISANNO",
    ImageSource = "github",
    UserBannerRawBase = "https://raw.githubusercontent.com/SterlingEngine/HISANNOV1/arena/c4a1e2a5-hisannov1/assets/",
    GithubRawBases = {
        "https://raw.githubusercontent.com/SterlingEngine/HISANNOV1/arena/c4a1e2a5-hisannov1/assets/",
        "https://cdn.jsdelivr.net/gh/SterlingEngine/HISANNO@fd8f90192c9895d5f3b2ee15377e23d5e5b3d082/assets/",
        "https://fastly.jsdelivr.net/gh/SterlingEngine/HISANNO@fd8f90192c9895d5f3b2ee15377e23d5e5b3d082/assets/",
        "https://raw.githubusercontent.com/SterlingEngine/HISANNO/arena/d3cb358e-hisanno/assets/",
        "https://raw.githubusercontent.com/SterlingEngine/HISANNO/main/assets/",
    },
    ImageFiles = {
        Logo = "HISANNO_logo.png",
        Banner = "HISANNO_banner_hero.png",
        Avatar = "HISANNO_avatar_H.png",
        Mark = "HISANNO_avatar_H.png",
        MenuBackground = "sidebar_chibi_hd.png",
    },
    PillIcons = {
        clock = "pill_clock.png",
        globe = "pill_globe.png",
        search = "pill_search.png",
        discord = "pill_discord.png",
        code = "code_sniper_icon.png",
    },
    LogoImage = "rbxassetid://107134074743039",
    BannerImage = "rbxassetid://88496977106953",
    AvatarImage = "rbxassetid://78769200177578",
    NavIcons = {
        ["Home"] = "nav_home.png",
        ["Admin Abuse"] = "nav_admin.png",
        ["Misc"] = "nav_misc.png",
        ["Windows"] = "nav_windows.png",
        ["Server"] = "nav_server.png",
        ["Console"] = "nav_console.png",
        ["Settings"] = "nav_settings.png",
    },
    FeatureIcons = {
        "feature_sniper.png",
        "feature_tools.png",
        "feature_performance.png",
        "feature_devices.png",
    },
    News = {
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.33",
            Text = "Bigger brand block and place name, bigger MAIN / TOOLS captions, rounder window. The time pill has a clock icon, the player pill glows green and pulses, EN got a globe and opens a language list (English, Indonesian, Chinese, Russian, Kazakh, Vietnamese - names only, translation comes later). Bigger Search text, bigger Features rows, Discord in the footer and a Discord button on Home that copies it. Fixed: scrolling a page no longer flips random switches.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.32",
            Text = "Anti Cutscene rebuilt and on by default. Every frame it pulls the camera back to your character, unfreezes you and re-enables controls. Five times a second it clicks Skip / Continue / Tap to on any button in the game, hides full-screen black bars and letterboxing, and deletes cutscene overlays by name.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.31",
            Text = "Server page had its own black plate painted over the artwork - gone, the picture shows through the whole body now. Rarity picker in Auto Fuse Machine wraps into rows instead of hiding the last chips behind a sideways scroll. Panels are lighter again with an accent edge, and the background picture was brightened so it is actually visible.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.30",
            Text = "Found the real reason the picture never showed: the downloader only accepted PNG files, so the JPG background was thrown away and the menu looked empty. It now accepts PNG, JPG and WEBP, and the background is shipped as a PNG too.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.29",
            Text = "The menu went properly black: a real black-to-dark gradient on the window and much darker panels, cards and sidebar. The chibi picture is fully visible again behind the menu - only a light dark layer sits on top so the text stays readable.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.28",
            Text = "The mystery box next to Search is gone. The thin line under every section title is gone. Menu Size is a slider now: drag the dot and the window resizes while you drag, the percentage sits on the right.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.27",
            Text = "Top bar no longer crowds itself: pills stay on the left, Search and the bell sit in their own right-hand group, and the FPS pill moved out. Icons redrawn thicker and clearer (Windows, Console, Misc sliders, bell, magnifier). Full page audit: 20 sections, 0 overlaps, 0 clipped rows.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.26",
            Text = "Fixed the scrambled page layout: rows keep their own space and controls such as Menu Size, Rarities and Method sit where they belong. The window now has a background picture behind the menu with a dark tint so text stays readable.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.25",
            Text = "Main menu rebuilt from the Sena Exclusive screenshot: brand block with logo tile, tall nav items with a white marker, a top bar with clock/players/EN pills, a working Search field and a bell that opens the log, big rounded function cards with a 16px title and a grey description, and a footer with your nickname and version tag.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.24",
            Text = "Functions have their background back: every function sits on its own rounded row, sections are panels again, and sidebar icons are brighter.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.23",
            Text = "Pages that opened blank now lay themselves out again: every page gets an exact scroll height instead of trusting the automatic one, the scroll offset is reset when a page is shown, and the page is redrawn when the window opens.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.22",
            Text = "Sidebar icons are back for every page, including new Windows and Console icons, and the active item lights its icon up again.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.21",
            Text = "Settings page rebuilt from scratch with a per-block guard, so one bad block can no longer leave the page empty - if something goes wrong the reason is printed in red on the page. Sidebar items are shorter, so all groups fit without hunting. Section headings use the full width again.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.20",
            Text = "The purple HISANNO loading pill is gone - the menu just appears. Sidebar items are plain text (no stray letters for Windows and Console). Menu Size is a simple - 80% + stepper. The Test trigger row is removed from Auto Sniper Codes, and section chevrons that floated next to switches are gone.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.19",
            Text = "Fixed the broken top bar: status pills no longer run under the window buttons, the drag hint is gone, TEST no longer overlaps its input, rarity buttons are spaced. HISANNO intro cutscene removed, loader toasts are just Loading / Loaded / Failed.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.18",
            Text = "Matched to Sena Exclusive: flat list without card boxes, square check switches, sidebar group captions with a white active marker, and a top bar with session, players, FPS and EN pills.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.17",
            Text = "Interface rebuilt in the Sena style: near-black flat surfaces, thin dividers instead of boxes, small flat switches, no banner art, no header tags, quiet sidebar.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.16",
            Text = "Fixed cards showing only their first function: a Roblox-only error stopped every section after the first row. All rows and rarity chips render again, header controls no longer overlap, menu size is four plain buttons.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.15",
            Text = "Menu size is a real slider now: drag the bar, tap the track or use the S / M / L / XL presets. It resizes the window live and remembers your choice.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.14",
            Text = "Rarity picker is now one swipeable strip of big chips with ALL / NONE, and every function row can be tapped anywhere to switch it on or off, with a hover highlight.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.13",
            Text = "Big cleanup: ULTRA MODE far stronger, Fly fixed, Console is one full page, compact rarity picker, Anti Cutscene reworked, menu size in Settings, new row and button style, Discord tag shines white, Free for everyone.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.12",
            Text = "Auto Sniper Codes: usecode: is back in the trigger list, Password: is gone.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.11",
            Text = "Single words are gone from Auto Sniper Codes: code, password, riddle, anagram, scramble, solve, secret and the like no longer trigger anything. Only full phrases do.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.10",
            Text = "Chat talk no longer triggers Auto Sniper Codes: a trigger has to start a message (\"match code\", \"anyone got the new code?\", \"what code is this\" are ignored) and be followed by a separator or a number.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.9",
            Text = "Auto Sniper Codes recognises stretched letters again: USSE CODE, USEE CODE, UUSEEE CODE, UUUSSSEEE CCOODDEE, U S E C O D E and every other repeat of the same phrases. Same meanings only, no junk.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.8",
            Text = "Auto Sniper Codes uses the original 2.13.1 detection again: a plain list of 111 exact phrases, no patterns, no extra checks.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.7",
            Text = "Auto Sniper Codes: the old logic with two fixes - the word code must now be followed by : = - . ! or ?, and the loose pass pattern is gone. Barcode, compass, decode and Code redeemed no longer trigger it.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.6",
            Text = "Auto Sniper Codes is back to the original 2.14.0 logic exactly as it was - same phrase list, same patterns, no extra checks.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.5",
            Text = "Auto Sniper Codes is back on the old proven rules (2.14.0) and now checks the answer before sending: numbers like 212, repeated letters like zzz and random phrases are no longer redeemed.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.4",
            Text = "Auto Sniper Codes is strict again: only real triggers fire (no more Skip fuse, barcode or discord messages), with a much longer list of phrasings. Insta H now pulls every taco to you. Auto Load fixed and shows its state as a toast. Discord tag breathes red and white.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.3",
            Text = "Quick Bars moved to the corner, drag them anywhere and hide with x. Anti Cutscene now keeps the camera free every frame and clicks Skip. Rarity and Taco method pickers rebuilt as clean rows, sections collapse from the header, Discord tag pulses red and white.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.2",
            Text = "Fixed loading on newer executors: the script now stays loaded (fewer internal locals, page errors no longer stop the boot). Console has a new Engine Log with an Engine noise switch, filtered and de-duplicated.",
        },
        {
            Date = "Dec 17, 2026",
            Title = "Version 2.14.1",
            Text = "Auto Sniper Codes now ignores typos: USSE, UUSEEE, U S E C O D E and c0de all work. Auto Collect Taco with 3 methods, Auto Fuse Machine, Performance section in Misc.",
        },
        {
            Date = "Dec 14, 2026",
            Title = "Version 2.13.0",
            Text = "Quick Bar placement fixes and faster startup on weak connections.",
        },
        {
            Date = "Dec 14, 2026",
            Title = "Version 2.12.0",
            Text = "Quick Bars, Anti Cutscene, HISANNO intro splash.",
        },
        {
            Date = "Dec 14, 2026",
            Title = "Version 2.9.0",
            Text = "Server tab with Small, Hop and Normal teleports, stronger ULTRA MODE.",
        },
        {
            Date = "Dec 14, 2026",
            Title = "Version 2.8.0",
            Text = "Free Camera fix plus ULTRA MODE - effects, textures and part GUIs stripped live.",
        },
        {
            Date = "Dec 10, 2026",
            Title = "Version 1.0.0",
            Text = "Fresh interface and stable performance.",
        },
        {
            Date = "Dec 01, 2026",
            Title = "HISANNO",
            Text = "One hub for tools, news and updates.",
        },
    },
    Features = {
        "Auto Sniper Codes",
        "Auto Taco, Fuse and Server tools",
        "Performance section with anti-lag",
        "Works on phone, tablet and PC",
    },
}
do
    local flag, val = false, nil
    if typeof(getgenv) == "function" then
        flag, val = pcall(getgenv)
    end
    if flag and val then
        if typeof(val.HISANNO_DISCORD) == "string" and val.HISANNO_DISCORD ~= "" then
            Config.Discord = val.HISANNO_DISCORD
        end
        if typeof(val.HISANNO_GITHUB) == "string" and val.HISANNO_GITHUB ~= "" then
            Config.GitHub = val.HISANNO_GITHUB
        end
        if typeof(val.HISANNO_RAW) == "string" and val.HISANNO_RAW ~= "" then
            Config.GithubRawBases = {
                val.HISANNO_RAW,
            }
        end
    end
end
local tbl = {
    "Home",
    "Admin Abuse",
    "Misc",
    "Windows",
    "Server",
    "Console",
    "Settings",
}
local Palette = {
    BG = Color3.fromRGB(14, 15, 20),
    Panel = Color3.fromRGB(25, 26, 34),
    Panel2 = Color3.fromRGB(36, 38, 47),
    Panel3 = Color3.fromRGB(48, 51, 62),
    Accent = Color3.fromRGB(150, 98, 252),
    Accent2 = Color3.fromRGB(232, 220, 255),
    Text = Color3.fromRGB(248, 247, 252),
    Muted = Color3.fromRGB(188, 194, 210),
    Dim = Color3.fromRGB(150, 157, 174),
    Green = Color3.fromRGB(84, 222, 136),
    Red = Color3.fromRGB(236, 84, 84),
    Edge = Color3.fromRGB(120, 92, 190),
    OnAccent = Color3.fromRGB(16, 12, 26),
}
local LayoutWide = {
    W = 780,
    H = 480,
    SIDE = 220,
    TOP = 46,
}
local LayoutTall = {
    W = 440,
    H = 800,
    TOP = 46,
    NAV = 44,
}
local num = 14
local position = 8
local FontSizes = {
    Mega = 24,
    H1 = 18,
    H3 = 14,
    Body = 13,
    Small = 12,
    Caption = 11,
    Badge = 10,
}
local Fonts = {
    Black = Enum.Font.GothamBlack,
    Bold = Enum.Font.GothamBold,
    Medium = Enum.Font.GothamMedium,
}
HSN.TweenSlow = TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local TweenFast = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
HSN.SettingsPath = "HISANNO/settings.txt"
local SettingsStore = {
}
local function LoadSettings()
    if typeof(readfile) ~= "function" or typeof(isfile) ~= "function" then
        return 
    end
    pcall(function()
        if not isfile(HSN.SettingsPath) then
            return 
        end
        for key, val in string.gmatch(readfile(HSN.SettingsPath), "([%w_]+)=([^;\n]+)") do
            SettingsStore[key] = val
        end
    end)
end
local function GetBool(arg, value)
    local val = SettingsStore[arg]
    if val == nil then
        return value
    end
    return val == "true" or val == "1"
end
LoadSettings()
local function SaveSettings()
    if typeof(writefile) ~= "function" then
        return 
    end
    pcall(function()
        if typeof(makefolder) == "function" and typeof(isfolder) == "function" and not isfolder("HISANNO") then
            makefolder("HISANNO")
        end
        local tbl = {
        }
        for key in pairs(SettingsStore) do
            tbl[#tbl + 1] = tostring(key)
        end
        table.sort(tbl)
        local concat = {
        }
        for key, val in ipairs(tbl) do
            local setting = SettingsStore[val]
            if setting ~= nil then
                concat[#concat + 1] = val .. "=" .. tostring(setting)
            end
        end
        writefile(HSN.SettingsPath, table.concat(concat, ";"))
    end)
end
local function SetSetting(arg, value)
    SettingsStore[arg] = value
    SaveSettings()
end
local function SetBool(arg, value)
    SetSetting(arg, value and "true" or "false")
end
HSN.Themes = {
    dark = {
        colors = {
            BG = Color3.fromRGB(6, 6, 8),
            Panel = Color3.fromRGB(18, 18, 23),
            Panel2 = Color3.fromRGB(28, 28, 35),
            Panel3 = Color3.fromRGB(40, 40, 50),
            Accent = Color3.fromRGB(138, 92, 246),
            Accent2 = Color3.fromRGB(236, 232, 248),
            Text = Color3.fromRGB(246, 246, 248),
            Muted = Color3.fromRGB(172, 174, 184),
            Dim = Color3.fromRGB(124, 126, 136),
            Green = Color3.fromRGB(84, 222, 136),
            Red = Color3.fromRGB(236, 84, 84),
            Edge = Color3.fromRGB(52, 52, 66),
            OnAccent = Color3.fromRGB(14, 12, 20),
        },
        extras = {
            gradBottom = Color3.fromRGB(214, 214, 226),
            shineMid = Color3.fromRGB(226, 196, 255),
        },
    },
}
local ThemeName = "dark"
local function FormatNumber(arg)
    if arg >= 1000000000000 then
        return string.format("%gT", arg / 1000000000000)
    end
    if arg >= 1000000000 then
        return string.format("%gB", arg / 1000000000)
    end
    if arg >= 1000000 then
        return string.format("%gM", arg / 1000000)
    end
    if arg >= 1000 then
        return string.format("%gK", arg / 1000)
    end
    return string.format("%g", arg)
end
local function GetScale()
    local flag = SettingsStore.scale or "Auto"
    if flag == "85%" then
        return 0.85
    end
    if flag == "115%" then
        return 1.15
    end
    if flag == "100%" then
        return 1
    end
    return 1
end
HSN.ToggleKeys = {
    {
        "RightShift",
        Enum.KeyCode.RightShift,
    },
    {
        "RightControl",
        Enum.KeyCode.RightControl,
    },
    {
        "Insert",
        Enum.KeyCode.Insert,
    },
    {
        "M",
        Enum.KeyCode.M,
    },
    {
        "K",
        Enum.KeyCode.K,
    },
}
HSN.ToggleKeyName = SettingsStore.toggle or "RightShift"
local ToggleKey = Config.ToggleKey
for key, val in ipairs(HSN.ToggleKeys) do
    if val[1] == HSN.ToggleKeyName then
        ToggleKey = val[2]
    end
end
local function IsAssetId(arg)
    return typeof(arg) == "string" and arg ~= "" and arg ~= "rbxassetid://0"
end
local function New(className, props, children)
    local new = Instance.new(className)
    local val = nil
    for key, value in pairs(props or {
    }) do
        if key == "Parent" then
            val = value
        else
            new[key] = value
        end
    end
    for key, val in ipairs(children or {
    }) do
        val.Parent = new
    end
    if val then
        new.Parent = val
    end
    return new
end
local function AddCorner(radius, parent)
    return New("UICorner", {
        CornerRadius = UDim.new(0, radius),
        Parent = parent,
    })
end
local function AddStroke(color, thickness, transparency, parent)
    return New("UIStroke", {
        Color = color,
        Thickness = thickness or 1,
        Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = parent,
    })
end
local function NewLabel(text, props)
    local tbl = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Font = Fonts.Medium,
        TextColor3 = Palette.Text,
        TextSize = FontSizes.Body,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
        RichText = false,
        Text = text,
    }
    for key, val in pairs(props or {
    }) do
        tbl[key] = val
    end
    return New("TextLabel", tbl)
end
local function NewImage(image, props)
    local tbl = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScaleType = Enum.ScaleType.Fit,
        Image = image,
    }
    for key, val in pairs(props or {
    }) do
        tbl[key] = val
    end
    return New("ImageLabel", tbl)
end
local function AddGradient(arg, fromColor, toColor)
    New("UIGradient", {
        Color = ColorSequence.new(fromColor or Color3.fromRGB(255, 255, 255), toColor or Color3.fromRGB(198, 198, 210)),
        Rotation = 90,
        Parent = arg,
    })
end
local function NewCard(props, radius)
    local tbl = {
        BackgroundColor3 = Palette.Panel,
        BackgroundTransparency = 0.08,
        BorderSizePixel = 0,
    }
    for key, val in pairs(props or {
    }) do
        tbl[key] = val
    end
    local frame = New("Frame", tbl)
    AddCorner(radius or 12, frame)
    AddStroke(Palette.Edge, 1, 0.45, frame)
    return frame
end
local function PlayTween(arg, info, goal)
    local result = HSN.TweenService:Create(arg, info, goal)
    result:Play()
    return result
end
HSN.tweenInfo = TweenInfo.new(2.4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false)
HSN.playTween = TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
local tweens = {
}
local function AddShine(arg)
    local gradient = New("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Palette.Accent),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(226, 196, 255)),
            ColorSequenceKeypoint.new(1, Palette.Accent),
        }),
        Offset = Vector2.new(-1, 0),
        Parent = arg,
    })
    local tween = PlayTween(gradient, HSN.tweenInfo, {
        Offset = Vector2.new(1, 0),
    })
    local scale = New("UIScale", {
        Scale = 1,
        Parent = arg,
    })
    local scaleTween = PlayTween(scale, HSN.playTween, {
        Scale = 1.06,
    })
    tweens[#tweens + 1] = {
        tween,
        scaleTween,
    }
    if not GetBool("shine", true) then
        pcall(function()
            tween:Pause()
        end)
        pcall(function()
            scaleTween:Pause()
        end)
    end
end
local function AddTextShine(label)
    local gradient = New("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Palette.Accent),
            ColorSequenceKeypoint.new(0.45, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.55, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Palette.Accent),
        }),
        Offset = Vector2.new(-1, 0),
        Parent = label,
    })
    local tween = PlayTween(gradient, HSN.tweenInfo, { Offset = Vector2.new(1, 0) })
    tweens[#tweens + 1] = { tween }
    if not GetBool("shine", true) then pcall(function() tween:Pause() end) end
end
local trackOn = {
    TrackOn = Color3.fromRGB(138, 92, 246),
    TrackOff = Color3.fromRGB(40, 40, 46),
    MoonOn = Color3.fromRGB(255, 255, 255),
    MoonOff = Color3.fromRGB(150, 150, 158),
}
HSN.quickInfo = TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
HSN.swList = {
}
local tween
local function fitHeader(arg, reserve)
    if not arg or not reserve or reserve <= 0 then
        return
    end
    HSN.headerReserved = HSN.headerReserved or {
    }
    local used = HSN.headerReserved[arg] or 0
    local extra = reserve - used
    if extra <= 0 then
        return
    end
    HSN.headerReserved[arg] = used + extra
    pcall(function()
        for _, node in ipairs(arg:GetChildren()) do
            if node.ClassName == "TextLabel" then
                local sz = node.Size
                node.Size = UDim2.new(sz.X.Scale, sz.X.Offset - extra, sz.Y.Scale, sz.Y.Offset)
            end
        end
    end)
end
local function NewToggle(parent, defaultOn, callback, options)
    if parent and parent.Name == "Header" then
        pcall(fitHeader, parent, 30)
    end
    local flag = defaultOn == true
    local btn = New("TextButton", {
        Text = "",
        AutoButtonColor = false,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -20, 0.5, 0),
        Size = UDim2.fromOffset(26, 26),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = flag and 0 or 1,
        BorderSizePixel = 0,
        Parent = parent,
    })
    for key, val in pairs(options or {
    }) do
        btn[key] = val
    end
    AddCorner(8, btn)
    local stroke = AddStroke(Palette.Dim, 1.4, flag and 0 or 0.5, btn)
    local check1 = New("Frame", {
        Name = "CheckA",
        BackgroundColor3 = Palette.BG,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(7, 13),
        Size = UDim2.fromOffset(6, 3),
        Rotation = 45,
        BackgroundTransparency = flag and 0 or 1,
        Parent = btn,
    })
    AddCorner(1, check1)
    local check2 = New("Frame", {
        Name = "CheckB",
        BackgroundColor3 = Palette.BG,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(11, 11),
        Size = UDim2.fromOffset(11, 3),
        Rotation = -45,
        BackgroundTransparency = flag and 0 or 1,
        Parent = btn,
    })
    AddCorner(1, check2)
    local function fn(arg, silent)
        flag = arg == true
        PlayTween(btn, HSN.quickInfo, {
            BackgroundTransparency = flag and 0 or 1,
        })
        PlayTween(stroke, HSN.quickInfo, {
            Transparency = flag and 0 or 0.5,
        })
        PlayTween(check1, HSN.quickInfo, {
            BackgroundTransparency = flag and 0 or 1,
        })
        PlayTween(check2, HSN.quickInfo, {
            BackgroundTransparency = flag and 0 or 1,
        })
        if not silent and callback then
            pcall(callback, flag)
        end
    end
    table.insert(HSN.swList, function()
        btn.BackgroundTransparency = flag and 0 or 1
    end)
    local tbl = {
        Button = btn,
        Get = function()
            return flag
        end,
        Set = function(arg)
            fn(arg, true)
        end,
    }
    btn.Activated:Connect(function()
        fn(not flag, false)
    end)
    if HSN.rowFrames and HSN.rowFrames[parent] then
        HSN.rowSwitch = HSN.rowSwitch or {
        }
        HSN.rowSwitch[parent] = tbl
    end
    return tbl
end
local function fn()
    if Config.PlaceName and Config.PlaceName ~= "" then
        return Config.PlaceName
    end
    local ok, err = pcall(function()
        return HSN.MarketplaceService:GetProductInfo(game.PlaceId)
    end)
    if ok and err and err.Name then
        return err.Name
    end
    return "ROBLOX"
end
local netFails = 0
local imgWait = 2.5
local function httpGet(arg)
    local assetLoader = nil
    if typeof(getcustomasset) == "function" then
        assetLoader = getcustomasset
    elseif typeof(getsynasset) == "function" then
        assetLoader = getsynasset
    end
    if typeof(writefile) ~= "function" or typeof(isfile) ~= "function" or not assetLoader then
        return nil
    end
    -- Keep the original HISANNO/ asset cache layout so images remain grouped
    -- in the dedicated folder across executor sessions.
    local str = "HISANNO/" .. arg
    local cached = nil
    pcall(function()
        if isfile(str) then
            cached = assetLoader(str)
        end
    end)
    if typeof(cached) == "string" and cached ~= "" then
        return cached
    end
    if netFails >= 4 then
        return nil
    end
    local body, done = nil, false
    local imageBases = Config.GithubRawBases
    if arg == Config.ImageFiles.Banner and Config.UserBannerRawBase then
        imageBases = { Config.UserBannerRawBase }
    end
    task.spawn(function()
        for key, baseUrl in ipairs(imageBases) do
            local ok, err = pcall(function()
                return game:HttpGet(baseUrl .. arg)
            end)
            if ok and typeof(err) == "string" and #err > 512 then
                local b1, b2 = string.byte(err, 1), string.byte(err, 2)
                local isPng = b1 == 137 and b2 == 80
                local isJpeg = b1 == 255 and b2 == 216
                local isWebp = string.sub(err, 1, 4) == "RIFF"
                if isPng or isJpeg or isWebp then
                    body = err
                    break
                end
            end
        end
        done = true
    end)
    local waited = 0
    while not done and waited < imgWait do
        task.wait(0.1)
        waited = waited + 0.1
    end
    if not body then
        if imgWait > 0 then
            netFails = netFails + 1
        end
        return nil
    end
    netFails = 0
    local saved = false
    pcall(function()
        if typeof(makefolder) == "function" then
            local folderExists = false
            if typeof(isfolder) == "function" then
                pcall(function()
                    folderExists = isfolder("HISANNO")
                end)
            end
            if not folderExists then
                pcall(makefolder, "HISANNO")
            end
        end
        writefile(str, body)
        saved = true
    end)
    if not saved then
        return nil
    end
    local asset = nil
    pcall(function()
        asset = assetLoader(str)
    end)
    if typeof(asset) == "string" and asset ~= "" then
        return asset
    end
    return nil
end
local function resolveImage(arg, isAssetId)
    -- Fetch only the user's confirmed Drive artwork, now bundled in this repo.
    -- Never fall through to the unrelated legacy artwork bundle.
    local isConfirmedBrandAsset = arg == Config.ImageFiles.Logo
        or arg == Config.ImageFiles.Banner
        or arg == Config.ImageFiles.Avatar
        or arg == Config.ImageFiles.Mark
        or arg == Config.ImageFiles.MenuBackground
    for _, iconFile in pairs(Config.NavIcons or {}) do
        if arg == iconFile then isConfirmedBrandAsset = true end
    end
    for _, iconFile in ipairs(Config.FeatureIcons or {}) do
        if arg == iconFile then isConfirmedBrandAsset = true end
    end
    for _, iconFile in pairs(Config.PillIcons or {}) do
        if arg == iconFile then isConfirmedBrandAsset = true end
    end
    if Config.ImageSource == "github" and isConfirmedBrandAsset then
        local result = httpGet(arg)
        if result then
            return result
        end
    end
    if IsAssetId(isAssetId) then
        return isAssetId
    end
    return nil
end
tween = resolveImage
do
    local pl, pn = {}, 0
    local addedAssets = {}
    local function add(val)
        if typeof(val) == "string" and val ~= "" and not addedAssets[val] then
            addedAssets[val] = true
            pl[#pl + 1] = val
        end
    end
    for _, k in ipairs({
        "Logo",
        "Avatar",
        "Mark",
        "MenuBackground",
    }) do
        add(Config.ImageFiles[k])
    end
    for _, iconFile in pairs(Config.PillIcons or {}) do add(iconFile) end
    -- Prefetch the confirmed brand assets and generated section/feature icons.
    add(Config.ImageFiles.Banner)
    for _, iconFile in pairs(Config.NavIcons or {}) do add(iconFile) end
    for _, iconFile in ipairs(Config.FeatureIcons or {}) do add(iconFile) end
    local nextIndex = 0
    local function worker()
        while true do
            nextIndex = nextIndex + 1
            local name = pl[nextIndex]
            if not name then
                return
            end
            pcall(httpGet, name)
            pn = pn + 1
        end
    end
    for workerIndex = 1, math.min(4, #pl) do
        task.spawn(worker)
    end
    local result = os.clock()
    while pn < #pl and os.clock() - result < 2.5 do
        task.wait(0.05)
    end
end
imgWait = 0.7
local brandImages = {
    Logo = resolveImage(Config.ImageFiles.Logo, Config.LogoImage),
    -- This is the banner supplied by the user in Google Drive.
    Banner = resolveImage(Config.ImageFiles.Banner, nil),
    Avatar = resolveImage(Config.ImageFiles.Avatar, Config.AvatarImage),
    Mark = resolveImage(Config.ImageFiles.Mark, nil),
}
HSN.sectionBanners = {
}
HSN.sectionBannerBase = {
}
HSN.secBnNorm = {
    ["Admin Abuse"] = "banner_admin.jpg",
    ["Server"] = "banner_server.jpg",
    ["Settings"] = "banner_settings.jpg",
    ["Misc"] = "banner_frost.jpg",
}
HSN.secBnName = {
}
local function secBnPick(secBnNm, secBnTh)
    local secBnF = HSN.secBnNorm[secBnNm]
    if not secBnF then
        return nil
    end
    return resolveImage(secBnF, nil) or brandImages.Banner or secBnF
end
local function waitForChild()
    local playerGui = nil
    pcall(function()
        playerGui = LocalPlayer:WaitForChild("PlayerGui")
    end)
    if not playerGui then
        pcall(function()
            playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        end)
    end
    return playerGui
end
local str = "HISANNO/layout.txt"
local format, pillY = 0.5, 0
local iconX, iconY = 0, 0.4
local fromOffset, pillPosY, iconPosX, iconPosY = 0, 0, 0, 0
local size = 54
local function loadConfig()
    if typeof(readfile) ~= "function" or typeof(isfile) ~= "function" then
        return 
    end
    pcall(function()
        if not isfile(str) then
            return 
        end
        for key, val, iconNum in string.gmatch(readfile(str), "(%a+)=([%d%.]+),([%d%.]+)") do
            local num, tmpY = tonumber(val), tonumber(iconNum)
            if num and tmpY then
                if key == "pill" then
                    format, pillY = num, tmpY
                elseif key == "icon" then
                    iconX, iconY = num, tmpY
                end
            end
        end
    end)
end
local function saveConfig()
    if typeof(writefile) ~= "function" then
        return 
    end
    pcall(function()
        if typeof(makefolder) == "function" and typeof(isfolder) == "function" and not isfolder("HISANNO") then
            makefolder("HISANNO")
        end
        writefile(str, string.format("pill=%.4f,%.4f;icon=%.4f,%.4f", format, pillY, iconX, iconY))
    end)
end
loadConfig()
local function clamp(arg, min, max)
    if arg < min then
        return min
    end
    if arg > max then
        return max
    end
    return arg
end
local function clampMid(arg, min, max)
    if max < min then
        return (min + max) / 2
    end
    return clamp(arg, min, max)
end
local function x()
    local currentcamera = Workspace.CurrentCamera
    local flag = currentcamera and currentcamera.ViewportSize
    if flag and flag.X > 100 and flag.Y > 100 then
        return flag
    end
    return Vector2.new(1280, 720)
end
local function waitCamera()
    for i = 1, 30 do
        local currentcamera = Workspace.CurrentCamera
        if currentcamera and currentcamera.ViewportSize.X > 100 and currentcamera.ViewportSize.Y > 100 then
            return 
        end
        task.wait(0.05)
    end
end
local absoluteSize
local function y()
    local absolutesize = absoluteSize.AbsoluteSize
    if absolutesize.X > 100 and absolutesize.Y > 100 then
        return absolutesize
    end
    local result = x()
    return Vector2.new(result.X, result.Y - 36)
end
stage("gui")
HSN.playerGui = waitForChild()
HSN.existingUi = HSN.playerGui:FindFirstChild("HISANNO_UI")
if HSN.existingUi then
    pcall(function()
        HSN.existingUi:Destroy()
    end)
end
absoluteSize = New("ScreenGui", {
    Name = "HISANNO_UI",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 999,
    Parent = HSN.playerGui,
})
stage("screen")
local sniperHudRender
local positionCodeSniperPill
local sniperHud = New("Frame", {
    Name = "CodeSniperStatus",
    AnchorPoint = Vector2.new(0, 0),
    Position = UDim2.fromOffset(0, 0),
    Size = UDim2.fromOffset(224, 58),
    BackgroundColor3 = Color3.fromRGB(55, 54, 60),
    BackgroundTransparency = 0.03,
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 90,
    Parent = absoluteSize,
})
AddCorner(20, sniperHud)
AddStroke(Palette.Accent, 1.2, 0.12, sniperHud)
New("UIGradient", {
    Color = ColorSequence.new(Color3.fromRGB(47, 46, 52), Color3.fromRGB(86, 84, 91)),
    Rotation = 0,
    Parent = sniperHud,
})
local sniperHudTitle = NewLabel("HISANNO | Code Sniper", {
    Position = UDim2.fromOffset(32, 3),
    Size = UDim2.new(1, -42, 0, 12),
    Font = Fonts.Bold,
    TextSize = FontSizes.Caption,
    TextColor3 = Palette.Text,
    ZIndex = 92,
    Parent = sniperHud,
})
local sniperCodeIcon = resolveImage(Config.PillIcons.code, nil)
if sniperCodeIcon then
    NewImage(sniperCodeIcon, {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 10, 0, 10),
        Size = UDim2.fromOffset(14, 14),
        ImageColor3 = Palette.Accent2,
        ZIndex = 92,
        Parent = sniperHud,
    })
end
local sniperWords = New("Frame", {
    Name = "CodeWords",
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 34, 0, 16),
    Size = UDim2.new(1, -44, 0, 14),
    Parent = sniperHud,
})
local sniperHudSteps = {}
for index = 1, 3 do
    sniperHudSteps[index] = NewLabel("—", {
        Name = "CodeWord" .. tostring(index),
        Position = UDim2.new((index - 1) / 3, 0, 0, 0),
        Size = UDim2.new(1 / 3, 0, 1, 0),
        Font = Fonts.Bold,
        TextSize = FontSizes.Caption,
        TextColor3 = Palette.Text,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 92,
        Parent = sniperWords,
    })
end
local sniperHudTrack = New("Frame", {
    Name = "ProgressTrack",
    Position = UDim2.new(0, 34, 0, 34),
    Size = UDim2.new(1, -44, 0, 2),
    BackgroundColor3 = Color3.fromRGB(91, 88, 98),
    BorderSizePixel = 0,
    ZIndex = 91,
    Parent = sniperHud,
})
AddCorner(2, sniperHudTrack)
local sniperHudFill = New("Frame", {
    Name = "ProgressFill",
    Size = UDim2.fromScale(0, 1),
    BackgroundColor3 = Palette.Accent,
    BorderSizePixel = 0,
    ZIndex = 92,
    Parent = sniperHudTrack,
})
AddCorner(2, sniperHudFill)
local sniperHudDots = {}
for index = 1, 3 do
    local dot = New("Frame", {
        Name = "StepDot" .. tostring(index),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new((index - 0.5) / 3, 0, 0.5, 0),
        Size = UDim2.fromOffset(7, 7),
        BackgroundColor3 = Palette.Panel,
        BorderSizePixel = 0,
        ZIndex = 93,
        Parent = sniperHudTrack,
    })
    AddCorner(999, dot)
    AddStroke(Palette.Accent2, 1, 0.1, dot)
    sniperHudDots[index] = dot
end
local sniperHudStatus = NewLabel("LISTENING", {
    Position = UDim2.new(0, 8, 0, 40),
    Size = UDim2.new(1, -16, 0, 12),
    Font = Fonts.Bold,
    TextSize = FontSizes.Caption,
    TextColor3 = Palette.Accent2,
    TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 92,
    Parent = sniperHud,
})
sniperHudRender = function(words, limit, status, enabled)
    pcall(function()
        local count = math.min(words and #words or 0, 3)
        for index = 1, 3 do
            local word = words and words[index]
            sniperHudSteps[index].Text = word and tostring(word) or "—"
            sniperHudDots[index].BackgroundColor3 = index <= count and Palette.Accent or Palette.Panel
        end
        sniperHudFill.Size = UDim2.new(count / 3, 0, 1, 0)
        local state = string.upper(tostring(status or "LISTENING"))
        if string.find(state, "SUCCESS", 1, true) then
            state = "SUCCESS"
            sniperHudStatus.TextColor3 = Palette.Green
        elseif string.find(state, "FAILED", 1, true) or string.find(state, "INVALID", 1, true) then
            state = "INVALID CODE"
            sniperHudStatus.TextColor3 = Palette.Red
        else
            sniperHudStatus.TextColor3 = Palette.Accent2
        end
        sniperHudStatus.Text = state
        sniperHud.Visible = enabled == true
        if positionCodeSniperPill then
            pcall(positionCodeSniperPill)
        end
    end)
end
local insert = {
}
local function track(arg)
    table.insert(insert, arg)
    return arg
end
local cleanupCore
local cleanupCodes
local cleanupUi
local function disconnect()
    if cleanupUi then
        pcall(cleanupUi)
    end
    if cleanupCodes then
        pcall(cleanupCodes)
    end
    if cleanupCore then
        pcall(cleanupCore)
    end
    for key, val in ipairs(insert) do
        pcall(function()
            val:Disconnect()
        end)
    end
    insert = {
    }
    for key, val in ipairs(tweens) do
        for key, theme in ipairs(val) do
            pcall(function()
                theme:Cancel()
            end)
        end
    end
    tweens = {
    }
    pcall(function()
        absoluteSize:Destroy()
    end)
    if typeof(getgenv) == "function" then
        local ok, err = pcall(getgenv)
        if ok and err then
            err.HISANNO_UNLOAD = nil
        end
    end
end
local seenCodes, setCodes, setTaco, setFuse
local logLine, clearLogs, sendChat
local rarityList, formatNumber, palettes, paletteIndex
local parent, reapplyTheme, setTheme, image
local defaultOn, newToggle
local cnOn, cnTxt, applyCustNick
do
    local function findNative(arg)
        for key, val in ipairs(arg) do
            local ok, err = pcall(function()
                return rawget(_G, val)
            end)
            if ok and typeof(err) == "function" then
                return err
            end
        end
        if typeof(getgenv) == "function" then
            local ok, err = pcall(getgenv)
            if ok and err then
                for key, val in ipairs(arg) do
                    local ok, loader = pcall(function()
                        return err[val]
                    end)
                    if ok and typeof(loader) == "function" then
                        return loader
                    end
                end
            end
        end
        return nil
    end
    local hookFn = findNative({
        "hookfunction",
        "replaceclosure",
        "hookfunc",
        "detourfunction",
    })
    local fireFn = findNative({
        "firesignal",
        "fire_signal",
        "signal_fire",
    })
    local touchFn = findNative({
        "firetouchinterest",
        "fire_touch_interest",
        "touch_interest",
    })
    local connFn = findNative({
        "getconnections",
        "get_connections",
        "get_signal_cons",
    })
    local name = findNative({
        "getscriptclosure",
        "get_script_closure",
        "getscriptfromfunction",
    })
    local getItemIncome, maxSlots, rollConfig, fuseStart, fuseClaim
    do
        local passed = pcall(function()
            if typeof(require) ~= "function" then
                error("require is not available")
            end
            local result = HSN.ReplicatedStorage:FindFirstChild("Packages")
            if result then
                local netFolder = result:FindFirstChild("Net")
                if netFolder then
                    rollConfig = require(netFolder)
                end
            end
            local rollCfg = HSN.ReplicatedStorage:FindFirstChild("RollConfig")
            if rollCfg then
                getItemIncome = require(rollCfg)
            end
            local fuseCfg = HSN.ReplicatedStorage:FindFirstChild("FuseConfig")
            if fuseCfg then
                maxSlots = require(fuseCfg)
            end
        end)
        if not passed then
            getItemIncome, maxSlots, rollConfig = nil, nil, nil
        end
        if rollConfig then
            pcall(function()
                fuseStart = rollConfig:RemoteFunction("Fuse/Start")
                fuseClaim = rollConfig:RemoteFunction("Fuse/Claim")
            end)
        end
    end
    parent = nil
    local logCount = 0
    local logLimit = 50
    function logLine(arg, color)
        if not parent then
            return 
        end
        local str = tostring(arg)
        if #str > 80 then
            str = string.sub(str, 1, 80) .. "..."
        end
        pcall(function()
            NewLabel(str, {
                Size = UDim2.new(1, -10, 0, 14),
                Font = Enum.Font.Code,
                TextSize = FontSizes.Badge,
                TextColor3 = color or Color3.fromRGB(200, 220, 255),
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = parent,
            })
            logCount = logCount + 1
            if logCount > logLimit then
                for key, val in ipairs(parent:GetChildren()) do
                    if val:IsA("TextLabel") then
                        val:Destroy()
                        logCount = logCount - 1
                        break
                    end
                end
            end
            task.defer(function()
                if parent and parent.Parent then
                    pcall(function()
                        parent.CanvasPosition = Vector2.new(0, math.huge)
                    end)
                end
            end)
        end)
    end
    function clearLogs()
        if parent then
            for key, val in ipairs(parent:GetChildren()) do
                if val:IsA("TextLabel") then
                    val:Destroy()
                end
            end
        end
        logCount = 0
        logLine("Logs cleared.", Color3.fromRGB(255, 200, 100))
    end
    local root = {
        root = nil,
        channel = nil,
        nick = nil,
        conn = nil,
    }
    local function colorToString(arg)
        local val, g, b = arg.R, arg.G, arg.B
        if val > 1 or g > 1 or b > 1 then
            return math.floor(val + 0.5) .. "," .. math.floor(g + 0.5) .. "," .. math.floor(b + 0.5)
        end
        return math.floor(val * 255 + 0.5) .. "," .. math.floor(g * 255 + 0.5) .. "," .. math.floor(b * 255 + 0.5)
    end
    local colorIndex
    local function buildColorIndex()
        if colorIndex then
            return colorIndex
        end
        colorIndex = {
        }
        for key, val in ipairs({
            "dark",
        }) do
            local colors = HSN.Themes[val]
            for key, val in pairs(colors.colors) do
                colorIndex[colorToString(val)] = "colors:" .. key
            end
            for key, val in pairs(colors.extras) do
                colorIndex[colorToString(val)] = "extras:" .. key
            end
        end
        return colorIndex
    end
    local function resolveThemeColor(arg, theme)
        if arg == nil or arg.R == nil then
            return nil
        end
        local result = buildColorIndex()
        local val = result[colorToString(arg)]
        if not val then
            return nil
        end
        local themeColor = HSN.Themes[theme]
        local str, colorName = string.match(val, "^(%a+):(.+)$")
        if str and colorName then
            return themeColor[str][colorName]
        end
        return nil
    end
    local function recolorByTheme(arg, theme)
        local ok, err = pcall(function()
            return arg.Color
        end)
        if not ok or not err then
            return 
        end
        local keypoints = err.Keypoints
        if keypoints then
            local tbl = {
            }
            local flag = false
            for key, val in ipairs(keypoints) do
                local result = resolveThemeColor(val.Value, theme)
                if result then
                    flag = true
                end
                tbl[#tbl + 1] = ColorSequenceKeypoint.new(val.Time, result or val.Value)
            end
            if flag then
                local val
                pcall(function()
                    val = ColorSequence.new(tbl)
                end)
                if val then
                    pcall(function()
                        arg.Color = val
                    end)
                end
            end
            return 
        end
        if #err >= 2 then
            local result = resolveThemeColor(err[1], theme)
            local colorB = resolveThemeColor(err[2], theme)
            if result or colorB then
                pcall(function()
                    arg.Color = ColorSequence.new(result or err[1], colorB or err[2])
                end)
            end
        end
    end
    local function isA(arg, theme)
        for key, val in ipairs({
            "BackgroundColor3",
            "TextColor3",
            "ImageColor3",
            "Color",
        }) do
            local ok, err = pcall(function()
                return arg[val]
            end)
            if ok and err ~= nil and err.R ~= nil then
                local result = resolveThemeColor(err, theme)
                if result then
                    pcall(function()
                        arg[val] = result
                    end)
                end
            end
        end
        local flag = false
        pcall(function()
            flag = arg:IsA("UIGradient")
        end)
        if flag then
            recolorByTheme(arg, theme)
        end
    end
    local function getDescendants(arg, theme)
        if not arg then
            return 
        end
        local ok, err = pcall(function()
            return arg:GetDescendants()
        end)
        if not ok or not err then
            return 
        end
        for key, val in ipairs(err) do
            pcall(isA, val, theme)
        end
    end
    setTheme = function(arg)
        if not HSN.Themes[arg] then
            arg = "dark"
        end
        ThemeName = arg
        local colors = HSN.Themes[arg].colors
        for key, val in pairs(colors) do
            Palette[key] = val
        end
        getDescendants(absoluteSize, arg)
        if root and root.root then
            getDescendants(root.root, arg)
        end
        if image then
            local banner = brandImages.Banner
            if banner then
                pcall(function()
                    image.Image = banner
                end)
            end
        end
        local bannerImg = brandImages.Banner
        for key, val in ipairs(HSN.sectionBanners) do
            pcall(function()
                val.Image = secBnPick(HSN.secBnName[val], arg) or HSN.sectionBannerBase[val] or val.Image
            end)
        end
        for key, val in ipairs(HSN.swList) do
            pcall(val)
        end
        if reapplyTheme then
            pcall(reapplyTheme)
        end
    end
    local floor = tonumber(SettingsStore.word_limit or "3") or 3
    floor = math.floor(floor)
    if floor < 1 then
        floor = 1
    elseif floor > 10 then
        floor = 10
    end
    seenCodes = {
        enabled = false,
        spam = GetBool("spam_submit", false),
        fast = GetBool("fast_redeem", true),
        wordLimit = floor,
        logAll = GetBool("log_all", true),
        awaiting = false,
        awaitingAnswer = false,
        lastCode = "",
        sniperStatus = "READY",
        lastSteps = {},
        pending = {
        },
        seenCodes = {
        },
        seenMessages = {
        },
        triggers = {
            "code is",
            "code is:",
            "code is :",
            "code:",
            "code :",
            "code;",
            "code =",
            "code=",
            "the code is",
            "the code is:",
            "the code is :",
            "the code",
            "new code",
            "new code is",
            "next code is",
            "code drop",
            "code drop is",
            "code word",
            "code word is",
            "code-word",
            "use code",
            "use code:",
            "usecode:",
            "usecode :",
            "usecode =",
            "usecode -",
            "use code :",
            "use the code",
            "usee code",
            "usse code",
            "us code",
            "use-code",
            "usee the code",
            "the riddle",
            "the riddle is",
            "the riddle og is",
            "riddle og is",
            "riddle is",
            "riddle:",
            "riddle is:",
            "use riddle",
            "use the riddle",
            "last riddle",
            "last riddle is",
            "the last riddle of today is",
            "final riddle",
            "final riddle is",
            "anagram is",
            "math is",
            "the math is",
            "math:",
            "math is:",
            "math og is",
            "the math og is",
            "the last math is",
            "the las math og is",
            "solve this",
            "solve:",
            "answer is",
            "answer:",
            "answer :",
            "answer =",
            "the answer is",
            "word is",
            "word:",
            "the word is",
            "the password is",
            "pass:",
            "the secret is",
            "og code is",
            "the og code is",
            "final code is",
            "the final code is",
            "last code is",
            "the last code is",
            "last code",
            "og code",
            "final code",
            "the last code",
            "the riddle og is :",
            "riddle og is :",
            "the riddle is :",
            "the riddle is...",
            "the final riddle is :",
            "the final riddle is...",
            "riddle is...",
            "riddle is :",
            "riddle...",
            "riddle!",
            "use riddle...",
            "use riddle :",
            "the math is :",
            "math is :",
            "code is...",
            "code is ;",
            "the final code is :",
            "the og code is :",
            "the last code is :",
            "the last riddle of today is :",
            "the math og is :",
            "the last math og is :",
            "the last math is :",
            "new riddle is",
            "new riddle is :",
            "new riddle is:",
            "next riddle is",
            "next riddle is :",
            "next riddle is:",
            "the new code is",
            "the new code is:",
            "the new code is :",
            "todays riddle is :",
            "today riddle is :",
            "the riddle of today is :",
            "the final riddle of today is :",
            "password is",
            "password is :",
            "password is:",
            "the password is",
            "the password is :",
            "the password is:",
            "passcode is",
            "passcode is :",
            "pass code is:",
            "passcode:",
            "passcode is:",
            "pass code:",
            "answer:",
            "answer is:",
            "the answer is:",
            "code word is:",
            "codeword:",
            "the codeword is:",
            "keyword:",
            "keyword is:",
            "key code:",
            "promo code:",
            "promo code is:",
            "secret code:",
            "secret code is:",
            "bonus code:",
            "bonus code is:",
            "og code is:",
            "og code is :",
            "og code:",
            "og code :",
            "og code;",
            "og code =",
            "og code=",
            "og the code is",
            "og the code is:",
            "og the code is :",
            "og the code",
            "og new code",
            "og new code is",
            "og next code is",
            "og code drop",
            "og code drop is",
            "og code word",
            "og code word is",
            "og code-word",
            "og use code",
            "og use code:",
            "og usecode:",
            "og usecode :",
            "og usecode =",
            "og usecode -",
            "og use code :",
            "og use the code",
            "og usee code",
            "og usse code",
            "og us code",
            "og use-code",
            "og usee the code",
            "og the riddle",
            "og the riddle is",
            "og the riddle og is",
            "og riddle og is",
            "og riddle is",
            "og riddle:",
            "og riddle is:",
            "og use riddle",
            "og use the riddle",
            "og last riddle",
            "og last riddle is",
            "og the last riddle of today is",
            "og final riddle",
            "og final riddle is",
            "og anagram is",
            "og math is",
            "og the math is",
            "og math:",
            "og math is:",
            "og math og is",
            "og the math og is",
            "og the last math is",
            "og the las math og is",
            "og solve this",
            "og solve:",
            "og answer is",
            "og answer:",
            "og answer :",
            "og answer =",
            "og the answer is",
            "og word is",
            "og word:",
            "og the word is",
            "og the password is",
            "og pass:",
            "og the secret is",
            "og og code is",
            "og the og code is",
            "og final code is",
            "og the final code is",
            "og last code is",
            "og the last code is",
            "og last code",
            "og og code",
            "og final code",
            "og the last code",
            "og the riddle og is :",
            "og riddle og is :",
            "og the riddle is :",
            "og the riddle is...",
            "og the final riddle is :",
            "og the final riddle is...",
            "og riddle is...",
            "og riddle is :",
            "og riddle...",
            "og riddle!",
            "og use riddle...",
            "og use riddle :",
            "og the math is :",
            "og math is :",
            "og code is...",
            "og code is ;",
            "og the final code is :",
            "og the og code is :",
            "og the last code is :",
            "og the last riddle of today is :",
            "og the math og is :",
            "og the last math og is :",
            "og the last math is :",
            "og new riddle is",
            "og new riddle is :",
            "og new riddle is:",
            "og next riddle is",
            "og next riddle is :",
            "og next riddle is:",
            "og the new code is",
            "og the new code is:",
            "og the new code is :",
            "og todays riddle is :",
            "og today riddle is :",
            "og the riddle of today is :",
            "og the final riddle of today is :",
            "og password is",
            "og password is :",
            "og password is:",
            "og the password is :",
            "og the password is:",
            "og passcode is",
            "og passcode is :",
            "og pass code is:",
            "og passcode:",
            "og passcode is:",
            "og pass code:",
            "og answer is:",
            "og the answer is:",
            "og code word is:",
            "og codeword:",
            "og the codeword is:",
            "og keyword:",
            "og keyword is:",
            "og key code:",
            "og promo code:",
            "og promo code is:",
            "og secret code:",
            "og secret code is:",
            "og bonus code:",
            "og bonus code is:",
            "celestial code is",
            "omega code is",
            "celestial code is:",
            "omega code is:",
            "celestial code is :",
            "omega code is :",
            "celestial code:",
            "omega code:",
            "celestial code :",
            "omega code :",
            "celestial code;",
            "omega code;",
            "celestial code =",
            "omega code =",
            "celestial code=",
            "omega code=",
            "celestial the code is",
            "omega the code is",
            "celestial the code is:",
            "omega the code is:",
            "celestial the code is :",
            "omega the code is :",
            "celestial the code",
            "omega the code",
            "celestial new code",
            "omega new code",
            "celestial new code is",
            "omega new code is",
            "celestial next code is",
            "omega next code is",
            "celestial code drop",
            "omega code drop",
            "celestial code drop is",
            "omega code drop is",
            "celestial code word",
            "omega code word",
            "celestial code word is",
            "omega code word is",
            "celestial code-word",
            "omega code-word",
            "celestial use code",
            "omega use code",
            "celestial use code:",
            "omega use code:",
            "celestial usecode:",
            "omega usecode:",
            "celestial usecode :",
            "omega usecode :",
            "celestial usecode =",
            "omega usecode =",
            "celestial usecode -",
            "omega usecode -",
            "celestial use code :",
            "omega use code :",
            "celestial use the code",
            "omega use the code",
            "celestial usee code",
            "omega usee code",
            "celestial usse code",
            "omega usse code",
            "celestial us code",
            "omega us code",
            "celestial use-code",
            "omega use-code",
            "celestial usee the code",
            "omega usee the code",
            "celestial the riddle",
            "omega the riddle",
            "celestial the riddle is",
            "omega the riddle is",
            "celestial the riddle og is",
            "omega the riddle og is",
            "celestial riddle og is",
            "omega riddle og is",
            "celestial riddle is",
            "omega riddle is",
            "celestial riddle:",
            "omega riddle:",
            "celestial riddle is:",
            "omega riddle is:",
            "celestial use riddle",
            "omega use riddle",
            "celestial use the riddle",
            "omega use the riddle",
            "celestial last riddle",
            "omega last riddle",
            "celestial last riddle is",
            "omega last riddle is",
            "celestial the last riddle of today is",
            "omega the last riddle of today is",
            "celestial final riddle",
            "omega final riddle",
            "celestial final riddle is",
            "omega final riddle is",
            "celestial anagram is",
            "omega anagram is",
            "celestial math is",
            "omega math is",
            "celestial the math is",
            "omega the math is",
            "celestial math:",
            "omega math:",
            "celestial math is:",
            "omega math is:",
            "celestial math og is",
            "omega math og is",
            "celestial the math og is",
            "omega the math og is",
            "celestial the last math is",
            "omega the last math is",
            "celestial the las math og is",
            "omega the las math og is",
            "celestial solve this",
            "omega solve this",
            "celestial solve:",
            "omega solve:",
            "celestial answer is",
            "omega answer is",
            "celestial answer:",
            "omega answer:",
            "celestial answer :",
            "omega answer :",
            "celestial answer =",
            "omega answer =",
            "celestial the answer is",
            "omega the answer is",
            "celestial word is",
            "omega word is",
            "celestial word:",
            "omega word:",
            "celestial the word is",
            "omega the word is",
            "celestial the password is",
            "omega the password is",
            "celestial pass:",
            "omega pass:",
            "celestial the secret is",
            "omega the secret is",
            "celestial og code is",
            "omega og code is",
            "celestial the og code is",
            "omega the og code is",
            "celestial final code is",
            "omega final code is",
            "celestial the final code is",
            "omega the final code is",
            "celestial last code is",
            "omega last code is",
            "celestial the last code is",
            "omega the last code is",
            "celestial last code",
            "omega last code",
            "celestial og code",
            "omega og code",
            "celestial final code",
            "omega final code",
            "celestial the last code",
            "omega the last code",
            "celestial the riddle og is :",
            "omega the riddle og is :",
            "celestial riddle og is :",
            "omega riddle og is :",
            "celestial the riddle is :",
            "omega the riddle is :",
            "celestial the riddle is...",
            "omega the riddle is...",
            "celestial the final riddle is :",
            "omega the final riddle is :",
            "celestial the final riddle is...",
            "omega the final riddle is...",
            "celestial riddle is...",
            "omega riddle is...",
            "celestial riddle is :",
            "omega riddle is :",
            "celestial riddle...",
            "omega riddle...",
            "celestial riddle!",
            "omega riddle!",
            "celestial use riddle...",
            "omega use riddle...",
            "celestial use riddle :",
            "omega use riddle :",
            "celestial the math is :",
            "omega the math is :",
            "celestial math is :",
            "omega math is :",
            "celestial code is...",
            "omega code is...",
            "celestial code is ;",
            "omega code is ;",
            "celestial the final code is :",
            "omega the final code is :",
            "celestial the og code is :",
            "omega the og code is :",
            "celestial the last code is :",
            "omega the last code is :",
            "celestial the last riddle of today is :",
            "omega the last riddle of today is :",
            "celestial the math og is :",
            "omega the math og is :",
            "celestial the last math og is :",
            "omega the last math og is :",
            "celestial the last math is :",
            "omega the last math is :",
            "celestial new riddle is",
            "omega new riddle is",
            "celestial new riddle is :",
            "omega new riddle is :",
            "celestial new riddle is:",
            "omega new riddle is:",
            "celestial next riddle is",
            "omega next riddle is",
            "celestial next riddle is :",
            "omega next riddle is :",
            "celestial next riddle is:",
            "omega next riddle is:",
            "celestial the new code is",
            "omega the new code is",
            "celestial the new code is:",
            "omega the new code is:",
            "celestial the new code is :",
            "omega the new code is :",
            "celestial todays riddle is :",
            "omega todays riddle is :",
            "celestial today riddle is :",
            "omega today riddle is :",
            "celestial the riddle of today is :",
            "omega the riddle of today is :",
            "celestial the final riddle of today is :",
            "omega the final riddle of today is :",
            "celestial password is",
            "omega password is",
            "celestial password is :",
            "omega password is :",
            "celestial password is:",
            "omega password is:",
            "celestial the password is :",
            "omega the password is :",
            "celestial the password is:",
            "omega the password is:",
            "celestial passcode is",
            "omega passcode is",
            "celestial passcode is :",
            "omega passcode is :",
            "celestial pass code is:",
            "omega pass code is:",
            "celestial passcode:",
            "omega passcode:",
            "celestial passcode is:",
            "omega passcode is:",
            "celestial pass code:",
            "omega pass code:",
            "celestial answer is:",
            "omega answer is:",
            "celestial the answer is:",
            "omega the answer is:",
            "celestial code word is:",
            "omega code word is:",
            "celestial codeword:",
            "omega codeword:",
            "celestial the codeword is:",
            "omega the codeword is:",
            "celestial keyword:",
            "omega keyword:",
            "celestial keyword is:",
            "omega keyword is:",
            "celestial key code:",
            "omega key code:",
            "celestial promo code:",
            "omega promo code:",
            "celestial promo code is:",
            "omega promo code is:",
            "celestial secret code:",
            "omega secret code:",
            "celestial secret code is:",
            "omega secret code is:",
            "celestial bonus code:",
            "omega bonus code:",
            "celestial bonus code is:",
            "omega bonus code is:",
            "og use code is",
            "og usecode",
            "og secret code is",
            "og code to use",
            "og the code to use is",
            "the og code",
            "the og code is is",
            "the og use code",
            "the og use code is",
            "the og riddle is",
            "the og riddle is is",
            "the og math is",
            "the og math is is",
            "celestial code",
            "celestial use code is",
            "celestial usecode",
            "celestial secret code is",
            "celestial code to use",
            "celestial the code to use is",
            "the celestial code",
            "the celestial code is",
            "the celestial code is is",
            "the celestial use code",
            "the celestial use code is",
            "the celestial riddle is",
            "the celestial riddle is is",
            "the celestial math is",
            "the celestial math is is",
            "omega code",
            "omega use code is",
            "omega usecode",
            "omega secret code is",
            "omega code to use",
            "omega the code to use is",
            "the omega code",
            "the omega code is",
            "the omega code is is",
            "the omega use code",
            "the omega use code is",
            "the omega riddle is",
            "the omega riddle is is",
            "the omega math is",
            "the omega math is is",
        },
    }

    local function refreshSniperHud(status)
        if status then
            seenCodes.sniperStatus = status
        end
        local words = #seenCodes.pending > 0 and seenCodes.pending or seenCodes.lastSteps
        if sniperHudRender then
            pcall(sniperHudRender, words, seenCodes.wordLimit, seenCodes.sniperStatus, seenCodes.enabled)
        end
    end
    local function setSniperResult(success, detail)
        seenCodes.sniperStatus = success and "SUCCESS" or "FAILED"
        if detail and detail ~= "" then
            seenCodes.sniperStatus = seenCodes.sniperStatus .. " · " .. tostring(detail)
        end
        refreshSniperHud()
    end
    local triggerHomoglyphs = {
        ["0"] = "o",
        ["1"] = "l",
        ["3"] = "e",
        ["4"] = "a",
        ["5"] = "s",
        ["7"] = "t",
        ["8"] = "b",
        ["9"] = "g",
        ["@"] = "a",
        ["$"] = "s",
    }
    local leadWords = {
        "is",
        "are",
        "was",
        "equals",
        "equal",
        "answer",
        "this",
        "og",
    }
    local triggerReady = nil
    local function buildReadyPhrases()
        if triggerReady then
            return triggerReady
        end
        triggerReady = {
        }
        local seen = {
        }
        local function add(value)
            if value ~= "" and not seen[value] then
                seen[value] = true
                triggerReady[#triggerReady + 1] = value
            end
        end
        for _, phrase in ipairs(seenCodes.triggers) do
            local base = string.lower(phrase)
            add(base)
            for index = 1, #base do
                local ch = string.sub(base, index, index)
                if ch ~= " " then
                    local head = string.sub(base, 1, index - 1)
                    local tail = string.sub(base, index)
                    add(head .. ch .. ch .. tail)
                    add(head .. ch .. ch .. ch .. tail)
                end
            end
            local doubled = {
            }
            local tripled = {
            }
            for index = 1, #base do
                local ch = string.sub(base, index, index)
                doubled[#doubled + 1] = ch
                tripled[#tripled + 1] = ch
                if ch ~= " " then
                    doubled[#doubled + 1] = ch
                    tripled[#tripled + 1] = ch
                    tripled[#tripled + 1] = ch
                end
            end
            add(table.concat(doubled))
            add(table.concat(tripled))
        end
        return triggerReady
    end
    local function collapseLetters(value)
        local out = {
        }
        local last = nil
        local lowered = string.lower(tostring(value or ""))
        for index = 1, #lowered do
            local ch = string.sub(lowered, index, index)
            if string.match(ch, "%a") then
                if ch ~= last then
                    out[#out + 1] = ch
                    last = ch
                end
            end
        end
        return table.concat(out)
    end
    local collapsedPhrases = nil
    local function buildCollapsedPhrases()
        if collapsedPhrases then
            return collapsedPhrases
        end
        collapsedPhrases = {
        }
        for _, phrase in ipairs(seenCodes.triggers) do
            if string.match(phrase, "^[%a%s]+$") then
                local collapsed = collapseLetters(phrase)
                if #collapsed >= 5 then
                    collapsedPhrases[#collapsedPhrases + 1] = collapsed
                end
            end
        end
        return collapsedPhrases
    end
    local function scanCollapsed(lowered, target)
        local targetLength = #target
        for start = 1, 1 do
            if string.sub(lowered, start, start) == string.sub(target, 1, 1) then
                local previous = string.sub(lowered, start - 1, start - 1)
                if not string.match(previous, "%a") then
                    local pos, index = start, 1
                    while index <= targetLength and pos <= #lowered do
                        local ch = string.sub(lowered, pos, pos)
                        if ch == string.sub(target, index, index) then
                            while string.sub(lowered, pos + 1, pos + 1) == ch do
                                pos = pos + 1
                            end
                            pos = pos + 1
                            index = index + 1
                        elseif not string.match(ch, "%a") then
                            pos = pos + 1
                        else
                            break
                        end
                    end
                    if index > targetLength then
                        return start, pos - 1
                    end
                end
            end
        end
        return nil
    end
    local function letterAt(lowered, index)
        if index < 1 or index > #lowered then
            return ""
        end
        return string.sub(lowered, index, index)
    end
    local function triggerAccept(lowered, matchStart, matchEnd, allowWord)
        if matchEnd < matchStart then
            return false
        end
        local back = matchStart - 1
        while back >= 1 and string.match(letterAt(lowered, back), "%s") do
            back = back - 1
        end
        if string.match(letterAt(lowered, back), "[%a%d]") then
            return false
        end
        if string.match(letterAt(lowered, matchEnd), "[:;=%-%.,!%?]") then
            return true
        end
        local ahead = matchEnd + 1
        while ahead <= #lowered and string.match(letterAt(lowered, ahead), "%s") do
            ahead = ahead + 1
        end
        local nextChar = letterAt(lowered, ahead)
        if string.match(nextChar, "[:;=%-%.,!%?]") or string.match(nextChar, "%d") then
            return true
        end
        if allowWord and string.match(nextChar, "%a") then
            return true
        end
        return false
    end
    function MatchTrigger(text)
        local original = string.lower(tostring(text or ""))
        local leading = string.match(original, "^%s*") or ""
        local lowered = string.sub(original, #leading + 1)
        local label, tail = string.match(lowered, "^([%w_]+):%s*(.*)$")
        if label == "system" or label == "admin" or label == "server" or label == "jumpscare" or label == "devfreez" or label == "global" then
            lowered = tail
        end
        local baseOffset = #original - #lowered
        local best = nil
        for _, phrase in ipairs(buildReadyPhrases()) do
            local first, matchEnd = string.find(lowered, phrase, 1, true)
            if first == 1 and triggerAccept(lowered, first, matchEnd, false) then
                if not best or matchEnd > best then
                    best = matchEnd
                end
            end
        end
        for _, collapsed in ipairs(buildCollapsedPhrases()) do
            local matchStart, matchEnd = scanCollapsed(lowered, collapsed)
            if matchStart == 1 and matchEnd and triggerAccept(lowered, matchStart, matchEnd, false) then
                if not best or matchEnd > best then
                    best = matchEnd
                end
            end
        end
        return best and (best + baseOffset) or nil
    end
    function CleanAnswer(text, matchEnd)
        local out = string.sub(tostring(text or ""), (matchEnd or 0) + 1)
        out = string.gsub(out, "^[%s:;%-%.,!%?=\"'`%[%]%(%)]+", "")
        for _ = 1, 5 do
            local changed = false
            for _, word in ipairs(leadWords) do
                if out == word then
                    out = ""
                    changed = true
                    break
                end
                local nextOut = string.gsub(out, "^" .. word .. "[:;=%-%.,!%s]+", "")
                if nextOut ~= out then
                    out = nextOut
                    changed = true
                    break
                end
            end
            if not changed then
                break
            end
        end
        out = string.gsub(out, "^[%s:;%-%.,!%?=]+", "")
        out = string.gsub(out, "[\"'`]+$", "")
        return string.match(out, "^%s*(.-)%s*$") or out
    end
    function MentionTrigger(text)
        local lowered = string.lower(tostring(text or ""))
        return string.find(lowered, "code", 1, true) or string.find(lowered, "ridd", 1, true) or string.find(lowered, "ridl", 1, true) or string.find(lowered, "anagram", 1, true) or string.find(lowered, "math", 1, true)
    end
    local function stripHtml(arg)
        local str = string.gsub(arg, "<[^>]+>", "")
        str = string.match(str, "^%s*(.-)%s*$") or ""
        return str
    end
    local function evalMath(arg)
        if typeof(loadstring) ~= "function" then
            return nil
        end
        local str = string.lower(arg)
        str = string.gsub(str, "plus", "+")
        str = string.gsub(str, "minus", "-")
        str = string.gsub(str, "times", "*")
        str = string.gsub(str, "multiplied by", "*")
        str = string.gsub(str, "divided by", "/")
        str = string.gsub(str, "x", "*")
        local match = string.match(str, "[%d%+%-%*/%s%.%(%)]+")
        if not match then
            return nil
        end
        if not string.match(match, "%d") then
            return nil
        end
        if not string.match(match, "[%+%-%*/]") then
            return nil
        end
        local compiled = loadstring("return " .. match)
        if not compiled then
            return nil
        end
        local ok, err = pcall(compiled)
        if ok and typeof(err) == "number" then
            if err % 1 == 0 then
                return tostring(math.floor(err))
            end
            return tostring(err)
        end
        return nil
    end
    local function findFirstChild(arg)
        task.spawn(function()
            pcall(function()
                local result = LocalPlayer:FindFirstChild("PlayerGui")
                local flag = result and result:FindFirstChild("Codes")
                local codesFolder = flag and flag:FindFirstChild("Codes")
                local redeemGui = codesFolder and codesFolder:FindFirstChild("CodeRedeem")
                local text = redeemGui and redeemGui:FindFirstChild("TextBox")
                if text then
                    text.Text = arg
                end
            end)
        end)
    end
    function sendChat(arg)
        local val = arg
        val = string.upper(val)
        if seenCodes.seenCodes[val] then
            setSniperResult(false, "DUPLICATE")
            return
        end
        seenCodes.seenCodes[val] = true
        seenCodes.lastCode = val
        if #seenCodes.pending > 0 then
            seenCodes.lastSteps = {}
            for index, word in ipairs(seenCodes.pending) do
                seenCodes.lastSteps[index] = word
            end
        elseif #seenCodes.lastSteps == 0 then
            for word in string.gmatch(val, "%S+") do
                seenCodes.lastSteps[#seenCodes.lastSteps + 1] = word
            end
        end
        refreshSniperHud("SUBMITTING")
        logLine("Attempting: \"" .. val .. "\"", Color3.fromRGB(100, 200, 255))
        task.spawn(function()
            pcall(function()
                local result = LocalPlayer:FindFirstChild("PlayerGui")
                local flag = result and result:FindFirstChild("Codes")
                if not flag then
                    setSniperResult(false, "UI NOT FOUND")
                    logLine("Failed to Redeem Code : " .. val .. " (UI Not Found)", Color3.fromRGB(255, 100, 100))
                    return
                end
                if flag:IsA("ScreenGui") then
                    flag.Enabled = true
                end
                local visible = flag:FindFirstChild("Codes")
                if visible and visible:IsA("GuiObject") then
                    visible.Visible = true
                end
                local redeemFolder = visible and visible:FindFirstChild("CodeRedeem")
                local text = redeemFolder and redeemFolder:FindFirstChild("TextBox")
                local mouseButton1Click = visible and visible:FindFirstChild("Confirm")
                if not text or not mouseButton1Click then
                    setSniperResult(false, "REDEEM UI MISSING")
                    logLine("Failed to Redeem Code : " .. val .. " (UI Missing)", Color3.fromRGB(255, 100, 100))
                    return
                end
                text.Text = val
                if seenCodes.fast then
                    task.wait(0.01)
                else
                    task.wait(0.1)
                end
                local function fn()
                    pcall(function()
                        mouseButton1Click:Activate()
                    end)
                    if fireFn then
                        pcall(function()
                            fireFn(mouseButton1Click.MouseButton1Click)
                        end)
                        pcall(function()
                            fireFn(mouseButton1Click.Activated)
                        end)
                    end
                end
                if seenCodes.spam then
                    for val = 1, 20 do
                        fn()
                        task.wait()
                    end
                else
                    fn()
                end
                task.wait(0.1)
                if text.Text == val then
                    text.Text = ""
                end
            end)
        end)
        task.delay(8, function()
            if seenCodes.enabled and seenCodes.lastCode == val and seenCodes.sniperStatus == "SUBMITTING" then
                setSniperResult(false, "NO REDEEM RESULT")
            end
        end)
    end
    local function pushWords(arg, limit)
        for key in string.gmatch(arg, "%S+") do
            if #key >= 1 and string.match(key, "^[%w_%-]+$") then
                table.insert(seenCodes.pending, key)
                seenCodes.lastSteps = {}
                for index, word in ipairs(seenCodes.pending) do
                    seenCodes.lastSteps[index] = word
                end
                refreshSniperHud("STEP " .. tostring(#seenCodes.pending) .. " / " .. tostring(limit))
                logLine("Step: " .. key .. " (" .. #seenCodes.pending .. "/" .. limit .. ")", Color3.fromRGB(200, 220, 255))
                findFirstChild(table.concat(seenCodes.pending, " "))
                if #seenCodes.pending >= limit then
                    local tbl = table.concat(seenCodes.pending, " ")
                    seenCodes.pending = {
                    }
                    seenCodes.awaiting = false
                    seenCodes.awaitingAnswer = false
                    sendChat(tbl)
                end
            end
        end
    end
    local function logMessage(arg, lower)
        if not seenCodes.enabled then
            return 
        end
        if arg == nil or arg == "" then
            return 
        end
        local result = stripHtml(arg)
        local str = string.match(result, "^([%w_]+):%s")
        if str then
            local find = string.lower(str)
            if string.find(find, "jumpscare", 1, true) or string.find(find, "devfreez", 1, true) then
                result = string.sub(result, #str + 2)
            end
        end
        if result == "" then
            return 
        end
        local lowered = string.lower(result)
        if seenCodes.sniperStatus == "SUBMITTING" and (
            string.find(lowered, "success", 1, true)
            or string.find(lowered, "redeemed", 1, true)
            or string.find(lowered, "you got", 1, true)
            or string.find(lowered, "code accepted", 1, true)
        ) then
            setSniperResult(true, seenCodes.lastCode)
        end
        for key, val in ipairs({
            "sold out",
            "invalid",
            "failed",
            "expired",
            "already",
            "admin abuse",
            "minute",
            "second",
            "min ",
            "sec ",
        }) do
            if string.find(lowered, val, 1, true) then
                if seenCodes.sniperStatus == "SUBMITTING" and (val == "invalid" or val == "failed" or val == "expired" or val == "already") then
                    setSniperResult(false, string.upper(val))
                end
                if seenCodes.logAll then
                    logLine(result, Color3.fromRGB(150, 180, 220))
                end
                seenCodes.awaitingAnswer = false
                return 
            end
        end
        if seenCodes.seenMessages[result] then
            return 
        end
        seenCodes.seenMessages[result] = true
        task.delay(1, function()
            seenCodes.seenMessages[result] = nil
        end)
        if lower == nil then
            return 
        end
        local lowerText = string.lower(tostring(lower))
        local matchEnd = MatchTrigger(lowered)
        local directTrigger = matchEnd ~= nil
        local flag = string.find(lowerText, "jumpscare", 1, true) or string.find(lowerText, "devfreez", 1, true) or string.find(lowerText, "ridle", 1, true) or string.find(lowerText, "system", 1, true) or string.find(lowerText, "global", 1, true) or lowerText == "admin" or lowerText == "server"
        local expectedAnswer = seenCodes.awaiting and seenCodes.awaitingAnswer
        local guiUseCode = lowerText == "gui" and directTrigger and (string.match(lowered, "^%s*use%s+code%s*[:;=%-%.,!%?]") or string.match(lowered, "^%s*usecode%s*[:;=%-%.,!%?]"))
        if not flag and not directTrigger and not expectedAnswer and not guiUseCode then
            if seenCodes.logAll then
                logLine(result, Color3.fromRGB(150, 180, 220))
            end
            return 
        end
        if string.find(lowerText, "global", 1, true) then
            local isFiltered = string.find(lowered, "jumpscare", 1, true) or string.find(lowered, "devfreez", 1, true) or string.find(lowered, "system", 1, true)
            if not isFiltered then
                isFiltered = MatchTrigger(lowered) ~= nil
            end
            if not isFiltered then
                return 
            end
        end
        local processed = matchEnd ~= nil
        local cleaned = ""
        if processed then
            cleaned = CleanAnswer(result, matchEnd)
        end
        if processed then
            seenCodes.awaiting = true
            seenCodes.awaitingAnswer = false
            if cleaned == "" then
                if lowerText == "gui" then return end
                logLine("Trigger found! Waiting for answer...", Color3.fromRGB(255, 200, 100))
                seenCodes.awaitingAnswer = true
                return 
            end
            local mathResult = evalMath(cleaned)
            if mathResult then
                logLine("[SYSTEM] Solved: " .. cleaned .. " = " .. mathResult, Color3.fromRGB(100, 255, 150))
                sendChat(mathResult)
                seenCodes.awaiting = false
                seenCodes.awaitingAnswer = false
                return 
            end
            pushWords(cleaned, seenCodes.wordLimit)
            return 
        end
        if seenCodes.awaitingAnswer and seenCodes.awaiting then
            local mathValue = evalMath(result)
            if mathValue then
                logLine("[SYSTEM] Solved: " .. result .. " = " .. mathValue, Color3.fromRGB(100, 255, 150))
                sendChat(mathValue)
                seenCodes.awaiting = false
                seenCodes.awaitingAnswer = false
                return 
            end
            pushWords(result, seenCodes.wordLimit)
            return 
        end
        if MentionTrigger(result) and seenCodes.logAll then
            logLine("[NO TRIGGER] " .. result, Color3.fromRGB(255, 170, 90))
        elseif seenCodes.logAll then
            logLine(result, Color3.fromRGB(150, 180, 220))
        end
    end
    local mt = setmetatable({
    }, {
        __mode = "k",
    })
    local function watchLabel(arg)
        if not arg:IsA("TextLabel") and not arg:IsA("TextButton") then
            return 
        end
        if arg:IsDescendantOf(absoluteSize) then
            return 
        end
        local text = arg.Text
        if text == nil or text == "" then
            return 
        end
        if arg:FindFirstAncestor("Chat") or arg:FindFirstAncestor("ChatWindow") or arg:FindFirstAncestor("MessageLog") then
            return 
        end
        local parent = arg.Parent
        if parent and parent.Name == "ChatWindow" then
            return 
        end
        local result = stripHtml(text)
        local str = string.lower(result)
        local find = ""
        if parent then
            find = string.lower(parent.Name)
        end
        local name = arg:FindFirstAncestorOfClass("BillboardGui")
        local billboardName = ""
        if name then
            billboardName = string.lower(name.Name)
        end
        for key, val in ipairs({
            "sold",
            "invalid",
            "failed",
            "expired",
            "already",
            "your fuse",
            "rolled",
            "1 in",
            "spawned!",
            "snap!",
            "press e",
        }) do
            if string.find(str, val, 1, true) then
                return 
            end
        end
        local lower = string.match(result, "^%s*([%w_]+)%s*:")
        if lower then
            local lowered = string.lower(lower)
            if lowered ~= "jumpscare" and lowered ~= "devfreez" and lowered ~= "system" and lowered ~= "admin" and lowered ~= "server" then
                return 
            end
        end
        local flag = false
        if string.match(str, "^%s*[Jj]ump[Ss]care%s*:") or string.match(str, "^%s*[Dd]ev[Ff]reez%s*:") then
            flag = true
        elseif string.find(find, "jumpscare", 1, true) or string.find(find, "devfreez", 1, true) or string.find(billboardName, "jumpscare", 1, true) or string.find(billboardName, "devfreez", 1, true) then
            flag = true
        elseif string.find(str, "admin abuse", 1, true) and (string.find(find, "system", 1, true) or string.find(billboardName, "system", 1, true) or string.match(result, "^[%[]*[Ss]ystem")) then
            flag = true
        end
        if flag then
            local defaultSrc = "GLOBAL"
            if string.find(str, "jumpscare", 1, true) or string.find(find, "jumpscare", 1, true) or string.find(billboardName, "jumpscare", 1, true) then
                defaultSrc = "Jumpscare"
            end
            if string.find(str, "devfreez", 1, true) or string.find(find, "devfreez", 1, true) or string.find(billboardName, "devfreez", 1, true) then
                defaultSrc = "DEVFREEZ"
            end
            logMessage(text, defaultSrc)
            return 
        end
        if MatchTrigger(str) then
            local flag = false
            local prefix = string.match(result, "([%w_]+):%s")
            if prefix and HSN.Players:FindFirstChild(prefix) then
                flag = true
            end
            if not flag then
                logMessage(text, "GUI")
            end
            return
        end
    end
    local function connect(arg)
        if mt[arg] then
            return 
        end
        mt[arg] = true
        local ok = pcall(function()
            arg:GetPropertyChangedSignal("Text"):Connect(function()
                if seenCodes.enabled then
                    watchLabel(arg)
                end
            end)
        end)
        if not ok then
            pcall(function()
                arg.Changed:Connect(function(value)
                    if value == "Text" and seenCodes.enabled then
                        watchLabel(arg)
                    end
                end)
            end)
        end
    end
    local chatConns = {
    }
    local scanGeneration = 0
    local function clearChatConns()
        for key, val in ipairs(chatConns) do
            pcall(function()
                val:Disconnect()
            end)
        end
        chatConns = {
        }
    end
    local function connectDescendants(root, generation)
        if not root then
            return
        end
        -- Walking every GUI synchronously can lock the client for tens of
        -- seconds. Scan only chat UI roots and yield between small batches.
        task.spawn(function()
            local ok, descendants = pcall(function()
                return root:GetDescendants()
            end)
            if not ok or not descendants then
                return
            end
            for index, item in ipairs(descendants) do
                if generation ~= scanGeneration or not seenCodes.enabled then
                    return
                end
                if index % 100 == 0 then
                    task.wait()
                end
                pcall(function()
                    if item:IsA("TextLabel") or item:IsA("TextButton") then
                        connect(item)
                        watchLabel(item)
                    end
                end)
            end
        end)
    end
    local function reconnectAll()
        scanGeneration = scanGeneration + 1
        local generation = scanGeneration
        clearChatConns()
        local tbl = {
        }
        local ok, playerGui = pcall(function()
            return LocalPlayer:FindFirstChild("PlayerGui")
        end)
        if ok and playerGui then
            -- Some games render code announcements in their own ScreenGui, outside chat.
            -- The watcher only accepts an explicit USE CODE trigger from these labels.
            tbl[#tbl + 1] = playerGui
        end
        if CoreGui then
            local robloxGui = CoreGui:FindFirstChild("RobloxGui")
            local chatRoot = robloxGui and (robloxGui:FindFirstChild("Chat") or robloxGui:FindFirstChild("BubbleChat"))
            if chatRoot then
                tbl[#tbl + 1] = chatRoot
            end
        end
        pcall(function()
            local result = game:GetService("TextChatService")
            if result and result.MessageReceived then
                chatConns[#chatConns + 1] = result.MessageReceived:Connect(function(arg)
                    pcall(function()
                        if not seenCodes.enabled then
                            return
                        end
                        local flag = arg and arg.Text
                        if typeof(flag) ~= "string" or flag == "" then
                            return 
                        end
                        local str = "SYSTEM"
                        pcall(function()
                            if arg.TextSource and arg.TextSource.Name then
                                str = tostring(arg.TextSource.Name)
                            end
                        end)
                        logMessage(flag, str)
                    end)
                end)
            end
        end)
        for key, val in ipairs(tbl) do
            pcall(function()
                chatConns[#chatConns + 1] = val.DescendantAdded:Connect(function(arg)
                    task.spawn(function()
                        pcall(function()
                            if arg:IsA("TextLabel") or arg:IsA("TextButton") then
                                connect(arg)
                                watchLabel(arg)
                            end
                        end)
                    end)
                end)
            end)
            connectDescendants(val, generation)
        end
    end
    local notifHooked = false
    local netHooked = false
    local function toastSuccess(arg)
        setSniperResult(true, seenCodes.lastCode ~= "" and seenCodes.lastCode or arg)
        local lastcode = seenCodes.lastCode
        if lastcode ~= "" then
            logLine("SUCCESS: \"" .. lastcode .. "\"", Color3.fromRGB(0, 255, 100))
        else
            logLine("SUCCESS: \"" .. arg .. "\"", Color3.fromRGB(0, 255, 100))
        end
    end
    local function hookNotifications()
        if notifHooked then
            return 
        end
        notifHooked = true
        if not hookFn then
            return 
        end
        local setcore = HSN.StarterGui.SetCore
        pcall(function()
            hookFn(HSN.StarterGui.SetCore, function(arg, ...)
                local tbl = table.pack(...)
                pcall(function()
                    local val = tbl
                    local method = val[1]
                    local text = val[2]
                    if typeof(text) ~= "table" then
                        return 
                    end
                    local flag = text.Text or text.Message or ""
                    if typeof(flag) ~= "string" or flag == "" then
                        return 
                    end
                    local str = string.lower(flag)
                    local isSuccess = string.find(str, "you got", 1, true) or string.find(str, "success", 1, true) or string.find(str, "redeemed", 1, true)
                    if method == "SendNotification" then
                        if isSuccess then
                            toastSuccess(flag)
                        else
                            logMessage(flag, text.Title or "SYSTEM")
                        end
                    elseif method == "ChatMakeSystemMessage" then
                        if isSuccess then
                            toastSuccess(flag)
                        else
                            logMessage(flag, "SYSTEM")
                        end
                    end
                end)
                return setcore(arg, ...)
            end)
        end)
    end
    local function getFuncName(arg)
        if arg == nil then
            return ""
        end
        local str = ""
        pcall(function()
            if debug and debug.info then
                local info = debug.info(arg, "s")
                if typeof(info) == "string" then
                    str = info
                end
            end
        end)
        if str ~= "" then
            return str
        end
        if name then
            pcall(function()
                local result = name(arg)
                if result and result.Name then
                    str = tostring(result.Name)
                end
            end)
        end
        return str
    end
    local function hookNet()
        if netHooked or not connFn then
            return 
        end
        netHooked = true
        task.spawn(function()
            pcall(function()
                local result = HSN.ReplicatedStorage:FindFirstChild("Packages")
                local flag = result and result:FindFirstChild("Net")
                if not flag then
                    return 
                end
                local descendants = flag:GetDescendants()
                for key, val in ipairs(descendants) do
                    if key % 100 == 0 then
                        task.wait()
                    end
                    if not seenCodes.enabled then
                        return
                    end
                    if val:IsA("RemoteEvent") then
                        local ok, err = pcall(function()
                            return connFn(val.OnClientEvent)
                        end)
                        if ok and err then
                            for key, entry in ipairs(err) do
                                local result = getFuncName(entry.Function)
                                if string.find(string.lower(result), "notificationcontroller", 1, true) then
                                    logLine("Hooked NotificationController!", Color3.fromRGB(100, 255, 150))
                                    pcall(function()
                                        val.OnClientEvent:Connect(function(...)
                                            local tbl = table.pack(...)
                                            for val = 1, tbl.n do
                                                local text = tbl[val]
                                                local str = ""
                                                local source = "SYSTEM"
                                                if typeof(text) == "string" then
                                                    str = text
                                                elseif typeof(text) == "table" then
                                                    str = text.Text or text.Message or text.Content or text.text or ""
                                                    source = text.Sender or text.SenderName or text.Name or "SYSTEM"
                                                end
                                                if typeof(str) == "string" and str ~= "" then
                                                    local find = string.lower(str)
                                                    if string.find(find, "you got", 1, true) or string.find(find, "success", 1, true) or string.find(find, "redeemed", 1, true) then
                                                        toastSuccess(str)
                                                    else
                                                        logMessage(str, source)
                                                    end
                                                end
                                            end
                                        end)
                                    end)
                                    return 
                                end
                            end
                        end
                    end
                end
            end)
        end)
    end
    function setCodes(arg)
        seenCodes.enabled = arg == true
        if seenCodes.enabled then
            hookNotifications()
            hookNet()
            reconnectAll()
            refreshSniperHud("LISTENING")
            logLine("Code Sniper: ON", Color3.fromRGB(100, 255, 150))
        else
            scanGeneration = scanGeneration + 1
            clearChatConns()
            refreshSniperHud("OFF")
            logLine("Code Sniper: OFF", Color3.fromRGB(255, 200, 100))
        end
    end
    local tacoOn = false
    local tacoTask = nil
    local tacoGen = 0
    local tacoMethod = SettingsStore.taco_method or "Instant"
    function setTacoMethod(name)
        tacoMethod = tostring(name or "Instant")
        SetSetting("taco_method", tacoMethod)
        logLine("Taco method: " .. tacoMethod, Color3.fromRGB(200, 220, 255))
    end
    function GetTacoMethod()
        return tacoMethod
    end
    local function findTaco()
        local ok, err = pcall(function()
            return Workspace:FindFirstChild("Taco")
        end)
        if ok and err and (err:IsA("Folder") or err:IsA("Model")) then
            local passed, errMsg = pcall(function()
                return err:GetDescendants()
            end)
            if passed and errMsg then
                for key, val in ipairs(errMsg) do
                    if val:IsA("BasePart") then
                        return val
                    end
                end
            end
        end
        local done, failMsg = pcall(function()
            return Workspace:GetChildren()
        end)
        if done and failMsg then
            for key, val in ipairs(failMsg) do
                if val:IsA("BasePart") and val.Name == "Taco" then
                    return val
                end
            end
        end
        return nil
    end
    local function goToTaco(arg)
        local character = LocalPlayer.Character
        if not character then
            return false
        end
        local result = character:FindFirstChild("HumanoidRootPart")
        if not result then
            return false
        end
        pcall(function()
            result.CFrame = CFrame.new(arg.Position.X, result.Position.Y, arg.Position.Z)
        end)
        task.wait(0.1)
        if touchFn then
            pcall(function()
                touchFn(result, arg, 0)
                task.wait(0.05)
                touchFn(result, arg, 1)
            end)
        end
        local holdDuration = arg:FindFirstChildWhichIsA("ProximityPrompt", true)
        if holdDuration then
            pcall(function()
                holdDuration:InputHoldBegin()
                task.wait((holdDuration.HoldDuration or 0) + 0.1)
                holdDuration:InputHoldEnd()
            end)
        end
        return true
    end
    local tacoCache, tacoCacheAt = nil, 0
    local function findTacos()
        local now = os.clock()
        if tacoCache and (now - tacoCacheAt) < 1 then
            return tacoCache
        end
        local list = {
        }
        pcall(function()
            for _, val in ipairs(Workspace:GetDescendants()) do
                if val:IsA("BasePart") then
                    local nm = string.lower(tostring(val.Name or ""))
                    if string.find(nm, "taco", 1, true) then
                        list[#list + 1] = val
                    end
                end
            end
        end)
        tacoCache, tacoCacheAt = list, now
        return list
    end
    local function magnetTaco(arg)
        local character = LocalPlayer.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not root then
            return false
        end
        local list = findTacos()
        if #list == 0 then
            if arg then
                list = {
                    arg,
                }
            else
                return false
            end
        end
        for index, part in ipairs(list) do
            pcall(function()
                if not part.Anchored then
                    part:SetNetworkOwner(LocalPlayer)
                end
            end)
            local spot = root.Position + Vector3.new(((index % 3) - 1) * 1.7, 0.9, 0)
            pcall(function()
                part.CFrame = CFrame.new(spot)
                part.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                part.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
            end)
            pcall(HisannoPickup, spot, 16)
        end
        task.wait(0.05)
        for _, part in ipairs(list) do
            pcall(HisannoPickup, part.Position, 18)
        end
        pcall(HisannoPickup, root.Position, 20)
        return true
    end
    local function runTaco(arg)
        if tacoMethod == "Speed Up" then
            local character = LocalPlayer.Character
            local hum = character and character:FindFirstChildOfClass("Humanoid")
            local result = character and character:FindFirstChild("HumanoidRootPart")
            if not hum or not result then
                return false
            end
            local oldSpeed = hum.WalkSpeed
            pcall(function()
                hum.WalkSpeed = math.max(oldSpeed, 55)
            end)
            for _ = 1, 24 do
                if not tacoOn then
                    break
                end
                if (result.Position - arg.Position).Magnitude <= 7 then
                    break
                end
                pcall(function()
                    hum:MoveTo(arg.Position)
                end)
                task.wait(0.15)
            end
            pcall(function()
                hum.WalkSpeed = oldSpeed
            end)
            pcall(HisannoPickup, arg.Position, 14)
            return true
        elseif tacoMethod == "Insta H" then
            return magnetTaco(arg)
        end
        return goToTaco(arg)
    end
    function setTaco(arg)
        tacoOn = arg == true
        if tacoOn then
            if not tacoTask then
                tacoGen = tacoGen + 1
                local val = tacoGen
                tacoTask = task.spawn(function()
                    while tacoOn and val == tacoGen do
                        local result = findTaco()
                        if result then
                            pcall(runTaco, result)
                            task.wait(0.35)
                        else
                            task.wait(0.8)
                        end
                    end
                    if val == tacoGen then
                        tacoTask = nil
                    end
                end)
            end
            logLine("Auto Taco: ON", Color3.fromRGB(100, 255, 150))
        else
            logLine("Auto Taco: OFF", Color3.fromRGB(255, 200, 100))
        end
    end
    local fuseOn = false
    local fuseTask = nil
    local fuseGen = 0
    local fuseBusy = false
    formatNumber = 30000000
    do
        local maxIncome = tonumber(SettingsStore.max_income or "")
        if maxIncome then
            formatNumber = maxIncome
        end
    end
    rarityList = {
        {
            Name = "Common",
            On = false,
        },
        {
            Name = "Rare",
            On = false,
        },
        {
            Name = "Epic",
            On = false,
        },
        {
            Name = "Legendary",
            On = false,
        },
        {
            Name = "Mythic",
            On = false,
        },
        {
            Name = "Brainrot God",
            On = false,
        },
        {
            Name = "Secret",
            On = true,
        },
    }
    local rarityMap = {
    }
    for key, val in ipairs(rarityList) do
        rarityMap[val.Name] = val
    end
    local function parseMoney(arg)
        if typeof(arg) ~= "string" then
            return nil
        end
        local str = string.gsub(arg, ",", "")
        local numPart, val = string.match(str, "%$([%d%.]+)([KkMmBbTt]?)")
        if not numPart then
            return nil
        end
        local num = 1
        local suffix = string.upper(val or "")
        if suffix == "K" then
            num = 1000
        elseif suffix == "M" then
            num = 1000000
        elseif suffix == "B" then
            num = 1000000000
        elseif suffix == "T" then
            num = 1000000000000
        end
        return (tonumber(numPart) or 0) * num
    end
    local function lookupIncome(arg)
        local result = LocalPlayer:FindFirstChild("PlayerGui")
        local flag = result and result:FindFirstChild("Index")
        local indexGui = flag and flag:FindFirstChild("Index")
        local contentGui = indexGui and indexGui:FindFirstChild("Content")
        local holderGui = contentGui and contentGui:FindFirstChild("Holder")
        local listGui = holderGui and holderGui:FindFirstChild("List")
        local namedChild = listGui and listGui:FindFirstChild(arg)
        local text = namedChild and namedChild:FindFirstChild("IncomeLabel")
        if not text then
            return nil
        end
        local ok, err = pcall(function()
            return text:IsA("TextLabel")
        end)
        if not (ok and err) then
            return nil
        end
        return parseMoney(text.Text)
    end
    local function getAttribute(arg)
        local result = lookupIncome(arg.Name)
        if result then
            return result
        end
        if getItemIncome then
            local ok, err = pcall(function()
                return getItemIncome.GetItemIncome(arg.Value, arg:GetAttribute("Mutation"), arg:GetAttribute("Traits"))
            end)
            if ok and typeof(err) == "number" then
                return err
            end
        end
        return nil
    end
    local function isEquipped(arg)
        if not getItemIncome then
            return false
        end
        local ok, err = pcall(function()
            return getItemIncome.GetAnimal(arg.Value)
        end)
        if not ok or not err then
            return false
        end
        local val = nil
        pcall(function()
            val = err:GetAttribute("Rarity")
        end)
        if val == nil then
            return false
        end
        local on = rarityMap[val]
        return on ~= nil and on.On == true
    end
    local function collectInventory()
        local tbl = {
        }
        local ok, err = pcall(function()
            return LocalPlayer:FindFirstChild("Inventory")
        end)
        if not ok or not err then
            return tbl
        end
        local passed, errMsg = pcall(function()
            return err:GetChildren()
        end)
        if not passed or not errMsg then
            return tbl
        end
        for key, val in ipairs(errMsg) do
            local flag = false
            local isString = false
            pcall(function()
                isString = val:IsA("StringValue")
            end)
            if isString then
                local limited = nil
                pcall(function()
                    limited = val:GetAttribute("Limited")
                end)
                if limited ~= true then
                    local equipped = nil
                    pcall(function()
                        equipped = val:GetAttribute("Equipped")
                    end)
                    if equipped then
                        flag = false
                    else
                        flag = isEquipped(val)
                    end
                end
            end
            if flag then
                local result = getAttribute(val)
                local hasIncome = result ~= nil
                local overLimit = false
                if formatNumber > 0 and not hasIncome then
                    overLimit = true
                elseif formatNumber > 0 and hasIncome and result > formatNumber then
                    overLimit = true
                end
                if not overLimit then
                    table.insert(tbl, {
                        item = val,
                        income = hasIncome and result or math.huge,
                        known = hasIncome,
                    })
                end
            end
        end
        table.sort(tbl, function(arg, income)
            return arg.income < income.income
        end)
        return tbl
    end
    function setFuse(arg)
        fuseOn = arg == true
        if fuseOn then
            if not fuseTask then
                fuseGen = fuseGen + 1
                local val = fuseGen
                fuseTask = task.spawn(function()
                    while fuseOn and val == fuseGen do
                        task.wait(1)
                        if fuseOn and not fuseBusy then
                            fuseBusy = true
                            local limited = nil
                            pcall(function()
                                limited = LocalPlayer:GetAttribute("FuseEnds")
                            end)
                            local equipped = nil
                            pcall(function()
                                equipped = Workspace:GetServerTimeNow()
                            end)
                            if typeof(limited) == "number" and equipped ~= nil and limited - equipped - 1 <= 0 then
                                pcall(function()
                                    if fuseClaim then
                                        fuseClaim:InvokeServer()
                                    end
                                end)
                                logLine("[FUSE] Claiming result...", Color3.fromRGB(255, 200, 100))
                                task.wait(2)
                            end
                            if typeof(limited) ~= "number" then
                                local result = collectInventory()
                                local num = 4
                                if maxSlots and typeof(maxSlots.MaxSlots) == "number" then
                                    num = maxSlots.MaxSlots
                                end
                                if #result >= num then
                                    local tbl = {
                                    }
                                    for val = 1, num do
                                        tbl[#tbl + 1] = result[val].item.Name
                                    end
                                    logLine(string.format("ELIGIBLE %d | fusing %d lowest", #result, num), Color3.fromRGB(100, 200, 255))
                                    pcall(function()
                                        if fuseStart then
                                            fuseStart:InvokeServer(tbl)
                                        end
                                    end)
                                    task.wait(3)
                                else
                                    task.wait(3)
                                end
                            end
                            fuseBusy = false
                        end
                    end
                    if val == fuseGen then
                        fuseTask = nil
                    end
                end)
            end
            logLine("Auto Fuse: ON", Color3.fromRGB(100, 255, 150))
        else
            logLine("Auto Fuse: OFF", Color3.fromRGB(255, 200, 100))
            fuseBusy = false
        end
    end
    defaultOn = function()
        return tacoOn
    end
    newToggle = function()
        return fuseOn
    end
    if GetBool("sniper", false) then
        pcall(setCodes, true)
    end
    if GetBool("auto_taco", false) then
        pcall(setTaco, true)
    end
    if GetBool("auto_fuse", false) then
        pcall(setFuse, true)
    end
    cleanupCodes = function()
        tacoOn = false
        fuseOn = false
        fuseBusy = false
        seenCodes.enabled = false
        clearChatConns()
    end
    palettes = {
        {
            Name = "Aurora",
            A = Color3.fromRGB(130, 245, 255),
            B = Color3.fromRGB(195, 165, 255),
        },
        {
            Name = "Sunset",
            A = Color3.fromRGB(255, 170, 130),
            B = Color3.fromRGB(255, 110, 180),
        },
        {
            Name = "Emerald",
            A = Color3.fromRGB(100, 245, 150),
            B = Color3.fromRGB(205, 255, 145),
        },
        {
            Name = "Gold",
            A = Color3.fromRGB(255, 228, 115),
            B = Color3.fromRGB(255, 175, 70),
        },
        {
            Name = "Cherry",
            A = Color3.fromRGB(255, 140, 190),
            B = Color3.fromRGB(255, 212, 230),
        },
        {
            Name = "Ice",
            A = Color3.fromRGB(170, 218, 255),
            B = Color3.fromRGB(240, 250, 255),
        },
    }
    paletteIndex = 1
    do
        local paletteChoice = tonumber(SettingsStore.nick_palette or "1") or 1
        paletteChoice = math.floor(paletteChoice)
        if paletteChoice < 1 or paletteChoice > #palettes then
            paletteChoice = 1
        end
        paletteIndex = paletteChoice
    end
    local function teardownRoot()
        if root.conn then
            pcall(function()
                root.conn:Disconnect()
            end)
            root.conn = nil
        end
        if root.root then
            pcall(function()
                root.root:Destroy()
            end)
            root.root = nil
        end
        root.channel = nil
        root.nick = nil
    end
    local function grad(arg, colors, speed, transparency)
        local tbl = {
        }
        for key, val in ipairs(colors) do
            tbl[key] = ColorSequenceKeypoint.new((key - 1) / (#colors - 1), val)
        end
        local gradient = New("UIGradient", {
            Color = ColorSequence.new(tbl),
            Offset = Vector2.new(-1, 0),
            Parent = arg,
        })
        if transparency then
            gradient.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, transparency[1]),
                NumberSequenceKeypoint.new(0.5, transparency[2]),
                NumberSequenceKeypoint.new(1, transparency[1]),
            })
        end
        return {
            Grad = gradient,
            Speed = speed or 0.3,
            Lbl = arg,
        }
    end
    local function updateOverhead()
        teardownRoot()
        if not GetBool("overhead", true) then
            return 
        end
        local character = LocalPlayer.Character
        if not character then
            return 
        end
        local flag = character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
        if not flag then
            return 
        end
        local billboard = New("BillboardGui", {
            Name = "HisannoOverhead",
            Size = UDim2.new(10, 0, 0.9, 0),
            StudsOffset = Vector3.new(0, 3.1, 0),
            MaxDistance = 110,
            AlwaysOnTop = false,
            Adornee = flag,
            Parent = flag,
        })
        local label = NewLabel(Config.Discord, {
            Name = "Channel",
            Position = UDim2.new(0, 0, 0, 0),
            Size = UDim2.new(1, 0, 1, 0),
            Font = Fonts.Bold,
            TextSize = 17,
            TextScaled = true,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = Color3.fromRGB(10, 10, 14),
            TextStrokeTransparency = 0.5,
            Parent = billboard,
        })
        local shine = New("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 160, 180)),
                ColorSequenceKeypoint.new(0.34, Color3.fromRGB(255, 255, 255)),
                ColorSequenceKeypoint.new(0.46, Color3.fromRGB(255, 255, 255)),
                ColorSequenceKeypoint.new(0.66, Color3.fromRGB(150, 160, 180)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 160, 180)),
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.35),
                NumberSequenceKeypoint.new(0.34, 0),
                NumberSequenceKeypoint.new(0.46, 0),
                NumberSequenceKeypoint.new(0.66, 0.35),
                NumberSequenceKeypoint.new(1, 0.35),
            }),
            Rotation = 0,
            Parent = label,
        })
        local result = {
            Lbl = label,
        }
        root.root = billboard
        root.channel = label
        root.nick = nil
        local clock = os.clock()
        local ok = pcall(function()
            root.conn = track(HSN.RunService.RenderStepped:Connect(function()
                local num = os.clock() - clock
                pcall(function()
                    local sweep = (num % 2.4) / 2.4
                    shine.Offset = UDim2.new(-1 + sweep * 2, 0, 0, 0)
                    label.TextColor3 = Color3.fromRGB(255, 255, 255)
                    label.TextStrokeTransparency = 0.55
                    label.TextTransparency = 0
                end)
            end))
        end)
        if not ok then
            root.conn = nil
        end
    end
    cnOn = GetBool("custom_nick_on", false)
    cnTxt = SettingsStore.custom_nick or ""
    applyCustNick = function()
        pcall(function()
            if not root.nick then
                return
            end
            if cnOn and cnTxt ~= "" then
                root.nick.Text = cnTxt
            else
                root.nick.Text = LocalPlayer.DisplayName or LocalPlayer.Name or "Player"
            end
        end)
    end
    reapplyTheme = function()
        local oOk, oErr = pcall(updateOverhead)
        if not oOk then
            print("OVERHEAD_ERR", tostring(oErr))
        end
        pcall(applyCustNick)
    end
    cleanupCore = teardownRoot
end
local frame = New("Frame", {
    Name = "Window",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(LayoutWide.W, LayoutWide.H),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Visible = false,
    Parent = absoluteSize,
})
AddCorner(22, frame)
local frameStroke = AddStroke(Palette.Accent, 1, 0.72, frame)
if frameStroke then
    frameStroke.Thickness = 1
end
New("Frame", {
    Name = "TopGloss",
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.9,
    BorderSizePixel = 0,
    Position = UDim2.new(0, 14, 0, 0),
    Size = UDim2.new(1, -28, 0, 1),
    Parent = frame,
})
New("UIGradient", {
    Name = "MenuGradient",
    Rotation = 90,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(10, 10, 13)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 30, 38)),
    }),
    Parent = frame,
})

local menuBgImage = resolveImage(Config.ImageFiles.MenuBackground, nil)
if menuBgImage then
    NewImage(menuBgImage, {
        Name = "MenuBackground",
        Size = UDim2.fromScale(1, 1),
        ScaleType = Enum.ScaleType.Crop,
        ImageTransparency = 0.28,
        ZIndex = 0,
        Parent = frame,
    })
end
-- the dark plate is created whether or not the picture arrived, so the window
-- is never a bright picture with nothing on it
New("Frame", {
    Name = "MenuShade",
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.new(0.027, 0.027, 0.043),
    BackgroundTransparency = menuBgImage and 0.58 or 0.02,
    BorderSizePixel = 0,
    ZIndex = 0,
    Parent = frame,
})
local scale = New("UIScale", {
    Scale = 1,
    Parent = frame,
})
local uiScale = 1
local arg = New("Frame", {
    Name = "Sidebar",
    BackgroundColor3 = Palette.Panel,
    BackgroundTransparency = 0.28,
    BorderSizePixel = 0,
    ZIndex = 2,
    Parent = frame,
})
AddGradient(arg)
AddCorner(17, arg)
AddStroke(Palette.Edge, 1, 0.5, arg)
local visible = New("Frame", {
    Name = "Logo",
    Position = UDim2.fromOffset(12, 10),
    Size = UDim2.fromOffset(56, 56),
    BackgroundColor3 = Palette.Panel3,
    BorderSizePixel = 0,
    Parent = arg,
})
AddCorner(15, visible)
AddStroke(Palette.Edge, 1, 0.5, visible)
if brandImages.Logo then
    NewImage(brandImages.Logo, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.78, 0.78),
        Parent = visible,
    })
else
    NewLabel("H", {
        Size = UDim2.fromScale(1, 1),
        Font = Fonts.Black,
        TextSize = FontSizes.Mega,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = visible,
    })
end
local brand = NewLabel("HISANNO", {
    Name = "Brand",
    Position = UDim2.fromOffset(78, 13),
    Size = UDim2.new(1, -90, 0, 26),
    Font = Fonts.Bold,
    TextSize = FontSizes.H3 + 8,
    TextColor3 = Palette.Text,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    Parent = arg,
})
local label = NewLabel(string.upper(fn()), {
    Name = "PlaceName",
    Position = UDim2.fromOffset(78, 41),
    Size = UDim2.new(1, -90, 0, 18),
    Font = Fonts.Medium,
    TextSize = FontSizes.Body,
    TextColor3 = Palette.Muted,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    Parent = arg,
})
local scroll = New("ScrollingFrame", {
    Name = "Nav",
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 2,
    ScrollBarImageColor3 = Palette.Accent,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.XY,
    Parent = arg,
})
HSN.listLayout = New("UIListLayout", {
    Padding = UDim.new(0, 5),
    SortOrder = Enum.SortOrder.LayoutOrder,
    VerticalAlignment = Enum.VerticalAlignment.Top,
    Parent = scroll,
})
HSN.navItems = {
}
HSN.home = {
}
local pageName = "Home"
local gotoPage
local setMode
local relayout
local layoutChildren
local makeDraggable
local function setNavActive(arg, on)
    local val = HSN.navItems[arg]
    if not val then
        return 
    end
    PlayTween(val.Button, TweenFast, {
        BackgroundTransparency = on and 0.2 or 1,
    })
    PlayTween(val.Stroke, TweenFast, {
        Transparency = 1,
    })
    if val.Marker then
        PlayTween(val.Marker, TweenFast, {
            BackgroundTransparency = on and 0 or 1,
        })
    end
    val.Label.TextColor3 = on and Palette.Text or Palette.Muted
    -- Icon may be an ImageLabel, a TextLabel, or a native Frame drawing.
    -- Never tween ImageColor3 blindly: Roblox throws on Frame fallbacks and
    -- aborts menu startup. Update only properties supported by the instance.
    if val.Icon then
        local iconColor = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(214, 216, 226)
        pcall(function()
            if val.Icon:IsA("ImageLabel") or val.Icon:IsA("ImageButton") then
                val.Icon.ImageColor3 = iconColor
            elseif val.Icon:IsA("TextLabel") or val.Icon:IsA("TextButton") then
                val.Icon.TextColor3 = iconColor
            elseif val.Icon:IsA("Frame") then
                for _, child in ipairs(val.Icon:GetDescendants()) do
                    if child:IsA("Frame") then
                        child.BackgroundColor3 = iconColor
                    elseif child:IsA("TextLabel") then
                        child.TextColor3 = iconColor
                    end
                end
            end
        end)
    end
end
local function navCaption(caption, order)
    NewLabel(string.upper(caption), {
        Name = "Caption",
        Position = UDim2.new(0, 16, 0, 0),
        Size = UDim2.new(1, -20, 0, 17),
        Font = Fonts.Bold,
        TextSize = FontSizes.Caption,
        TextColor3 = Palette.Dim,
        TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = order,
        Parent = scroll,
    })
end
for key, val in ipairs(tbl) do
    -- Capture this iteration's page name for the event connections below.
    -- Without a per-iteration local, every sidebar closure can point at the
    -- final loop value (Settings), opening the wrong page/blank content.
    local pageKey = val
    if val == "Home" then
        navCaption("Main", key - 0.8)
    elseif val == "Server" then
        navCaption("Tools", key - 0.8)
    elseif val == "Settings" then
        navCaption("App", key - 0.8)
    end
    local btn = New("TextButton", {
        Name = val,
        Text = "",
        AutoButtonColor = false,
        BackgroundColor3 = Palette.Panel2,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, -8, 0, 40),
        LayoutOrder = key,
        Parent = scroll,
    })
    AddCorner(9, btn)
    local marker = New("Frame", {
        Name = "Marker",
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.fromOffset(3, 18),
        BackgroundTransparency = 1,
        Parent = btn,
    })
    AddCorner(2, marker)
    local stroke = AddStroke(Palette.Accent, 1.5, 1, btn)
    local scale = New("UIScale", {
        Scale = 1,
        Parent = btn,
    })
    local icon
    local labelX = 40
    local iconFile = Config.NavIcons and Config.NavIcons[val]
    local iconImage = iconFile and resolveImage(iconFile, nil)
    if iconImage then
        icon = NewImage(iconImage, {
            Name = "SectionIcon",
            Size = UDim2.fromOffset(19, 19),
            Position = UDim2.new(0, 13, 0.5, -9),
            ImageColor3 = Color3.fromRGB(214, 216, 226),
            Parent = btn,
        })
    else
        icon = New("Frame", {
            Name = "FallbackIcon",
            BackgroundColor3 = Palette.Accent,
            BorderSizePixel = 0,
            Size = UDim2.fromOffset(8, 8),
            Position = UDim2.new(0, 18, 0.5, -4),
            Parent = btn,
        })
        AddCorner(4, icon)
    end
    local label = NewLabel(val, {
        Position = UDim2.new(0, labelX, 0, 0),
        Size = UDim2.new(1, -labelX - 10, 1, 0),
        Font = Fonts.Medium,
        TextSize = FontSizes.Body,
        Parent = btn,
    })
    local parent = nil
    HSN.navItems[val] = {
        Button = btn,
        Stroke = stroke,
        Icon = icon,
        Label = label,
        Marker = marker,
        Badge = parent,
        Fallback = false,
        IconId = nil,
    }
    track(btn.MouseEnter:Connect(function()
        if pageName ~= pageKey then
            PlayTween(btn, TweenFast, {
                BackgroundTransparency = 0.25,
            })
        end
    end))
    track(btn.MouseLeave:Connect(function()
        if pageName ~= pageKey then
            PlayTween(btn, TweenFast, {
                BackgroundTransparency = 0.5,
            })
        end
        PlayTween(scale, TweenFast, {
            Scale = 1,
        })
    end))
    track(btn.MouseButton1Down:Connect(function()
        PlayTween(scale, TweenFast, {
            Scale = 0.95,
        })
    end))
    track(btn.MouseButton1Up:Connect(function()
        PlayTween(scale, TweenFast, {
            Scale = 1,
        })
    end))
    track(btn.MouseButton1Click:Connect(function()
        gotoPage(pageKey)
    end))
end
local card = NewCard({
    Name = "Footer",
    Position = UDim2.new(0, 12, 1, -64),
    Size = UDim2.new(1, -24, 0, 54),
    BackgroundColor3 = Palette.Panel2,
    Parent = arg,
}, 12)
local footAvatar = New("Frame", {
    Name = "Avatar",
    Position = UDim2.fromOffset(10, 9),
    Size = UDim2.fromOffset(36, 36),
    BackgroundColor3 = Palette.Panel3,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Parent = card,
})
AddCorner(999, footAvatar)
if brandImages.Mark then
    NewImage(brandImages.Mark, {
        Size = UDim2.fromScale(1, 1),
        Parent = footAvatar,
    })
else
    NewLabel("H", {
        Size = UDim2.fromScale(1, 1),
        Font = Fonts.Black,
        TextSize = FontSizes.H3,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = footAvatar,
    })
end
NewLabel(LocalPlayer and (LocalPlayer.DisplayName or LocalPlayer.Name) or "Player", {
    Name = "Nick",
    Position = UDim2.fromOffset(54, 8),
    Size = UDim2.new(1, -62, 0, 17),
    Font = Fonts.Bold,
    TextSize = FontSizes.Body,
    TextTruncate = Enum.TextTruncate.AtEnd,
    Parent = card,
})
local tag = NewLabel(Config.Discord, {
    Name = "Discord",
    Position = UDim2.fromOffset(54, 27),
    Size = UDim2.new(1, -62, 0, 16),
    Font = Fonts.Medium,
    TextSize = FontSizes.Badge,
    TextColor3 = Palette.Accent2,
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    BorderSizePixel = 0,
    Parent = card,
})
AddTextShine(tag)
local footDiscIcon = resolveImage(Config.PillIcons.discord, nil)
if footDiscIcon then
    NewImage(footDiscIcon, {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(1, -26, 0, 30),
        Size = UDim2.fromOffset(12, 12),
        ImageColor3 = Palette.Accent,
        Parent = card,
    })
end
local mouseEnter = New("Frame", {
    Name = "TopBar",
    BackgroundColor3 = Palette.Panel,
    BorderSizePixel = 0,
    Parent = frame,
})
AddGradient(mouseEnter)
AddCorner(16, mouseEnter)
AddStroke(Palette.Edge, 1, 0.5, mouseEnter)
local text = NewLabel("Home", {
    Name = "Title",
    Position = UDim2.new(0, 16, 0, 0),
    Size = UDim2.new(0, 0, 1, 0),
    Visible = false,
    Font = Fonts.Bold,
    TextSize = FontSizes.H1,
    Parent = mouseEnter,
})
HSN.dragHint = NewLabel("", {
    Position = UDim2.new(1, -250, 0, 0),
    Size = UDim2.new(0, 40, 1, 0),
    TextSize = FontSizes.Small,
    TextColor3 = Palette.Dim,
    TextXAlignment = Enum.TextXAlignment.Right,
    Visible = false,
    Parent = mouseEnter,
})
local topPills = New("Frame", {
    Name = "Pills",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0, 0),
    Position = UDim2.new(0, 12, 0.5, -14),
    Size = UDim2.fromOffset(244, 28),
    Parent = mouseEnter,
})
New("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 6),
    VerticalAlignment = Enum.VerticalAlignment.Center,
    HorizontalAlignment = Enum.HorizontalAlignment.Left,
    SortOrder = Enum.SortOrder.LayoutOrder,
    Parent = topPills,
})
local function addPill(text, width, accent, order, iconName)
    local box = New("Frame", {
        Name = "Pill_" .. text,
        Size = UDim2.fromOffset(width, 28),
        BackgroundColor3 = accent and Palette.Accent or Palette.Panel2,
        BackgroundTransparency = accent and 0 or 0.35,
        BorderSizePixel = 0,
        LayoutOrder = order,
        Parent = topPills,
    })
    AddCorner(10, box)
    local stroke = AddStroke(Palette.Edge, 1, accent and 1 or 0.55, box)
    local iconImg = nil
    if iconName then
        local src = resolveImage(iconName, nil)
        if src then
            iconImg = NewImage(src, {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 9, 0.5, 0),
                Size = UDim2.fromOffset(13, 13),
                ImageColor3 = accent and Color3.fromRGB(255, 255, 255) or Palette.Muted,
                Parent = box,
            })
        else
            iconImg = New("Frame", {
                Name = "PillIconFallback",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 9, 0.5, 0),
                Size = UDim2.fromOffset(13, 13),
                Parent = box,
            })
            local iconColor = accent and Color3.new(1, 1, 1) or Palette.Muted
            local circle = New("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 1,
                BorderColor3 = iconColor,
                Size = UDim2.fromScale(1, 1),
                Parent = iconImg,
            })
            AddCorner(7, circle)
            if string.find(iconName, "globe", 1, true) then
                New("Frame", {
                    BackgroundColor3 = iconColor,
                    BorderSizePixel = 0,
                    Position = UDim2.new(0.5, -0.5, 0, 1),
                    Size = UDim2.new(0, 1, 1, -2),
                    Parent = iconImg,
                })
                New("Frame", {
                    BackgroundColor3 = iconColor,
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, 1, 0.5, -0.5),
                    Size = UDim2.new(1, -2, 0, 1),
                    Parent = iconImg,
                })
            else
                New("Frame", {
                    BackgroundColor3 = iconColor,
                    BorderSizePixel = 0,
                    Position = UDim2.new(0.5, -0.5, 0, 3),
                    Size = UDim2.new(0, 1, 0, 4),
                    Parent = iconImg,
                })
                New("Frame", {
                    BackgroundColor3 = iconColor,
                    BorderSizePixel = 0,
                    Position = UDim2.new(0.5, -0.5, 0, 6),
                    Size = UDim2.new(0, 4, 0, 1),
                    Parent = iconImg,
                })
            end
        end
    end
    local lbl = NewLabel(text, {
        Position = iconImg and UDim2.new(0, 23, 0, 0) or UDim2.fromOffset(0, 0),
        Size = iconImg and UDim2.new(1, -27, 1, 0) or UDim2.fromScale(1, 1),
        Font = Fonts.Medium,
        TextSize = FontSizes.Caption,
        TextColor3 = accent and Color3.fromRGB(255, 255, 255) or Palette.Muted,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = box,
    })
    return lbl, box, stroke, iconImg
end
local topRight = New("Frame", {
    Name = "TopRight",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -116, 0.5, 0),
    Size = UDim2.fromOffset(148, 28),
    Parent = mouseEnter,
})
New("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 6),
    VerticalAlignment = Enum.VerticalAlignment.Center,
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
    SortOrder = Enum.SortOrder.LayoutOrder,
    Parent = topRight,
})
HSN.searchBox = New("TextBox", {
    Name = "Search",
    Text = "",
    PlaceholderText = "Search",
    Font = Fonts.Medium,
    TextSize = FontSizes.Body,
    TextColor3 = Palette.Text,
    PlaceholderColor3 = Palette.Dim,
    BackgroundColor3 = Palette.Panel2,
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
    ClearTextOnFocus = false,
    Size = UDim2.fromOffset(148, 28),
    LayoutOrder = 1,
    Parent = topRight,
})
AddCorner(9, HSN.searchBox)
AddStroke(Palette.Edge, 1, 0.55, HSN.searchBox)
local searchIcon = resolveImage(Config.PillIcons.search, nil)
if searchIcon then
    NewImage(searchIcon, {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(10, 7),
        Size = UDim2.fromOffset(14, 14),
        ImageColor3 = Palette.Dim,
        Parent = HSN.searchBox,
    })
else
    local magnifier = New("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(10, 6),
        Size = UDim2.fromOffset(15, 15),
        Parent = HSN.searchBox,
    })
    local lens = New("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 1,
        BorderColor3 = Palette.Dim,
        Size = UDim2.fromOffset(9, 9),
        Parent = magnifier,
    })
    AddCorner(8, lens)
    local handle = New("Frame", {
        BackgroundColor3 = Palette.Dim,
        BorderSizePixel = 0,
        Rotation = 45,
        Position = UDim2.fromOffset(9, 9),
        Size = UDim2.fromOffset(2, 6),
        Parent = magnifier,
    })
    AddCorner(2, handle)
end
track(HSN.searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    HSN.searchQuery = HSN.searchBox.Text
    if HSN.applySearch then
        pcall(HSN.applySearch, HSN.searchQuery)
    end
end))
local clockPill = addPill("0:00", 84, false, 1, Config.PillIcons.clock)
local onlinePill, onlineBox, onlineStroke = addPill("0 on", 74, false, 2)
local langLbl, langBox, langStroke, langIcon = addPill("EN", 66, true, 3, Config.PillIcons.globe)
local onlineDot = New("Frame", {
    Name = "Dot",
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0, 11, 0.5, 0),
    Size = UDim2.fromOffset(8, 8),
    BackgroundColor3 = Palette.Green,
    BorderSizePixel = 0,
    Parent = onlineBox,
})
AddCorner(999, onlineDot)
onlinePill.Position = UDim2.new(0, 8, 0, 0)
onlinePill.Size = UDim2.new(1, -12, 1, 0)
onlinePill.TextColor3 = Palette.Green
onlineStroke.Color = Palette.Green
track(HSN.RunService.Heartbeat:Connect(function()
    local pulse = (math.sin(os.clock() * 3.2) + 1) * 0.5
    pcall(function()
        onlineDot.BackgroundTransparency = 0.05 + pulse * 0.55
        onlineDot.Size = UDim2.fromOffset(7 + pulse * 3, 7 + pulse * 3)
    end)
    pcall(function()
        onlineStroke.Transparency = 0.55 + pulse * 0.35
        onlineStroke.Color = Palette.Green
    end)
end))
local langs = {
    {
        code = "EN",
        name = "English",
    },
    {
        code = "ID",
        name = "Indonesian",
    },
    {
        code = "ZH",
        name = "Chinese",
    },
    {
        code = "RU",
        name = "Russian",
    },
    {
        code = "KZ",
        name = "Kazakh",
    },
    {
        code = "VN",
        name = "Vietnamese",
    },
}
local langPicked = SettingsStore.lang or "EN"
local langRows = {
}
HSN.langMenu = New("Frame", {
    Name = "LangMenu",
    Size = UDim2.fromOffset(178, #langs * 28 + 10),
    BackgroundColor3 = Palette.Panel2,
    BackgroundTransparency = 0.02,
    BorderSizePixel = 0,
    Visible = false,
    Parent = frame,
})
AddCorner(12, HSN.langMenu)
AddStroke(Palette.Edge, 1, 0.3, HSN.langMenu)
for index, item in ipairs(langs) do
    local row = New("TextButton", {
        Name = "Lang_" .. item.code,
        Text = "",
        AutoButtonColor = false,
        BackgroundColor3 = Palette.Panel3,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(5, 5 + (index - 1) * 28),
        Size = UDim2.new(1, -10, 0, 26),
        Parent = HSN.langMenu,
    })
    AddCorner(8, row)
    local text = NewLabel(item.code .. "   " .. item.name, {
        Position = UDim2.fromOffset(10, 0),
        Size = UDim2.new(1, -14, 1, 0),
        TextSize = FontSizes.Small,
        TextColor3 = Palette.Muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = row,
    })
    langRows[index] = {
        Button = row,
        Text = text,
        Code = item.code,
    }
    track(row.MouseButton1Click:Connect(function()
        langPicked = item.code
        SetSetting("lang", item.code)
        langLbl.Text = item.code
        for _, other in ipairs(langRows) do
            other.Text.TextColor3 = other.Code == langPicked and Palette.Accent2 or Palette.Muted
            other.Button.BackgroundTransparency = other.Code == langPicked and 0.65 or 1
        end
        HSN.langMenu.Visible = false
        toast("Language: " .. item.name .. " (translations coming soon)")
    end))
end
for _, item in ipairs(langRows) do
    item.Text.TextColor3 = item.Code == langPicked and Palette.Accent2 or Palette.Muted
    item.Button.BackgroundTransparency = item.Code == langPicked and 0.65 or 1
end
langLbl.Text = langPicked
track(langBox.InputBegan:Connect(function(input)
    local kind = input.UserInputType
    if kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch then
        return
    end
    if HSN.langMenu.Visible then
        HSN.langMenu.Visible = false
        return
    end
    pcall(function()
        local scaleNow = uiScale or 1
        local originX = (langBox.AbsolutePosition.X - frame.AbsolutePosition.X) / scaleNow
        local originY = (langBox.AbsolutePosition.Y - frame.AbsolutePosition.Y) / scaleNow
        HSN.langMenu.Position = UDim2.fromOffset(math.floor(originX - 52), math.floor(originY + 34))
    end)
    HSN.langMenu.Visible = true
end))

local fpsFrames, fpsMark = 0, os.clock()
local clockStart, clockShown = os.clock(), -1
track(HSN.RunService.Heartbeat:Connect(function()
    fpsFrames = fpsFrames + 1
    local now = os.clock()
    local elapsed = now - clockStart
    if now - fpsMark >= 0.5 then
        local fps = math.floor(fpsFrames / math.max(now - fpsMark, 0.001) + 0.5)
        if fps > 0 and fps < 1000 then
            HSN.fps = fps
        end
        fpsFrames, fpsMark = 0, now
    end
    local seconds = math.floor(elapsed)
    if seconds ~= clockShown then
        clockShown = seconds
        pcall(function()
            clockPill.Text = string.format("%d:%02d", math.floor(seconds / 60), seconds % 60)
            local count = 0
            pcall(function()
                count = #game:GetService("Players"):GetPlayers()
            end)
            onlinePill.Text = tostring(count) .. " on"
        end)
    end
end))
local function mouseLeave(arg, new, parent)
    local btn = New("TextButton", {
        Text = arg,
        Font = Fonts.Bold,
        TextSize = FontSizes.H3,
        TextColor3 = Palette.Muted,
        AutoButtonColor = false,
        BackgroundColor3 = Palette.Panel2,
        BorderSizePixel = 0,
        Size = UDim2.fromOffset(28, 28),
        Position = UDim2.new(1, new, 0.5, -14),
        Parent = parent,
    })
    AddCorner(8, btn)
    AddStroke(Palette.Edge, 1, 0.75, btn)
    return btn
end
local mouseButton1Click = mouseLeave("-", -74, mouseEnter)
HSN.closeBtn = mouseLeave("X", -40, mouseEnter)
track(mouseButton1Click.MouseEnter:Connect(function()
    PlayTween(mouseButton1Click, TweenFast, {
        BackgroundColor3 = Palette.Panel3,
    })
    PlayTween(mouseButton1Click, TweenFast, {
        TextColor3 = Palette.Text,
    })
end))
track(mouseButton1Click.MouseLeave:Connect(function()
    PlayTween(mouseButton1Click, TweenFast, {
        BackgroundColor3 = Palette.Panel2,
    })
    PlayTween(mouseButton1Click, TweenFast, {
        TextColor3 = Palette.Muted,
    })
end))
track(HSN.closeBtn.MouseEnter:Connect(function()
    PlayTween(HSN.closeBtn, TweenFast, {
        BackgroundColor3 = Palette.Red,
    })
    PlayTween(HSN.closeBtn, TweenFast, {
        TextColor3 = Palette.Text,
    })
end))
track(HSN.closeBtn.MouseLeave:Connect(function()
    PlayTween(HSN.closeBtn, TweenFast, {
        BackgroundColor3 = Palette.Panel2,
    })
    PlayTween(HSN.closeBtn, TweenFast, {
        TextColor3 = Palette.Muted,
    })
end))
HSN.bodyFrame = New("Frame", {
    Name = "Body",
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(LayoutWide.SIDE, LayoutWide.TOP),
    Size = UDim2.new(1, -LayoutWide.SIDE, 1, -LayoutWide.TOP),
    ZIndex = 1,
    Parent = frame,
})
HSN.innerFrame = New("Frame", {
    Name = "Inner",
    Position = UDim2.fromOffset(num, num),
    Size = UDim2.new(1, -num * 2, 1, -num * 2),
    BackgroundTransparency = 1,
    Parent = HSN.bodyFrame,
})
local function ensureBodyLayout()
    local ok, size = pcall(function()
        return HSN.bodyFrame.AbsoluteSize
    end)
    if ok and size and size.X >= 60 and size.Y >= 60 then
        return true
    end
    pcall(function()
        HSN.bodyFrame.Position = UDim2.fromOffset(LayoutWide.SIDE, LayoutWide.TOP)
        HSN.bodyFrame.Size = UDim2.new(1, -LayoutWide.SIDE, 1, -LayoutWide.TOP)
        HSN.innerFrame.Position = UDim2.fromOffset(num, num)
        HSN.innerFrame.Size = UDim2.new(1, -num * 2, 1, -num * 2)
    end)
    return false
end
local canvasSize = New("ScrollingFrame", {
    Name = "Home",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    ScrollBarThickness = 8,
    ScrollBarImageColor3 = Palette.Accent,
    Parent = HSN.innerFrame,
})
HSN.home.Home = canvasSize
local hero = {
    feats = {
    },
}
hero.hero = NewCard({
    Name = "Hero",
    BackgroundColor3 = Palette.Panel2,
    ClipsDescendants = true,
    Parent = canvasSize,
}, 14)
local banner = brandImages.Banner
local rotation = nil
for key, val in ipairs(hero.hero:GetChildren()) do
    if val.ClassName == "UIGradient" then
        rotation = val
    end
end
if not rotation then
    rotation = New("UIGradient", {
        Parent = hero.hero,
    })
end
rotation.Rotation = 25
rotation.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 18, 54)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(64, 40, 128)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 16, 44)),
})
if banner then
    image = NewImage(banner, {
        Size = UDim2.fromScale(1, 1),
        ScaleType = Enum.ScaleType.Crop,
        Parent = hero.hero,
    })
else
    local placeholder = NewLabel("HISANNO", {
        Size = UDim2.fromScale(1, 1),
        Font = Fonts.Black,
        TextSize = 40,
        TextColor3 = Palette.Accent2,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = hero.hero,
    })
    task.spawn(function()
        for attempt = 1, 8 do
            task.wait(3)
            imgWait = 2.5
            local late = resolveImage(Config.ImageFiles.Banner, nil)
            imgWait = 0
            if late then
                brandImages.Banner = late
                pcall(function()
                    placeholder.Visible = false
                    image = NewImage(late, {
                        Size = UDim2.fromScale(1, 1),
                        ScaleType = Enum.ScaleType.Crop,
                        Parent = hero.hero,
                    })
                end)
                return
            end
        end
    end)
end
hero.news = NewCard({
    Name = "News",
    Parent = canvasSize,
}, 12)
NewLabel("News & updates", {
    Position = UDim2.new(0, 14, 0, 10),
    Size = UDim2.new(1, -90, 0, 18),
    Font = Fonts.Bold,
    TextSize = FontSizes.H3,
    Parent = hero.news,
})
local addCorner = New("TextLabel", {
    Text = "NEW",
    Font = Fonts.Bold,
    TextSize = FontSizes.Badge,
    TextColor3 = Palette.OnAccent,
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Size = UDim2.fromOffset(44, 18),
    Position = UDim2.new(1, -36, 0, 19),
    Parent = hero.news,
})
AddCorner(8, addCorner)
AddShine(addCorner)
HSN.pageList = New("ScrollingFrame", {
    Name = "List",
    Position = UDim2.new(0, 10, 0, 38),
    Size = UDim2.new(1, -20, 1, -46),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Palette.Accent,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    Parent = hero.news,
})
New("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
    Parent = HSN.pageList,
})
for key, val in ipairs(Config.News) do
    local card = NewCard({
        Size = UDim2.new(1, -6, 0, 54),
        BackgroundColor3 = Palette.Panel2,
        LayoutOrder = key,
        Parent = HSN.pageList,
    }, 8)
    NewLabel(val.Date, {
        Position = UDim2.new(0, 10, 0, 5),
        Size = UDim2.new(1, -20, 0, 13),
        Font = Fonts.Medium,
        TextSize = FontSizes.Caption,
        TextColor3 = Palette.Accent2,
        Parent = card,
    })
    NewLabel(val.Title, {
        Position = UDim2.new(0, 10, 0, 18),
        Size = UDim2.new(1, -20, 0, 16),
        Font = Fonts.Bold,
        TextSize = FontSizes.Body,
        Parent = card,
    })
    NewLabel(val.Text, {
        Position = UDim2.new(0, 10, 0, 35),
        Size = UDim2.new(1, -20, 0, 14),
        TextSize = FontSizes.Small,
        TextColor3 = Palette.Muted,
        Parent = card,
    })
end
hero.profile = NewCard({
    Name = "Profile",
    Parent = canvasSize,
}, 12)
hero.avatar = New("Frame", {
    Name = "Avatar",
    Size = UDim2.fromOffset(56, 56),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    Parent = hero.profile,
})
AddCorner(12, hero.avatar)
if brandImages.Avatar then
    NewImage(brandImages.Avatar, {
        Size = UDim2.fromScale(1, 1),
        Parent = hero.avatar,
    })
else
    local addStroke = New("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Palette.Panel2,
        BorderSizePixel = 0,
        Parent = hero.avatar,
    })
    AddCorner(28, addStroke)
    AddStroke(Palette.Accent, 2, 0, addStroke)
    NewLabel("H", {
        Size = UDim2.fromScale(1, 1),
        Font = Fonts.Black,
        TextSize = 26,
        TextColor3 = Palette.Accent2,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = addStroke,
    })
end
hero.rows = {
}
HSN.statusRows = {
    {
        "Status",
        "\226\151\143 Online",
        Palette.Green,
    },
    {
        "Version",
        Config.Version,
        Palette.Text,
    },
    {
        "Access",
        "Free",
        Palette.Accent2,
    },
}
for key, val in ipairs(HSN.statusRows) do
    local num = 12 + (key - 1) * 21
    local label = NewLabel(val[1], {
        Position = UDim2.new(0, 76, 0, num),
        Size = UDim2.new(0, 78, 0, 18),
        TextSize = FontSizes.Small,
        TextColor3 = Palette.Muted,
        Parent = hero.profile,
    })
    local statValue = NewLabel(val[2], {
        Position = UDim2.new(0, 156, 0, num),
        Size = UDim2.new(1, -162, 0, 18),
        Font = Fonts.Bold,
        TextSize = FontSizes.Small,
        TextColor3 = val[3],
        Parent = hero.profile,
    })
    hero.rows[key] = {
        Label = label,
        Value = statValue,
    }
end
hero.shortcutCard = NewCard({
    Name = "Shortcut",
    BackgroundColor3 = Palette.Panel2,
    ClipsDescendants = true,
    Parent = canvasSize,
}, 12)
HSN.shortcutOverlay = New("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Palette.Panel2,
    BorderSizePixel = 0,
    Parent = hero.shortcutCard,
})
New("UIGradient", {
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.15),
        NumberSequenceKeypoint.new(1, 0.65),
    }),
    Rotation = 0,
    Parent = HSN.shortcutOverlay,
})
NewLabel("Settings", {
    Position = UDim2.new(0, 12, 0, 7),
    Size = UDim2.new(1, -24, 0, 18),
    Font = Fonts.Bold,
    TextSize = FontSizes.H3,
    TextColor3 = Palette.Accent2,
    Parent = hero.shortcutCard,
})
NewLabel("Theme, toggle key, menu size and more", {
    Position = UDim2.new(0, 12, 0, 25),
    Size = UDim2.new(1, -24, 0, 13),
    TextSize = FontSizes.Caption,
    TextColor3 = Palette.Muted,
    Parent = hero.shortcutCard,
})
local btn = New("TextButton", {
    Text = "Open",
    Font = Fonts.Bold,
    TextSize = FontSizes.Small,
    TextColor3 = Palette.OnAccent,
    AutoButtonColor = false,
    BackgroundColor3 = Palette.Accent,
    BorderSizePixel = 0,
    Size = UDim2.fromOffset(104, 22),
    Position = UDim2.new(0, 12, 0, 43),
    Parent = hero.shortcutCard,
})
AddCorner(11, btn)
AddStroke(Palette.Accent2, 1, 0.55, btn)
HSN.pageScale = New("UIScale", {
    Scale = 1,
    Parent = btn,
})
track(btn.MouseEnter:Connect(function()
    PlayTween(HSN.pageScale, TweenFast, {
        Scale = 1.05,
    })
end))
track(btn.MouseLeave:Connect(function()
    PlayTween(HSN.pageScale, TweenFast, {
        Scale = 1,
    })
end))
track(btn.MouseButton1Click:Connect(function()
    gotoPage("Settings")
end))
hero.features = NewCard({
    Name = "Features",
    Parent = canvasSize,
}, 12)
NewLabel("Features", {
    Position = UDim2.new(0, 14, 0, 10),
    Size = UDim2.new(1, -28, 0, 18),
    Font = Fonts.Bold,
    TextSize = FontSizes.H3,
    Parent = hero.features,
})
for key, val in ipairs(Config.Features) do
    local parent = New("Frame", {
        Name = "FeatureIcon_" .. tostring(key),
        Size = UDim2.fromOffset(22, 22),
        BackgroundColor3 = Palette.Panel3,
        BorderSizePixel = 0,
        Parent = hero.features,
    })
    AddCorner(7, parent)
    AddStroke(Palette.Accent, 1, 0.3, parent)
    local iconImage = resolveImage(Config.FeatureIcons[key], nil)
    if iconImage then
        NewImage(iconImage, {
            Name = "Artwork",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(15, 15),
            ImageColor3 = Palette.Accent2,
            Parent = parent,
        })
    end
    local label = NewLabel(val, {
        Size = UDim2.new(0.5, -56, 0, 22),
        TextSize = FontSizes.H3,
        Parent = hero.features,
    })
    hero.feats[key] = {
        Mark = parent,
        IsImage = iconImage ~= nil,
        Text = label,
    }
end
local heroDiscBtn = New("TextButton", {
    Name = "HeroDiscord",
    Text = "",
    AutoButtonColor = false,
    BackgroundColor3 = Palette.Panel2,
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -12, 0, 12),
    Size = UDim2.fromOffset(34, 34),
    Parent = hero.hero,
})
AddCorner(11, heroDiscBtn)
AddStroke(Palette.Accent, 1, 0.55, heroDiscBtn)
local heroDiscIcon = resolveImage(Config.PillIcons.discord, nil)
if heroDiscIcon then
    NewImage(heroDiscIcon, {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(18, 18),
        ImageColor3 = Palette.Accent2,
        Parent = heroDiscBtn,
    })
else
    NewLabel("D", {
        Size = UDim2.fromScale(1, 1),
        Font = Fonts.Black,
        TextSize = FontSizes.H3,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = heroDiscBtn,
    })
end
track(heroDiscBtn.MouseEnter:Connect(function()
    PlayTween(heroDiscBtn, TweenFast, {
        BackgroundColor3 = Palette.Panel3,
    })
end))
track(heroDiscBtn.MouseLeave:Connect(function()
    PlayTween(heroDiscBtn, TweenFast, {
        BackgroundColor3 = Palette.Panel2,
    })
end))
track(heroDiscBtn.MouseButton1Click:Connect(function()
    pcall(function()
        if typeof(setclipboard) == "function" then
            setclipboard(Config.Discord)
        end
    end)
    toast("Discord copied: " .. Config.Discord)
end))
local pages = {
}
local function ensureStructure()
    pcall(function()
        if HSN.bodyFrame.Parent ~= frame then
            HSN.bodyFrame.Parent = frame
        end
        if HSN.innerFrame.Parent ~= HSN.bodyFrame then
            HSN.innerFrame.Parent = HSN.bodyFrame
        end
        if canvasSize.Parent ~= HSN.innerFrame then
            canvasSize.Parent = HSN.innerFrame
        end
        canvasSize.Position = UDim2.fromOffset(0, 0)
        canvasSize.Size = UDim2.fromScale(1, 1)
        for _, name in ipairs(tbl) do
            local page = HSN.home[name]
            if page and page ~= canvasSize then
                if page.Parent ~= HSN.innerFrame then
                    page.Parent = HSN.innerFrame
                end
                page.Position = UDim2.fromOffset(0, 0)
                page.Size = UDim2.fromScale(1, 1)
            end
        end
    end)
end
local function addPage(arg)
    local frame = New("Frame", {
        Name = arg,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Visible = false,
        Parent = HSN.innerFrame,
    })
    HSN.home[arg] = frame
    return frame
end
HSN.r10TagReg = {
}
local r10TagConn = nil
local function addSection(arg, text, subtitle, order, new, iconFile)
    local card = New("Frame", {
        Name = text,
        Size = UDim2.new(1, -8, 0, new),
        BackgroundColor3 = Palette.Panel,
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
        LayoutOrder = order,
        Parent = arg,
    })
    AddCorner(12, card)
    AddStroke(Palette.Edge, 1, 0.6, card)
    local frame = New("Frame", {
        Name = "Header",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(1, 0, 0, 42),
        Parent = card,
    })
    local titleX = 14
    local titleWidth = -34
    if iconFile then
        local icon = resolveImage(iconFile, nil)
        if icon then
            NewImage(icon, {
                Name = "SectionIcon",
                Position = UDim2.fromOffset(13, 8),
                Size = UDim2.fromOffset(18, 18),
                ImageColor3 = Palette.Accent2,
                Parent = frame,
            })
            titleX = 38
            titleWidth = -58
        end
    end
    NewLabel(text, {
        Position = UDim2.fromOffset(titleX, 7),
        Size = UDim2.new(1, titleWidth, 0, 20),
        Font = Fonts.Bold,
        TextSize = FontSizes.H3,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = frame,
    })
    card.ClipsDescendants = true
    local fullHeight = new
    NewLabel(subtitle or "", {
        Position = UDim2.fromOffset(titleX, 27),
        Size = UDim2.new(1, titleWidth, 0, 14),
        TextSize = FontSizes.Badge,
        TextColor3 = Palette.Dim,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = frame,
    })
    return card, frame
end
local function addRow(arg, fromOffset, text, newLabel, reserve)
    local frame = New("Frame", {
        Name = "Row",
        BackgroundColor3 = Palette.Panel2,
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(12, fromOffset),
        Size = UDim2.new(1, -24, 0, 46),
        Parent = arg,
    })
    AddCorner(10, frame)
    HSN.rowFrames = HSN.rowFrames or {
    }
    HSN.rowFrames[frame] = true
    HSN.rowTitle = HSN.rowTitle or {
    }
    HSN.rowTitle[frame] = string.lower(tostring(text or ""))
    HSN.rowOffset = HSN.rowOffset or {
    }
    HSN.rowOffset[frame] = tonumber(fromOffset) or 0
    frame.Active = true
    track(frame.MouseEnter:Connect(function()
        PlayTween(frame, TweenFast, {
            BackgroundColor3 = Palette.Panel3,
            BackgroundTransparency = 0.05,
        })
    end))
    track(frame.MouseLeave:Connect(function()
        PlayTween(frame, TweenFast, {
            BackgroundColor3 = Palette.Panel2,
            BackgroundTransparency = 0.35,
        })
    end))
    local pressedAt = nil
    track(frame.InputBegan:Connect(function(input)
        local kind = input.UserInputType
        if kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch then
            return
        end
        pressedAt = input.Position
    end))
    track(frame.InputEnded:Connect(function(input)
        local kind = input.UserInputType
        if kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch then
            return
        end
        local startPos = pressedAt
        pressedAt = nil
        if not startPos or not input.Position then
            return
        end
        local dx = input.Position.X - startPos.X
        local dy = input.Position.Y - startPos.Y
        if dx * dx + dy * dy > 100 then
            return
        end
        local switch = HSN.rowSwitch and HSN.rowSwitch[frame]
        if not switch then
            return
        end
        local btn = switch.Button
        if btn and input.Position.X >= btn.AbsolutePosition.X - 6 then
            return
        end
        switch.Set(not switch.Get())
    end))
    NewLabel(text, {
        Position = UDim2.fromOffset(14, newLabel and 6 or 0),
        Size = UDim2.new(1, -reserve - 24, 0, newLabel and 18 or 46),
        Font = Fonts.Bold,
        TextSize = FontSizes.Body,
        TextColor3 = Palette.Text,
        Parent = frame,
    })
    if newLabel then
        NewLabel(newLabel, {
            Position = UDim2.fromOffset(14, 26),
            Size = UDim2.new(1, -reserve - 24, 0, 14),
            TextSize = FontSizes.Caption,
            TextColor3 = Palette.Muted,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Parent = frame,
        })
    end
    return frame
end
local function addBtn(arg, text, new, fromOffset)
    local btn = New("TextButton", {
        Text = text,
        Font = Fonts.Bold,
        TextSize = FontSizes.Caption,
        TextColor3 = Palette.Accent2,
        AutoButtonColor = false,
        BackgroundColor3 = Palette.Panel3,
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, new, 0.5, 0),
        Size = UDim2.fromOffset(fromOffset, 24),
        Parent = arg,
    })
    AddCorner(12, btn)
    local stroke = AddStroke(Palette.Accent, 1, 0.35, btn)
    local scale = New("UIScale", {
        Scale = 1,
        Parent = btn,
    })
    track(btn.MouseEnter:Connect(function()
        PlayTween(btn, TweenFast, {
            BackgroundColor3 = Palette.Accent,
            BackgroundTransparency = 0,
            TextColor3 = Palette.OnAccent,
        })
        PlayTween(stroke, TweenFast, {
            Transparency = 0,
        })
        PlayTween(scale, TweenFast, {
            Scale = 1.06,
        })
    end))
    track(btn.MouseLeave:Connect(function()
        PlayTween(btn, TweenFast, {
            BackgroundColor3 = Palette.Panel3,
            BackgroundTransparency = 0.15,
            TextColor3 = Palette.Accent2,
        })
        PlayTween(stroke, TweenFast, {
            Transparency = 0.35,
        })
        PlayTween(scale, TweenFast, {
            Scale = 1,
        })
    end))
    return btn
end
HOTSPOTS = {
    merchant = {
        Label = "Taco Merchant",
        Pos = Vector3.new(-45.27, 2.91, -79.37),
        Pickup = true,
    },
    craft = {
        Label = "Craft Machine",
        Pos = Vector3.new(-53.77, 3.55, 56.62),
        Pickup = true,
    },
    fuse = {
        Label = "Fuse Machine",
        Pos = Vector3.new(82.19, 2.91, 48.70),
        Pickup = false,
    },
}
function HisannoPickup(pos, radius)
    local character = LocalPlayer.Character
    local result = character and character:FindFirstChild("HumanoidRootPart")
    local origin = pos or (result and result.Position)
    if not origin then
        return 0
    end
    local count = 0
    pcall(function()
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("ProximityPrompt") and obj.Enabled then
                local part = obj.Parent
                if part and part:IsA("BasePart") and (part.Position - origin).Magnitude <= (radius or 16) then
                    local fired = pcall(function()
                        if typeof(fireproximityprompt) == "function" then
                            fireproximityprompt(obj)
                        else
                            obj:InputHoldBegin()
                            task.wait(0.05)
                            obj:InputHoldEnd()
                        end
                    end)
                    if fired then
                        count = count + 1
                    end
                end
            end
        end
    end)
    if count > 0 then
        logLine("PickUp fired on " .. tostring(count) .. " prompt(s).", Color3.fromRGB(100, 255, 150))
    end
    return count
end
function HisannoTeleport(spot)
    local data = HOTSPOTS[spot]
    if not data then
        return false
    end
    local character = LocalPlayer.Character
    local result = character and character:FindFirstChild("HumanoidRootPart")
    if not result then
        logLine("Teleport failed - character is not loaded.", Color3.fromRGB(255, 100, 100))
        return false
    end
    local target = data.Pos
    local here = result.Position
    local flat = Vector3.new(target.X - here.X, 0, target.Z - here.Z)
    if flat.Magnitude < 0.5 then
        flat = Vector3.new(1, 0, 0)
    end
    flat = flat.Unit
    local stand = Vector3.new(target.X - flat.X * 11, target.Y + 3, target.Z - flat.Z * 11)
    pcall(function()
        result.CFrame = CFrame.lookAt(stand, Vector3.new(target.X, stand.Y, target.Z))
        result.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
    end)
    task.wait(0.2)
    if data.Pickup then
        task.wait(0.1)
        pcall(HisannoPickup, data.Pos, 16)
    end
    logLine("Teleported to " .. data.Label .. ".", Color3.fromRGB(100, 255, 150))
    return true
end
pages["Admin Abuse"] = function(arg)
    local frame = New("Frame", {
        Name = "Tools",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Parent = arg,
    })
    local scroll = New("ScrollingFrame", {
        Name = "List",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Palette.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Parent = frame,
    })
    New("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = scroll,
    })
    -- ===== Code Sniper =====
    -- The Code Sniper matcher and redemption logic above is backed up in the linked Drive reference.
    local sniperCard, sniperHeader = addSection(scroll, "Code Sniper", "Auto-detect and redeem game code announcements", 1, 270, Config.PillIcons.code)
    NewToggle(sniperHeader, seenCodes.enabled, function(arg)
        setCodes(arg)
        SetBool("sniper", arg)
    end)
    NewLabel("Catches codes AND riddles, math, anagrams and scrambled words. Any spelling works: USSE, UUSEEE, U S E  C O D E, c0de, ridle. Extra letters and separators do not matter.", {
        Position = UDim2.fromOffset(14, 42),
        Size = UDim2.new(1, -28, 0, 30),
        TextSize = FontSizes.Caption,
        TextColor3 = Palette.Muted,
        TextWrapped = true,
        TextYAlignment = Enum.TextYAlignment.Top,
        Parent = sniperCard,
    })
    local spamRow = addRow(sniperCard, 78, "Spam Submit", "Press the redeem button 20 times", 74)
    NewToggle(spamRow, seenCodes.spam, function(arg)
        seenCodes.spam = arg
        SetBool("spam_submit", arg)
        logLine("Spam Submit: " .. (arg and "ON" or "OFF"), Color3.fromRGB(200, 220, 255))
    end)
    local fastRow = addRow(sniperCard, 112, "Fast Redeem", "Submit after 0.01s instead of 0.1s", 74)
    NewToggle(fastRow, seenCodes.fast, function(arg)
        seenCodes.fast = arg
        SetBool("fast_redeem", arg)
    end)
    local limitRow = addRow(sniperCard, 146, "Word Limit", "Words collected before redeeming", 114)
    local limitLabel = NewLabel(tostring(seenCodes.wordLimit), {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -64, 0.5, 0),
        Size = UDim2.fromOffset(26, 20),
        Font = Fonts.Bold,
        TextSize = FontSizes.Caption,
        TextColor3 = Palette.Accent2,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = limitRow,
    })
    local minusBtn = addBtn(limitRow, "-", -94, 22)
    local plusBtn = addBtn(limitRow, "+", -12, 22)
    track(minusBtn.MouseButton1Click:Connect(function()
        seenCodes.wordLimit = math.max(1, seenCodes.wordLimit - 1)
        limitLabel.Text = tostring(seenCodes.wordLimit)
        seenCodes.pending = {
        }
        SetSetting("word_limit", tostring(seenCodes.wordLimit))
    end))
    track(plusBtn.MouseButton1Click:Connect(function()
        seenCodes.wordLimit = math.min(10, seenCodes.wordLimit + 1)
        limitLabel.Text = tostring(seenCodes.wordLimit)
        seenCodes.pending = {
        }
        SetSetting("word_limit", tostring(seenCodes.wordLimit))
    end))
    local logRow = addRow(sniperCard, 180, "Log Everything", "Show every announcement in the log", 74)
    NewToggle(logRow, seenCodes.logAll, function(arg)
        seenCodes.logAll = arg
        SetBool("log_all", arg)
    end)
    local previewRow = addRow(sniperCard, 214, "Preview HUD", "Visual sample only; it does not redeem a code", 74)
    local previewButton = addBtn(previewRow, "Preview", -12, 62)
    local previewRun = 0
    track(previewButton.MouseButton1Click:Connect(function()
        previewRun = previewRun + 1
        local runId = previewRun
        local sample = { "I", "LOVE", "BRO" }
        if sniperHudRender then pcall(sniperHudRender, { sample[1] }, 3, "LISTENING", true) end
        task.delay(0.45, function()
            if runId == previewRun and sniperHudRender then
                pcall(sniperHudRender, { sample[1], sample[2] }, 3, "LISTENING", true)
            end
        end)
        task.delay(0.9, function()
            if runId == previewRun and sniperHudRender then
                pcall(sniperHudRender, sample, 3, "SUCCESS", true)
            end
        end)
        task.delay(3.8, function()
            if runId ~= previewRun or not sniperHudRender then return end
            local actualWords = #seenCodes.pending > 0 and seenCodes.pending or seenCodes.lastSteps
            pcall(sniperHudRender, actualWords, seenCodes.wordLimit, seenCodes.sniperStatus, seenCodes.enabled)
        end)
    end))
    -- ===== Auto Fuse Machine =====
    local raritiesPerRow = 4
    local raritiesRows = math.max(1, math.ceil(#rarityList / raritiesPerRow))
    local fuseCard, fuseHeader = addSection(scroll, "Auto Fuse Machine", "Fuses the lowest income pets from the chosen rarities", 2, 124 + raritiesRows * 36)
    NewToggle(fuseHeader, newToggle(), function(arg)
        setFuse(arg)
        SetBool("auto_fuse", arg)
    end)
    local incomeRow = addRow(fuseCard, 42, "Max Income", "Skip pets above this income (per second)", 112)
    local input = New("TextBox", {
        Text = formatNumber > 0 and string.lower(FormatNumber(formatNumber)) or "0",
        PlaceholderText = "30m",
        Font = Fonts.Medium,
        TextSize = FontSizes.Caption,
        TextColor3 = Palette.Text,
        BackgroundColor3 = Palette.Panel2,
        BorderSizePixel = 0,
        ClearTextOnFocus = false,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.fromOffset(64, 20),
        Parent = incomeRow,
    })
    AddCorner(6, input)
    local function parseIncome()
        local str = string.lower(input.Text or "")
        local lastChar = string.sub(str, -1)
        local num = 1
        if lastChar == "k" then
            num = 1000
        elseif lastChar == "m" then
            num = 1000000
        elseif lastChar == "b" then
            num = 1000000000
        elseif lastChar == "t" then
            num = 1000000000000
        end
        local gsub = string.gsub(str, "[^%d%.]", "")
        local val = select(2, string.gsub(gsub, "%.", ""))
        if val > 1 then
            gsub = string.gsub(gsub, "%.", "")
        end
        local parsed = tonumber(gsub)
        local floor = 0
        if parsed then
            floor = parsed * num
        end
        if floor > 10000000000 then
            floor = 10000000000
        end
        if floor < 0 then
            floor = 0
        end
        formatNumber = floor
        if floor == 0 then
            input.Text = "0"
        end
        SetSetting("max_income", tostring(math.floor(floor)))
    end
    track(input.FocusLost:Connect(function()
        parseIncome()
    end))
    local raritiesTitle = NewLabel("Rarities", {
        Position = UDim2.fromOffset(14, 96),
        Size = UDim2.new(1, -166, 0, 16),
        Font = Fonts.Medium,
        TextSize = FontSizes.Body,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = fuseCard,
    })
    local raritiesCount = NewLabel("", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -14, 0, 96),
        Size = UDim2.new(0, 150, 0, 16),
        TextSize = FontSizes.Caption,
        TextColor3 = Palette.Muted,
        TextXAlignment = Enum.TextXAlignment.Right,
        Parent = fuseCard,
    })
    local raritiesFrame = New("Frame", {
        Name = "Rarities",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(14, 120),
        Size = UDim2.new(1, -28, 0, raritiesRows * 36 - 6),
        Parent = fuseCard,
    })
    New("UIGridLayout", {
        CellSize = UDim2.fromOffset(78, 30),
        CellPadding = UDim2.fromOffset(6, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = raritiesFrame,
    })
    local selected = 0
    for _, entry in ipairs(rarityList) do
        if entry.On then
            selected = selected + 1
        end
    end
    local chips = {
    }
    HSN.rarityChips = {
    }
    local function updateRarityCount()
        raritiesCount.Text = selected .. "/" .. tostring(#rarityList)
    end
    local function paintChip(chip, on)
        local item = HSN.rarityChips[chip]
        chip.BackgroundColor3 = on and Palette.Accent or Palette.Panel
        chip.BackgroundTransparency = on and 0 or 0.4
        chip.TextColor3 = on and Palette.OnAccent or Palette.Muted
        if item and item.Stroke then
            item.Stroke.Color = on and Palette.Accent2 or Palette.Edge
            item.Stroke.Transparency = on and 0.2 or 0.7
        end
    end
    local function setAll(on)
        selected = 0
        for _, entry in ipairs(rarityList) do
            entry.On = on
            if on then
                selected = selected + 1
            end
        end
        for _, chip in ipairs(chips) do
            if HSN.rarityChips[chip] then
                HSN.rarityChips[chip].On = on
            end
        end
        for _, item in ipairs(chips) do
            paintChip(item, item.On)
        end
        updateRarityCount()
    end
    local allBtn = New("TextButton", {
        Text = "ALL",
        Font = Fonts.Bold,
        TextSize = FontSizes.Badge,
        TextColor3 = Palette.Accent2,
        AutoButtonColor = false,
        BackgroundColor3 = Palette.Panel,
        BackgroundTransparency = 0.35,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -62, 0, 95),
        Size = UDim2.fromOffset(34, 18),
        Parent = fuseCard,
    })
    AddCorner(7, allBtn)
    track(allBtn.MouseButton1Click:Connect(function()
        setAll(true)
    end))
    local noneBtn = New("TextButton", {
        Text = "NONE",
        Font = Fonts.Bold,
        TextSize = FontSizes.Badge,
        TextColor3 = Palette.Muted,
        AutoButtonColor = false,
        BackgroundColor3 = Palette.Panel,
        BackgroundTransparency = 0.35,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -24, 0, 95),
        Size = UDim2.fromOffset(34, 18),
        Parent = fuseCard,
    })
    AddCorner(7, noneBtn)
    track(noneBtn.MouseButton1Click:Connect(function()
        setAll(false)
    end))
    raritiesCount.Position = UDim2.new(1, -108, 0, 96)
    raritiesCount.Size = UDim2.new(0, 40, 0, 14)
    updateRarityCount()
    for index, entry in ipairs(rarityList) do
        local chip = New("TextButton", {
            Name = "Rarity" .. index,
            Text = entry.Name,
            Font = Fonts.Bold,
            TextSize = FontSizes.Badge,
            AutoButtonColor = false,
            BorderSizePixel = 0,
            Size = UDim2.fromOffset(78, 30),
            LayoutOrder = index,
            Parent = raritiesFrame,
        })
        AddCorner(15, chip)
        HSN.rarityChips[chip] = {
            Stroke = AddStroke(Palette.Edge, 1, 0.7, chip),
            On = entry.On,
        }
        paintChip(chip, entry.On)
        chips[#chips + 1] = chip
        track(chip.MouseButton1Click:Connect(function()
            entry.On = not entry.On
            if entry.On then
                selected = selected + 1
            else
                selected = selected - 1
            end
            HSN.rarityChips[chip].On = entry.On
            paintChip(chip, entry.On)
            updateRarityCount()
        end))
    end
    local fuseTpRow = addRow(fuseCard, 140, "Go to Fuse Machine", "Teleport to 82.19, 2.91, 48.70", 74)
    local fuseTpBtn = addBtn(fuseTpRow, "TP", -12, 46)
    track(fuseTpBtn.MouseButton1Click:Connect(function()
        HisannoTeleport("fuse")
    end))
    -- ===== Auto Collect Taco =====
    local tacoCard, tacoHeader = addSection(scroll, "Auto Collect Taco", "Collect tacos automatically with the method you like", 3, 194)
    NewToggle(tacoHeader, GetBool("auto_taco", defaultOn()), function(arg)
        setTaco(arg)
        SetBool("auto_taco", arg)
    end)
    NewLabel("Method", {
        Position = UDim2.fromOffset(14, 44),
        Size = UDim2.new(1, -28, 0, 16),
        Font = Fonts.Medium,
        TextSize = FontSizes.Body,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = tacoCard,
    })
    local methodBtns = {
    }
    local function paintMethods()
        for name, item in pairs(methodBtns) do
            local active = GetTacoMethod() == name
            item.Button.BackgroundColor3 = active and Palette.Panel2 or Palette.Panel
            item.Button.BackgroundTransparency = active and 0 or 0.3
            item.Stroke.Color = active and Palette.Accent or Palette.Edge
            item.Stroke.Transparency = active and 0 or 0.6
            if item.Dot then
                item.Dot.BackgroundColor3 = active and Palette.Accent or Palette.Panel3
            end
            if item.State then
                item.State.Text = active and "ON" or "OFF"
                item.State.TextColor3 = active and Palette.Green or Palette.Dim
            end
        end
    end
    local methods = {
        {
            Name = "Insta H",
            Desc = "Pulls the taco to you, falls back to instant pickup",
        },
        {
            Name = "Instant",
            Desc = "Teleports to the taco and grabs it",
        },
        {
            Name = "Speed Up",
            Desc = "Runs to the taco with boosted speed",
        },
    }
    for index, entry in ipairs(methods) do
        local row = New("TextButton", {
            Name = "Method" .. index,
            Text = "",
            AutoButtonColor = false,
            BackgroundColor3 = Palette.Panel,
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            Position = UDim2.fromOffset(14, 62 + (index - 1) * 38),
            Size = UDim2.new(1, -28, 0, 34),
            Parent = tacoCard,
        })
        AddCorner(10, row)
        local stroke = AddStroke(Palette.Edge, 1, 0.6, row)
        local dot = New("Frame", {
            Name = "Dot",
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 12, 0.5, 0),
            Size = UDim2.fromOffset(10, 10),
            BackgroundColor3 = Palette.Panel3,
            BorderSizePixel = 0,
            Parent = row,
        })
        AddCorner(99, dot)
        NewLabel(entry.Name, {
            Position = UDim2.fromOffset(30, 4),
            Size = UDim2.new(1, -80, 0, 14),
            Font = Fonts.Bold,
            TextSize = FontSizes.Small,
            TextColor3 = Palette.Text,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = row,
        })
        NewLabel(entry.Desc, {
            Position = UDim2.fromOffset(30, 18),
            Size = UDim2.new(1, -80, 0, 12),
            TextSize = FontSizes.Badge,
            TextColor3 = Palette.Dim,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = row,
        })
        local state = NewLabel("OFF", {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -10, 0.5, 0),
            Size = UDim2.fromOffset(34, 14),
            Font = Fonts.Bold,
            TextSize = FontSizes.Badge,
            TextColor3 = Palette.Dim,
            TextXAlignment = Enum.TextXAlignment.Right,
            Parent = row,
        })
        methodBtns[entry.Name] = {
            Button = row,
            Stroke = stroke,
            Dot = dot,
            State = state,
        }
        track(row.MouseButton1Click:Connect(function()
            setTacoMethod(entry.Name)
            paintMethods()
        end))
    end
    paintMethods()
    -- ===== Auto Craft Machine =====
    local soonCard, soonHeader = addSection(scroll, "Auto Craft Machine", "Pets in, recipes out - still being built", 4, 96)
    NewLabel("COMING SOON...", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0, 58),
        Size = UDim2.new(1, -28, 0, 24),
        Font = Fonts.Black,
        TextSize = FontSizes.H3,
        TextColor3 = Palette.Accent2,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = soonCard,
    })
    NewLabel("Auto Craft Machine is still in development.", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0, 80),
        Size = UDim2.new(1, -28, 0, 16),
        TextSize = FontSizes.Badge,
        TextColor3 = Palette.Dim,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = soonCard,
    })
end
pages["Console"] = function(cnPage)
    local cnRoot = New("Frame", {
        Name = "ConsoleRoot",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Parent = cnPage,
    })
    local card = NewCard({
        Name = "Console",
        Size = UDim2.new(1, -8, 1, -8),
        BackgroundColor3 = Palette.Panel2,
        Parent = cnRoot,
    }, 12)
    NewLabel("Console", {
        Position = UDim2.fromOffset(14, 8),
        Size = UDim2.new(1, -170, 0, 20),
        Font = Fonts.Bold,
        TextSize = FontSizes.H3,
        Parent = card,
    })
    NewLabel("Everything HISANNO does, newest line at the bottom", {
        Position = UDim2.fromOffset(14, 26),
        Size = UDim2.new(1, -170, 0, 14),
        TextSize = FontSizes.Caption,
        TextColor3 = Palette.Muted,
        Parent = card,
    })
    local clearBtn = New("TextButton", {
        Text = "CLEAR",
        Font = Fonts.Bold,
        TextSize = FontSizes.Caption,
        TextColor3 = Palette.Text,
        AutoButtonColor = false,
        BackgroundColor3 = Palette.Panel3,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -12, 0, 19),
        Size = UDim2.fromOffset(78, 24),
        Parent = card,
    })
    AddCorner(8, clearBtn)
    AddStroke(Palette.Edge, 1, 0.55, clearBtn)
    track(clearBtn.MouseButton1Click:Connect(function()
        clearLogs()
    end))
    local noiseToggle = NewToggle(card, GetBool("engine_noise", false), function(arg)
        SetBool("engine_noise", arg)
    end, {
        Position = UDim2.new(1, -104, 0, 19),
        AnchorPoint = Vector2.new(1, 0.5),
    })
    local box
    if parent and parent.Parent then
        box = parent
        box.Parent = card
    else
        box = New("ScrollingFrame", {
            Name = "Log",
            BackgroundColor3 = Color3.fromRGB(9, 11, 18),
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = Palette.Accent,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            Parent = card,
        })
        AddCorner(10, box)
        New("UIListLayout", {
            Padding = UDim.new(0, 2),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = box,
        })
        parent = box
    end
    box.Position = UDim2.fromOffset(10, 44)
    box.Size = UDim2.new(1, -20, 1, -54)
    if not HSN.consoleHook then
        HSN.consoleHook = true
        pcall(function()
            track(game:GetService("LogService").MessageOut:Connect(function(arg, kind)
                if not GetBool("engine_noise", false) then
                    return
                end
                if typeof(arg) ~= "string" or arg == "" then
                    return
                end
                if kind == Enum.MessageType.MessageError then
                    return
                end
                local line = string.gsub(arg, "%s+", " ")
                logLine("[game] " .. line, Color3.fromRGB(140, 160, 195))
            end))
        end)
    end
    task.defer(function()
        pcall(function()
            box.CanvasPosition = Vector2.new(0, math.huge)
        end)
    end)
    logLine("Console ready.", Color3.fromRGB(150, 180, 220))
end
local function autoLoadCommand()
    local base = "https://raw.githubusercontent.com/SterlingEngine/HISANNO/arena/d3cb358e-hisanno/HISANNO_UI.lua"
    return 'loadstring(game:HttpGet("' .. base .. "?v=" .. tostring(Config.Version) .. '"))()'
end
local function autoLoadQueue(on, silent)
    local supported = false
    pcall(function()
        if typeof(queue_on_teleport) ~= "function" then
            return 
        end
        if on then
            queue_on_teleport(autoLoadCommand())
        else
            queue_on_teleport("")
        end
        supported = true
    end)
    if not silent then
        if not supported then
            toast("Auto Load: this executor has no queue_on_teleport")
        else
            toast(on and "Auto Load: armed - HISANNO starts again after rejoin" or "Auto Load: off")
        end
    end
    return supported
end
(function()
    local qB, visible = nil, nil
    local qB1Fill, qB1Knob, qB1ValLbl = nil, nil, nil
    local qBVis = {
        false,
        false,
        false,
    }
    local q1Pct, q1Val, q1Boost, q1OrigWS = 0.28, 64, false, nil
    local q1Fly, q1FlyConn = false, nil
    local function r10Char()
        local ch = LocalPlayer.Character
        if not ch then
            return nil, nil
        end
        return ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChild("HumanoidRootPart"), ch:FindFirstChildOfClass("Humanoid") or ch:FindFirstChildOfClass("Humanoid")
    end
    local function r10SetSpeed(pct)
        pct = math.clamp(pct, 0, 1)
        q1Pct = pct
        q1Val = math.floor((16 + pct * 184) / 4 + 0.5) * 4
        if q1Val < 16 then
            q1Val = 16
        end
        if qB1Fill then
            qB1Fill.Size = UDim2.fromScale(pct, 1)
        end
        if qB1Knob then
            qB1Knob.Position = UDim2.new(pct, 0, 0.5, 0)
        end
        if qB1ValLbl then
            qB1ValLbl.Text = tostring(q1Val)
        end
        if q1Boost then
            local hrp, hum = r10Char()
            if hum then
                hum.WalkSpeed = q1Val
            end
        end
    end
    local function r10Boost(on)
        q1Boost = on
        local hrp, hum = r10Char()
        if on then
            if hum then
                q1OrigWS = hum.WalkSpeed
                hum.WalkSpeed = q1Val
            end
            logLine("Speed BOOST: ON (" .. tostring(q1Val) .. ")", Color3.fromRGB(100, 255, 150))
        else
            if hum then
                hum.WalkSpeed = q1OrigWS or 16
            end
            q1OrigWS = nil
            logLine("Speed BOOST: OFF", Color3.fromRGB(255, 200, 100))
        end
    end
    local function r10Fly(on)
        q1Fly = on
        local root, humanoid = r10Char()
        if on then
            if not root then
                q1Fly = false
                logLine("Fly: character is loading, try again in a second", Color3.fromRGB(255, 200, 100))
                return
            end
            if humanoid then
                pcall(function()
                    humanoid.PlatformStand = true
                end)
            end
            if not q1FlyConn then
                q1FlyConn = track(HSN.RunService.RenderStepped:Connect(function(delta)
                    if not q1Fly then
                        return
                    end
                    local hrp, hum = r10Char()
                    if not hrp then
                        return
                    end
                    if hum and not hum.PlatformStand then
                        pcall(function()
                            hum.PlatformStand = true
                        end)
                    end
                    local cam = workspace.CurrentCamera
                    local cf = (cam and cam.CFrame) or hrp.CFrame
                    local move = Vector3.new(0, 0, 0)
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                        move = move + cf.LookVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                        move = move - cf.LookVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                        move = move + cf.RightVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                        move = move - cf.RightVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                        move = move + Vector3.new(0, 1, 0)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                        move = move - Vector3.new(0, 1, 0)
                    end
                    local step = math.clamp(delta or 0.016, 0, 0.1)
                    local speed = math.clamp(q1Val, 16, 400) * 1.7
                    if move.Magnitude > 0 then
                        local goal = hrp.CFrame + move.Unit * speed * step
                        pcall(function()
                            hrp.CFrame = goal
                            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                        end)
                    else
                        pcall(function()
                            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                        end)
                    end
                end))
            end
            logLine("Fly: ON (WASD, Space up, Ctrl down)", Color3.fromRGB(100, 255, 150))
        else
            if q1FlyConn then
                pcall(function()
                    q1FlyConn:Disconnect()
                end)
                q1FlyConn = nil
            end
            if humanoid then
                pcall(function()
                    humanoid.PlatformStand = false
                end)
            end
            if root then
                pcall(function()
                    root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                end)
            end
            logLine("Fly: OFF", Color3.fromRGB(255, 200, 100))
        end
    end
    local function r10Find(pats)
        local ok, list = pcall(function()
            return Workspace:GetDescendants()
        end)
        if not ok or list == nil then
            return nil
        end
        for _, val in ipairs(pats) do
            for _, name in ipairs(list) do
                local nm = tostring(name.Name or ""):lower()
                if nm:find(val, 1, true) then
                    if name:IsA("BasePart") then
                        local pp = name.Position
                        return Vector3.new(pp.X, pp.Y, pp.Z)
                    end
                    local ok, pv = pcall(function()
                        return name:GetPivot()
                    end)
                    if ok and pv and pv.Position then
                        return pv.Position
                    end
                end
            end
        end
        return nil
    end
    local function r10TP(label, pats)
        local pos = r10Find(pats)
        local hrp = r10Char()
        if not hrp then
            logLine(label .. ": no character", Color3.fromRGB(255, 200, 100))
            return 
        end
        if not pos then
            logLine(label .. ": not found", Color3.fromRGB(255, 200, 100))
            return 
        end
        local here = hrp.Position
        local flat = Vector3.new(pos.X - here.X, 0, pos.Z - here.Z)
        if flat.Magnitude < 0.5 then
            flat = Vector3.new(1, 0, 0)
        end
        flat = flat.Unit
        local stand = Vector3.new(pos.X - flat.X * 12, pos.Y + 3, pos.Z - flat.Z * 12)
        local ok = pcall(function()
            hrp.CFrame = CFrame.lookAt(stand, Vector3.new(pos.X, stand.Y, pos.Z))
            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        end)
        if ok then
            logLine(label .. ": teleported", Color3.fromRGB(100, 255, 150))
        else
            logLine(label .. ": teleport failed", Color3.fromRGB(255, 80, 80))
        end
    end
    local r10CutConns = {
    }
    local function r10Safe(name)
        local obj = name
        while obj do
            local nm = tostring(obj.Name or ""):lower()
            if nm:find("hisanno", 1, true) then
                return true
            end
            obj = obj.Parent
        end
        return false
    end
    local r10CutPat = {
        "cutscene",
        "cut scene",
        "cinematic",
        "camera cut",
        "introscene",
        "intro cut",
        "letterbox",
        "black bar",
        "blackbar",
        "vignette",
        "curtain",
    }
    local function r10KillIn(root)
        if not root then
            return 
        end
        local all = {
        }
        local ok = pcall(function()
            all[#all + 1] = root
            for _, val in ipairs(root:GetDescendants()) do
                all[#all + 1] = val
            end
        end)
        if not ok then
            return 
        end
        local victims = {
        }
        for _, val in ipairs(all) do
            local nm = tostring(val.Name or ""):lower()
            local hit = false
            for _, val in ipairs(r10CutPat) do
                if nm:find(val, 1, true) then
                    hit = true
                    break
                end
            end
            if hit and not r10Safe(val) then
                victims[#victims + 1] = val
            end
        end
        for _, val in ipairs(victims) do
            pcall(function()
                val:Destroy()
            end)
        end
    end
    local function r10Watch(root)
        if not root then
            return 
        end
        pcall(function()
            r10CutConns[#r10CutConns + 1] = root.ChildAdded:Connect(function(val)
                r10KillIn(val)
            end)
            r10CutConns[#r10CutConns + 1] = root.DescendantAdded:Connect(function(val)
                r10KillIn(val)
            end)
        end)
    end
    local r10SkipWords = {
        "skip",
        "continue",
        "tap to",
        "click to",
        "press to",
    }
    local r10HideWords = {
        "letterbox",
        "black bar",
        "bar top",
        "bar bottom",
        "cinematic",
        "cutscene",
        "vignette",
        "curtain",
        "overlay",
        "fade",
    }
    local r10Fired = setmetatable({
    }, {
        __mode = "k",
    })
    local r10NextSweep = 0
    local r10LastControls = 0
    local function r10Has(obj, list)
        local nm = string.lower(tostring(obj.Name or ""))
        for _, word in ipairs(list) do
            if string.find(nm, word, 1, true) then
                return true
            end
        end
        return false
    end
    local function r10PlayerGui()
        local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        if not pg then
            pg = LocalPlayer:FindFirstChild("PlayerGui")
        end
        return pg
    end
    local function r10Sweep()
        local pg = r10PlayerGui()
        local roots = {}
        if pg then roots[#roots + 1] = pg end
        pcall(function() roots[#roots + 1] = CoreGui end)
        pcall(function() roots[#roots + 1] = game:GetService("ReplicatedFirst") end)
        if #roots == 0 then return end
        local vx, vy = 1280, 720
        pcall(function()
            local cam = Workspace.CurrentCamera
            if cam and cam.ViewportSize.X > 0 then
                vx, vy = cam.ViewportSize.X, cam.ViewportSize.Y
            end
        end)
        local now = os.clock()
        for _, root in ipairs(roots) do
            local screens = {}
            pcall(function()
                for _, child in ipairs(root:GetChildren()) do
                    if child:IsA("ScreenGui") then screens[#screens + 1] = child end
                end
            end)
            for _, gui in ipairs(screens) do
                if not r10Safe(gui) then
                    local cutName = r10Has(gui, r10CutPat) or r10Has(gui, r10HideWords)
                    local objects = {}
                    pcall(function()
                        local all = gui:GetDescendants()
                        for index = 1, math.min(#all, 1200) do objects[index] = all[index] end
                    end)
                    for _, obj in ipairs(objects) do
                        if obj:IsA("TextButton") then
                            local label = string.lower(tostring(obj.Text or "")) .. "|" .. string.lower(tostring(obj.Name or ""))
                            local hit = false
                            for _, word in ipairs(r10SkipWords) do
                                if string.find(label, word, 1, true) then hit = true; break end
                            end
                            if hit and now - (r10Fired[obj] or 0) > 0.5 then
                                r10Fired[obj] = now
                                pcall(function()
                                    if typeof(firesignal) == "function" then
                                        firesignal(obj.MouseButton1Down)
                                        firesignal(obj.MouseButton1Up)
                                        firesignal(obj.MouseButton1Click)
                                    elseif typeof(getconnections) == "function" then
                                        for _, conn in ipairs(getconnections(obj.MouseButton1Click)) do
                                            pcall(function() conn.Fire() end)
                                        end
                                    end
                                end)
                            end
                        elseif obj:IsA("GuiObject") then
                            pcall(function()
                                local size, position = obj.AbsoluteSize, obj.AbsolutePosition
                                local color, transparency = obj.BackgroundColor3, obj.BackgroundTransparency
                                local isDark = color.R < 0.18 and color.G < 0.18 and color.B < 0.18 and transparency < 0.45
                                local isLetterbox = isDark and size.X >= vx * 0.72 and size.Y >= vy * 0.035
                                    and size.Y <= vy * 0.24 and (position.Y <= vy * 0.28 or position.Y + size.Y >= vy * 0.72)
                                local isCutOverlay = cutName or r10Has(obj, r10HideWords)
                                if (isLetterbox or isCutOverlay) and (size.X >= vx * 0.7 or size.Y >= vy * 0.7) and obj.Visible then
                                    obj.Visible = false
                                end
                            end)
                        end
                    end
                    if cutName then pcall(function() gui.Enabled = false end) end
                end
            end
        end
    end
    local function r10Restore()
        local cam = Workspace.CurrentCamera
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if cam then
            local ctype = cam.CameraType
            if ctype == Enum.CameraType.Scriptable or ctype == Enum.CameraType.Fixed then
                cam.CameraType = Enum.CameraType.Custom
            end
            if hum and cam.CameraSubject ~= hum then
                cam.CameraSubject = hum
            end
        end
        if char and hum then
            if hum.WalkSpeed <= 0.1 then
                hum.WalkSpeed = 16
            end
            local root = char:FindFirstChild("HumanoidRootPart")
            if root and root.Anchored then root.Anchored = false end
            if root and cam then
                pcall(function()
                    if (cam.CFrame.Position - root.Position).Magnitude > 60 then
                        cam.CameraType = Enum.CameraType.Custom
                        cam.CameraSubject = hum
                        cam.CFrame = CFrame.lookAt(root.Position + Vector3.new(0, 7, 12), root.Position + Vector3.new(0, 3, 0))
                    end
                end)
            end
        end
    end
    local function r10Controls()
        local now = os.clock()
        if now - r10LastControls < 1 then
            return
        end
        r10LastControls = now
        pcall(function()
            local pm = LocalPlayer.PlayerScripts:FindFirstChild("PlayerModule")
            if pm then
                local controls = require(pm):GetControls()
                if controls and not controls:GetActive() then
                    controls:Enable()
                end
            end
        end)
    end
    local r10CamConn = nil
    local function r10CamGuard(on)
        if not on then
            if r10CamConn then
                pcall(function()
                    r10CamConn:Disconnect()
                end)
                r10CamConn = nil
            end
            return
        end
        if r10CamConn then
            return
        end
        r10CamConn = track(HSN.RunService.RenderStepped:Connect(function(dt)
            pcall(function()
                if not GetBool("free_cam", false) then
                    r10Restore()
                end
                r10Controls()
            end)
            r10NextSweep = r10NextSweep - (dt or 0.016)
            if r10NextSweep <= 0 then
                r10NextSweep = 0.2
                pcall(r10Sweep)
                pcall(r10KillCutGuis)
            end
        end))
    end
    local function r10AntiCut(on)
        HSN.antiCutRunning = on and true or false
        if on then
            r10CamGuard(true)
            if #r10CutConns == 0 then
                local pg = waitForChild()
                r10KillIn(pg)
                r10Watch(pg)
                pcall(function()
                    r10KillIn(CoreGui)
                    r10Watch(CoreGui)
                end)
                pcall(function()
                    local rf = game:GetService("ReplicatedFirst")
                    r10KillIn(rf)
                    r10Watch(rf)
                end)
                pcall(function()
                    r10KillIn(Workspace)
                    r10Watch(Workspace)
                end)
            end
            pcall(r10Restore)
            pcall(r10Sweep)
            logLine("Anti Cutscene: ON", Color3.fromRGB(100, 255, 150))
        else
            r10CamGuard(false)
            for _, val in ipairs(r10CutConns) do
                pcall(function()
                    val:Disconnect()
                end)
            end
            r10CutConns = {
            }
            logLine("Anti Cutscene: OFF", Color3.fromRGB(255, 200, 100))
        end
    end
    local function qbParsePos(key, defX, defY)
        local raw = SettingsStore[key]
        if type(raw) == "string" then
            local sx, sy = string.match(raw, "(-?%d+),(-?%d+)")
            local nx, ny = tonumber(sx), tonumber(sy)
            if nx and ny then
                return nx, ny
            end
        end
        return defX, defY
    end
    local function qbDrag(frame, handle, key)
        pcall(function()
            local dragging, startX, startY, pointer = false, 0, 0, nil
            track(handle.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    pointer = input.Position
                    startX = frame.Position.X.Offset
                    startY = frame.Position.Y.Offset
                end
            end))
            track(handle.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = false
                    pcall(function()
                        SetSetting(key, tostring(frame.Position.X.Offset) .. "," .. tostring(frame.Position.Y.Offset))
                    end)
                end
            end))
            track(UserInputService.InputChanged:Connect(function(input)
                if not dragging or not pointer then
                    return
                end
                if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
                local dx = input.Position.X - pointer.X
                local dy = input.Position.Y - pointer.Y
                frame.Position = UDim2.new(1, startX + dx, 1, startY + dy)
            end))
        end)
    end
    -- ===== QB1 widget: Speed BOOST slider + Fly =====
    local function r10BuildQB()
        local qb1x, qb1y = qbParsePos("qb1_pos", -10, -128)
        local num = New("Frame", {
            Name = "QB1",
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, qb1x, 1, qb1y),
            Size = UDim2.fromOffset(210, 114),
            BackgroundColor3 = Palette.Panel,
            BorderSizePixel = 0,
            ZIndex = 30,
            Visible = GetBool("quickbar1", false),
            Parent = absoluteSize,
        })
        AddCorner(12, num)
        AddStroke(Palette.Edge, 1, 0.6, num)
        local hdr = New("Frame", {
            Name = "Header",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 30),
            ZIndex = 31,
            Parent = num,
        })
        New("ImageLabel", {
            Name = "Logo",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(9, 7),
            Size = UDim2.fromOffset(16, 16),
            Image = tween("h_mark.png", nil) or "",
            ZIndex = 32,
            Parent = hdr,
        })
        NewLabel("Quick Bar 1", {
            Position = UDim2.fromOffset(32, 0),
            Size = UDim2.new(1, -40, 0, 30),
            Font = Fonts.Bold,
            TextSize = FontSizes.Small,
            TextColor3 = Palette.Text,
            ZIndex = 32,
            Parent = hdr,
        })
        local body = New("Frame", {
            Name = "Body",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(0, 30),
            Size = UDim2.new(1, 0, 0, 84),
            ZIndex = 31,
            Parent = num,
        })
        local spdRow = New("Frame", {
            Name = "SpeedRow",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(10, 2),
            Size = UDim2.new(1, -20, 0, 24),
            ZIndex = 32,
            Parent = body,
        })
        NewLabel("Speed BOOST", {
            Size = UDim2.new(0, 92, 1, 0),
            Font = Fonts.Medium,
            TextSize = FontSizes.Caption,
            TextColor3 = Palette.Muted,
            ZIndex = 33,
            Parent = spdRow,
        })
        qB1ValLbl = NewLabel(tostring(q1Val), {
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 96, 0.5, 0),
            Size = UDim2.fromOffset(26, 16),
            Font = Fonts.Bold,
            TextSize = FontSizes.Caption,
            TextColor3 = Palette.Accent2,
            ZIndex = 33,
            Parent = spdRow,
        })
        NewToggle(spdRow, false, function(on)
            r10Boost(on)
        end, {
            ZIndex = 33,
        })
        local sl = New("TextButton", {
            Name = "SpeedSlider",
            Text = "",
            AutoButtonColor = false,
            BackgroundColor3 = Palette.Panel3,
            Position = UDim2.fromOffset(10, 32),
            Size = UDim2.new(1, -20, 0, 10),
            BorderSizePixel = 0,
            ZIndex = 32,
            Parent = body,
        })
        AddCorner(5, sl)
        qB1Fill = New("Frame", {
            Name = "Fill",
            BackgroundColor3 = Palette.Accent,
            Size = UDim2.fromScale(q1Pct, 1),
            BorderSizePixel = 0,
            ZIndex = 33,
            Parent = sl,
        })
        AddCorner(5, qB1Fill)
        qB1Knob = New("Frame", {
            Name = "Knob",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(q1Pct, 0, 0.5, 0),
            Size = UDim2.fromOffset(14, 14),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BorderSizePixel = 0,
            ZIndex = 34,
            Parent = sl,
        })
        AddCorner(99, qB1Knob)
        track(sl.MouseButton1Down:Connect(function()
            local function apply()
                local val = UserInputService:GetMouseLocation()
                local ax = sl.AbsolutePosition.X
                local aw = math.max(1, sl.AbsoluteSize.X)
                r10SetSpeed((val.X - ax) / aw)
            end
            apply()
            local result = track(UserInputService.InputChanged:Connect(function(key)
                if key.UserInputType == Enum.UserInputType.MouseMovement then
                    apply()
                end
            end))
            local val = nil
            val = track(UserInputService.InputEnded:Connect(function(key)
                if key.UserInputType == Enum.UserInputType.MouseButton1 then
                    pcall(function()
                        result:Disconnect()
                    end)
                    pcall(function()
                        val:Disconnect()
                    end)
                end
            end))
        end))
        local flyRow = New("Frame", {
            Name = "FlyRow",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(10, 50),
            Size = UDim2.new(1, -20, 0, 28),
            ZIndex = 32,
            Parent = body,
        })
        NewLabel("Fly (WASD + camera)", {
            Size = UDim2.new(1, -64, 1, 0),
            Font = Fonts.Medium,
            TextSize = FontSizes.Caption,
            TextColor3 = Palette.Muted,
            ZIndex = 33,
            Parent = flyRow,
        })
        NewToggle(flyRow, false, function(on)
            r10Fly(on)
        end, {
            ZIndex = 33,
        })
        local hide1 = New("TextButton", {
            Name = "HideQB1",
            Text = "x",
            Font = Fonts.Bold,
            TextSize = FontSizes.Small,
            TextColor3 = Palette.Muted,
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -8, 0.5, 0),
            Size = UDim2.fromOffset(22, 22),
            ZIndex = 33,
            Parent = hdr,
        })
        track(hide1.MouseButton1Click:Connect(function()
            num.Visible = false
            SetBool("quickbar1", false)
            logLine("Quick Bar 1 hidden - turn it back on in Windows", Color3.fromRGB(255, 200, 100))
        end))
        qbDrag(num, hdr, "qb1_pos")
        return num
    end
    -- ===== QB2 widget: Teleport buttons, collapsible =====
    local function connect()
        local qb2x, qb2y = qbParsePos("qb2_pos", -10, -274)
        local num = New("Frame", {
            Name = "QB2",
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, qb2x, 1, qb2y),
            Size = UDim2.fromOffset(210, 140),
            BackgroundColor3 = Palette.Panel,
            BorderSizePixel = 0,
            ZIndex = 30,
            Visible = GetBool("quickbar2", false),
            Parent = absoluteSize,
        })
        AddCorner(12, num)
        AddStroke(Palette.Edge, 1, 0.6, num)
        local hdr = New("Frame", {
            Name = "Header",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 30),
            ZIndex = 31,
            Parent = num,
        })
        New("ImageLabel", {
            Name = "Logo",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(9, 7),
            Size = UDim2.fromOffset(16, 16),
            Image = tween("h_mark.png", nil) or "",
            ZIndex = 32,
            Parent = hdr,
        })
        NewLabel("Quick Bar 2", {
            Position = UDim2.fromOffset(32, 0),
            Size = UDim2.new(1, -70, 0, 30),
            Font = Fonts.Bold,
            TextSize = FontSizes.Small,
            TextColor3 = Palette.Text,
            ZIndex = 32,
            Parent = hdr,
        })
        local col = New("TextButton", {
            Name = "Collapse",
            Text = "\226\128\147",
            Font = Fonts.Bold,
            TextSize = FontSizes.H3,
            TextColor3 = Palette.Muted,
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -8, 0.5, 0),
            Size = UDim2.fromOffset(24, 24),
            ZIndex = 33,
            Parent = hdr,
        })
        local body = New("Frame", {
            Name = "Body",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(0, 30),
            Size = UDim2.new(1, 0, 0, 110),
            ZIndex = 31,
            Parent = num,
        })
        local defs = {
            {
                "Craft Machine",
                {
                    "craft",
                },
            },
            {
                "Taco Merchant",
                {
                    "taco shop",
                    "tacoshop",
                    "taco store",
                    "tacostore",
                    "taco stand",
                    "tacostand",
                    "shop",
                    "taco merchant",
                    "merchant",
                    "taco",
                },
            },
            {
                "Fuse Machine",
                {
                    "fuse",
                },
            },
        }
        for key, val in ipairs(defs) do
            local label, pats = val[1], val[2]
            local btn = New("TextButton", {
                Name = "TP_" .. label,
                Text = label,
                Font = Fonts.Bold,
                TextSize = FontSizes.Small,
                TextColor3 = Palette.Text,
                BackgroundColor3 = Palette.Panel2,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Position = UDim2.fromOffset(10, 6 + (key - 1) * 34),
                Size = UDim2.new(1, -20, 0, 30),
                ZIndex = 32,
                Parent = body,
            })
            AddCorner(8, btn)
            AddStroke(Palette.Edge, 1, 0.6, btn)
            track(btn.MouseButton1Click:Connect(function()
                r10TP(label, pats)
            end))
        end
        track(col.MouseButton1Click:Connect(function()
            body.Visible = not body.Visible
            col.Text = body.Visible and "\226\128\147" or "+"
        end))
        local hide2 = New("TextButton", {
            Name = "HideQB2",
            Text = "x",
            Font = Fonts.Bold,
            TextSize = FontSizes.Small,
            TextColor3 = Palette.Muted,
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -36, 0.5, 0),
            Size = UDim2.fromOffset(22, 22),
            ZIndex = 33,
            Parent = hdr,
        })
        track(hide2.MouseButton1Click:Connect(function()
            num.Visible = false
            SetBool("quickbar2", false)
            logLine("Quick Bar 2 hidden - turn it back on in Windows", Color3.fromRGB(255, 200, 100))
        end))
        qbDrag(num, hdr, "qb2_pos")
        return num
    end
    qB = r10BuildQB()
    stage("build")
    local builtOk, builtResult = pcall(connect)
    if builtOk then
        visible = builtResult
        stage("built")
    else
        toast("Interface error: " .. tostring(builtResult))
    end
    stage("bars")
    r10SetSpeed(q1Pct)
    -- ===== Windows page (3 Quick Bar switches) =====
    pages["Windows"] = function(wp)
        local wroot = New("Frame", {
            Name = "WindowsRoot",
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Parent = wp,
        })
        local wlist = New("ScrollingFrame", {
            Name = "List",
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = Palette.Accent,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            Parent = wroot,
        })
        New("UIListLayout", {
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = wlist,
        })
        local result, w1h = addSection(wlist, "Quick Bar 1", "Speed BOOST and Fly", 1, 62)
        NewToggle(w1h, GetBool("quickbar1", false), function(on)
            SetBool("quickbar1", on)
            qBVis[1] = on
            if qB then
                qB.Visible = on
            end
        end)
        local rotated, w2h = addSection(wlist, "Quick Bar 2", "Fast Teleport to Craft Machine/Taco Merchant", 2, 62)
        NewToggle(w2h, GetBool("quickbar2", false), function(on)
            SetBool("quickbar2", on)
            qBVis[2] = on
            if visible then
                visible.Visible = on
            end
        end)
        local boostCard, w3h = addSection(wlist, "Quick Bar 3", "COMING SOON...", 3, 62)
        NewToggle(w3h, GetBool("quickbar3", false), function(on)
            SetBool("quickbar3", on)
            qBVis[3] = on
            logLine("Quick Bar 3: COMING SOON...", Color3.fromRGB(255, 200, 100))
        end)
    end
    pcall(function()
        if typeof(getgenv) == "function" then
            local val = getgenv()
            val.HISANNO_R10 = {
                setSpeed = function(val)
                    r10SetSpeed(val)
                end,
                boostOn = function()
                    return q1Boost
                end,
                flyOn = function()
                    return q1Fly
                end,
                find = r10Find,
                antiCutOn = function()
                    return #r10CutConns > 0
                end,
                cutNames = function()
                    local out = {
                    }
                    pcall(function()
                        for _, val in ipairs(waitForChild():GetDescendants()) do
                            local nm = tostring(val.Name or "")
                            if nm:sub(1, 3) == "Cut" and #nm == 4 then
                                out[#out + 1] = nm
                            end
                        end
                    end)
                    return out
                end,
            }
        end
    end)
    pages["r10_anti"] = r10AntiCut
end)()
;
pages["Settings"] = function(arg)
    local root = New("Frame", {
        Name = "SettingsRoot",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Parent = arg,
    })
    local list = New("ScrollingFrame", {
        Name = "List",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Palette.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Parent = root,
    })
    New("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = list,
    })
    local function safe(build)
        local ok, err = pcall(build)
        if not ok then
            NewLabel("Settings error: " .. tostring(err), {
                Position = UDim2.fromOffset(14, 0),
                Size = UDim2.new(1, -28, 0, 16),
                TextSize = FontSizes.Caption,
                TextColor3 = Palette.Red,
                LayoutOrder = 99,
                Parent = list,
            })
        end
    end
    safe(function()
        local sizeCard, sizeHeader = addSection(list, "Menu Size", "Drag the slider - the window resizes right away", 1, 72)
        local sizeRow = New("Frame", {
            Name = "SizeRow",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(12, 44),
            Size = UDim2.new(1, -24, 0, 22),
            Parent = sizeCard,
        })
        local trackBar = New("Frame", {
            Name = "SizeTrack",
            BackgroundColor3 = Palette.Panel3,
            BorderSizePixel = 0,
            Position = UDim2.fromOffset(2, 7),
            Size = UDim2.new(1, -92, 0, 8),
            Parent = sizeRow,
        })
        AddCorner(4, trackBar)
        local trackFill = New("Frame", {
            Name = "SizeFill",
            BackgroundColor3 = Palette.Accent,
            BorderSizePixel = 0,
            Size = UDim2.new(0, 0, 1, 0),
            Parent = trackBar,
        })
        AddCorner(4, trackFill)
        local trackKnob = New("Frame", {
            Name = "SizeKnob",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0, 0, 0.5, 0),
            Size = UDim2.fromOffset(16, 16),
            BackgroundColor3 = Palette.Text,
            BorderSizePixel = 0,
            Parent = trackBar,
        })
        AddCorner(8, trackKnob)
        local sizeValue = New("TextLabel", {
            Name = "SizeValue",
            BackgroundTransparency = 1,
            Position = UDim2.new(1, -84, 0, 0),
            Size = UDim2.fromOffset(82, 22),
            Font = Fonts.Bold,
            TextSize = FontSizes.Body,
            TextColor3 = Palette.Accent2,
            TextXAlignment = Enum.TextXAlignment.Right,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = "",
            Parent = sizeRow,
        })
        local MIN_SCALE, MAX_SCALE = 0.7, 1.4
        local function paintSize(scale)
            scale = math.clamp(tonumber(scale) or 1, MIN_SCALE, MAX_SCALE)
            local t = (scale - MIN_SCALE) / (MAX_SCALE - MIN_SCALE)
            trackFill.Size = UDim2.new(t, 0, 1, 0)
            trackKnob.Position = UDim2.new(t, 0, 0.5, 0)
            sizeValue.Text = tostring(math.floor(scale * 100 + 0.5)) .. "%"
        end
        local function applyScale(scale)
            scale = math.clamp(scale, MIN_SCALE, MAX_SCALE)
            SetSetting("menu_scale", string.format("%.2f", scale))
            paintSize(scale)
            if typeof(relayout) == "function" then
                pcall(relayout)
            end
        end
        local scaleTouching = false
        local function scaleFromX(x)
            local ok, value = pcall(function()
                local absX = trackBar.AbsolutePosition.X
                local w = trackBar.AbsoluteSize.X
                if not w or w <= 0 then
                    return nil
                end
                local t = math.clamp((x - absX) / w, 0, 1)
                return MIN_SCALE + t * (MAX_SCALE - MIN_SCALE)
            end)
            if ok then
                return value
            end
            return nil
        end
        pcall(function()
            track(trackBar.InputBegan:Connect(function(input)
                local u = input.UserInputType
                if u == Enum.UserInputType.MouseButton1 or u == Enum.UserInputType.Touch then
                    scaleTouching = true
                    local value = scaleFromX(input.Position.X)
                    if value then
                        applyScale(value)
                    end
                end
            end))
            track(UserInputService.InputChanged:Connect(function(input)
                if not scaleTouching then
                    return
                end
                local u = input.UserInputType
                if u == Enum.UserInputType.MouseMovement or u == Enum.UserInputType.Touch then
                    local value = scaleFromX(input.Position.X)
                    if value then
                        applyScale(value)
                    end
                end
            end))
            track(UserInputService.InputEnded:Connect(function(input)
                local u = input.UserInputType
                if u == Enum.UserInputType.MouseButton1 or u == Enum.UserInputType.Touch then
                    scaleTouching = false
                end
            end))
        end)
        paintSize(tonumber(SettingsStore.menu_scale) or 1)
    end)
    safe(function()
        local overhead, overheadHeader = addSection(list, "Overhead Tag", "Discord channel on top, your nickname below", 2, 62)
        NewToggle(overheadHeader, GetBool("overhead", true), function(val)
            SetBool("overhead", val)
            if typeof(reapplyTheme) == "function" then
                pcall(reapplyTheme)
            end
        end)
    end)
    safe(function()
        local autoLoad, autoLoadHeader = addSection(list, "Auto Load", "Reload the script automatically after rejoin or server hop.", 3, 62)
        NewToggle(autoLoadHeader, GetBool("auto_load", false), function(val)
            SetBool("auto_load", val)
            pcall(function()
                autoLoadQueue(val)
            end)
        end)
    end)
    safe(function()
        local card = addSection(list, "About", "Settings are saved to HISANNO/settings.txt", 4, 76)
        NewLabel("Version " .. Config.Version .. " · b" .. tostring(Config.Build), {
            Position = UDim2.fromOffset(14, 42),
            Size = UDim2.new(1, -28, 0, 16),
            Font = Fonts.Bold,
            TextSize = FontSizes.Caption,
            TextColor3 = Palette.Text,
            Parent = card,
        })
        NewLabel(Config.Discord, {
            Position = UDim2.fromOffset(14, 58),
            Size = UDim2.new(1, -28, 0, 14),
            TextSize = FontSizes.Badge,
            TextColor3 = Palette.Muted,
            Parent = card,
        })
        local layoutInfo = NewLabel("", {
            Name = "LayoutInfo",
            Position = UDim2.fromOffset(14, 58),
            Size = UDim2.new(1, -28, 0, 14),
            TextSize = FontSizes.Badge,
            TextColor3 = Palette.Dim,
            TextXAlignment = Enum.TextXAlignment.Right,
            Parent = card,
        })
        task.spawn(function()
            task.wait(1)
            pcall(function()
                local body = HSN.bodyFrame and HSN.bodyFrame.AbsoluteSize or Vector2.new(0, 0)
                local page = HSN.home and HSN.home.Home and HSN.home.Home.AbsoluteSize or Vector2.new(0, 0)
                layoutInfo.Text = string.format("body %dx%d · page %dx%d · x%.2f · img %s",
                    math.floor(body.X), math.floor(body.Y), math.floor(page.X), math.floor(page.Y),
                    tonumber(uiScale) or 0, brandImages.Banner and "ok" or "no")
            end)
        end)
    end)
end
do
    local quality = nil
    local getService
    local on = {
        on = false,
        keys = {},
        look = false,
        savedType = nil,
        conn = nil,
    }
    local function setAntiLag(arg)
        local shouldRun = arg == true or GetBool("ultra", false)
        if getService then
            getService(shouldRun, GetBool("ultra", false))
        end
        if arg then
            logLine("Anti-Lag on - full visual cleanup active.", Color3.fromRGB(100, 255, 150))
        else
            logLine("Anti-Lag off." .. (shouldRun and " ULTRA MODE is still active." or ""), Color3.fromRGB(200, 220, 255))
        end
    end
    local ultraOn = false
    local ultraMode = false
    local parts = nil
    local ultraConn = nil
    local lightingConn = nil
    local stripMap = {
        ParticleEmitter = true,
        Trail = true,
        Smoke = true,
        Fire = true,
        Sparkles = true,
        Beam = true,
        Texture = true,
        Decal = true,
        PointLight = true,
        SpotLight = true,
        SurfaceLight = true,
        SpecialMesh = true,
        ForceField = true,
        BlurEffect = true,
        BloomEffect = true,
        SunRaysEffect = true,
        ColorCorrectionEffect = true,
        DepthOfFieldEffect = true,
        ChromaticAberrationEffect = true,
        Atmosphere = true,
        Sky = true,
        Explosion = true,
        Highlight = true,
        VideoFrame = true,
        Shirt = true,
        Pants = true,
        ShirtGraphic = true,
        BlockMesh = true,
        CylinderMesh = true,
        BillboardGui = true,
        SurfaceGui = true,
        SelectionBox = true,
        SelectionSphere = true,
        Clouds = true,
        SurfaceAppearance = true,
        Accessory = true,
        CharacterMesh = true,
        WrapLayer = true,
        WrapTarget = true,
    }
    local antiLagMap = {
        ParticleEmitter = true, Trail = true, Smoke = true, Fire = true,
        Sparkles = true, Beam = true, Texture = true, Decal = true,
        PointLight = true, SpotLight = true, SurfaceLight = true,
        ForceField = true, BlurEffect = true, BloomEffect = true,
        SunRaysEffect = true, ColorCorrectionEffect = true,
        DepthOfFieldEffect = true, ChromaticAberrationEffect = true,
        Atmosphere = true, Sky = true, Explosion = true, Clouds = true,
        SurfaceAppearance = true,
    }
    local function isHISANNOObject(obj)
        while obj do
            if obj.Name == "HISANNO_UI" or obj.Name == "HisannoOverhead" then
                return true
            end
            obj = obj.Parent
        end
        return false
    end
    local function isDiceMenuObject(obj)
        while obj do
            if string.find(string.lower(obj.Name), "dice", 1, true) then
                return true
            end
            obj = obj.Parent
        end
        return false
    end
    local function isProtectedGameGui(obj)
        while obj do
            local name = string.lower(obj.Name)
            local compactName = string.gsub(name, "[^%w]", "")
            if string.find(name, "settings", 1, true) or string.find(compactName, "autoroll", 1, true) then
                return true
            end
            obj = obj.Parent
        end
        return false
    end
    local function hasRollAncestor(obj)
        local node = obj
        while node do
            if string.find(string.lower(node.Name), "roll", 1, true) then
                return true
            end
            node = node.Parent
        end
        return false
    end
    local function sanitizeUltraGui(obj)
        if not ultraOn or not ultraMode or not obj or isHISANNOObject(obj) or isDiceMenuObject(obj) or isProtectedGameGui(obj) then return end
        if not parts then return end
        if hasRollAncestor(obj) and (obj:IsA("GuiObject") or obj:IsA("ScreenGui")) then
            pcall(function() obj:Destroy() end)
            return
        end
        if obj:IsA("UIGradient") then
            local saved = parts.gui[obj] or {}
            if saved.Enabled == nil then saved.Enabled = obj.Enabled end
            parts.gui[obj] = saved
            pcall(function() obj.Enabled = false end)
            return
        elseif obj:IsA("UIScale") then
            local saved = parts.gui[obj] or {}
            if saved.Scale == nil then saved.Scale = obj.Scale end
            parts.gui[obj] = saved
            pcall(function() obj.Scale = 1 end)
            return
        elseif not obj:IsA("GuiObject") then
            return
        end
        local saved = parts.gui[obj] or {}
        pcall(function()
            if saved.BackgroundColor3 == nil then saved.BackgroundColor3 = obj.BackgroundColor3 end
            if saved.BackgroundTransparency == nil then saved.BackgroundTransparency = obj.BackgroundTransparency end
        end)
        if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
            pcall(function()
                if saved.Image == nil then saved.Image = obj.Image end
                if saved.ImageColor3 == nil then saved.ImageColor3 = obj.ImageColor3 end
                obj.Image = ""
                obj.ImageColor3 = Color3.fromRGB(150, 150, 150)
            end)
        end
        if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
            pcall(function()
                if saved.TextColor3 == nil then saved.TextColor3 = obj.TextColor3 end
                obj.TextColor3 = Color3.fromRGB(205, 205, 205)
            end)
        end
        pcall(function()
            obj.BackgroundColor3 = Color3.fromRGB(112, 112, 112)
        end)
        parts.gui[obj] = saved
    end
    local function stopAnimator(animator)
        if not ultraOn or not animator or not animator:IsA("Animator") or not parts then return end
        parts.animators = parts.animators or setmetatable({}, { __mode = "k" })
        if parts.animators[animator] then return end
        pcall(function()
            for _, animationTrack in ipairs(animator:GetPlayingAnimationTracks()) do
                pcall(function() animationTrack:Stop(0) end)
            end
        end)
        pcall(function()
            parts.animators[animator] = animator.AnimationPlayed:Connect(function(animationTrack)
                if ultraOn then pcall(function() animationTrack:Stop(0) end) end
            end)
        end)
    end
    local function restoreUltraGui()
        if not parts then return end
        for obj, saved in pairs(parts.gui or {}) do
            if obj and obj.Parent then
                pcall(function()
                    if saved.Enabled ~= nil then obj.Enabled = saved.Enabled end
                    if saved.Scale ~= nil then obj.Scale = saved.Scale end
                    if saved.BackgroundColor3 then obj.BackgroundColor3 = saved.BackgroundColor3 end
                    if saved.BackgroundTransparency ~= nil then obj.BackgroundTransparency = saved.BackgroundTransparency end
                    if saved.Image ~= nil then obj.Image = saved.Image end
                    if saved.ImageColor3 then obj.ImageColor3 = saved.ImageColor3 end
                    if saved.TextColor3 then obj.TextColor3 = saved.TextColor3 end
                end)
            end
        end
        for _, connection in pairs(parts.animators or {}) do pcall(function() connection:Disconnect() end) end
        parts.gui = setmetatable({}, { __mode = "k" })
        parts.animators = setmetatable({}, { __mode = "k" })
    end
    local function runCleanup(useUltra)
        local num = 0
        local activeMap = useUltra and stripMap or antiLagMap
        pcall(function()
            for key, val in ipairs(Workspace:GetDescendants()) do
                if val.Name ~= "HisannoOverhead" then
                    if activeMap[val.ClassName] then
                        pcall(function()
                            val:Destroy()
                        end)
                        num = num + 1
                    elseif useUltra and (val:IsA("UIGradient") or val:IsA("UIScale") or val:IsA("GuiObject")) then
                        sanitizeUltraGui(val)
                    elseif val:IsA("Animator") then
                        stopAnimator(val)
                    elseif parts and val:IsA("BasePart") then
                        pcall(function()
                            local st = parts.parts[val]
                            if not st then
                                st = {
                                    cs = val.CastShadow,
                                    material = val.Material,
                                    color = val.Color,
                                    reflectance = val.Reflectance,
                                }
                                if val.ClassName == "MeshPart" then
                                    st.tid = val.TextureID
                                end
                                parts.parts[val] = st
                            end
                            val.CastShadow = false
                            pcall(function()
                                val.Material = Enum.Material.SmoothPlastic
                                val.Reflectance = 0
                                if useUltra then val.Color = Color3.fromRGB(128, 128, 128) end
                            end)
                            pcall(function()
                                if val.ClassName == "MeshPart" then
                                    val.TextureID = ""
                                end
                            end)
                        end)
                    end
                end
            end
            if useUltra then
                local playerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
                if playerGui then
                    for _, guiObject in ipairs(playerGui:GetDescendants()) do
                        sanitizeUltraGui(guiObject)
                    end
                end
            end
            local tr = Workspace:FindFirstChildOfClass("Terrain")
            if tr then
                pcall(function()
                    if parts and not parts.terrain then
                        parts.terrain = {
                            wv = tr.WaterWaveSize,
                            ws = tr.WaterWaveSpeed,
                            wr = tr.WaterReflectance,
                            wt = tr.WaterTransparency,
                            dec = tr.Decoration,
                        }
                    end
                    tr.WaterWaveSize = 0
                    tr.WaterWaveSpeed = 0
                    tr.WaterReflectance = 0
                    tr.WaterTransparency = 1
                    tr.Decoration = false
                end)
            end
            for key, val in ipairs(game:GetService("Lighting"):GetDescendants()) do
                if activeMap[val.ClassName] then
                    pcall(function()
                        val:Destroy()
                    end)
                    num = num + 1
                end
            end
        end)
        return num
    end
    getService = function(arg, useUltra)
        arg = (arg == true)
        useUltra = arg and useUltra == true
        if arg == ultraOn and (not arg or useUltra == ultraMode) then
            return
        end
        local wasOn = ultraOn
        ultraOn = arg
        if arg then
            if not wasOn then
                parts = {
                    parts = setmetatable({}, { __mode = "k" }),
                    gui = setmetatable({}, { __mode = "k" }),
                    animators = setmetatable({}, { __mode = "k" }),
                    terrain = nil,
                    quality = nil,
                    shadows = nil,
                }
            pcall(function()
                parts.quality = settings().Rendering.QualityLevel
                parts.meshDetail = settings().Rendering.MeshPartDetailLevel
            end)
            pcall(function()
                local lighting = game:GetService("Lighting")
                parts.shadows = lighting.GlobalShadows
                parts.lighting = {
                    Brightness = lighting.Brightness,
                    FogStart = lighting.FogStart,
                    FogEnd = lighting.FogEnd,
                    ExposureCompensation = lighting.ExposureCompensation,
                    ShadowSoftness = lighting.ShadowSoftness,
                    EnvironmentDiffuseScale = lighting.EnvironmentDiffuseScale,
                    EnvironmentSpecularScale = lighting.EnvironmentSpecularScale,
                }
            end)
            end
            if wasOn and ultraMode and not useUltra then
                restoreUltraGui()
            end
            ultraMode = useUltra
            -- Anti-Lag removes effects; ULTRA also freezes model/UI animation and strips textures into grayscale.
            local result = runCleanup(ultraMode)
            if not ultraConn then
                ultraConn = track(Workspace.DescendantAdded:Connect(function(arg)
                    task.defer(function()
                        pcall(function()
                            if arg.Name == "HisannoOverhead" then
                                return 
                            end
                            if arg:IsA("Animator") then
                                stopAnimator(arg)
                            elseif ultraMode and (arg:IsA("UIGradient") or arg:IsA("UIScale") or arg:IsA("GuiObject")) then
                                sanitizeUltraGui(arg)
                            elseif (ultraMode and stripMap[arg.ClassName]) or (not ultraMode and antiLagMap[arg.ClassName]) then
                                arg:Destroy()
                            elseif parts and arg:IsA("BasePart") then
                                pcall(function()
                                    local st = parts.parts[arg]
                                    if not st then
                                        st = {
                                            cs = arg.CastShadow,
                                            material = arg.Material,
                                            color = arg.Color,
                                            reflectance = arg.Reflectance,
                                        }
                                        if arg.ClassName == "MeshPart" then
                                            st.tid = arg.TextureID
                                        end
                                        parts.parts[arg] = st
                                    end
                                    arg.CastShadow = false
                                    pcall(function()
                                        arg.Material = Enum.Material.SmoothPlastic
                                        arg.Reflectance = 0
                                        if ultraMode then arg.Color = Color3.fromRGB(128, 128, 128) end
                                    end)
                                    pcall(function()
                                        if arg.ClassName == "MeshPart" then
                                            arg.TextureID = ""
                                        end
                                    end)
                                end)
                            end
                        end)
                    end)
                end))
                lightingConn = track(game:GetService("Lighting").DescendantAdded:Connect(function(arg)
                    task.defer(function()
                        pcall(function()
                            if (ultraMode and stripMap[arg.ClassName]) or (not ultraMode and antiLagMap[arg.ClassName]) then
                                arg:Destroy()
                            end
                        end)
                    end)
                end))
                local playerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
                if playerGui then
                    parts.guiWatcher = track(playerGui.DescendantAdded:Connect(function(obj)
                        task.defer(function() sanitizeUltraGui(obj) end)
                    end))
                end
            end
            pcall(function()
                local ulLight = game:GetService("Lighting")
                ulLight.GlobalShadows = false
                ulLight.ShadowSoftness = 0
                ulLight.EnvironmentDiffuseScale = 0
                ulLight.EnvironmentSpecularScale = 0
                ulLight.FogStart = 0
                ulLight.FogEnd = 100000
                ulLight.ExposureCompensation = 0
                ulLight.Brightness = 2
            end)
            pcall(function()
                Workspace.GlobalWind = Vector3.new(0, 0, 0)
            end)
            pcall(function()
                settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
            end)
            pcall(function()
                settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
            end)
            logLine((ultraMode and "ULTRA MODE" or "Anti-Lag") .. " on - stripped " .. result .. " visual objects, watching events.", Color3.fromRGB(255, 140, 100))
        else
            if ultraConn then
                pcall(function()
                    ultraConn:Disconnect()
                end)
                ultraConn = nil
            end
            if lightingConn then
                pcall(function()
                    lightingConn:Disconnect()
                end)
                lightingConn = nil
            end
            ultraMode = false
            if parts then
                restoreUltraGui()
                pcall(function()
                    if parts.shadows ~= nil then
                        game:GetService("Lighting").GlobalShadows = parts.shadows
                    end
                    if parts.quality ~= nil then
                        settings().Rendering.QualityLevel = parts.quality
                    end
                    if parts.meshDetail ~= nil then
                        settings().Rendering.MeshPartDetailLevel = parts.meshDetail
                    end
                    if parts.lighting then
                        local lighting = game:GetService("Lighting")
                        for property, value in pairs(parts.lighting) do
                            pcall(function()
                                lighting[property] = value
                            end)
                        end
                    end
                end)
                pcall(function()
                    for val, cs in pairs(parts.parts) do
                        pcall(function()
                            if val.Parent then
                                val.CastShadow = cs.cs
                                if cs.material ~= nil then
                                    val.Material = cs.material
                                end
                                if cs.color ~= nil then val.Color = cs.color end
                                if cs.reflectance ~= nil then val.Reflectance = cs.reflectance end
                                if cs.tid ~= nil and val.ClassName == "MeshPart" then
                                    val.TextureID = cs.tid
                                end
                            end
                        end)
                    end
                end)
                pcall(function()
                    if parts.terrain then
                        local tr = Workspace:FindFirstChildOfClass("Terrain")
                        if tr then
                            tr.WaterWaveSize = parts.terrain.wv
                            tr.WaterWaveSpeed = parts.terrain.ws
                            tr.WaterReflectance = parts.terrain.wr
                            tr.WaterTransparency = parts.terrain.wt
                            tr.Decoration = parts.terrain.dec
                        end
                    end
                end)
                parts = nil
            end
            logLine("ULTRA MODE off.", Color3.fromRGB(200, 220, 255))
        end
    end
    local function setFpsBoost(arg)
        local result = game:GetService("Lighting")
        if arg then
            if quality then
                return 
            end
            quality = {
            }
            pcall(function()
                quality.quality = settings().Rendering.QualityLevel
                settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
            end)
            pcall(function()
                quality.meshDetail = settings().Rendering.MeshPartDetailLevel
                settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
            end)
            pcall(function()
                quality.shadows = result.GlobalShadows
                result.GlobalShadows = false
                quality.brightness = result.Brightness
                result.Brightness = 3
                quality.fogEnd = result.FogEnd
                result.FogEnd = 100000
                quality.ambient = result.Ambient
                result.Ambient = Color3.fromRGB(255, 255, 255)
                quality.outdoor = result.OutdoorAmbient
                result.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
                quality.clockTime = result.ClockTime
                result.ClockTime = 12
                quality.envDiffuse = result.EnvironmentDiffuseScale
                result.EnvironmentDiffuseScale = 0
                quality.envSpecular = result.EnvironmentSpecularScale
                result.EnvironmentSpecularScale = 0
            end)
            pcall(function()
                for key, val in ipairs(result:GetDescendants()) do
                    if val:IsA("PostEffect") or val:IsA("Sky") or val:IsA("Atmosphere") or val:IsA("Clouds") then
                        val:Destroy()
                    end
                end
            end)
            logLine("FPS Boost applied - graphics lowered (Fullbright / Low Graphics).", Color3.fromRGB(100, 255, 150))
        else
            if not quality then
                return 
            end
            pcall(function()
                settings().Rendering.QualityLevel = quality.quality or Enum.QualityLevel.Automatic
                settings().Rendering.MeshPartDetailLevel = quality.meshDetail or Enum.MeshPartDetailLevel.Automatic
            end)
            pcall(function()
                if quality.shadows ~= nil then
                    result.GlobalShadows = quality.shadows
                end
                if quality.brightness then
                    result.Brightness = quality.brightness
                end
                if quality.fogEnd then
                    result.FogEnd = quality.fogEnd
                end
                if quality.ambient then
                    result.Ambient = quality.ambient
                end
                if quality.outdoor then
                    result.OutdoorAmbient = quality.outdoor
                end
                if quality.clockTime then
                    result.ClockTime = quality.clockTime
                end
                if quality.envDiffuse then
                    result.EnvironmentDiffuseScale = quality.envDiffuse
                end
                if quality.envSpecular then
                    result.EnvironmentSpecularScale = quality.envSpecular
                end
            end)
            quality = nil
            logLine("FPS Boost off - graphics restored.", Color3.fromRGB(200, 220, 255))
        end
    end
    local function setFpsUnlock(arg)
        local val = nil
        pcall(function()
            val = setfpscap
        end)
        if type(val) ~= "function" then
            pcall(function()
                local genv = getgenv()
                if type(rawget(genv, "setfpscap")) == "function" then
                    val = rawget(genv, "setfpscap")
                end
            end)
        end
        if arg then
            if type(val) == "function" then
                pcall(function()
                    val(0)
                end)
                logLine("FPS Unlocker on - frame cap removed.", Color3.fromRGB(100, 255, 150))
            else
                logLine("FPS Unlocker needs setfpscap in your executor.", Color3.fromRGB(255, 200, 100))
            end
        else
            if type(val) == "function" then
                pcall(function()
                    val(60)
                end)
            end
            logLine("FPS Unlocker off - frame cap back to 60.", Color3.fromRGB(200, 220, 255))
        end
    end
    local function applyFov(arg)
        local num = tonumber(arg)
        if not num then
            return nil
        end
        num = math.floor(num)
        if num < 30 then
            num = 30
        end
        if num > 120 then
            num = 120
        end
        pcall(function()
            local currentcamera = Workspace.CurrentCamera
            if currentcamera then
                currentcamera.FieldOfView = num
            end
        end)
        return num
    end
    local function cross(arg, right, cos)
        local num, sine = math.cos(cos), math.sin(cos)
        local result = right:Cross(arg)
        return arg * num + result * sine + right * (right:Dot(arg)) * (1 - num)
    end
    local freeCamPad = nil
    local function buildPanel()
        if freeCamPad then
            return freeCamPad
        end
        freeCamPad = New("Frame", {
            Name = "FreeCamPad",
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(156, 156),
            Position = UDim2.new(1, -168, 1, -168),
            ZIndex = 30,
            Visible = false,
            Parent = absoluteSize,
        })
        local function fcBtn(fcT, fcX, fcY, fcK)
            local result = New("TextButton", {
                Text = fcT,
                AutoButtonColor = false,
                BackgroundColor3 = Palette.Panel2,
                BackgroundTransparency = 0.25,
                TextColor3 = Palette.Text,
                Font = Fonts.Bold,
                TextSize = 24,
                Size = UDim2.fromOffset(46, 46),
                Position = UDim2.fromOffset(fcX, fcY),
                ZIndex = 31,
                Parent = freeCamPad,
            })
            AddCorner(12, result)
            result.MouseButton1Down:Connect(function()
                if on.on then
                    on.keys[fcK] = "pad"
                end
            end)
            result.MouseButton1Up:Connect(function()
                on.keys[fcK] = nil
            end)
            result.MouseLeave:Connect(function()
                on.keys[fcK] = nil
            end)
            return result
        end
        fcBtn("W", 55, 0, "W")
        fcBtn("A", 5, 55, "A")
        fcBtn("S", 55, 55, "S")
        fcBtn("D", 105, 55, "D")
        fcBtn("E", 5, 110, "E")
        fcBtn("Q", 105, 110, "Q")
        return freeCamPad
    end
    local function findFirstChildOfClass(arg)
        local currentcamera = Workspace.CurrentCamera
        if arg then
            if on.on or not currentcamera then
                return 
            end
            on.on = true
            on.keys = {
            }
            on.look = false
            on.savedType = currentcamera.CameraType
            pcall(function()
                if not (UserInputService and UserInputService.KeyboardEnabled) then
                    return 
                end
                local arg = LocalPlayer and LocalPlayer.Character
                local result = arg and arg:FindFirstChildOfClass("Humanoid")
                if result then
                    on.savedWS = result.WalkSpeed
                    result.WalkSpeed = 0
                end
            end)
            pcall(function()
                currentcamera.CameraType = Enum.CameraType.Scriptable
            end)
            pcall(function()
                local val = buildPanel()
                val.Visible = (UserInputService and UserInputService.TouchEnabled == true and UserInputService.KeyboardEnabled ~= true)
            end)
            local fcTouch = nil
            on.conn2 = track(UserInputService.InputChanged:Connect(function(fcInp, fcGp)
                if fcGp or not on.on then
                    return 
                end
                if fcInp.UserInputType == Enum.UserInputType.Touch then
                    local fcPos = fcInp.Position
                    if fcTouch then
                        local fcDx = -(fcPos.X - fcTouch.X) * 0.005
                        local fcDy = -(fcPos.Y - fcTouch.Y) * 0.005
                        pcall(function()
                            local fcCam = Workspace.CurrentCamera
                            if not fcCam then
                                return 
                            end
                            local fcCf = fcCam.CFrame
                            local fcLook = cross(fcCf.LookVector, fcCf.RightVector, fcDy)
                            local fcUp = cross(fcCf.UpVector, fcCf.RightVector, fcDy)
                            fcLook = cross(fcLook, Vector3.new(0, 1, 0), fcDx)
                            fcUp = cross(fcUp, Vector3.new(0, 1, 0), fcDx)
                            fcCam.CFrame = CFrame.lookAt(fcCf.Position, fcCf.Position + fcLook, fcUp)
                        end)
                    end
                    fcTouch = fcPos
                end
            end))
            on.conn3 = track(UserInputService.InputEnded:Connect(function(fcInp)
                if fcInp.UserInputType == Enum.UserInputType.Touch then
                    fcTouch = nil
                end
            end))
            on.conn = track(HSN.RunService.RenderStepped:Connect(function(arg)
                pcall(function()
                    local currentcamera = Workspace.CurrentCamera
                    if not currentcamera then
                        return 
                    end
                    for key in pairs(on.keys) do
                        if key == "Shift" then
                            if not (UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)) then
                                on.keys.Shift = nil
                            end
                        elseif on.keys[key] ~= "pad" and not UserInputService:IsKeyDown(Enum.KeyCode[key]) then
                            on.keys[key] = nil
                        end
                    end
                    local cframe = currentcamera.CFrame
                    local new = Vector3.new(0, 0, 0)
                    if on.keys.W then
                        new = new + cframe.LookVector
                    end
                    if on.keys.S then
                        new = new - cframe.LookVector
                    end
                    if on.keys.D then
                        new = new + cframe.RightVector
                    end
                    if on.keys.A then
                        new = new - cframe.RightVector
                    end
                    if on.keys.E then
                        new = new + cframe.UpVector
                    end
                    if on.keys.Q then
                        new = new - cframe.UpVector
                    end
                    local magnitude = new.Magnitude
                    if magnitude > 0 then
                        local flag = on.keys.Shift and 26 or 68
                        local num = cframe.Position + new.Unit * (flag * (arg or 0.016))
                        currentcamera.CFrame = CFrame.lookAt(num, num + cframe.LookVector, cframe.UpVector)
                    end
                    if on.look then
                        local result = UserInputService:GetMouseDelta()
                        local driftX = -(result.X or 0) * 0.005
                        local driftY = -(result.Y or 0) * 0.005
                        local card = cross(cframe.LookVector, cframe.RightVector, driftY)
                        local cFrame = cross(cframe.UpVector, cframe.RightVector, driftY)
                        card = cross(card, Vector3.new(0, 1, 0), driftX)
                        cFrame = cross(cFrame, Vector3.new(0, 1, 0), driftX)
                        local position = cframe.Position
                        currentcamera.CFrame = CFrame.lookAt(position, position + card, cFrame)
                    end
                end)
            end))
            logLine("Free Camera on - WASD + QE to fly, hold right mouse to look.", Color3.fromRGB(100, 255, 150))
        else
            if not on.on then
                return 
            end
            on.on = false
            if on.conn then
                pcall(function()
                    on.conn:Disconnect()
                end)
                on.conn = nil
            end
            if on.conn2 then
                pcall(function()
                    on.conn2:Disconnect()
                end)
                on.conn2 = nil
            end
            if on.conn3 then
                pcall(function()
                    on.conn3:Disconnect()
                end)
                on.conn3 = nil
            end
            pcall(function()
                if freeCamPad then
                    freeCamPad.Visible = false
                end
            end)
            pcall(function()
                if currentcamera and on.savedType then
                    currentcamera.CameraType = on.savedType
                end
            end)
            pcall(function()
                local val = LocalPlayer and LocalPlayer.Character
                local arg = val and val:FindFirstChildOfClass("Humanoid")
                if arg and on.savedWS then
                    arg.WalkSpeed = on.savedWS
                end
                on.savedWS = nil
            end)
            logLine("Free Camera off.", Color3.fromRGB(200, 220, 255))
        end
    end
    track(UserInputService.InputBegan:Connect(function(arg, processed)
        if processed or not on.on then
            return 
        end
        if arg.UserInputType == Enum.UserInputType.Keyboard then
            local flag = arg.KeyCode and arg.KeyCode.Name or ""
            if flag == "W" or flag == "A" or flag == "S" or flag == "D" or flag == "Q" or flag == "E" then
                on.keys[flag] = true
            elseif flag == "LeftShift" or flag == "RightShift" then
                on.keys.Shift = true
            end
        elseif arg.UserInputType == Enum.UserInputType.MouseButton2 then
            on.look = true
        end
    end))
    track(UserInputService.InputEnded:Connect(function(arg)
        if arg.UserInputType == Enum.UserInputType.Keyboard then
            local flag = arg.KeyCode and arg.KeyCode.Name or ""
            if flag == "W" or flag == "A" or flag == "S" or flag == "D" or flag == "Q" or flag == "E" then
                on.keys[flag] = nil
            elseif flag == "LeftShift" or flag == "RightShift" then
                on.keys.Shift = nil
            end
        elseif arg.UserInputType == Enum.UserInputType.MouseButton2 then
            on.look = false
        end
    end))
    cleanupUi = function()
        findFirstChildOfClass(false)
        setAntiLag(false)
        getService(false)
    end
    pages["Misc"] = function(arg)
        local frame = New("Frame", {
            Name = "MiscRoot",
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Parent = arg,
        })
        local scroll = New("ScrollingFrame", {
            Name = "List",
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = Palette.Accent,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            Parent = frame,
        })
        New("UIListLayout", {
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = scroll,
        })
        local perfCard, perfHeader = addSection(scroll, "Performance", "Anti-lag, textures, shadows and FPS - everything in one place", 1, 232)
        local lagRow = addRow(perfCard, 42, "Anti-Lag", "Removes effects and textures; keeps cleaning new objects live", 74)
        NewToggle(lagRow, GetBool("anti_lag", false), function(arg)
            setAntiLag(arg)
            SetBool("anti_lag", arg)
        end)
        local ultraRow = addRow(perfCard, 76, "ULTRA MODE", "Grays parts, blanks game GUI images and stops model animations", 74)
        NewToggle(ultraRow, GetBool("ultra", false), function(arg)
            getService(arg or GetBool("anti_lag", false), arg)
            SetBool("ultra", arg)
        end)
        local boostRow = addRow(perfCard, 110, "FPS Boost", "Lower graphics quality and fullbright for more FPS", 74)
        NewToggle(boostRow, GetBool("fps_boost", false), function(arg)
            setFpsBoost(arg)
            SetBool("fps_boost", arg)
        end)
        local unlockRow = addRow(perfCard, 144, "FPS Unlocker", "Removes the 60 FPS cap (needs executor support)", 74)
        NewToggle(unlockRow, GetBool("fps_unlock", false), function(arg)
            setFpsUnlock(arg)
            SetBool("fps_unlock", arg)
        end)
        local cleanRow = addRow(perfCard, 178, "Clean Now", "Run the lag cleanup once", 96)
        local cleanBtn = addBtn(cleanRow, "CLEAN", -12, 58)
        track(cleanBtn.MouseButton1Click:Connect(function()
            local cleaned = runCleanup()
            logLine("Cleaned " .. tostring(cleaned) .. " effects.", Color3.fromRGB(100, 255, 150))
        end))
        local fovCard, fovHeader = addSection(scroll, "Camera FOV", "Camera field of view, 30-120", 2, 62)
        fitHeader(fovHeader, 74)
        local input = New("TextBox", {
            Text = tostring(tonumber(SettingsStore.fov or "") or 70),
            PlaceholderText = "70",
            Font = Fonts.Medium,
            TextSize = FontSizes.Caption,
            TextColor3 = Palette.Text,
            BackgroundColor3 = Palette.Panel2,
            BorderSizePixel = 0,
            ClearTextOnFocus = false,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -12, 0.5, 0),
            Size = UDim2.fromOffset(64, 22),
            Parent = fovHeader,
        })
        AddCorner(6, input)
        local function fn()
            local result = applyFov(input.Text)
            if result then
                input.Text = tostring(result)
                SetSetting("fov", tostring(result))
            end
        end
        track(input.FocusLost:Connect(fn))
        local freeCamCard, freeCamHeader = addSection(scroll, "Free Camera", "Fly around the map freely", 3, 86)
        NewToggle(freeCamHeader, false, function(arg)
            findFirstChildOfClass(arg)
            SetBool("free_cam", arg)
        end)
        NewLabel("WASD + QE to fly, hold right mouse to look around. Shift is slow.", {
            Position = UDim2.fromOffset(14, 44),
            Size = UDim2.new(1, -28, 0, 14),
            TextSize = FontSizes.Caption,
            TextColor3 = Palette.Dim,
            Parent = freeCamCard,
        })
        local acs, cutsceneHeader = addSection(scroll, "Anti Cutscene", "Skips cutscenes, kills black bars, keeps your camera free", 4, 62)
        local cutSceneOn = GetBool("anti_cutscene", true)
        NewToggle(cutsceneHeader, cutSceneOn, function(acs)
            pages["r10_anti"](acs)
            SetBool("anti_cutscene", acs)
        end)
        if cutSceneOn then
            task.spawn(function()
                task.wait(0.4)
                pcall(function()
                    pages["r10_anti"](true)
                end)
            end)
        end
    end
    -- saved settings are applied once on boot (not only when Misc is opened)
    task.spawn(function()
        task.wait(0.6)
        pcall(function()
            if GetBool("anti_lag", false) then
                setAntiLag(true)
            end
        end)
        pcall(function()
            if GetBool("ultra", false) then
                getService(true, true)
            end
        end)
        pcall(function()
            if GetBool("fps_boost", false) then
                setFpsBoost(true)
            end
        end)
        pcall(function()
            if GetBool("fps_unlock", false) then
                setFpsUnlock(true)
            end
        end)
        pcall(function()
            local num = tonumber(SettingsStore.fov or "")
            if num then
                applyFov(num)
            end
        end)
        pcall(function()
            if GetBool("auto_load", false) then
                autoLoadQueue(true, true)
            end
        end)
        pcall(function()
            if GetBool("anti_cutscene", true) then
                pages["r10_anti"](true)
            end
        end)
    end)
end
HSN.srvState = {
    small = false,
    hop = false,
    normal = false,
}
HSN.srvTok = {
    small = 0,
    hop = 0,
    normal = 0,
}
local function srvSave(k, arg)
    SetBool("server_" .. k, arg)
end
local function srvUrl(cursor)
    local str = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100&excludeFullGames=true"
    if cursor and cursor ~= "" then
        str = str .. "&cursor=" .. tostring(cursor)
    end
    return str
end
local function srvBody(url)
    local ok, res = pcall(function()
        return game:HttpGet(url)
    end)
    if ok and typeof(res) == "string" and res ~= "" then
        return res
    end
    local rq = nil
    pcall(function()
        if type(request) == "function" then
            rq = request
        end
    end)
    if not rq then
        pcall(function()
            if type(http_request) == "function" then
                rq = http_request
            end
        end)
    end
    if not rq then
        pcall(function()
            if typeof(syn) == "table" and type(syn.request) == "function" then
                rq = syn.request
            end
        end)
    end
    if rq then
        local passed, reply = pcall(function()
            local body = rq({
                Url = url,
                Method = "GET",
            })
            return body and (body.Body or body.body)
        end)
        if passed and typeof(reply) == "string" and reply ~= "" then
            return reply
        end
    end
    local done, response = pcall(function()
        return game:GetService("HttpService"):GetAsync(url)
    end)
    if done and typeof(response) == "string" and response ~= "" then
        return response
    end
    return nil
end
local function srvFetch(cursor)
    local body = srvBody(srvUrl(cursor))
    if not body then
        return nil, "network"
    end
    local ok, data = pcall(function()
        return game:GetService("HttpService"):JSONDecode(body)
    end)
    if not ok or typeof(data) ~= "table" then
        return nil, "json"
    end
    return data, nil
end
local function srvPick(mode)
    local mine = game.JobId
    local bestId, bestN, bestP
    local cursor
    local pages = mode == "small" and 3 or 1
    for _ = 1, pages do
        local res, err = srvFetch(cursor)
        if not res then
            logLine("Server list failed: " .. tostring(err or "network"), Color3.fromRGB(255, 100, 100))
            break
        end
        local list = res.data or res.Servers or {
        }
        for _, s in ipairs(list) do
            local id = s.id or s.Id or s.JobId
            if id and id ~= mine then
                local flag = tonumber(s.playing or s.PlayerCount or s.players) or 0
                local ping = tonumber(s.ping) or 9999
                if mode == "hop" then
                    if not bestId or math.random(1, 3) == 1 then
                        bestId, bestN, bestP = id, flag, ping
                    end
                elseif not bestId or flag < bestN or (flag == bestN and ping < bestP) then
                    bestId, bestN, bestP = id, flag, ping
                end
            end
        end
        cursor = res.nextPageCursor or res.NextPageCursor
        if not cursor then
            break
        end
    end
    if not bestId then
        return nil
    end
    return {
        Id = bestId,
        N = bestN,
        Ping = bestP,
    }
end
local function srvGo(srv)
    if not srv then
        logLine("No servers found - try again.", Color3.fromRGB(255, 170, 90))
        return 
    end
    logLine("Teleporting - be first for codes!", Color3.fromRGB(100, 255, 150))
    local srvOk = pcall(function()
        game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, srv.Id, LocalPlayer)
    end)
    if not srvOk then
        pcall(function()
            game:GetService("TeleportService"):Teleport(game.PlaceId)
        end)
    end
end
local function srvStop(mode)
    HSN.srvTok[mode] = (HSN.srvTok[mode] or 0) + 1
    HSN.srvState[mode] = false
end
local function srvRun(mode)
    HSN.srvTok[mode] = (HSN.srvTok[mode] or 0) + 1
    local srvMy = HSN.srvTok[mode]
    HSN.srvState[mode] = true
    task.spawn(function()
        while HSN.srvTok[mode] == srvMy do
            local srv = srvPick(mode)
            srvGo(srv)
            for _ = 1, 10 do
                if HSN.srvTok[mode] ~= srvMy then
                    return 
                end
                task.wait(1)
            end
        end
    end)
end
pages["Server"] = function(srvFrame)
    local srvRoot = New("Frame", {
        Name = "ServerRoot",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Parent = srvFrame,
    })
    local srvScroll = New("ScrollingFrame", {
        Name = "Inner",
        Position = UDim2.fromOffset(10, 0),
        Size = UDim2.new(1, -20, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 340),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        Parent = srvRoot,
    })
    New("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = srvScroll,
    })
    local result, val = addSection(srvScroll, "Small Server", "Smallest live servers - teleport right away.", 1, 62)
    NewToggle(val, false, function(on)
        srvSave("small", on)
        if on then
            srvRun("small")
        else
            srvStop("small")
        end
    end)
    local card, parent = addSection(srvScroll, "Server Hop", "Hop servers to catch codes early.", 2, 62)
    NewToggle(parent, false, function(on)
        srvSave("hop", on)
        if on then
            srvRun("hop")
        else
            srvStop("hop")
        end
    end)
    local serverCard, newToggle = addSection(srvScroll, "Normal Server", "Nearest server, zero delay - first for codes.", 3, 62)
    NewToggle(newToggle, false, function(on)
        srvSave("normal", on)
        if on then
            srvRun("normal")
        else
            srvStop("normal")
        end
    end)
end
local function layoutSections(root)
    pcall(function()
        for _, card in ipairs(root:GetDescendants()) do
            if card:IsA("Frame") and card:FindFirstChild("Header") then
                local items = {
                }
                for _, child in ipairs(card:GetChildren()) do
                    if child:IsA("GuiObject") and child.Name ~= "Header" and child.Visible ~= false then
                        local row = HSN.rowOffset and HSN.rowOffset[child]
                        local h = 16
                        if row then
                            h = 46
                        else
                            h = child.Size.Y.Offset
                            if h <= 0 then
                                h = 16
                            end
                        end
                        items[#items + 1] = {
                            Frame = child,
                            Y = row or child.Position.Y.Offset,
                            H = h,
                            Row = row ~= nil,
                            I = #items + 1,
                        }
                    end
                end
                table.sort(items, function(a, b)
                    if a.Y == b.Y then
                        return a.I < b.I
                    end
                    return a.Y < b.Y
                end)
                local cursor = 42
                local index = 1
                while index <= #items do
                    local baseY = items[index].Y
                    local groupH = 0
                    local last = index
                    while last <= #items and math.abs(items[last].Y - baseY) <= 6 do
                        local item = items[last]
                        local anchorY = 0
                        local ap = item.Frame.AnchorPoint
                        if ap then
                            anchorY = (tonumber(ap.Y) or 0) * item.H
                        end
                        if item.Row then
                            item.Frame.Position = UDim2.fromOffset(12, cursor + anchorY)
                        else
                            local x = item.Frame.Position.X
                            item.Frame.Position = UDim2.new(x.Scale, x.Offset, 0, cursor + anchorY)
                        end
                        if item.H > groupH then
                            groupH = item.H
                        end
                        last = last + 1
                    end
                    cursor = cursor + groupH + 8
                    index = last
                end
                card.Size = UDim2.new(1, -8, 0, cursor + 4)
            end
        end
    end)
end
PAGE_ERRORS = {
}
local function normalizeScrolls(page)
    for _, node in ipairs(page:GetDescendants()) do
        if node.ClassName == "ScrollingFrame" then
            local layout = node:FindFirstChildOfClass("UIListLayout")
            local total, counted = 0, 0
            local fits = true
            for _, child in ipairs(node:GetChildren()) do
                if child:IsA("GuiObject") then
                    local sizeY = child.Size.Y
                    if sizeY.Scale > 0 or sizeY.Offset <= 0 then
                        fits = false
                        break
                    end
                    total = total + sizeY.Offset
                    counted = counted + 1
                end
            end
            if fits and layout and counted > 0 then
                total = total + layout.Padding.Offset * (counted - 1) + 2
                pcall(function()
                    node.AutomaticCanvasSize = Enum.AutomaticSize.None
                    node.CanvasSize = UDim2.fromOffset(0, total)
                    node.CanvasPosition = Vector2.new(0, 0)
                end)
            else
                pcall(function()
                    node.CanvasPosition = Vector2.new(0, 0)
                end)
            end
        end
    end
end
for key, val in ipairs(tbl) do
    if val ~= "Home" then
        local builtOk, builtErr = pcall(function()
            local result = addPage(val)
            local page = pages[val]
            if page then
                page(result)
                layoutSections(result)
                normalizeScrolls(result)
            end
        end)
        if not builtOk then
            PAGE_ERRORS[#PAGE_ERRORS + 1] = tostring(val) .. ": " .. tostring(builtErr)
            if HSN.home[val] then
                pcall(function()
                    NewLabel("Section error: " .. tostring(builtErr), {
                        Position = UDim2.fromOffset(14, 14),
                        Size = UDim2.new(1, -28, 0, 40),
                        TextSize = FontSizes.Caption,
                        TextColor3 = Palette.Red,
                        TextWrapped = true,
                        Parent = HSN.home[val],
                    })
                end)
            end
        end
    end
end
for key, val in ipairs(tbl) do
    if val ~= "Home" and val ~= "Console" then
        local page = HSN.home[val]
        if page then
            local oldPage = nil
            pcall(function()
                for _, val in ipairs(page:GetDescendants()) do
                    if val.ClassName == "ScrollingFrame" then
                        oldPage = val
                        break
                    end
                end
            end)
            if not oldPage then
                pcall(function()
                    for _, val in ipairs(page:GetDescendants()) do
                        if val:FindFirstChildOfClass("UIListLayout") then
                            oldPage = val
                            break
                        end
                    end
                end)
            end
            if oldPage then
                local bannerBase = secBnPick(val, ThemeName) or brandImages.Banner or ""
                local bBase = bannerBase
                local img = New("ImageLabel", {
                    Name = "SectionBanner",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    LayoutOrder = -100,
                    Visible = false,
                    ScaleType = Enum.ScaleType.Crop,
                    Image = bBase or "",
                    Parent = oldPage,
                })
                table.insert(HSN.sectionBanners, img)
                HSN.secBnName[img] = val
                HSN.sectionBannerBase[img] = bannerBase
            end
        end
    end
end
local pillBtn = New("TextButton", {
    Name = "Pill",
    Text = "",
    AutoButtonColor = false,
    Size = UDim2.fromOffset(200, 48),
    BackgroundColor3 = Palette.Panel,
    BorderSizePixel = 0,
    Visible = false,
    Parent = absoluteSize,
})
HSN.pillBtn = pillBtn
positionCodeSniperPill = function()
    if not HSN.pillBtn then return end
    local viewport = y()
    local height = 58
    local width = math.min(224, math.max(180, viewport.X - 16))
    local pillSize = HSN.pillBtn.Size
    local centerX = HSN.pillBtn.Position.X.Offset + pillSize.X.Offset * 0.5
    local posY = HSN.pillBtn.Position.Y.Offset + pillSize.Y.Offset + 7
    local maxY = math.max(8, viewport.Y - height - 8)
    posY = clampMid(posY, 8, maxY)
    centerX = clampMid(centerX, width * 0.5 + 8, viewport.X - width * 0.5 - 8)
    sniperHud.Size = UDim2.fromOffset(width, height)
    sniperHud.AnchorPoint = Vector2.new(0.5, 0)
    sniperHud.Position = UDim2.fromOffset(centerX, posY)
end
track(pillBtn:GetPropertyChangedSignal("Position"):Connect(function()
    if positionCodeSniperPill then pcall(positionCodeSniperPill) end
end))
track(pillBtn:GetPropertyChangedSignal("Size"):Connect(function()
    if positionCodeSniperPill then pcall(positionCodeSniperPill) end
end))
AddCorner(999, pillBtn)
AddStroke(Palette.Accent, 1.2, 0.2, pillBtn)
HSN.markFrame = New("Frame", {
    Size = UDim2.fromOffset(36, 36),
    ClipsDescendants = true,
    BackgroundColor3 = Palette.Panel2,
    BorderSizePixel = 0,
    Parent = pillBtn,
})
AddCorner(999, HSN.markFrame)
AddStroke(Palette.Accent, 1.2, 0, HSN.markFrame)
if brandImages.Mark then
    NewImage(brandImages.Mark, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.78, 0.78),
        Parent = HSN.markFrame,
    })
else
    NewLabel("H", {
        Size = UDim2.fromScale(1, 1),
        Font = Fonts.Black,
        TextSize = 16,
        TextColor3 = Palette.Accent2,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = HSN.markFrame,
    })
end
HSN.textSize = NewLabel("HISANNO", {
    Font = Fonts.Bold,
    TextSize = FontSizes.H3,
    Parent = pillBtn,
})
HSN.discordLabel = NewLabel(Config.Discord, {
    Font = Fonts.Medium,
    TextSize = FontSizes.Caption,
    TextColor3 = Palette.Accent2,
    Parent = pillBtn,
})
AddTextShine(HSN.discordLabel)
local iconBtn = New("TextButton", {
    Name = "CollapsedIcon",
    Text = "",
    AutoButtonColor = false,
    Size = UDim2.fromOffset(54, 54),
    BackgroundColor3 = Palette.Panel,
    BorderSizePixel = 0,
    Visible = false,
    Parent = absoluteSize,
})
AddCorner(16, iconBtn)
AddStroke(Palette.Accent, 1.5, 0.2, iconBtn)
if brandImages.Mark then
    NewImage(brandImages.Mark, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.76, 0.76),
        Parent = iconBtn,
    })
else
    NewLabel("H", {
        Size = UDim2.fromScale(1, 1),
        Font = Fonts.Black,
        TextSize = FontSizes.Mega,
        TextColor3 = Palette.Accent2,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = iconBtn,
    })
end
layoutChildren = function()
    local result = y()
    local clamped = clamp(uiScale, 0.8, 1.45)
    local num, markW = math.floor(200 * clamped), math.floor(48 * clamped)
    pillBtn.Size = UDim2.fromOffset(num, markW)
    fromOffset = clampMid(format * (result.X - num), 0, result.X - num)
    local maxPillY = result.Y - markW
    if sniperHud.Visible then
        maxPillY = math.max(0, maxPillY - 86)
    end
    pillPosY = clampMid(pillY * (result.Y - markW) - 28, 0, maxPillY)
    pillBtn.Position = UDim2.fromOffset(fromOffset, pillPosY)
    if positionCodeSniperPill then pcall(positionCodeSniperPill) end
    local markSize = math.floor(36 * clamped)
    HSN.markFrame.Size = UDim2.fromOffset(markSize, markSize)
    HSN.markFrame.Position = UDim2.fromOffset(math.floor(6 * clamped), math.floor((markW - markSize) / 2))
    HSN.textSize.Position = UDim2.fromOffset(math.floor(52 * clamped), math.floor(7 * clamped))
    HSN.textSize.Size = UDim2.new(1, -math.floor(60 * clamped), 0, math.floor(18 * clamped))
    HSN.textSize.TextSize = math.max(FontSizes.Caption, math.floor(FontSizes.H3 * clamped))
    HSN.discordLabel.Position = UDim2.fromOffset(math.floor(52 * clamped), math.floor(25 * clamped))
    HSN.discordLabel.Size = UDim2.new(1, -math.floor(60 * clamped), 0, math.floor(14 * clamped))
    HSN.discordLabel.TextSize = math.max(FontSizes.Badge, math.floor(FontSizes.Caption * clamped))
    size = math.floor(54 * clamped)
    iconBtn.Size = UDim2.fromOffset(size, size)
    iconPosX = clampMid(iconX * (result.X - size), 8, result.X - size - 8)
    iconPosY = clampMid(iconY * (result.Y - size), 8, result.Y - size - 8)
    iconBtn.Position = UDim2.fromOffset(iconPosX, iconPosY)
end
makeDraggable = function(arg, onStart, onDrag, onEnd)
    local flag, moved = false, false
    local num, startY = 0, 0
    track(arg.InputBegan:Connect(function(arg)
        local userinputtype = arg.UserInputType
        if userinputtype ~= Enum.UserInputType.MouseButton1 and userinputtype ~= Enum.UserInputType.Touch then
            return 
        end
        flag, moved = true, false
        num, startY = arg.Position.X, arg.Position.Y
        onStart()
    end))
    track(UserInputService.InputChanged:Connect(function(arg)
        if not flag then
            return 
        end
        local userinputtype = arg.UserInputType
        if userinputtype ~= Enum.UserInputType.MouseMovement and userinputtype ~= Enum.UserInputType.Touch then
            return 
        end
        local deltaX, deltaY = arg.Position.X - num, arg.Position.Y - startY
        if not moved and deltaX * deltaX + deltaY * deltaY < 36 then
            return 
        end
        moved = true
        onDrag(deltaX, deltaY)
    end))
    track(UserInputService.InputEnded:Connect(function(arg)
        if not flag then
            return 
        end
        local userinputtype = arg.UserInputType
        if userinputtype ~= Enum.UserInputType.MouseButton1 and userinputtype ~= Enum.UserInputType.Touch then
            return 
        end
        flag = false
        onEnd(moved)
    end))
end
local function relayoutBody()
    local result = x()
    local flag = result.Y > result.X
    local val
    if flag then
        val = math.min(1.1, (result.X - 16) / LayoutTall.W, (result.Y - 16) / LayoutTall.H)
        frame.Size = UDim2.fromOffset(LayoutTall.W, LayoutTall.H)
    else
        val = math.min(1.25, (result.X - 24) / LayoutWide.W, (result.Y - 24) / LayoutWide.H)
        frame.Size = UDim2.fromOffset(LayoutWide.W, LayoutWide.H)
    end
    local getScale = GetScale()
    local userScale = math.clamp(tonumber(SettingsStore.menu_scale) or 1, 0.65, 1.45)
    uiScale = math.max(val, 0.35) * getScale * userScale
    if val and val > 0.35 then
        uiScale = math.min(uiScale, val)
    end
    uiScale = math.max(uiScale, 0.35)
    if frame.Visible then
        scale.Scale = uiScale
    end
    if flag then
        mouseEnter.Position = UDim2.fromOffset(position, position)
        mouseEnter.Size = UDim2.new(1, -position * 2, 0, LayoutTall.TOP - position)
        arg.Position = UDim2.fromOffset(position, LayoutTall.TOP + position)
        arg.Size = UDim2.new(1, -position * 2, 0, LayoutTall.NAV)
        HSN.bodyFrame.Position = UDim2.fromOffset(0, LayoutTall.TOP + LayoutTall.NAV + position * 2)
        HSN.bodyFrame.Size = UDim2.new(1, 0, 1, -(LayoutTall.TOP + LayoutTall.NAV + position * 2))
        visible.Visible = false
        label.Visible = false
        card.Visible = false
        HSN.dragHint.Visible = false
        if HSN.searchBox then
            HSN.searchBox.Visible = false
        end
        scroll.Position = UDim2.fromOffset(6, 0)
        scroll.Size = UDim2.new(1, -12, 1, 0)
        scroll.CanvasPosition = Vector2.new(0, 0)
        scroll.ScrollingDirection = Enum.ScrollingDirection.X
        HSN.listLayout.FillDirection = Enum.FillDirection.Horizontal
        HSN.listLayout.Padding = UDim.new(0, 6)
        hero.hero.Position = UDim2.fromOffset(0, 0)
        hero.hero.Size = UDim2.new(1, 0, 0, 150)
        hero.news.Position = UDim2.fromOffset(0, 162)
        hero.news.Size = UDim2.new(1, 0, 0, 238)
        hero.profile.Position = UDim2.fromOffset(0, 412)
        hero.profile.Size = UDim2.new(0.5, -6, 0, 96)
        hero.shortcutCard.Position = UDim2.new(0.5, 6, 0, 412)
        hero.shortcutCard.Size = UDim2.new(0.5, -6, 0, 96)
        hero.features.Position = UDim2.fromOffset(0, 520)
        hero.features.Size = UDim2.new(1, 0, 0, 140)
        hero.avatar.Position = UDim2.fromOffset(8, 26)
        hero.avatar.Size = UDim2.fromOffset(44, 44)
        for key, val in ipairs(hero.rows) do
            local num = 12 + (key - 1) * 21
            val.Label.Position = UDim2.new(0, 60, 0, num)
            val.Value.Position = UDim2.new(0, 132, 0, num)
            val.Value.Size = UDim2.new(1, -138, 0, 18)
        end
    else
        arg.Position = UDim2.fromOffset(position, position)
        arg.Size = UDim2.new(0, LayoutWide.SIDE - position * 2, 1, -position * 2)
        mouseEnter.Position = UDim2.fromOffset(LayoutWide.SIDE, position)
        mouseEnter.Size = UDim2.new(1, -LayoutWide.SIDE - position, 0, LayoutWide.TOP - position)
        HSN.bodyFrame.Position = UDim2.fromOffset(LayoutWide.SIDE, LayoutWide.TOP)
        HSN.bodyFrame.Size = UDim2.new(1, -LayoutWide.SIDE, 1, -LayoutWide.TOP)
        visible.Visible = true
        label.Visible = true
        card.Visible = true
        HSN.dragHint.Visible = false
        if HSN.searchBox then
            HSN.searchBox.Visible = true
        end
        scroll.Position = UDim2.fromOffset(10, 84)
        scroll.Size = UDim2.new(1, -18, 1, -84 - 74)
        scroll.CanvasPosition = Vector2.new(0, 0)
        scroll.ScrollingDirection = Enum.ScrollingDirection.Y
        HSN.listLayout.FillDirection = Enum.FillDirection.Vertical
        HSN.listLayout.Padding = UDim.new(0, 8)
        hero.hero.Position = UDim2.fromOffset(0, 0)
        hero.hero.Size = UDim2.new(1, 0, 0, 118)
        hero.news.Position = UDim2.fromOffset(0, 130)
        hero.news.Size = UDim2.new(0, 300, 0, 180)
        hero.profile.Position = UDim2.fromOffset(312, 130)
        hero.profile.Size = UDim2.new(1, -312, 0, 88)
        hero.shortcutCard.Position = UDim2.fromOffset(312, 230)
        hero.shortcutCard.Size = UDim2.new(1, -312, 0, 80)
        hero.features.Position = UDim2.fromOffset(0, 322)
        hero.features.Size = UDim2.new(1, 0, 0, 84)
        hero.avatar.Position = UDim2.fromOffset(10, 14)
        hero.avatar.Size = UDim2.fromOffset(56, 56)
        for key, val in ipairs(hero.rows) do
            local num = 12 + (key - 1) * 21
            val.Label.Position = UDim2.new(0, 76, 0, num)
            val.Value.Position = UDim2.new(0, 150, 0, num)
            val.Value.Size = UDim2.new(1, -156, 0, 18)
        end
    end
    for key, val in pairs(HSN.navItems) do
        if flag then
            val.Button.Size = UDim2.fromOffset(118, 34)
            val.Icon.Visible = true
            val.Icon.Position = UDim2.new(0, 8, 0.5, -9)
            val.Icon.Size = UDim2.fromOffset(18, 18)
            val.Label.Position = UDim2.new(0, 31, 0, 0)
            val.Label.Size = UDim2.new(1, -34, 1, 0)
            val.Label.TextXAlignment = Enum.TextXAlignment.Left
            if val.Badge then
                val.Badge.Visible = false
            end
        else
            val.Button.Size = UDim2.new(1, -10, 0, 40)
            val.Icon.Visible = true
            val.Label.Position = UDim2.new(0, 40, 0, 0)
            val.Label.Size = UDim2.new(1, val.Badge and -108 or -56, 1, 0)
            val.Label.TextXAlignment = Enum.TextXAlignment.Left
            if val.Badge then
                val.Badge.Visible = true
            end
        end
    end
    local size = flag and 170 or 110
    for key, val in ipairs(hero.feats) do
        local num, rowIdx = 0, key - 1
        if not flag then
            num = ((key - 1) % 2 == 0) and 0 or 0.5
            rowIdx = math.floor((key - 1) / 2)
        end
        local position = 36 + rowIdx * 30
        if val.IsImage then
            val.Mark.Position = UDim2.new(num, 14, 0, position + 1)
        else
            val.Mark.Position = UDim2.new(num, 18, 0, position + 6)
        end
        val.Text.Position = UDim2.new(num, 44, 0, position)
        val.Text.Size = flag and UDim2.new(1, -60, 0, 22) or UDim2.new(0.5, -56, 0, 22)
    end
    hero.features.Size = UDim2.new(1, 0, 0, size)
    layoutChildren()
    ensureBodyLayout()
    local function hbCalc(hbN, hbTop, hbPH)
        local hbP, hbS = hbN.Position, hbN.Size
        local hbY = hbTop + hbP.Y.Scale * hbPH + hbP.Y.Offset
        local hbH = hbS.Y.Scale * hbPH + hbS.Y.Offset
        local hbM = hbY + hbH
        for _, val in ipairs(hbN:GetChildren()) do
            pcall(function()
                if val.Visible ~= false and val:IsA("GuiObject") then
                    local hbSub = hbCalc(val, hbY, hbH)
                    if hbSub > hbM then
                        hbM = hbSub
                    end
                end
            end)
        end
        return hbM
    end
    local hb = 0
    for _, val in ipairs(canvasSize:GetChildren()) do
        pcall(function()
            if val.Visible ~= false and val:IsA("GuiObject") then
                local newBeat = hbCalc(val, 0, 0)
                if newBeat > hb then
                    hb = newBeat
                end
            end
        end)
    end
    if hb > 0 then
        canvasSize.CanvasSize = UDim2.new(0, 0, 0, hb + 64)
        canvasSize.AutomaticCanvasSize = Enum.AutomaticSize.None
    end
end
relayout = function()
    local ok, err = pcall(relayoutBody)
    if not ok and HSN.bodyFrame then
        ensureBodyLayout()
        if HSN.bodyFrame then
            HSN.bodyFrame.Position = UDim2.fromOffset(LayoutWide.SIDE, LayoutWide.TOP)
        end
    end
    return ok, err
end
local mode = "open"
local function shrinkMenu()
    local tween = PlayTween(scale, HSN.TweenSlow, {
        Scale = uiScale * 0.92,
    })
    tween.Completed:Connect(function()
        if mode ~= "open" then
            frame.Visible = false
        end
    end)
end
setMode = function(arg)
    mode = arg
    if arg == "open" then
        ensureStructure()
        frame.Visible = true
        scale.Scale = uiScale * 0.92
        PlayTween(scale, HSN.TweenSlow, {
            Scale = uiScale,
        })
        pillBtn.Visible = false
        iconBtn.Visible = false
        task.defer(function()
            local page = HSN.home[pageName]
            if page then
                page.Visible = true
                pcall(function()
                    for _, node in ipairs(page:GetDescendants()) do
                        if node:IsA("ScrollingFrame") then
                            node.CanvasPosition = Vector2.new(0, 0)
                        end
                    end
                end)
            end
        end)
    elseif arg == "pill" then
        shrinkMenu()
        iconBtn.Visible = false
        layoutChildren()
        pillBtn.Visible = true
        pillBtn.Position = UDim2.fromOffset(fromOffset, pillPosY - 16)
        PlayTween(pillBtn, HSN.TweenSlow, {
            Position = UDim2.fromOffset(fromOffset, pillPosY),
        })
    elseif arg == "icon" then
        shrinkMenu()
        pillBtn.Visible = false
        layoutChildren()
        iconBtn.Visible = true
        iconBtn.Size = UDim2.fromOffset(size - 12, size - 12)
        PlayTween(iconBtn, HSN.TweenSlow, {
            Size = UDim2.fromOffset(size, size),
        })
    end
end
gotoPage = function(arg)
    -- Always refresh, even when the selected page is already active. Home is
    -- initially marked visible, so an early return here skipped its first
    -- layout pass and produced the blank-page-until-reopen bug.
    local val = HSN.home[pageName]
    if val then
        val.Visible = false
    end
    pageName = arg
    text.Text = arg
    for key in pairs(HSN.navItems) do
        setNavActive(key, key == arg)
    end
    local visible = HSN.home[arg]
    if visible and HSN.applySearch then
        pcall(HSN.applySearch, HSN.searchQuery or "")
    end
    if visible then
        -- Show immediately so the main menu never collapses to an empty shell
        -- while the deferred size/scroll recalculation runs.
        visible.Visible = true
        visible.Position = UDim2.fromOffset(0, 0)
        visible.Size = UDim2.fromScale(1, 1)
    end
    task.defer(function()
        if pageName ~= arg then
            return
        end
        -- Keep pages hidden until their final parent and bounds are ready.
        -- Showing a frame before Roblox recalculates its descendants caused
        -- the first visit to render blank; reopening happened to trigger it.
        pcall(ensureStructure)
        for _, page in pairs(HSN.home) do
            if page then
                page.Visible = false
            end
        end
        if not visible then
            return
        end
        visible.Position = UDim2.fromOffset(0, 0)
        visible.Size = UDim2.fromScale(1, 1)
        pcall(function()
            if visible:IsA("ScrollingFrame") then
                visible.CanvasPosition = Vector2.new(0, 0)
                visible.AutomaticCanvasSize = Enum.AutomaticSize.None
            end
        end)
        -- Relayout is a viewport responsibility. Running it on navigation
        -- repositions the Home hero/Features card when unrelated tabs open.
        pcall(function()
            for _, node in ipairs(visible:GetDescendants()) do
                if node:IsA("ScrollingFrame") then
                    node.AutomaticCanvasSize = Enum.AutomaticSize.None
                    node.AutomaticCanvasSize = Enum.AutomaticSize.Y
                    node.CanvasPosition = Vector2.new(0, 0)
                end
            end
        end)
        pcall(normalizeScrolls, visible)
        if pageName == arg and visible.Parent then
            visible.Visible = true
            pcall(normalizeScrolls, visible)
        end
    end)
end
HSN.home.Home.Visible = true
gotoPage("Home")
track(mouseButton1Click.MouseButton1Click:Connect(function()
    setMode("pill")
end))
track(HSN.closeBtn.MouseButton1Click:Connect(function()
    setMode("icon")
end))
local savedX, savedY = 0, 0
makeDraggable(pillBtn, function()
    savedX, savedY = fromOffset, pillPosY
end, function(arg, deltaY)
    local result = y()
    fromOffset = clampMid(savedX + arg, 0, result.X - pillBtn.Size.X.Offset)
    local maxY = result.Y - pillBtn.Size.Y.Offset
    if sniperHud.Visible then maxY = math.max(0, maxY - 86) end
    pillPosY = clampMid(savedY + deltaY, 0, maxY)
    pillBtn.Position = UDim2.fromOffset(fromOffset, pillPosY)
end, function(arg)
    if not arg then
        setMode("open")
        return 
    end
    local result = y()
    format = fromOffset / math.max(result.X - pillBtn.Size.X.Offset, 1)
    pillY = pillPosY / math.max(result.Y - pillBtn.Size.Y.Offset, 1)
    if GetBool("save_layout", true) then
        saveConfig()
    end
end)
local keepX, keepY = 0, 0
makeDraggable(iconBtn, function()
    keepX, keepY = iconPosX, iconPosY
end, function(arg, deltaY)
    local result = y()
    iconPosX = clampMid(keepX + arg, 8, result.X - iconBtn.Size.X.Offset - 8)
    iconPosY = clampMid(keepY + deltaY, 8, result.Y - iconBtn.Size.Y.Offset - 8)
    iconBtn.Position = UDim2.fromOffset(iconPosX, iconPosY)
end, function(arg)
    if not arg then
        setMode("open")
        return 
    end
    local result = y()
    iconX = iconPosX / math.max(result.X - iconBtn.Size.X.Offset, 1)
    iconY = iconPosY / math.max(result.Y - iconBtn.Size.Y.Offset, 1)
    if GetBool("save_layout", true) then
        saveConfig()
    end
end)
local dragging = false
local dragStart, frameStart
track(mouseEnter.InputBegan:Connect(function(arg)
    if arg.UserInputType == Enum.UserInputType.MouseButton1 or arg.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = arg.Position
        frameStart = frame.Position
        track(arg.Changed:Connect(function()
            if arg.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end))
    end
end))
track(UserInputService.InputChanged:Connect(function(arg)
    if dragging and (arg.UserInputType == Enum.UserInputType.MouseMovement or arg.UserInputType == Enum.UserInputType.Touch) then
        local num = arg.Position - dragStart
        local result = x()
        local min = frame.Size.X.Offset * uiScale / 2
        local halfH = frame.Size.Y.Offset * uiScale / 2
        local limitX = math.max(result.X / 2 - math.min(min, result.X / 2) * 0.4, 0)
        local limitY = math.max(result.Y / 2 - math.min(halfH, result.Y / 2) * 0.4, 0)
        local position = clampMid(frameStart.X.Offset + num.X, -limitX, limitX)
        local new = clampMid(frameStart.Y.Offset + num.Y, -limitY, limitY)
        frame.Position = UDim2.new(frameStart.X.Scale, position, frameStart.Y.Scale, new)
    end
end))
track(UserInputService.InputBegan:Connect(function(arg, processed)
    if processed then
        return 
    end
    if mode == "open" and arg.KeyCode == ToggleKey then
        setMode("icon")
    elseif mode ~= "open" and arg.KeyCode == ToggleKey then
        setMode("open")
    end
end))
local viewportConn
local function bindViewport()
    if viewportConn then
        viewportConn:Disconnect()
    end
    local currentcamera = Workspace.CurrentCamera
    if currentcamera then
        viewportConn = track(currentcamera:GetPropertyChangedSignal("ViewportSize"):Connect(relayout))
    end
    relayout()
end
track(Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(bindViewport))
waitCamera()
bindViewport()
setMode("open")
stage("open")
reapplyTheme()
pcall(function()
    track(LocalPlayer.CharacterAdded:Connect(function()
        task.wait(0.6)
        reapplyTheme()
    end))
end)
if typeof(getgenv) == "function" then
    local done, hISANNO_UNLOAD = pcall(getgenv)
    if done and hISANNO_UNLOAD then
        hISANNO_UNLOAD.HISANNO_UNLOAD = function()
            pcall(function()
            end)
            disconnect()
        end
    end
end
imgWait = 0
-- Re-apply rounded corners after the host place finishes its own GUI pass.
-- Some places rewrite GUI appearance shortly after PlayerGui is created.
local cornerWatches = setmetatable({}, { __mode = "k" })
local ensureRoundedObject
ensureRoundedObject = function(node)
    if not node or not node:IsA("GuiObject") then
        return
    end
    local isButton = node:IsA("GuiButton")
    local isPanel = node:IsA("Frame") or node:IsA("TextLabel") or node:IsA("ImageLabel")
    local size = node.AbsoluteSize
    isPanel = isPanel and node.BackgroundTransparency < 0.95 and math.min(size.X, size.Y) >= 14
    if not isButton and not isPanel then
        return
    end
    local targetRadius = isButton and 10 or (math.min(size.X, size.Y) >= 54 and 12 or 8)
    local corner = node:FindFirstChildOfClass("UICorner")
    if not corner then
        corner = AddCorner(targetRadius, node)
    elseif corner.CornerRadius.Scale == 0 and corner.CornerRadius.Offset < targetRadius then
        corner.CornerRadius = UDim.new(0, targetRadius)
    end
    if not cornerWatches[node] then
        cornerWatches[node] = true
        track(node.ChildRemoved:Connect(function(child)
            if child:IsA("UICorner") then
                task.defer(function()
                    if node.Parent then
                        ensureRoundedObject(node)
                    end
                end)
            end
        end))
    end
    if corner and not cornerWatches[corner] then
        cornerWatches[corner] = true
        track(corner:GetPropertyChangedSignal("CornerRadius"):Connect(function()
            if corner.Parent == node and corner.CornerRadius.Scale == 0 and corner.CornerRadius.Offset < targetRadius then
                corner.CornerRadius = UDim.new(0, targetRadius)
            end
        end))
    end
end
local function ensureRoundedButtons()
    pcall(function()
        for _, node in ipairs(absoluteSize:GetDescendants()) do
            ensureRoundedObject(node)
        end
    end)
end
track(absoluteSize.DescendantAdded:Connect(function(node)
    task.defer(function()
        ensureRoundedObject(node)
    end)
end))
task.defer(ensureRoundedButtons)
task.delay(0.8, ensureRoundedButtons)
task.delay(2.5, ensureRoundedButtons)
stage("ready")
-- self heal: if the body ever ends up with no room (executor quirks, late camera,
-- a resize during boot), the panels would collapse into the corner. Re-layout instead.
task.spawn(function()
    for _ = 1, 6 do
        task.wait(0.7)
        local ok, size = pcall(function()
            return HSN.bodyFrame.AbsoluteSize
        end)
        if not ok or not size or size.X < 60 or size.Y < 60 then
            pcall(relayout)
            ensureBodyLayout()
            ensureStructure()
        else
            break
        end
    end
end)
pcall(function()
    if BOOT_PILL then
        BOOT_PILL:Destroy()
        BOOT_PILL = nil
    end
end)
if #PAGE_ERRORS > 0 then
    toast("Loaded with " .. tostring(#PAGE_ERRORS) .. " section error(s): " .. PAGE_ERRORS[1])
else
    toast("Successfully loaded - HISANNO v" .. Config.Version)
end
print("HISANNO v" .. Config.Version .. " | loaded OK")
