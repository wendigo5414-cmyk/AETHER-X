--[[
    AETHER X / Sypher Hub • Shared Settings, Themes & Dynamic Tabs Module
    Loaded remotely so themes, settings controls, and global/event tabs can be updated
    once from the website/admin panel and apply across every script automatically.
]]

local cloneref = (cloneref or clonereference or function(instance) return instance end)
local TweenService = cloneref(game:GetService("TweenService"))
local HttpService = cloneref(game:GetService("HttpService"))

local SharedUI = {
    Version = "1.0.0",
}

-- Add new WindUI color palettes here; image-backed themes also register artwork below.
SharedUI.CustomThemes = {
    {
        Name = "Bocchi",
        Accent = Color3.fromHex("#F48FB1"),
        Primary = Color3.fromHex("#63C5F2"),
        Dialog = Color3.fromHex("#332131"),
        Text = Color3.fromHex("#FFF4F7"),
        Placeholder = Color3.fromHex("#E69DB6"),
        Background = Color3.fromHex("#1F1520"),
        Button = Color3.fromHex("#F06292"),
        Toggle = Color3.fromHex("#F48FB1"),
        Icon = Color3.fromHex("#7BD3F7"),
        Slider = Color3.fromHex("#63C5F2"),
        SliderThumb = Color3.fromHex("#F7D454"),
        Checkbox = Color3.fromHex("#63C5F2"),
        ElementBackground = Color3.fromHex("#362232"),
        ElementBackgroundTransparency = 0.35,
        SectionBox = Color3.fromHex("#F9B8CB"),
        SectionBoxBorder = Color3.fromHex("#F9B8CB"),
        SectionBoxBorderTransparency = 0.7,
        TabBorder = Color3.fromHex("#7BD3F7"),
        TabBackgroundActiveTransparency = 0.82,
    },
    {
        Name = "AetherEclipse",
        Accent = Color3.fromHex("#3B82F6"),
        Primary = Color3.fromHex("#60A5FA"),
        Dialog = Color3.fromHex("#16233E"),
        Text = Color3.fromHex("#F4F8FF"),
        Placeholder = Color3.fromHex("#93C5FD"),
        Background = Color3.fromHex("#0D1830"),
        Button = Color3.fromHex("#3B82F6"),
        Toggle = Color3.fromHex("#60A5FA"),
        Icon = Color3.fromHex("#7BD3F7"),
        Slider = Color3.fromHex("#60A5FA"),
        SliderThumb = Color3.fromHex("#BAE6FD"),
        Checkbox = Color3.fromHex("#60A5FA"),
        ElementBackground = Color3.fromHex("#1A2949"),
        ElementBackgroundTransparency = 0.35,
        SectionBox = Color3.fromHex("#93C5FD"),
        SectionBoxBorder = Color3.fromHex("#93C5FD"),
        SectionBoxBorderTransparency = 0.7,
        TabBorder = Color3.fromHex("#7BD3F7"),
        TabBackgroundActiveTransparency = 0.82,
    },
    {
        Name = "Winter",
        Accent = Color3.fromHex("#7DD3FC"),
        Primary = Color3.fromHex("#38BDF8"),
        Dialog = Color3.fromHex("#222838"),
        Text = Color3.fromHex("#F8FAFC"),
        Placeholder = Color3.fromHex("#BAE6FD"),
        Background = Color3.fromHex("#171C28"),
        Button = Color3.fromHex("#38BDF8"),
        Toggle = Color3.fromHex("#7DD3FC"),
        Icon = Color3.fromHex("#BAE6FD"),
        Slider = Color3.fromHex("#38BDF8"),
        SliderThumb = Color3.fromHex("#F7D454"),
        Checkbox = Color3.fromHex("#38BDF8"),
        ElementBackground = Color3.fromHex("#22293A"),
        ElementBackgroundTransparency = 0.35,
        SectionBox = Color3.fromHex("#BAE6FD"),
        SectionBoxBorder = Color3.fromHex("#BAE6FD"),
        SectionBoxBorderTransparency = 0.7,
        TabBorder = Color3.fromHex("#7DD3FC"),
        TabBackgroundActiveTransparency = 0.82,
    },
}

SharedUI.ThemeImageConfigs = {
    Bocchi = {
        Url = "https://raw.githubusercontent.com/niceguy00719/jj/main/download%20(1).jpg",
        FileName = "SypherHub_bocchi_bg.jpg",
        FallbackBg = Color3.fromHex("#1F1520"),
        Accent = Color3.fromHex("#F48FB1"),
        Text = Color3.fromHex("#FFF4F7"),
        ImageWidthScale = 0.72,
        ImageHeightScale = 1.42,
        ImagePosY = 0.28,
    },
    AetherEclipse = {
        AssetId = "rbxassetid://116491392738159",
        Url = "https://sypher-keysystem.onrender.com/assets/aether_bg.png",
        FileName = "SypherHub_aether_bg.png",
        FallbackBg = Color3.fromHex("#0D1830"),
        Accent = Color3.fromHex("#60A5FA"),
        Text = Color3.fromHex("#FFFFFF"),
        ImageWidthScale = 0.62,
        ImageHeightScale = 1.95,
        ImagePosY = 0.50,
    },
    Winter = {
        AssetId = "rbxassetid://139342429949059",
        Url = "https://sypher-keysystem.onrender.com/assets/winter_bg.png",
        FileName = "SypherHub_winter_bg.png",
        FallbackBg = Color3.fromHex("#171C28"),
        Accent = Color3.fromHex("#7DD3FC"),
        Text = Color3.fromHex("#F8FAFC"),
        ImageWidthScale = 0.72,
        ImageHeightScale = 1.42,
        ImagePosY = 0.28,
    },
}

-- Global / Event tabs hook: push entries into CustomTabBuilders to add extra tabs to every script
-- without modifying uploaded game scripts.
-- Example entry:
-- table.insert(SharedUI.CustomTabBuilders, function(ctx, hostSection)
--     local tab = hostSection:Tab({ Title = "Events", Icon = "solar:star-bold" })
--     local sec = tab:Section({ Title = "Seasonal Event", Box = true, BoxBorder = true, Opened = true })
--     sec:Paragraph({ Title = "Live Event", Desc = "Event details here." })
-- end)
SharedUI.CustomTabBuilders = {}

function SharedUI.RegisterThemes(WindUI, defaultThemeName)
    if not WindUI then return end
    pcall(function()
        if WindUI.AddTheme then
            for _, themeDef in ipairs(SharedUI.CustomThemes) do
                WindUI:AddTheme(themeDef)
            end
        end
        if WindUI.SetTheme and defaultThemeName then
            WindUI:SetTheme(defaultThemeName)
        end
    end)
end

function SharedUI.MountExtraTabs(ctx)
    if #SharedUI.CustomTabBuilders == 0 then
        return
    end
    local Window = ctx.Window
    local hostSection = ctx.EventsSection or ctx.MainSection
    if not hostSection and Window and Window.Section then
        hostSection = Window:Section({ Title = "Community & Events", Opened = true })
        ctx.EventsSection = hostSection
    end
    if not hostSection then return end

    for _, builder in ipairs(SharedUI.CustomTabBuilders) do
        if type(builder) == "function" then
            pcall(builder, ctx, hostSection)
        end
    end
end

-- Mount custom extra tabs first, then construct the complete Settings tab cleanly as the final tab.
local function formatNumberWithCommas(n)
    local num = math.floor(tonumber(n) or 0)
    local sign = ""
    if num < 0 then
        sign = "-"
        num = -num
    end
    local s = tostring(num)
    while true do
        local formatted, k = s:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        s = formatted
        if k == 0 then break end
    end
    return sign .. s
end

local function isAboutPngOrJpeg(bytes)
    if type(bytes) ~= "string" or #bytes < 128 then return false end
    local b1, b2, b3, b4 = string.byte(bytes, 1, 4)
    return (b1 == 137 and b2 == 80 and b3 == 78 and b4 == 71)
        or (b1 == 255 and b2 == 216 and b3 == 255)
        or (bytes:sub(1, 4) == "RIFF")
end

function SharedUI.FixSectionBoxes(Window, isUnloaded, trackConnection)
    if not Window then return end
    local wiredBoxes = setmetatable({}, { __mode = "k" })
    local wiredBoxList = {}

    local function syncOneBox(box)
        if not box or not box.Parent or (isUnloaded and isUnloaded()) then return end
        local outline = box:FindFirstChild("Outline")
        local content = outline and outline:FindFirstChild("Content")
        local layout = content and content:FindFirstChildOfClass("UIListLayout")
        if not content or not layout then return end
        if not content.Visible then return end
        local listY = layout.AbsoluteContentSize.Y
        if listY <= 0 then return end
        local pad = content:FindFirstChildOfClass("UIPadding")
        local padBot = pad and pad.PaddingBottom.Offset or 6
        local needY = math.ceil(content.Position.Y.Offset + listY + padBot)
        if needY > box.Size.Y.Offset + 1 then
            box.Size = UDim2.new(box.Size.X.Scale, box.Size.X.Offset, 0, needY)
        end
    end

    local function syncAllWired()
        if isUnloaded and isUnloaded() then return end
        for i = #wiredBoxList, 1, -1 do
            local b = wiredBoxList[i]
            if not b or not b.Parent then
                table.remove(wiredBoxList, i)
            else
                syncOneBox(b)
            end
        end
    end

    local function wireBox(box)
        if wiredBoxes[box] then
            syncOneBox(box)
            return
        end
        local outline = box:FindFirstChild("Outline")
        local content = outline and outline:FindFirstChild("Content")
        local layout = content and content:FindFirstChildOfClass("UIListLayout")
        if not layout then return end
        wiredBoxes[box] = true
        table.insert(wiredBoxList, box)
        local c1 = layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            task.defer(syncOneBox, box)
        end)
        local c2 = content:GetPropertyChangedSignal("Visible"):Connect(function()
            task.delay(0.16, syncOneBox, box)
        end)
        if trackConnection then
            trackConnection(c1)
            trackConnection(c2)
        end
        syncOneBox(box)
    end

    local function scanRoot()
        if isUnloaded and isUnloaded() then return end
        local mainFrame = Window.UIElements and Window.UIElements.Main
        local root = (mainFrame and mainFrame:FindFirstAncestorOfClass("ScreenGui")) or mainFrame
        if not root or not root.Parent then return end
        for _, inst in ipairs(root:GetDescendants()) do
            if inst.Name == "Outline" and inst.Parent and inst.Parent:IsA("ImageLabel") then
                wireBox(inst.Parent)
            end
        end
    end

    task.defer(scanRoot)
    task.delay(0.2, scanRoot)
    task.delay(0.75, scanRoot)

    local mainFrame = Window.UIElements and Window.UIElements.Main
    local rootGui = mainFrame and (mainFrame:FindFirstAncestorOfClass("ScreenGui") or mainFrame)
    if rootGui then
        local cAdd = rootGui.DescendantAdded:Connect(function(inst)
            if isUnloaded and isUnloaded() then return end
            if inst.Name == "Outline" and inst.Parent and inst.Parent:IsA("ImageLabel") then
                task.defer(wireBox, inst.Parent)
            elseif inst:IsA("GuiButton") and trackConnection then
                trackConnection(inst.Activated:Connect(function()
                    task.delay(0.24, syncAllWired)
                end))
            end
        end)
        if trackConnection then
            trackConnection(cAdd)
        end
    end
end

function SharedUI.MountAboutTab(ctx, tabHost)
    if not ctx or not ctx.Window or not tabHost then return nil end
    local WindUI = ctx.WindUI
    local Tabs = ctx.Tabs
    if Tabs.About then return Tabs.About end

    local env = (type(getgenv) == "function" and getgenv()) or _G
    local isUnloaded = type(ctx.IsUnloaded) == "function" and ctx.IsUnloaded or function() return false end
    local trackConn = ctx.TrackConnection

    local settingsUrl = (env and env.AETHERX_SETTINGS_URL) or "https://sypher-keysystem.onrender.com/ui/settings"
    local derivedBase = tostring(settingsUrl):match("^(https?://[^/]+)") or "https://sypher-keysystem.onrender.com"
    local aboutUrl = (env and env.AETHERX_ABOUT_URL) or (derivedBase .. "/api/about")
    local defaultLogoUrl = derivedBase .. "/assets/aether_logo.png"
    local defaultLogoAsset = "rbxassetid://112841516709794"
    local youtubeLogoAsset = "rbxthumb://type=Asset&id=11863785659&w=150&h=150"
    local defaultInvite = "https://discord.gg/FC3t5ccPJq"
    local ABOUT_CLIENT_CACHE_SEC = 30 * 60

    local aboutTab = tabHost:Tab({
        Title = "About Us",
        Icon = "solar:info-circle-bold",
    })
    Tabs.About = aboutTab

    local function notifyAbout(title, text)
        pcall(function()
            if WindUI and WindUI.Notify then
                WindUI:Notify({ Title = title, Content = text, Duration = 2.6 })
            end
        end)
    end

    local function copyTextSafe(label, val)
        if type(val) ~= "string" or val == "" then
            return false
        end
        if type(setclipboard) == "function" then
            local ok = pcall(setclipboard, val)
            if ok then
                notifyAbout("Copied", label .. " copied to clipboard.")
                return true
            end
        end
        notifyAbout(label, val)
        return false
    end

    local function resolveCachedAboutAsset(url, fileName, fallbackAsset)
        if type(getcustomasset) == "function" and type(writefile) == "function" and type(isfile) == "function" then
            if isfile(fileName) and type(readfile) == "function" then
                local okR, bytes = pcall(readfile, fileName)
                if not okR or not isAboutPngOrJpeg(bytes) then
                    if type(delfile) == "function" then pcall(delfile, fileName) end
                end
            end
            if not isfile(fileName) and type(url) == "string" and url ~= "" then
                pcall(function()
                    local body = game:HttpGet(url)
                    if isAboutPngOrJpeg(body) then
                        writefile(fileName, body)
                    end
                end)
            end
            if isfile(fileName) then
                local okAsset, asset = pcall(getcustomasset, fileName)
                if okAsset and type(asset) == "string" and asset ~= "" then
                    return asset
                end
            end
        end
        return fallbackAsset
    end

    local function findSectionContent(secObj)
        if type(secObj) == "table" and type(secObj.UIElements) == "table" then
            for _, v in pairs(secObj.UIElements) do
                if typeof(v) == "Instance" then
                    if v.Name == "Content" and v:FindFirstChildOfClass("UIListLayout") then
                        return v
                    end
                    local c = v:FindFirstChild("Content", true)
                    if c and c:FindFirstChildOfClass("UIListLayout") then
                        return c
                    end
                end
            end
        end
        for _, v in pairs(type(secObj) == "table" and secObj or {}) do
            if typeof(v) == "Instance" then
                if v.Name == "Content" and v:FindFirstChildOfClass("UIListLayout") then
                    return v
                end
                local c = v:FindFirstChild("Content", true)
                if c and c:FindFirstChildOfClass("UIListLayout") then
                    return c
                end
            end
        end
        return nil
    end

    local CommunitySection = aboutTab:Section({
        Title = "Community & Links",
        Box = true,
        BoxBorder = true,
        Opened = true,
    })

    local contentHolder = findSectionContent(CommunitySection)
    local stackHolder = nil
    if contentHolder then
        contentHolder.Visible = true
        stackHolder = Instance.new("Frame")
        stackHolder.Name = "AetherCommunityStack"
        stackHolder.BackgroundTransparency = 1
        stackHolder.BorderSizePixel = 0
        stackHolder.Size = UDim2.new(1, 0, 0, 134)
        stackHolder.LayoutOrder = 1
        stackHolder.Parent = contentHolder

        local stackLayout = Instance.new("UIListLayout")
        stackLayout.FillDirection = Enum.FillDirection.Vertical
        stackLayout.SortOrder = Enum.SortOrder.LayoutOrder
        stackLayout.Padding = UDim.new(0, 10)
        stackLayout.Parent = stackHolder

        -- Match WindUI's soft continuous Squircle curvature cleanly on the outer Community box
        pcall(function()
            local outline = contentHolder.Parent
            local box = outline and outline.Parent
            if box and box:IsA("ImageLabel") and box.Image ~= "" then
                box.SliceScale = 27 / 310
            end
            if outline and outline:IsA("ImageLabel") and outline.Image ~= "" then
                outline.SliceScale = 26 / 310
            end
        end)
    end
    local latestInvite = defaultInvite
    local latestYoutube = ""

    local function syncCommunitySectionBox()
        if isUnloaded() or not contentHolder then return end
        contentHolder.Visible = true
        if stackHolder then
            local sl = stackHolder:FindFirstChildOfClass("UIListLayout")
            if sl and sl.AbsoluteContentSize.Y > 0 then
                stackHolder.Size = UDim2.new(1, 0, 0, math.ceil(sl.AbsoluteContentSize.Y))
            end
        end
        local outline = contentHolder.Parent
        local box = outline and outline.Parent
        local layout = contentHolder:FindFirstChildOfClass("UIListLayout")
        if not box or not layout then return end
        local listY = layout.AbsoluteContentSize.Y
        if listY <= 0 and stackHolder then
            listY = stackHolder.Size.Y.Offset
        end
        if listY <= 0 then return end
        local pad = contentHolder:FindFirstChildOfClass("UIPadding")
        local padBot = pad and pad.PaddingBottom.Offset or 6
        local needY = math.ceil(contentHolder.Position.Y.Offset + listY + padBot)
        if box:IsA("GuiObject") and needY ~= box.Size.Y.Offset then
            box.Size = UDim2.new(box.Size.X.Scale, box.Size.X.Offset, 0, needY)
        end
    end

    local function createSquircleFrame(radius, parent, props)
        if WindUI and WindUI.Creator and type(WindUI.Creator.NewRoundFrame) == "function" then
            local ok, sq = pcall(WindUI.Creator.NewRoundFrame, radius, "Squircle", props, {})
            if ok and typeof(sq) == "Instance" then
                sq.Parent = parent
                return sq, true
            end
        end
        local f = Instance.new("Frame")
        for k, v in pairs(props or {}) do
            if k ~= "ImageTransparency" and k ~= "ImageColor3" and k ~= "ThemeTag" then
                pcall(function() f[k] = v end)
            end
        end
        if props and props.ImageTransparency ~= nil then
            f.BackgroundTransparency = props.ImageTransparency
        end
        if props and props.ImageColor3 ~= nil then
            f.BackgroundColor3 = props.ImageColor3
        end
        f.BorderSizePixel = 0
        f.Parent = parent
        local c = Instance.new("UICorner")
        c.CornerRadius = type(radius) == "number" and UDim.new(0, math.min(radius, 18)) or UDim.new(1, 0)
        c.Parent = f
        return f, false
    end

    local function parseAnyThemeColor(val, fallback)
        if typeof(val) == "Color3" then
            return val
        elseif type(val) == "string" and val:sub(1, 1) == "#" then
            local ok, c = pcall(Color3.fromHex, val)
            if ok then return c end
        elseif typeof(val) == "ColorSequence" then
            return val.Keypoints[1] and val.Keypoints[1].Value or fallback
        elseif type(val) == "table" and typeof(val.Color) == "ColorSequence" then
            return val.Color.Keypoints[1] and val.Color.Keypoints[1].Value or fallback
        end
        return fallback
    end

    local function getActiveThemePalette()
        local t = nil
        pcall(function()
            local curName = WindUI.GetCurrentTheme and WindUI:GetCurrentTheme()
            local themes = WindUI.GetThemes and WindUI:GetThemes()
            t = (curName and type(themes) == "table" and themes[curName]) or WindUI.Theme
        end)
        t = type(t) == "table" and t or {}
        local accent = parseAnyThemeColor(t.Button or t.Accent or t.Primary or t.Icon, Color3.fromHex("#BE185D"))
        local deepBg = parseAnyThemeColor(t.Dialog or t.Background, Color3.fromHex("#280814"))
        if deepBg == accent then
            deepBg = parseAnyThemeColor(t.Background, Color3.fromHex("#18181F"))
        end
        return accent, deepBg
    end

    local aboutBtnUpdaters = {}

    local function createCleanGradientRow(opts)
        local parentHost = stackHolder or contentHolder
        if not parentHost then return nil end

        local restBgTrans = 0.22
        local hoverBgTrans = 0.12

        local card, cardIsSq = createSquircleFrame(22, parentHost, {
            Name = opts.name,
            LayoutOrder = opts.order,
            ImageColor3 = Color3.new(1, 1, 1),
            ImageTransparency = restBgTrans,
            Size = UDim2.new(1, 0, 0, opts.height or 62),
            ClipsDescendants = true,
        })

        local cardGrad = Instance.new("UIGradient")
        cardGrad.Rotation = 12
        cardGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromHex(opts.gradLeft)),
            ColorSequenceKeypoint.new(0.45, Color3.fromHex(opts.gradMid)),
            ColorSequenceKeypoint.new(1, Color3.fromHex(opts.gradRight or "#14161E")),
        })
        cardGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.18),
            NumberSequenceKeypoint.new(0.55, 0.30),
            NumberSequenceKeypoint.new(1, 0.42),
        })
        cardGrad.Parent = card

        -- Soft continuous squircle icon well matching WindUI curvature
        local logoWell = createSquircleFrame(13, card, {
            Name = "LogoWell",
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 12, 0.5, 0),
            Size = UDim2.fromOffset(38, 38),
            ImageColor3 = Color3.fromHex(opts.wellHex or "#0D1018"),
            ImageTransparency = 0.34,
            ZIndex = 2,
        })

        local logoImg = Instance.new("ImageLabel")
        logoImg.Name = "Logo"
        logoImg.BackgroundTransparency = 1
        logoImg.AnchorPoint = Vector2.new(0.5, 0.5)
        logoImg.Position = UDim2.fromScale(0.5, 0.5)
        logoImg.Size = opts.fitIcon and UDim2.fromScale(0.82, 0.82) or UDim2.fromScale(1, 1)
        logoImg.ScaleType = opts.fitIcon and Enum.ScaleType.Fit or Enum.ScaleType.Crop
        logoImg.Image = opts.iconImage or ""
        logoImg.ZIndex = 3
        logoImg.Parent = logoWell
        if not opts.fitIcon then
            local imgCr = Instance.new("UICorner")
            imgCr.CornerRadius = UDim.new(0, 12)
            imgCr.Parent = logoImg
        end

        -- Middle Title + Single-Line Subtitle
        local infoBox = Instance.new("Frame")
        infoBox.BackgroundTransparency = 1
        infoBox.AnchorPoint = Vector2.new(0, 0.5)
        infoBox.Position = UDim2.new(0, 60, 0.5, 0)
        infoBox.Size = UDim2.new(1, -152, 0, 36)
        infoBox.ZIndex = 3
        infoBox.Parent = card

        local titleLbl = Instance.new("TextLabel")
        titleLbl.BackgroundTransparency = 1
        titleLbl.Position = UDim2.fromOffset(0, 0)
        titleLbl.Size = UDim2.new(1, 0, 0, 18)
        titleLbl.Font = Enum.Font.GothamBold
        titleLbl.Text = opts.title
        titleLbl.TextSize = 13
        titleLbl.TextColor3 = Color3.fromHex("#F8FAFC")
        titleLbl.TextXAlignment = Enum.TextXAlignment.Left
        titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
        titleLbl.ZIndex = 3
        titleLbl.Parent = infoBox

        local statusDot = Instance.new("Frame")
        statusDot.BackgroundColor3 = Color3.fromHex("#22C55E")
        statusDot.BorderSizePixel = 0
        statusDot.Position = UDim2.fromOffset(0, 23)
        statusDot.Size = UDim2.fromOffset(6, 6)
        statusDot.Visible = opts.showDot == true
        statusDot.ZIndex = 3
        statusDot.Parent = infoBox
        local dotCr = Instance.new("UICorner")
        dotCr.CornerRadius = UDim.new(1, 0)
        dotCr.Parent = statusDot

        local subLbl = Instance.new("TextLabel")
        subLbl.BackgroundTransparency = 1
        subLbl.Position = UDim2.fromOffset(opts.showDot and 11 or 0, 18)
        subLbl.Size = UDim2.new(1, opts.showDot and -11 or 0, 0, 16)
        subLbl.Font = Enum.Font.GothamMedium
        subLbl.Text = opts.subtitle or ""
        subLbl.TextSize = 11
        subLbl.TextColor3 = Color3.fromHex(opts.subHex or "#CBD5E1")
        subLbl.TextXAlignment = Enum.TextXAlignment.Left
        subLbl.TextTruncate = Enum.TextTruncate.AtEnd
        subLbl.ZIndex = 3
        subLbl.Parent = infoBox

        -- Soft capsule-pill action button blending brand tint + active WindUI theme cleanly
        local btnWrap = Instance.new("Frame")
        btnWrap.BackgroundTransparency = 1
        btnWrap.AnchorPoint = Vector2.new(1, 0.5)
        btnWrap.Position = UDim2.new(1, -12, 0.5, 0)
        btnWrap.Size = UDim2.fromOffset(78, 30)
        btnWrap.ZIndex = 4
        btnWrap.Parent = card

        local btnScale = Instance.new("UIScale")
        btnScale.Scale = 1
        btnScale.Parent = btnWrap

        local btnBg = Instance.new("Frame")
        btnBg.Name = "Bg"
        btnBg.Size = UDim2.fromScale(1, 1)
        btnBg.BackgroundColor3 = Color3.new(1, 1, 1)
        btnBg.BackgroundTransparency = 0.08
        btnBg.BorderSizePixel = 0
        btnBg.ZIndex = 4
        btnBg.Parent = btnWrap

        local btnCr = Instance.new("UICorner")
        btnCr.CornerRadius = UDim.new(1, 0)
        btnCr.Parent = btnBg

        local brandColor = Color3.fromHex(opts.brandHex or "#5865F2")
        local restBtnGrad, hoverBtnGrad = nil, nil
        local function rebuildButtonGradients()
            local tAccent, tDeep = getActiveThemePalette()
            local leftRest = brandColor:Lerp(tAccent, 0.42)
            local midRest = tAccent:Lerp(brandColor, 0.28)
            local rightRest = tAccent:Lerp(tDeep, 0.48)
            restBtnGrad = ColorSequence.new({
                ColorSequenceKeypoint.new(0, leftRest),
                ColorSequenceKeypoint.new(0.55, midRest),
                ColorSequenceKeypoint.new(1, rightRest),
            })
            hoverBtnGrad = ColorSequence.new({
                ColorSequenceKeypoint.new(0, brandColor:Lerp(tAccent, 0.28)),
                ColorSequenceKeypoint.new(0.55, tAccent:Lerp(brandColor, 0.36)),
                ColorSequenceKeypoint.new(1, tAccent:Lerp(tDeep, 0.32)),
            })
        end
        rebuildButtonGradients()

        local btnGrad = Instance.new("UIGradient")
        btnGrad.Rotation = 16
        btnGrad.Color = restBtnGrad
        btnGrad.Parent = btnBg

        local isHovered = false
        table.insert(aboutBtnUpdaters, function()
            rebuildButtonGradients()
            btnGrad.Color = isHovered and hoverBtnGrad or restBtnGrad
        end)

        local actionBtn = Instance.new("TextButton")
        actionBtn.Name = "ActionButton"
        actionBtn.Size = UDim2.fromScale(1, 1)
        actionBtn.AutoButtonColor = false
        actionBtn.BackgroundTransparency = 1
        actionBtn.BorderSizePixel = 0
        actionBtn.Font = Enum.Font.GothamBold
        actionBtn.Text = opts.btnText
        actionBtn.TextSize = 12
        actionBtn.TextColor3 = Color3.fromHex("#FFFFFF")
        actionBtn.ZIndex = 5
        actionBtn.Parent = btnWrap

        local copiedToken = 0
        local function flashBtnText(tempLabel)
            copiedToken += 1
            local myTok = copiedToken
            actionBtn.Text = tempLabel
            task.delay(1.6, function()
                if not isUnloaded() and copiedToken == myTok and actionBtn.Parent then
                    actionBtn.Text = opts.btnText
                end
            end)
        end

        local function bindBtn(fn)
            if trackConn then
                trackConn(fn)
            end
        end
        local cardTransProp = cardIsSq and "ImageTransparency" or "BackgroundTransparency"
        bindBtn(card.MouseEnter:Connect(function()
            pcall(function()
                TweenService:Create(card, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    [cardTransProp] = hoverBgTrans,
                }):Play()
            end)
        end))
        bindBtn(card.MouseLeave:Connect(function()
            pcall(function()
                TweenService:Create(card, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    [cardTransProp] = restBgTrans,
                }):Play()
            end)
        end))
        bindBtn(actionBtn.MouseEnter:Connect(function()
            isHovered = true
            btnGrad.Color = hoverBtnGrad
            pcall(function()
                TweenService:Create(btnBg, TweenInfo.new(0.14, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    BackgroundTransparency = 0.02,
                }):Play()
                TweenService:Create(btnScale, TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Scale = 1.04,
                }):Play()
            end)
        end))
        bindBtn(actionBtn.MouseLeave:Connect(function()
            isHovered = false
            btnGrad.Color = restBtnGrad
            pcall(function()
                TweenService:Create(btnBg, TweenInfo.new(0.14, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    BackgroundTransparency = 0.08,
                }):Play()
                TweenService:Create(btnScale, TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Scale = 1,
                }):Play()
            end)
        end))
        bindBtn(actionBtn.MouseButton1Down:Connect(function()
            pcall(function()
                TweenService:Create(btnScale, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Scale = 0.95,
                }):Play()
            end)
        end))
        bindBtn(actionBtn.MouseButton1Up:Connect(function()
            pcall(function()
                TweenService:Create(btnScale, TweenInfo.new(0.12, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Scale = 1.03,
                }):Play()
            end)
        end))
        bindBtn(actionBtn.MouseButton1Click:Connect(function()
            if type(opts.onClick) == "function" then
                opts.onClick(flashBtnText)
            end
        end))

        return {
            title = titleLbl,
            sub = subLbl,
            dot = statusDot,
            logo = logoImg,
            setSub = function(txt, hasDot)
                statusDot.Visible = hasDot == true
                subLbl.Position = UDim2.fromOffset(hasDot and 11 or 0, 18)
                subLbl.Size = UDim2.new(1, hasDot and -11 or 0, 0, 16)
                subLbl.Text = txt
            end,
            setLogo = function(asset)
                if type(asset) == "string" and asset ~= "" then
                    logoImg.Image = asset
                end
            end,
        }
    end

    ctx.__RefreshAboutTheme = function()
        for _, fn in ipairs(aboutBtnUpdaters) do
            pcall(fn)
        end
    end

    local discordRow, youtubeRow
    local discordFallbackPara, youtubeFallbackPara

    if contentHolder then
        discordRow = createCleanGradientRow({
            name = "AetherDiscordRow",
            order = 1,
            title = "AETHER X Discord",
            subtitle = "discord.gg/FC3t5ccPJq",
            showDot = false,
            iconImage = defaultLogoAsset,
            fitIcon = false,
            gradLeft = "#3F499E",
            gradMid = "#22263C",
            gradRight = "#141620",
            subHex = "#C7D2FE",
            wellHex = "#101322",
            brandHex = "#5865F2",
            btnText = "Discord",
            onClick = function(flash)
                if copyTextSafe("Discord Invite", latestInvite) then
                    flash("Copied")
                end
            end,
        })

        youtubeRow = createCleanGradientRow({
            name = "AetherYouTubeRow",
            order = 2,
            title = "WENDIGO",
            subtitle = "Showcases & script updates",
            showDot = false,
            iconImage = youtubeLogoAsset,
            fitIcon = true,
            gradLeft = "#82202E",
            gradMid = "#351721",
            gradRight = "#171319",
            subHex = "#E2E8F0",
            wellHex = "#140D11",
            brandHex = "#E11D48",
            btnText = "Link",
            onClick = function(flash)
                if latestYoutube ~= "" then
                    if copyTextSafe("YouTube Link", latestYoutube) then
                        flash("Copied")
                    end
                else
                    notifyAbout("WENDIGO", "Channel link coming soon — join Discord for showcase videos.")
                end
            end,
        })

        task.defer(syncCommunitySectionBox)
        task.delay(0.18, syncCommunitySectionBox)
    else
        discordFallbackPara = CommunitySection:Paragraph({
            Title = "AETHER X Discord",
            Desc = "discord.gg/FC3t5ccPJq",
            Image = defaultLogoAsset,
            ImageSize = 36,
        })
        CommunitySection:Button({
            Title = "Discord",
            Icon = "solar:chat-round-dots-bold",
            Callback = function() copyTextSafe("Discord Invite", latestInvite) end,
        })
        youtubeFallbackPara = CommunitySection:Paragraph({
            Title = "WENDIGO",
            Desc = "Showcases & script updates",
            Image = youtubeLogoAsset,
            ImageSize = 32,
        })
        CommunitySection:Button({
            Title = "Link",
            Icon = "solar:play-bold",
            Callback = function()
                if latestYoutube ~= "" then copyTextSafe("YouTube Link", latestYoutube) end
            end,
        })
    end

    local function applyAboutData(data)
        if type(data) ~= "table" or isUnloaded() then return end
        local d = type(data.discord) == "table" and data.discord or {}
        local y = type(data.youtube) == "table" and data.youtube or {}

        latestInvite = (type(d.inviteUrl) == "string" and d.inviteUrl ~= "") and d.inviteUrl or defaultInvite
        latestYoutube = (type(y.url) == "string" and y.url ~= "") and y.url or ""

        local dOnline = d.online and formatNumberWithCommas(d.online) or nil
        local dMembers = d.members and formatNumberWithCommas(d.members) or nil

        local dcTitle = (type(d.name) == "string" and d.name ~= "") and (d.name .. " Discord") or "AETHER X Discord"
        local dcSub, hasDot = latestInvite:gsub("^https?://", ""), false
        if dOnline and dMembers then
            dcSub = string.format("%s Online  ·  %s Members", dOnline, dMembers)
            hasDot = true
        elseif dMembers then
            dcSub = string.format("%s Members", dMembers)
        end

        local ytSub = latestYoutube ~= "" and latestYoutube:gsub("^https?://", "") or "Showcases & script updates"

        if discordRow then
            discordRow.title.Text = dcTitle
            discordRow.setSub(dcSub, hasDot)
        elseif discordFallbackPara then
            pcall(function()
                discordFallbackPara:SetTitle(dcTitle)
                discordFallbackPara:SetDesc(dcSub)
            end)
        end

        if youtubeRow then
            youtubeRow.setSub(ytSub, false)
        elseif youtubeFallbackPara then
            pcall(function() youtubeFallbackPara:SetDesc(ytSub) end)
        end
    end

    local function fetchAboutStats(forceManual)
        local cached = env and env.__AetherAboutCache
        if not forceManual and type(cached) == "table" and type(cached.data) == "table"
            and (os.time() - (tonumber(cached.fetchedUnix) or 0)) < ABOUT_CLIENT_CACHE_SEC then
            applyAboutData(cached.data)
            return
        end

        task.spawn(function()
            local okReq, body = pcall(function()
                return game:HttpGet(aboutUrl)
            end)
            if not okReq or type(body) ~= "string" or body == "" or isUnloaded() then
                return
            end
            local okDec, decoded = pcall(function()
                return HttpService:JSONDecode(body)
            end)
            if okDec and type(decoded) == "table" and decoded.ok == true then
                if env then
                    env.__AetherAboutCache = {
                        fetchedUnix = os.time(),
                        data = decoded,
                    }
                end
                applyAboutData(decoded)
                local discordIconUrl = (decoded.discord and type(decoded.discord.iconUrl) == "string" and decoded.discord.iconUrl ~= "")
                    and decoded.discord.iconUrl or defaultLogoUrl

                local dcAsset = resolveCachedAboutAsset(discordIconUrl, "AetherX_DiscordLogo.png", defaultLogoAsset)
                if dcAsset and dcAsset ~= "" and not isUnloaded() then
                    if discordRow then discordRow.setLogo(dcAsset) end
                end
            end
        end)
    end

    pcall(function() if CommunitySection.Open then CommunitySection:Open() end end)

    task.spawn(function()
        local cached = env and env.__AetherAboutCache
        if type(cached) == "table" and type(cached.data) == "table" then
            applyAboutData(cached.data)
        end
        local dcLocal = resolveCachedAboutAsset(defaultLogoUrl, "AetherX_DiscordLogo.png", defaultLogoAsset)
        if not isUnloaded() then
            if discordRow then discordRow.setLogo(dcLocal) end
        end
        fetchAboutStats(false)
    end)

    return aboutTab
end

function SharedUI.Setup(ctx)
    assert(type(ctx) == "table" and ctx.WindUI and ctx.Window, "SharedUI.Setup requires WindUI and Window")

    local WindUI = ctx.WindUI
    local Window = ctx.Window
    local Tabs = ctx.Tabs or {}
    ctx.Tabs = Tabs

    local isUnloaded = type(ctx.IsUnloaded) == "function" and ctx.IsUnloaded or function() return Window.Destroyed == true end
    local trackConnection = type(ctx.TrackConnection) == "function" and ctx.TrackConnection or function(c) return c end
    local syncShiftLockBoundKeys = type(ctx.SyncShiftLockBoundKeys) == "function" and ctx.SyncShiftLockBoundKeys or function() end
    local resolveKeyCode = type(ctx.ResolveKeyCode) == "function" and ctx.ResolveKeyCode or function(key)
        if typeof(key) == "EnumItem" and key.EnumType == Enum.KeyCode then return key end
        if type(key) == "string" then
            local cleaned = key:gsub("^Enum%.KeyCode%.", "")
            return Enum.KeyCode[cleaned]
        end
        return nil
    end

    SharedUI.MountExtraTabs(ctx)

    local systemSection = ctx.SystemSection
    if not systemSection and Window.Section then
        systemSection = Window:Section({ Title = "System", Opened = true })
        ctx.SystemSection = systemSection
    end

    local settingsTab = Tabs.Settings
    if not settingsTab then
        local tabHost = systemSection or Window
        settingsTab = tabHost:Tab({
            Title = "Settings",
            Icon = "solar:settings-minimalistic-bold",
        })
        Tabs.Settings = settingsTab
    end
    SharedUI.MountAboutTab(ctx, systemSection or Window)
    SharedUI.FixSectionBoxes(Window, ctx.IsUnloaded, ctx.TrackConnection)

    local unloadFn = ctx.Unload or function()
        pcall(function()
            if Window and Window.Destroy and Window.Destroyed ~= true then
                Window:Destroy()
            end
        end)
    end

    -- UI Keybinds & Window Controls
    local KeybindSection = settingsTab:Section({ Title = "UI Keybinds & Window Controls", Box = true, BoxBorder = true, Opened = true })

    KeybindSection:Keybind({
        Title = "Toggle UI Keybind",
        Flag = "ToggleUIKeybind",
        Value = ctx.DefaultToggleKey or "RightShift",
        Callback = function(key)
            local resolved = resolveKeyCode(key)
            if not resolved then return end
            pcall(function()
                Window:SetToggleKey(resolved)
            end)
            syncShiftLockBoundKeys(false)
        end,
    })

    KeybindSection:Button({
        Title = "Minimize Window",
        Icon = "solar:minimize-square-bold",
        Callback = function()
            Window:Close()
        end,
    })

    KeybindSection:Button({
        Title = "Unload / Destroy UI",
        Color = Color3.fromHex("#EF4F1D"),
        Icon = "solar:trash-bin-trash-bold",
        Callback = unloadFn,
    })

    pcall(function()
        if KeybindSection.Open then
            KeybindSection:Open()
        end
    end)

    -- Config Manager & Theme Controls
    local themeDropdownRef = nil
    local bgTransparencySliderRef = nil

    local ConfigSection = settingsTab:Section({ Title = "Config Manager", Box = true, BoxBorder = true, Opened = true })
    local ConfigManager = Window.ConfigManager
    local currentConfigName = "default"
    local activeConfigObj = nil
    local configDropdown = nil
    local autoLoadToggle = nil
    local configNameInput = nil
    local syncingAutoLoadUi = false
    local syncingConfigDropdown = false

    local function notifyConfig(title, content)
        pcall(function()
            if WindUI and WindUI.Notify then
                WindUI:Notify({ Title = title, Content = content, Duration = 2.5 })
            end
        end)
    end

    local function extractDropdownName(val, fallback)
        if type(val) == "string" and val ~= "" then
            return val
        elseif type(val) == "table" then
            if type(val.Title) == "string" and val.Title ~= "" then
                return val.Title
            elseif type(val.Name) == "string" and val.Name ~= "" then
                return val.Name
            elseif val[1] ~= nil then
                return extractDropdownName(val[1], fallback)
            end
        end
        return fallback
    end

    local configStatusParagraph = ConfigSection:Paragraph({
        Title = "Config Status",
        Desc = "Config: default  •  Auto Load: OFF",
        Image = "solar:diskette-bold",
        ImageSize = 20,
    })

    local function sanitizeConfigName(name)
        local cleaned = tostring(name or ""):gsub("[^%w%-_%s]", ""):match("^%s*(.-)%s*$")
        if not cleaned or cleaned == "" then
            return "default"
        end
        return cleaned
    end

    local function getLiveConfigInputName()
        local raw = nil
        pcall(function()
            if configNameInput then
                local frame = configNameInput.InputFrame or configNameInput.UIElements
                local rootInst = type(frame) == "table" and (frame.UIElements and frame.UIElements.Main) or frame
                if typeof(rootInst) == "Instance" then
                    local tb = rootInst:FindFirstChildWhichIsA("TextBox", true)
                    if tb and tb.Text ~= "" then
                        raw = tb.Text
                    end
                end
                if (not raw or raw == "") and type(configNameInput.Value) == "string" and configNameInput.Value ~= "" then
                    raw = configNameInput.Value
                end
            end
        end)
        if raw and raw ~= "" then
            return sanitizeConfigName(raw)
        end
        return sanitizeConfigName(currentConfigName)
    end

    local function readConfigAutoLoadFlag(name)
        if not ConfigManager or not ConfigManager.Path or not isfile or not readfile then
            return false
        end
        local path = ConfigManager.Path .. name .. ".json"
        if not isfile(path) then
            return false
        end
        local ok, data = pcall(function()
            return HttpService:JSONDecode(readfile(path))
        end)
        return ok and type(data) == "table" and data.__autoload == true
    end

    local function updateConfigStatus()
        local isAuto = (activeConfigObj and activeConfigObj.AutoLoad == true) or readConfigAutoLoadFlag(currentConfigName)
        pcall(function()
            configStatusParagraph:SetDesc(string.format(
                "Config: %s  •  Auto Load: %s",
                tostring(currentConfigName),
                isAuto and "ON" or "OFF"
            ))
        end)
        if autoLoadToggle and not syncingAutoLoadUi then
            syncingAutoLoadUi = true
            pcall(function()
                if autoLoadToggle.Set then
                    autoLoadToggle:Set(isAuto)
                end
            end)
            syncingAutoLoadUi = false
        end
    end

    local function getSavedConfigNames()
        local list = {}
        if ConfigManager then
            local ok, all = pcall(function()
                return ConfigManager:AllConfigs()
            end)
            if ok and type(all) == "table" then
                for _, name in ipairs(all) do
                    table.insert(list, name)
                end
            end
        end
        if #list == 0 then
            table.insert(list, currentConfigName)
        elseif not table.find(list, currentConfigName) then
            table.insert(list, 1, currentConfigName)
        end
        table.sort(list)
        return list
    end

    local function refreshConfigDropdown()
        if configDropdown and configDropdown.Refresh then
            syncingConfigDropdown = true
            pcall(function()
                configDropdown:Refresh(getSavedConfigNames())
                if configDropdown.Select then
                    configDropdown:Select(currentConfigName)
                end
            end)
            syncingConfigDropdown = false
        end
    end

    local currentThemeName = ctx.DefaultTheme or "Rose"
    local bgImageTransparency = tonumber(ctx.DefaultBgTransparency) or 0.45
    pcall(function()
        currentThemeName = WindUI:GetCurrentTheme() or currentThemeName
    end)
    local refreshThemeDropdownPreviews = nil

    local themeImageConfigs = SharedUI.ThemeImageConfigs
    local themeImageAssets = {}
    local themeImageLoading = {}

    local function isValidImageBytes(bytes)
        if type(bytes) ~= "string" or #bytes < 128 then return false end
        local b1, b2, b3, b4 = string.byte(bytes, 1, 4)
        return (b1 == 137 and b2 == 80 and b3 == 78 and b4 == 71)
            or (b1 == 255 and b2 == 216 and b3 == 255)
            or (bytes:sub(1, 4) == "GIF8")
            or (bytes:sub(1, 4) == "RIFF")
    end

    local function ensureThemeImageLoaded(themeName, onReady)
        local imgCfg = themeImageConfigs[themeName]
        if not imgCfg then return end

        local existing = themeImageAssets[themeName]
        if existing and existing ~= "" then
            if onReady then onReady(existing) end
            return
        end

        if themeImageLoading[themeName] then return end
        themeImageLoading[themeName] = true
        task.spawn(function()
            local resolvedAsset = nil
            local filePath = imgCfg.FileName
            if type(getcustomasset) == "function" and filePath then
                if type(isfile) == "function" and isfile(filePath) and type(readfile) == "function" then
                    local okR, existingBytes = pcall(readfile, filePath)
                    if not okR or not isValidImageBytes(existingBytes) then
                        if type(delfile) == "function" then pcall(delfile, filePath) end
                    end
                end
                if type(isfile) == "function" and type(writefile) == "function" and not isfile(filePath) and imgCfg.Url then
                    pcall(function()
                        local data = game:HttpGet(imgCfg.Url)
                        if isValidImageBytes(data) then
                            writefile(filePath, data)
                        end
                    end)
                end
                if type(isfile) ~= "function" or isfile(filePath) then
                    local okAsset, asset = pcall(getcustomasset, filePath)
                    if okAsset and type(asset) == "string" and asset ~= "" then
                        resolvedAsset = asset
                    end
                end
            end
            if not resolvedAsset and type(imgCfg.AssetId) == "string" and imgCfg.AssetId ~= "" then
                resolvedAsset = imgCfg.AssetId
            end
            if resolvedAsset then
                themeImageAssets[themeName] = resolvedAsset
                if not isUnloaded() then
                    if currentThemeName == themeName and Window.SetBackgroundImage then
                        pcall(function() Window:SetBackgroundImage(resolvedAsset) end)
                    end
                    if refreshThemeDropdownPreviews then
                        pcall(refreshThemeDropdownPreviews)
                    end
                    if onReady then
                        pcall(onReady, resolvedAsset)
                    end
                end
            end
            themeImageLoading[themeName] = nil
        end)
    end

    local function applySelectedTheme(themeName)
        if not themeName or themeName == "" then return end
        currentThemeName = themeName
        pcall(function()
            WindUI:SetTheme(themeName)
        end)
        pcall(function()
            local isImgTheme = themeImageConfigs[themeName] ~= nil
            if isImgTheme then
                ensureThemeImageLoaded(themeName, function(asset)
                    if Window.SetBackgroundImage and currentThemeName == themeName then
                        pcall(function() Window:SetBackgroundImage(asset) end)
                    end
                end)
            end
            if Window.SetBackgroundImageTransparency then
                Window:SetBackgroundImageTransparency(isImgTheme and bgImageTransparency or 1)
            end
        end)
        if refreshThemeDropdownPreviews then
            pcall(refreshThemeDropdownPreviews)
            task.delay(0.14, function()
                if not isUnloaded() and refreshThemeDropdownPreviews then
                    pcall(refreshThemeDropdownPreviews)
                end
            end)
        end
        if type(ctx.__RefreshAboutTheme) == "function" then
            pcall(ctx.__RefreshAboutTheme)
        end
    end

    local function saveConfigWithTheme(cfg, targetName)
        if not cfg then return false end
        local nameToCheck = sanitizeConfigName(targetName or currentConfigName)
        if cfg.AutoLoad == nil or (cfg.AutoLoad == false and readConfigAutoLoadFlag(nameToCheck)) then
            if cfg.SetAutoLoad then
                cfg:SetAutoLoad(readConfigAutoLoadFlag(nameToCheck))
            end
        end
        local savedOk = pcall(function()
            if cfg.Set then
                cfg:Set("UITheme", currentThemeName)
                cfg:Set("BgImageTransparency", bgImageTransparency)
            end
            cfg:Save()
        end)
        return savedOk
    end

    local function loadConfigWithTheme(cfg, nameHint)
        if not cfg then return false end
        local cleanName = sanitizeConfigName(nameHint or currentConfigName)
        local isAuto = readConfigAutoLoadFlag(cleanName)
        if cfg.SetAutoLoad then
            pcall(function() cfg:SetAutoLoad(isAuto) end)
        end

        local ok, custom = pcall(function()
            return cfg:Load()
        end)
        if not ok or custom == false then
            return false
        end

        local savedTheme = type(custom) == "table" and custom.UITheme or nil
        local savedTrans = type(custom) == "table" and custom.BgImageTransparency or nil

        local function syncThemeFromConfig()
            if type(savedTrans) == "number" then
                bgImageTransparency = savedTrans
                if bgTransparencySliderRef and bgTransparencySliderRef.Set then
                    pcall(function() bgTransparencySliderRef:Set(savedTrans) end)
                end
            elseif bgTransparencySliderRef and bgTransparencySliderRef.Value and type(bgTransparencySliderRef.Value.Default) == "number" then
                bgImageTransparency = bgTransparencySliderRef.Value.Default
            end

            local targetTheme = savedTheme
            if (not targetTheme or targetTheme == "") and themeDropdownRef then
                targetTheme = extractDropdownName(themeDropdownRef.Value, nil)
            end
            if targetTheme and targetTheme ~= "" then
                if themeDropdownRef and themeDropdownRef.Select then
                    pcall(function() themeDropdownRef:Select(targetTheme) end)
                end
                applySelectedTheme(targetTheme)
            end
        end

        syncThemeFromConfig()
        task.delay(0.08, function()
            if not isUnloaded() then
                syncThemeFromConfig()
                updateConfigStatus()
            end
        end)
        return true
    end

    local function selectOrCreateConfig(name, shouldSaveIfNew)
        if not ConfigManager then return nil end
        local cleanName = sanitizeConfigName(name)
        currentConfigName = cleanName
        local isExisting = isfile and ConfigManager.Path and isfile(ConfigManager.Path .. cleanName .. ".json")
        local wasAutoLoad = isExisting and readConfigAutoLoadFlag(cleanName) or false
        local cfg = ConfigManager:CreateConfig(cleanName, wasAutoLoad)
        if cfg then
            activeConfigObj = cfg
            if cfg.SetAsCurrent then
                cfg:SetAsCurrent()
            end
            if cfg.SetAutoLoad then
                cfg:SetAutoLoad(wasAutoLoad)
            end
            if not isExisting and shouldSaveIfNew then
                saveConfigWithTheme(cfg, cleanName)
            end
        end
        updateConfigStatus()
        return cfg
    end

    configNameInput = ConfigSection:Input({
        Title = "Config Name",
        Placeholder = "Enter config name...",
        Value = "default",
        Callback = function(text)
            local cleaned = sanitizeConfigName(text)
            if cleaned ~= "" then
                currentConfigName = cleaned
            end
        end,
    })

    pcall(function()
        local frame = configNameInput and (configNameInput.InputFrame or configNameInput.UIElements)
        local rootInst = type(frame) == "table" and (frame.UIElements and frame.UIElements.Main) or frame
        if typeof(rootInst) == "Instance" then
            local tb = rootInst:FindFirstChildWhichIsA("TextBox", true)
            if tb then
                trackConnection(tb:GetPropertyChangedSignal("Text"):Connect(function()
                    if tb.Text ~= "" then
                        currentConfigName = sanitizeConfigName(tb.Text)
                    end
                end))
            end
        end
    end)

    configDropdown = ConfigSection:Dropdown({
        Title = "Saved Configs",
        Values = getSavedConfigNames(),
        Value = currentConfigName,
        AllowNone = false,
        Callback = function(selected)
            if syncingConfigDropdown then return end
            local name = extractDropdownName(selected, nil)
            if name and name ~= "" then
                currentConfigName = sanitizeConfigName(name)
                selectOrCreateConfig(currentConfigName, false)
                if configNameInput and configNameInput.Set then
                    pcall(function() configNameInput:Set(currentConfigName) end)
                end
            end
        end,
    })

    ConfigSection:Button({
        Title = "Create / Save Config",
        Icon = "solar:diskette-bold",
        Callback = function()
            local targetName = getLiveConfigInputName()
            local cfg = selectOrCreateConfig(targetName, false)
            if cfg and saveConfigWithTheme(cfg, targetName) then
                refreshConfigDropdown()
                updateConfigStatus()
                notifyConfig("Config Saved", "Saved settings to \"" .. targetName .. "\".")
            else
                notifyConfig("Config Error", "Failed to save \"" .. targetName .. "\".")
            end
        end,
    })

    ConfigSection:Button({
        Title = "Load Selected Config",
        Icon = "solar:folder-open-bold",
        Callback = function()
            local targetName = getLiveConfigInputName()
            local cfg = selectOrCreateConfig(targetName, false)
            if cfg and loadConfigWithTheme(cfg, targetName) then
                refreshConfigDropdown()
                updateConfigStatus()
                notifyConfig("Config Loaded", "Loaded settings from \"" .. targetName .. "\".")
            else
                notifyConfig("Config Error", "Config \"" .. targetName .. "\" does not exist yet.")
            end
        end,
    })

    ConfigSection:Button({
        Title = "Delete Selected Config",
        Color = Color3.fromHex("#EF4F1D"),
        Icon = "solar:trash-bin-minimalistic-bold",
        Callback = function()
            local targetName = getLiveConfigInputName()
            local cfg = selectOrCreateConfig(targetName, false)
            local deleted = false
            if cfg and cfg.Delete then
                local ok, res = pcall(function()
                    return cfg:Delete()
                end)
                deleted = ok and res ~= false
            elseif delfile and ConfigManager and ConfigManager.Path then
                local path = ConfigManager.Path .. targetName .. ".json"
                if isfile and isfile(path) then
                    deleted = pcall(delfile, path)
                end
            end
            if deleted then
                currentConfigName = "default"
                activeConfigObj = nil
                if configNameInput and configNameInput.Set then
                    pcall(function() configNameInput:Set("default") end)
                end
                refreshConfigDropdown()
                updateConfigStatus()
                notifyConfig("Config Deleted", "Deleted \"" .. targetName .. "\".")
            else
                notifyConfig("Config Delete", "No saved file found for \"" .. targetName .. "\".")
            end
        end,
    })

    local function clearOtherAutoLoads(keepName)
        if not ConfigManager or not ConfigManager.Path or not isfile or not readfile or not writefile then
            return
        end
        for _, otherName in ipairs(getSavedConfigNames()) do
            if otherName ~= keepName then
                local path = ConfigManager.Path .. otherName .. ".json"
                if isfile(path) then
                    local ok, data = pcall(function()
                        return HttpService:JSONDecode(readfile(path))
                    end)
                    if ok and type(data) == "table" and data.__autoload then
                        data.__autoload = false
                        pcall(function()
                            writefile(path, HttpService:JSONEncode(data))
                        end)
                    end
                end
            end
        end
    end

    autoLoadToggle = ConfigSection:Toggle({
        Title = "Auto Load Config",
        Value = false,
        Callback = function(state)
            if syncingAutoLoadUi then return end
            local targetName = getLiveConfigInputName()
            local cfg = selectOrCreateConfig(targetName, false)
            if not cfg then return end

            if state then
                clearOtherAutoLoads(targetName)
                if cfg.SetAsCurrent then
                    cfg:SetAsCurrent()
                end
            end

            pcall(function()
                cfg:SetAutoLoad(state)
            end)
            saveConfigWithTheme(cfg, targetName)
            refreshConfigDropdown()
            updateConfigStatus()
            notifyConfig("Auto Load", string.format("%s Auto Load for \"%s\".", state and "Enabled" or "Disabled", targetName))
        end,
    })

    pcall(function()
        if ConfigSection.Open then
            ConfigSection:Open()
        end
    end)

    -- Theme Selector & Background Artwork Section
    local ThemeSection = settingsTab:Section({ Title = "Theme", Box = true, BoxBorder = true, Opened = true })

    local availableThemes = {}
    pcall(function()
        local themesTbl = WindUI:GetThemes()
        if type(themesTbl) == "table" then
            for themeName in pairs(themesTbl) do
                table.insert(availableThemes, themeName)
            end
        end
    end)
    if #availableThemes == 0 then
        availableThemes = { "Rose", "Bocchi", "AetherEclipse", "Winter", "Dark", "Light", "Amber", "Emerald" }
    else
        for _, themeDef in ipairs(SharedUI.CustomThemes) do
            if not table.find(availableThemes, themeDef.Name) then
                table.insert(availableThemes, themeDef.Name)
            end
        end
        table.sort(availableThemes)
    end

    themeDropdownRef = ThemeSection:Dropdown({
        Title = "UI Theme",
        Flag = "UITheme",
        Values = availableThemes,
        Value = currentThemeName,
        AllowNone = false,
        Callback = function(selected)
            local themeName = extractDropdownName(selected, currentThemeName)
            applySelectedTheme(themeName)
        end,
    })

    do
        local function parseThemeColor(val, fallback)
            if typeof(val) == "Color3" then
                return val
            elseif type(val) == "string" and val:sub(1, 1) == "#" then
                local ok, c = pcall(Color3.fromHex, val)
                if ok then return c end
            elseif typeof(val) == "ColorSequence" then
                return val.Keypoints[1] and val.Keypoints[1].Value or fallback
            elseif type(val) == "table" and typeof(val.Color) == "ColorSequence" then
                local kps = val.Color.Keypoints
                if #kps > 0 then
                    return kps[1].Value
                end
            end
            return fallback
        end

        local function getColorLuminance(c)
            return 0.299 * c.R + 0.587 * c.G + 0.114 * c.B
        end

        local function colorDistance(a, b)
            return math.abs(a.R - b.R) + math.abs(a.G - b.G) + math.abs(a.B - b.B)
        end

        local function pickDistinctAccent(tbl, bgColor, fallback)
            local candidates = {
                tbl and tbl.Accent,
                tbl and tbl.Button,
                tbl and tbl.Icon,
                tbl and tbl.Slider,
                tbl and tbl.Checkbox,
                tbl and tbl.Primary,
            }
            local firstResolved = nil
            for _, raw in ipairs(candidates) do
                if raw ~= nil then
                    local c = parseThemeColor(raw, nil)
                    if c then
                        firstResolved = firstResolved or c
                        if colorDistance(c, bgColor) > 0.22 then
                            return c
                        end
                    end
                end
            end
            return firstResolved or fallback
        end

        local function resolveThemeVisuals(themeName)
            local themesTbl = {}
            pcall(function()
                themesTbl = WindUI:GetThemes() or {}
            end)
            local tbl = type(themesTbl) == "table" and themesTbl[themeName] or nil
            local imgCfg = themeImageConfigs[themeName]

            local bgRaw = tbl and tbl.Background or (imgCfg and imgCfg.FallbackBg)
            local bgGrad = type(bgRaw) == "table" and typeof(bgRaw.Color) == "ColorSequence" and bgRaw or nil
            local bgColor = parseThemeColor(bgRaw, Color3.fromHex("#18181B"))
            local dialogColor = parseThemeColor(tbl and (tbl.Dialog or tbl.ElementBackground), bgColor:Lerp(Color3.new(1, 1, 1), 0.12))
            local accentColor = imgCfg and imgCfg.Accent
                or pickDistinctAccent(tbl, bgColor, Color3.fromHex("#60A5FA"))

            local isBright = (not imgCfg) and (not bgGrad) and getColorLuminance(bgColor) > 0.62
            local textColor = isBright and Color3.fromHex("#111317")
                or parseThemeColor((imgCfg and imgCfg.Text) or (tbl and tbl.Text), Color3.fromHex("#F8FAFC"))
            if not isBright and getColorLuminance(textColor) < 0.55 then
                textColor = Color3.fromHex("#F8FAFC")
            end

            return {
                ImageCfg = imgCfg,
                BgGradient = bgGrad,
                BgColor = bgColor,
                DialogColor = dialogColor,
                AccentColor = accentColor,
                TextColor = textColor,
                IsBright = isBright,
                IsRainbow = themeName == "Rainbow",
            }
        end

        local function getOptionLabel(tabItem)
            local frame = tabItem:FindFirstChild("Frame")
            local titleFrame = frame and frame:FindFirstChild("Title")
            local lbl = titleFrame and titleFrame:FindFirstChild("TextLabel")
            if lbl and lbl:IsA("TextLabel") then
                return lbl
            end
            return tabItem:FindFirstChildWhichIsA("TextLabel", true)
        end

        local function styleThemeOptionItem(tabItem)
            if not tabItem or not tabItem:IsA("GuiObject") then return end
            local lbl = getOptionLabel(tabItem)
            if not lbl or lbl.Text == "" then return end

            local themeName = lbl.Text
            local vis = resolveThemeVisuals(themeName)
            local isSelected = themeName == currentThemeName

            tabItem.Size = UDim2.new(1, 0, 0, 38)
            tabItem.ImageTransparency = 1

            local contentFrame = tabItem:FindFirstChild("Frame")
            if contentFrame and contentFrame:IsA("GuiObject") then
                contentFrame.ZIndex = 3
            end
            local highlight = tabItem:FindFirstChild("Highlight")
            if highlight and highlight:IsA("GuiObject") then
                highlight.Visible = false
            end

            local wantClass = vis.ImageCfg and "CanvasGroup" or "Frame"
            local preview = tabItem:FindFirstChild("SypherThemePreview")
            if preview and preview.ClassName ~= wantClass then
                preview:Destroy()
                preview = nil
            end

            if not preview then
                preview = Instance.new(wantClass)
                preview.Name = "SypherThemePreview"
                preview.Size = UDim2.fromScale(1, 1)
                preview.Position = UDim2.fromScale(0, 0)
                preview.BorderSizePixel = 0
                preview.ClipsDescendants = true
                preview.ZIndex = 1
                preview.Parent = tabItem

                local corner = Instance.new("UICorner")
                corner.CornerRadius = UDim.new(0, 10)
                corner.Parent = preview
            end

            for _, child in ipairs(preview:GetChildren()) do
                if child.Name == "BgGrad" or child.Name == "Art" or child.Name == "LeftScrim" or child.Name == "ActiveDot" then
                    child:Destroy()
                end
            end

            if vis.ImageCfg then
                local imgCfg = vis.ImageCfg
                preview.BackgroundColor3 = imgCfg.FallbackBg
                preview.BackgroundTransparency = 0

                local art = Instance.new("ImageLabel")
                art.Name = "Art"
                art.BackgroundTransparency = 1
                art.AnchorPoint = Vector2.new(1, 0.5)
                art.Position = UDim2.fromScale(1, imgCfg.ImagePosY or 0.28)
                art.Size = UDim2.fromScale(imgCfg.ImageWidthScale or 0.72, imgCfg.ImageHeightScale or 1.42)
                art.ScaleType = Enum.ScaleType.Crop
                art.ZIndex = 1
                art.Image = themeImageAssets[themeName] or ""
                art.Parent = preview

                local artFade = Instance.new("UIGradient")
                artFade.Rotation = 0
                artFade.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.24, 0.72),
                    NumberSequenceKeypoint.new(0.55, 0.14),
                    NumberSequenceKeypoint.new(1, 0.08),
                })
                artFade.Parent = art

                if not themeImageAssets[themeName] then
                    ensureThemeImageLoaded(themeName)
                end
            elseif vis.BgGradient then
                preview.BackgroundColor3 = Color3.new(1, 1, 1)
                preview.BackgroundTransparency = 0

                local grad = Instance.new("UIGradient")
                grad.Name = "BgGrad"
                if vis.IsRainbow then
                    grad.Color = vis.BgGradient.Color
                    grad.Rotation = 0
                else
                    local kps = vis.BgGradient.Color.Keypoints
                    local firstC = kps[1] and kps[1].Value or vis.BgColor
                    local lastC = kps[#kps] and kps[#kps].Value or vis.DialogColor
                    grad.Rotation = 12
                    grad.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, firstC),
                        ColorSequenceKeypoint.new(0.55, lastC),
                        ColorSequenceKeypoint.new(1, lastC:Lerp(vis.AccentColor, 0.45)),
                    })
                end
                grad.Parent = preview

                if vis.IsRainbow then
                    local scrim = Instance.new("Frame")
                    scrim.Name = "LeftScrim"
                    scrim.Size = UDim2.fromScale(1, 1)
                    scrim.BorderSizePixel = 0
                    scrim.BackgroundColor3 = Color3.fromHex("#0F1117")
                    scrim.ZIndex = 2
                    scrim.Parent = preview

                    local scrimGrad = Instance.new("UIGradient")
                    scrimGrad.Rotation = 0
                    scrimGrad.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.25),
                        NumberSequenceKeypoint.new(0.45, 0.55),
                        NumberSequenceKeypoint.new(1, 0.78),
                    })
                    scrimGrad.Parent = scrim
                end
            else
                preview.BackgroundColor3 = Color3.new(1, 1, 1)
                preview.BackgroundTransparency = 0

                local rightTone = vis.DialogColor:Lerp(vis.AccentColor, vis.IsBright and 0.16 or 0.42)
                local grad = Instance.new("UIGradient")
                grad.Name = "BgGrad"
                grad.Rotation = 10
                grad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, vis.BgColor),
                    ColorSequenceKeypoint.new(0.55, vis.DialogColor),
                    ColorSequenceKeypoint.new(1, rightTone),
                })
                grad.Parent = preview
            end

            if isSelected then
                local dot = Instance.new("Frame")
                dot.Name = "ActiveDot"
                dot.AnchorPoint = Vector2.new(1, 0.5)
                dot.Position = UDim2.new(1, -10, 0.5, 0)
                dot.Size = UDim2.fromOffset(6, 6)
                dot.BorderSizePixel = 0
                dot.BackgroundColor3 = vis.IsBright and Color3.fromHex("#18181B") or Color3.new(1, 1, 1)
                dot.BackgroundTransparency = 0.1
                dot.ZIndex = 4
                dot.Parent = preview

                local dotCorner = Instance.new("UICorner")
                dotCorner.CornerRadius = UDim.new(1, 0)
                dotCorner.Parent = dot
            end

            for _, ch in ipairs(lbl:GetChildren()) do
                if ch:IsA("UIGradient") then
                    ch:Destroy()
                end
            end
            lbl.ZIndex = 4
            lbl.TextColor3 = vis.TextColor
            lbl.TextTransparency = 0

            local oldTxtStroke = lbl:FindFirstChild("ContrastStroke")
            if oldTxtStroke then
                oldTxtStroke:Destroy()
            end

            if not tabItem:GetAttribute("SypherPreviewHooked") then
                tabItem:SetAttribute("SypherPreviewHooked", true)
                trackConnection(tabItem.MouseButton1Click:Connect(function()
                    task.delay(0.12, function()
                        if not isUnloaded() and refreshThemeDropdownPreviews then
                            pcall(refreshThemeDropdownPreviews)
                        end
                    end)
                end))
            end
        end

        local function getThemeScrollingFrame()
            local dm = themeDropdownRef and themeDropdownRef.DropdownMenu
            local menu = themeDropdownRef and themeDropdownRef.UIElements and themeDropdownRef.UIElements.Menu
            local innerFrame = menu and menu:FindFirstChild("Frame")
            local scroller = innerFrame and innerFrame:FindFirstChildWhichIsA("ScrollingFrame")
            if scroller then return scroller end
            if dm and themeDropdownRef.Tabs then
                for _, tabEntry in pairs(themeDropdownRef.Tabs) do
                    local btn = tabEntry and tabEntry.UIElements and tabEntry.UIElements.TabItem
                    if btn and btn.Parent then
                        return btn.Parent
                    end
                end
            end
            return nil
        end

        refreshThemeDropdownPreviews = function()
            if isUnloaded() or not themeDropdownRef then return end
            local scroller = getThemeScrollingFrame()
            if scroller then
                for _, child in ipairs(scroller:GetChildren()) do
                    if child:IsA("GuiButton") or child:IsA("ImageButton") or child:IsA("TextButton") then
                        styleThemeOptionItem(child)
                    end
                end
            elseif themeDropdownRef.Tabs then
                for _, tabEntry in pairs(themeDropdownRef.Tabs) do
                    local btn = tabEntry and tabEntry.UIElements and tabEntry.UIElements.TabItem
                    if btn then
                        styleThemeOptionItem(btn)
                    end
                end
            end
            pcall(function()
                if themeDropdownRef.DropdownMenu and themeDropdownRef.Opened and themeDropdownRef.DropdownMenu.Open then
                    local ui = themeDropdownRef.UIElements
                    local sc = getThemeScrollingFrame()
                    local list = ui and ui.UIListLayout
                    if sc and list then
                        sc.CanvasSize = UDim2.fromOffset(0, list.AbsoluteContentSize.Y)
                    end
                end
            end)
        end

        for imgThemeName in pairs(themeImageConfigs) do
            ensureThemeImageLoaded(imgThemeName)
        end

        local scroller = getThemeScrollingFrame()
        if scroller then
            trackConnection(scroller.ChildAdded:Connect(function(child)
                task.defer(function()
                    if not isUnloaded() then
                        styleThemeOptionItem(child)
                    end
                end)
            end))
        end

        refreshThemeDropdownPreviews()
    end

    bgTransparencySliderRef = ThemeSection:Slider({
        Title = "Background Image Transparency",
        Flag = "BgImageTransparency",
        Step = 0.05,
        Value = {
            Min = 0,
            Max = 0.95,
            Default = bgImageTransparency,
        },
        Callback = function(value)
            bgImageTransparency = value
            if currentThemeName and themeImageConfigs[currentThemeName] then
                pcall(function()
                    if Window.SetBackgroundImageTransparency then
                        Window:SetBackgroundImageTransparency(bgImageTransparency)
                    end
                end)
            end
        end,
    })

    applySelectedTheme(currentThemeName)

    pcall(function()
        if ThemeSection.Open then
            ThemeSection:Open()
        end
    end)

    -- Auto-load saved config with __autoload = true after all game flags and controls exist
    pcall(function()
        if ConfigManager then
            local autoLoaded = false
            for _, name in ipairs(ConfigManager:AllConfigs() or {}) do
                if readConfigAutoLoadFlag(name) then
                    currentConfigName = name
                    local cfg = selectOrCreateConfig(name, false)
                    if cfg then
                        loadConfigWithTheme(cfg, name)
                    end
                    if configNameInput and configNameInput.Set then
                        pcall(function() configNameInput:Set(name) end)
                    end
                    refreshConfigDropdown()
                    updateConfigStatus()
                    autoLoaded = true
                    break
                end
            end
            if not autoLoaded then
                selectOrCreateConfig(currentConfigName, false)
                refreshConfigDropdown()
                updateConfigStatus()
            end
        end
    end)

    return {
        SettingsTab = settingsTab,
        ThemeDropdown = themeDropdownRef,
        ApplyTheme = applySelectedTheme,
    }
end

return SharedUI
