-- not renamed. do it urself.

local function _a()
    local _b, _c = pcall(function()
        if type(gethui) == "function" then
            return gethui()
        end
        return nil
    end)
    if _b and _c then
        return _c
    end
    local _d, _e = pcall(function()
        return game:GetService("CoreGui")
    end)
    if _d and _e then
        return _e
    end
    local _f, _g = pcall(function()
        return game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    end)
    if _f then
        return _g
    end
    return nil
end
local function _h(_i)
    if not _i then
        return false
    end
    local _j = _a()
    if _j then
        local _k = pcall(function()
            _i.Parent = _j
        end)
        if _k and _i.Parent then
            return true
        end
    end
    local _l = pcall(function()
        _i.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    end)
    return _l and _i.Parent ~= nil
end
local _bq = (function()
    local _m = game:GetService("TweenService")
    local _n = game:GetService("CoreGui")
    local _o = game:GetService("SoundService")
    local _p = game:GetService("Players")
    local _q, _r, _s
    local _t, _u = false, false
    local _v = Instance.new("BindableEvent")
    local _w = Color3.fromRGB(34, 211, 255)
    local _x = Color3.fromRGB(0, 119, 255)
    local _y = Color3.fromRGB(0, 238, 255)
    local function _z(_A, _B, _C)
        local _D = Instance.new(_A)
        for _E, _F in pairs(_B or {}) do
            _D[_E] = _F
        end
        _D.Parent = _C
        return _D
    end
    local function _H(_I, _J)
        _z("UICorner", {CornerRadius = UDim.new(0, (tonumber(_J) or 0) >= 100 and 999 or 9)}, _I)
    end
    local function _K(_L, _M, _N, _O, _P)
        local _Q = _m:Create(_L, TweenInfo.new(_M, _O or Enum.EasingStyle.Quint, _P or Enum.EasingDirection.Out), _N)
        _Q:Play()
        return _Q
    end
    local function _R()
        if _u then
            return
        end
        _u = true
        if _s then
            pcall(function()
                _s:Stop();
                _s:Destroy()
            end);
            _s = nil
        end
        if _q then
            pcall(function()
                _q:Destroy()
            end);
            _q = nil
        end
        _v:Fire()
    end
    local _bo, _bp = pcall(function()
        _q = _z("ScreenGui", {Name = "ApexEasternIntro", IgnoreGuiInset = true, ResetOnSpawn = false, DisplayOrder = 2147483647, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,})
        pcall(function()
            _q.AutoLocalize = false
        end)
        local _S = protect_gui or protectgui or (syn and syn.protect_gui)
        if _S then
            pcall(_S, _q)
        end
        _r = _z("CanvasGroup", {Name = "EasternReveal", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(3, 7, 13), BorderSizePixel = 0, GroupTransparency = 0,}, _q)
        local _T = _z("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(5, 10, 18), BorderSizePixel = 0}, _r)
        local _U = _z("UIGradient", {Rotation = 25, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(3, 10, 20)), ColorSequenceKeypoint.new(0.48, Color3.fromRGB(0, 39, 76)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 12, 24)),}),}, _T)
        local _V = _z("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.47), Size = UDim2.fromScale(0.62, 0.82), BackgroundColor3 = _x, BackgroundTransparency = 0.91, BorderSizePixel = 0,}, _r)
        _H(_V, 999)
        _z("UIAspectRatioConstraint", {AspectRatio = 1}, _V)
        local _W = _z("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.47), Size = UDim2.fromScale(0.36, 0.62), BackgroundTransparency = 1, BorderSizePixel = 0, Rotation = - 16,}, _r)
        _H(_W, 999)
        local _X = _z("UIStroke", {Color = _w, Thickness = 1.5, Transparency = 0.18}, _W)
        local _Y = _z("UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, _w), ColorSequenceKeypoint.new(0.5, _y), ColorSequenceKeypoint.new(1, _x),})}, _X)
        local _Z = _z("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.82, 0.82), BackgroundTransparency = 1,}, _W)
        _H(_Z, 999)
        _z("UIStroke", {Color = _w, Thickness = 1, Transparency = 0.52}, _Z)
        for _ba = 1, 8 do
            local _bb = _ba / 9
            local _bc = _z("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(_bb, 0.5), Size = UDim2.new(0, 1, 0.56, 0), BackgroundColor3 = _w, BackgroundTransparency = 0.78, BorderSizePixel = 0,}, _r)
            _K(_bc, 1.2 + _ba * 0.04, {BackgroundTransparency = 0.92}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        end
        local _bd = _z("TextLabel", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.33), Size = UDim2.fromScale(0.25, 0.12), Font = Enum.Font.GothamBlack, Text = "\\229\\164\\169 \\229\\145\\189", TextSize = 28, TextColor3 = _w, TextTransparency = 1, ZIndex = 5,}, _r)
        local _be = _z("TextLabel", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.51), Size = UDim2.fromScale(0.8, 0.2), Font = Enum.Font.GothamBlack, Text = "APEX", TextScaled = true, TextColor3 = Color3.fromRGB(225, 250, 255), TextTransparency = 1, ZIndex = 8,}, _r)
        _z("UITextSizeConstraint", {MinTextSize = 40, MaxTextSize = 112}, _be)
        _z("UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, _w), ColorSequenceKeypoint.new(0.48, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, _y),})}, _be)
        local _bf = _z("TextLabel", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.65), Size = UDim2.fromScale(0.7, 0.045), Font = Enum.Font.GothamMedium, Text = "\\230\\157\\177\\230\\150\\185\\229\\185\\187\\229\\162\\131  /  BLADE BALL", TextSize = 13, TextColor3 = Color3.fromRGB(115, 178, 201), TextTransparency = 1, ZIndex = 8,}, _r)
        local _bg = _z("TextLabel", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0.965, 0), Size = UDim2.fromOffset(220, 20), Font = Enum.Font.GothamMedium, Text = "VERSION 2.11  /  APEX NEON", TextSize = 10, TextColor3 = Color3.fromRGB(76, 127, 153), ZIndex = 8,}, _r)
        local _bh = _z("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(- 0.35, 0.54), Size = UDim2.new(0, 1100, 0, 22), Rotation = - 18, BackgroundColor3 = _x, BackgroundTransparency = 0.22, BorderSizePixel = 0, ZIndex = 6,}, _r)
        _z("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.38, 0.05), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.62, 0.05), NumberSequenceKeypoint.new(1, 1),})}, _bh)
        local _bi = _z("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(- 0.35, 0.54), Size = UDim2.new(0, 1080, 0, 3), Rotation = - 18, BackgroundColor3 = Color3.fromRGB(184, 246, 255), BorderSizePixel = 0, ZIndex = 7,}, _r)
        _z("UIGradient", {Transparency = _bh:FindFirstChildOfClass("UIGradient").Transparency}, _bi)
        _h(_q)
        task.spawn(function()
            local _bm, _bn = pcall(function()
                if _t then
                    return
                end
                _K(_W, 1.25, {Rotation = 344}, Enum.EasingStyle.Quint)
                _K(_X, 1.1, {Transparency = 0.55}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                _K(_V, 1.05, {Size = UDim2.fromScale(0.78, 0.98), BackgroundTransparency = 0.95}, Enum.EasingStyle.Quint)
                _K(_bh, 0.44, {Position = UDim2.fromScale(0.5, 0.54)}, Enum.EasingStyle.Quint)
                _K(_bi, 0.38, {Position = UDim2.fromScale(0.5, 0.54)}, Enum.EasingStyle.Quint)
                task.wait(0.34)
                if _t then
                    return
                end
                _K(_be, 0.58, {TextTransparency = 0, Position = UDim2.fromScale(0.5, 0.49)}, Enum.EasingStyle.Back)
                _K(_bd, 0.5, {TextTransparency = 0}, Enum.EasingStyle.Quint)
                _K(_bf, 0.65, {TextTransparency = 0}, Enum.EasingStyle.Quint)
                _K(_bh, 0.34, {BackgroundTransparency = 1})
                _K(_bi, 0.28, {BackgroundTransparency = 1})
                for _bj = 1, 24 do
                    if _t then
                        break
                    end
                    local _bk = _z("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(math.random(5, 95) / 100, math.random(15, 90) / 100), Size = UDim2.fromOffset(math.random(2, 4), math.random(2, 4)), BackgroundColor3 = _bj % 3 == 0 and _y or _w, BackgroundTransparency = 0.22, BorderSizePixel = 0, ZIndex = 4,}, _r)
                    _H(_bk, 999)
                    local _bl = UDim2.new(_bk.Position.X.Scale + math.random(- 8, 8) / 100, 0, _bk.Position.Y.Scale - math.random(8, 20) / 100, 0)
                    _K(_bk, math.random(12, 24) / 10, {Position = _bl, BackgroundTransparency = 1}, Enum.EasingStyle.Sine)
                    task.delay(2.5, function()
                        if _bk and _bk.Parent then
                            _bk:Destroy()
                        end
                    end)
                    task.wait(0.025)
                end
                _s = Instance.new("Sound")
                _s.Name = "ApexEasternIntroMusic" _s.SoundId = "rbxassetid://9041782366" _s.Volume = 0 _s.Looped = true _s.Parent = _o pcall(function()
                    _s:Play()
                end)
                _K(_s, 1.1, {Volume = 0.28}, Enum.EasingStyle.Sine)
                task.wait(1.7)
                if _t then
                    return
                end
                _K(_r, 0.42, {GroupTransparency = 1}, Enum.EasingStyle.Quad)
                task.wait(0.45)
            end)
            if not _bm then
                warn("[Apex] Eastern intro animation: " .. tostring(_bn))
            end
            _R()
        end)
    end)
    if not _bo then
        warn("[Apex] Eastern intro could not be created: " .. tostring(_bp))
        _R()
    end
    return{Close = function()
        if _t then
            return
        end;
        _t = true;
        _R()
    end, Wait = function()
        if not _u then
            _v.Event:Wait()
        end;
        pcall(function()
            _v:Destroy()
        end)
    end, Ok = _bo,}
end)()
repeat
    task.wait()
until game:IsLoaded()
_bq.Wait()
local _br = true
if not hookmetamethod or not newcclosure or not islclosure or not getconnections or not debug.getupvalues or not checkcaller or not getgc or not setthreadidentity or not getthreadidentity then
    _br = false
end
local _bs = {Version = "2.37", KeybindCaptureActive = false,};
local _bt = cloneref(game:GetService("ReplicatedStorage"))
local _bu = cloneref(game:GetService("Players"))
local _bv = cloneref(game:GetService("Stats"))
local _bw = cloneref(game:GetService("UserInputService"))
pcall(function()
    _bw.MouseIconEnabled = true
end)
local _bx = cloneref(game:GetService("RunService"))
local _by = cloneref(game:GetService("TweenService"))
local _bz = cloneref(game:GetService("CollectionService"))
local _bA = cloneref(game:GetService("CoreGui"))
local _bB = cloneref(game:GetService("Workspace"))
local _bC = cloneref(game:GetService("TextService"));
local _bD = cloneref(game:GetService("Debris")) do
    local _bE = workspace.CurrentCamera;
    local _bF = _bu.LocalPlayer;
    local _bG = _bF:GetMouse();
    _bs.ProtectGui = protect_gui or protectgui or (syn and syn.protect_gui) or function()
    end;
    _bs.MinimumTabSize = 600;
    _bs.Connections = {};
    _bs.Guis = {};
    _bs.Cleanups = {};
    function _bs:Track(_bH)
        table.insert(_bs.Connections, _bH);
        return _bH;
    end;
    _bs.ConfiguredGuiRoots = setmetatable({}, {__mode = "k"})
    function _bs:ConfigureScreenGui(_bI)
        if not _bI then
            return false
        end
        local _bJ = false pcall(function()
            _bJ = _bI:IsA("ScreenGui")
        end)
        if not _bJ then
            return false
        end
        pcall(function()
            _bI.DisplayOrder = 2147483647
        end)
        pcall(function()
            _bI.AutoLocalize = false
        end)
        local function _bK(_bL)
            pcall(function()
                if _bL:IsA("GuiBase2d") then
                    _bL.AutoLocalize = false
                end
            end)
        end
        for _bM, _bN in ipairs(_bI:GetDescendants()) do
            _bK(_bN)
        end
        if not self.ConfiguredGuiRoots[_bI] then
            self.ConfiguredGuiRoots[_bI] = true
            local _bO = _bI.DescendantAdded:Connect(_bK)
            self:Track(_bO)
        end
        return true
    end
    function _bs:IsMouseOverFrame(_bP)
        local _bQ, _bR = _bP.AbsolutePosition, _bP.AbsoluteSize;
        if _bG.X >= _bQ.X and _bG.X <= _bQ.X + _bR.X and _bG.Y >= _bQ.Y and _bG.Y <= _bQ.Y + _bR.Y then
            return true;
        end;
    end;
    function _bs:NewInput(_bS, _bT)
        local _bU = Instance.new("TextButton", _bS);
        _bU.ZIndex = _bS.ZIndex + 10;
        _bU.Size = UDim2.fromScale(1, 1);
        _bU.BackgroundTransparency = 1;
        _bU.TextTransparency = 1;
        if _bT then
            _bU.MouseButton1Click:Connect(_bT)
        end
        return _bU;
    end;
    _bs.Lucide = {["lucide-accessibility"] = "rbxassetid://10709751939", ["lucide-activity"] = "rbxassetid://10709752035", ["lucide-air-vent"] = "rbxassetid://10709752131", ["lucide-airplay"] = "rbxassetid://10709752254", ["lucide-alarm-check"] = "rbxassetid://10709752405", ["lucide-alarm-clock"] = "rbxassetid://10709752630", ["lucide-alarm-clock-off"] = "rbxassetid://10709752508", ["lucide-alarm-minus"] = "rbxassetid://10709752732", ["lucide-alarm-plus"] = "rbxassetid://10709752825", ["lucide-album"] = "rbxassetid://10709752906", ["lucide-alert-circle"] = "rbxassetid://10709752996", ["lucide-alert-octagon"] = "rbxassetid://10709753064", ["lucide-alert-triangle"] = "rbxassetid://10709753149", ["lucide-align-center"] = "rbxassetid://10709753570", ["lucide-align-center-horizontal"] = "rbxassetid://10709753272", ["lucide-align-center-vertical"] = "rbxassetid://10709753421", ["lucide-align-end-horizontal"] = "rbxassetid://10709753692", ["lucide-align-end-vertical"] = "rbxassetid://10709753808", ["lucide-align-horizontal-distribute-center"] = "rbxassetid://10747779791", ["lucide-align-horizontal-distribute-end"] = "rbxassetid://10747784534", ["lucide-align-horizontal-distribute-start"] = "rbxassetid://10709754118", ["lucide-align-horizontal-justify-center"] = "rbxassetid://10709754204", ["lucide-align-horizontal-justify-end"] = "rbxassetid://10709754317", ["lucide-align-horizontal-justify-start"] = "rbxassetid://10709754436", ["lucide-align-horizontal-space-around"] = "rbxassetid://10709754590", ["lucide-align-horizontal-space-between"] = "rbxassetid://10709754749", ["lucide-align-justify"] = "rbxassetid://10709759610", ["lucide-align-left"] = "rbxassetid://10709759764", ["lucide-align-right"] = "rbxassetid://10709759895", ["lucide-align-start-horizontal"] = "rbxassetid://10709760051", ["lucide-align-start-vertical"] = "rbxassetid://10709760244", ["lucide-align-vertical-distribute-center"] = "rbxassetid://10709760351", ["lucide-align-vertical-distribute-end"] = "rbxassetid://10709760434", ["lucide-align-vertical-distribute-start"] = "rbxassetid://10709760612", ["lucide-align-vertical-justify-center"] = "rbxassetid://10709760814", ["lucide-align-vertical-justify-end"] = "rbxassetid://10709761003", ["lucide-align-vertical-justify-start"] = "rbxassetid://10709761176", ["lucide-align-vertical-space-around"] = "rbxassetid://10709761324", ["lucide-align-vertical-space-between"] = "rbxassetid://10709761434", ["lucide-anchor"] = "rbxassetid://10709761530", ["lucide-angry"] = "rbxassetid://10709761629", ["lucide-annoyed"] = "rbxassetid://10709761722", ["lucide-aperture"] = "rbxassetid://10709761813", ["lucide-apple"] = "rbxassetid://10709761889", ["lucide-archive"] = "rbxassetid://10709762233", ["lucide-archive-restore"] = "rbxassetid://10709762058", ["lucide-armchair"] = "rbxassetid://10709762327", ["lucide-arrow-big-down"] = "rbxassetid://10747796644", ["lucide-arrow-big-left"] = "rbxassetid://10709762574", ["lucide-arrow-big-right"] = "rbxassetid://10709762727", ["lucide-arrow-big-up"] = "rbxassetid://10709762879", ["lucide-arrow-down"] = "rbxassetid://10709767827", ["lucide-arrow-down-circle"] = "rbxassetid://10709763034", ["lucide-arrow-down-left"] = "rbxassetid://10709767656", ["lucide-arrow-down-right"] = "rbxassetid://10709767750", ["lucide-arrow-left"] = "rbxassetid://10709768114", ["lucide-arrow-left-circle"] = "rbxassetid://10709767936", ["lucide-arrow-left-right"] = "rbxassetid://10709768019", ["lucide-arrow-right"] = "rbxassetid://10709768347", ["lucide-arrow-right-circle"] = "rbxassetid://10709768226", ["lucide-arrow-up"] = "rbxassetid://10709768939", ["lucide-arrow-up-circle"] = "rbxassetid://10709768432", ["lucide-arrow-up-down"] = "rbxassetid://10709768538", ["lucide-arrow-up-left"] = "rbxassetid://10709768661", ["lucide-arrow-up-right"] = "rbxassetid://10709768787", ["lucide-asterisk"] = "rbxassetid://10709769095", ["lucide-at-sign"] = "rbxassetid://10709769286", ["lucide-award"] = "rbxassetid://10709769406", ["lucide-axe"] = "rbxassetid://10709769508", ["lucide-axis-3d"] = "rbxassetid://10709769598", ["lucide-baby"] = "rbxassetid://10709769732", ["lucide-backpack"] = "rbxassetid://10709769841", ["lucide-baggage-claim"] = "rbxassetid://10709769935", ["lucide-banana"] = "rbxassetid://10709770005", ["lucide-banknote"] = "rbxassetid://10709770178", ["lucide-bar-chart"] = "rbxassetid://10709773755", ["lucide-bar-chart-2"] = "rbxassetid://10709770317", ["lucide-bar-chart-3"] = "rbxassetid://10709770431", ["lucide-bar-chart-4"] = "rbxassetid://10709770560", ["lucide-bar-chart-horizontal"] = "rbxassetid://10709773669", ["lucide-barcode"] = "rbxassetid://10747360675", ["lucide-baseline"] = "rbxassetid://10709773863", ["lucide-bath"] = "rbxassetid://10709773963", ["lucide-battery"] = "rbxassetid://10709774640", ["lucide-battery-charging"] = "rbxassetid://10709774068", ["lucide-battery-full"] = "rbxassetid://10709774206", ["lucide-battery-low"] = "rbxassetid://10709774370", ["lucide-battery-medium"] = "rbxassetid://10709774513", ["lucide-beaker"] = "rbxassetid://10709774756", ["lucide-bed"] = "rbxassetid://10709775036", ["lucide-bed-double"] = "rbxassetid://10709774864", ["lucide-bed-single"] = "rbxassetid://10709774968", ["lucide-beer"] = "rbxassetid://10709775167", ["lucide-bell"] = "rbxassetid://10709775704", ["lucide-bell-minus"] = "rbxassetid://10709775241", ["lucide-bell-off"] = "rbxassetid://10709775320", ["lucide-bell-plus"] = "rbxassetid://10709775448", ["lucide-bell-ring"] = "rbxassetid://10709775560", ["lucide-bike"] = "rbxassetid://10709775894", ["lucide-binary"] = "rbxassetid://10709776050", ["lucide-bitcoin"] = "rbxassetid://10709776126", ["lucide-bluetooth"] = "rbxassetid://10709776655", ["lucide-bluetooth-connected"] = "rbxassetid://10709776240", ["lucide-bluetooth-off"] = "rbxassetid://10709776344", ["lucide-bluetooth-searching"] = "rbxassetid://10709776501", ["lucide-bold"] = "rbxassetid://10747813908", ["lucide-bomb"] = "rbxassetid://10709781460", ["lucide-bone"] = "rbxassetid://10709781605", ["lucide-book"] = "rbxassetid://10709781824", ["lucide-book-open"] = "rbxassetid://10709781717", ["lucide-bookmark"] = "rbxassetid://10709782154", ["lucide-bookmark-minus"] = "rbxassetid://10709781919", ["lucide-bookmark-plus"] = "rbxassetid://10709782044", ["lucide-bot"] = "rbxassetid://10709782230", ["lucide-box"] = "rbxassetid://10709782497", ["lucide-box-select"] = "rbxassetid://10709782342", ["lucide-boxes"] = "rbxassetid://10709782582", ["lucide-briefcase"] = "rbxassetid://10709782662", ["lucide-brush"] = "rbxassetid://10709782758", ["lucide-bug"] = "rbxassetid://10709782845", ["lucide-building"] = "rbxassetid://10709783051", ["lucide-building-2"] = "rbxassetid://10709782939", ["lucide-bus"] = "rbxassetid://10709783137", ["lucide-cake"] = "rbxassetid://10709783217", ["lucide-calculator"] = "rbxassetid://10709783311", ["lucide-calendar"] = "rbxassetid://10709789505", ["lucide-calendar-check"] = "rbxassetid://10709783474", ["lucide-calendar-check-2"] = "rbxassetid://10709783392", ["lucide-calendar-clock"] = "rbxassetid://10709783577", ["lucide-calendar-days"] = "rbxassetid://10709783673", ["lucide-calendar-heart"] = "rbxassetid://10709783835", ["lucide-calendar-minus"] = "rbxassetid://10709783959", ["lucide-calendar-off"] = "rbxassetid://10709788784", ["lucide-calendar-plus"] = "rbxassetid://10709788937", ["lucide-calendar-range"] = "rbxassetid://10709789053", ["lucide-calendar-search"] = "rbxassetid://10709789200", ["lucide-calendar-x"] = "rbxassetid://10709789407", ["lucide-calendar-x-2"] = "rbxassetid://10709789329", ["lucide-camera"] = "rbxassetid://10709789686", ["lucide-camera-off"] = "rbxassetid://10747822677", ["lucide-car"] = "rbxassetid://10709789810", ["lucide-carrot"] = "rbxassetid://10709789960", ["lucide-cast"] = "rbxassetid://10709790097", ["lucide-charge"] = "rbxassetid://10709790202", ["lucide-check"] = "rbxassetid://10709790644", ["lucide-check-circle"] = "rbxassetid://10709790387", ["lucide-check-circle-2"] = "rbxassetid://10709790298", ["lucide-check-square"] = "rbxassetid://10709790537", ["lucide-chef-hat"] = "rbxassetid://10709790757", ["lucide-cherry"] = "rbxassetid://10709790875", ["lucide-chevron-down"] = "rbxassetid://10709790948", ["lucide-chevron-first"] = "rbxassetid://10709791015", ["lucide-chevron-last"] = "rbxassetid://10709791130", ["lucide-chevron-left"] = "rbxassetid://10709791281", ["lucide-chevron-right"] = "rbxassetid://10709791437", ["lucide-chevron-up"] = "rbxassetid://10709791523", ["lucide-chevrons-down"] = "rbxassetid://10709796864", ["lucide-chevrons-down-up"] = "rbxassetid://10709791632", ["lucide-chevrons-left"] = "rbxassetid://10709797151", ["lucide-chevrons-left-right"] = "rbxassetid://10709797006", ["lucide-chevrons-right"] = "rbxassetid://10709797382", ["lucide-chevrons-right-left"] = "rbxassetid://10709797274", ["lucide-chevrons-up"] = "rbxassetid://10709797622", ["lucide-chevrons-up-down"] = "rbxassetid://10709797508", ["lucide-chrome"] = "rbxassetid://10709797725", ["lucide-circle"] = "rbxassetid://10709798174", ["lucide-circle-dot"] = "rbxassetid://10709797837", ["lucide-circle-ellipsis"] = "rbxassetid://10709797985", ["lucide-circle-slashed"] = "rbxassetid://10709798100", ["lucide-citrus"] = "rbxassetid://10709798276", ["lucide-clapperboard"] = "rbxassetid://10709798350", ["lucide-clipboard"] = "rbxassetid://10709799288", ["lucide-clipboard-check"] = "rbxassetid://10709798443", ["lucide-clipboard-copy"] = "rbxassetid://10709798574", ["lucide-clipboard-edit"] = "rbxassetid://10709798682", ["lucide-clipboard-list"] = "rbxassetid://10709798792", ["lucide-clipboard-signature"] = "rbxassetid://10709798890", ["lucide-clipboard-type"] = "rbxassetid://10709798999", ["lucide-clipboard-x"] = "rbxassetid://10709799124", ["lucide-clock"] = "rbxassetid://10709805144", ["lucide-clock-1"] = "rbxassetid://10709799535", ["lucide-clock-10"] = "rbxassetid://10709799718", ["lucide-clock-11"] = "rbxassetid://10709799818", ["lucide-clock-12"] = "rbxassetid://10709799962", ["lucide-clock-2"] = "rbxassetid://10709803876", ["lucide-clock-3"] = "rbxassetid://10709803989", ["lucide-clock-4"] = "rbxassetid://10709804164", ["lucide-clock-5"] = "rbxassetid://10709804291", ["lucide-clock-6"] = "rbxassetid://10709804435", ["lucide-clock-7"] = "rbxassetid://10709804599", ["lucide-clock-8"] = "rbxassetid://10709804784", ["lucide-clock-9"] = "rbxassetid://10709804996", ["lucide-cloud"] = "rbxassetid://10709806740", ["lucide-cloud-cog"] = "rbxassetid://10709805262", ["lucide-cloud-drizzle"] = "rbxassetid://10709805371", ["lucide-cloud-fog"] = "rbxassetid://10709805477", ["lucide-cloud-hail"] = "rbxassetid://10709805596", ["lucide-cloud-lightning"] = "rbxassetid://10709805727", ["lucide-cloud-moon"] = "rbxassetid://10709805942", ["lucide-cloud-moon-rain"] = "rbxassetid://10709805838", ["lucide-cloud-off"] = "rbxassetid://10709806060", ["lucide-cloud-rain"] = "rbxassetid://10709806277", ["lucide-cloud-rain-wind"] = "rbxassetid://10709806166", ["lucide-cloud-snow"] = "rbxassetid://10709806374", ["lucide-cloud-sun"] = "rbxassetid://10709806631", ["lucide-cloud-sun-rain"] = "rbxassetid://10709806475", ["lucide-cloudy"] = "rbxassetid://10709806859", ["lucide-clover"] = "rbxassetid://10709806995", ["lucide-code"] = "rbxassetid://10709810463", ["lucide-code-2"] = "rbxassetid://10709807111", ["lucide-codepen"] = "rbxassetid://10709810534", ["lucide-codesandbox"] = "rbxassetid://10709810676", ["lucide-coffee"] = "rbxassetid://10709810814", ["lucide-cog"] = "rbxassetid://10709810948", ["lucide-coins"] = "rbxassetid://10709811110", ["lucide-columns"] = "rbxassetid://10709811261", ["lucide-command"] = "rbxassetid://10709811365", ["lucide-compass"] = "rbxassetid://10709811445", ["lucide-component"] = "rbxassetid://10709811595", ["lucide-concierge-bell"] = "rbxassetid://10709811706", ["lucide-connection"] = "rbxassetid://10747361219", ["lucide-contact"] = "rbxassetid://10709811834", ["lucide-contrast"] = "rbxassetid://10709811939", ["lucide-cookie"] = "rbxassetid://10709812067", ["lucide-copy"] = "rbxassetid://10709812159", ["lucide-copyleft"] = "rbxassetid://10709812251", ["lucide-copyright"] = "rbxassetid://10709812311", ["lucide-corner-down-left"] = "rbxassetid://10709812396", ["lucide-corner-down-right"] = "rbxassetid://10709812485", ["lucide-corner-left-down"] = "rbxassetid://10709812632", ["lucide-corner-left-up"] = "rbxassetid://10709812784", ["lucide-corner-right-down"] = "rbxassetid://10709812939", ["lucide-corner-right-up"] = "rbxassetid://10709813094", ["lucide-corner-up-left"] = "rbxassetid://10709813185", ["lucide-corner-up-right"] = "rbxassetid://10709813281", ["lucide-cpu"] = "rbxassetid://10709813383", ["lucide-croissant"] = "rbxassetid://10709818125", ["lucide-crop"] = "rbxassetid://10709818245", ["lucide-cross"] = "rbxassetid://10709818399", ["lucide-crosshair"] = "rbxassetid://10709818534", ["lucide-crown"] = "rbxassetid://10709818626", ["lucide-cup-soda"] = "rbxassetid://10709818763", ["lucide-curly-braces"] = "rbxassetid://10709818847", ["lucide-currency"] = "rbxassetid://10709818931", ["lucide-database"] = "rbxassetid://10709818996", ["lucide-delete"] = "rbxassetid://10709819059", ["lucide-diamond"] = "rbxassetid://10709819149", ["lucide-dice-1"] = "rbxassetid://10709819266", ["lucide-dice-2"] = "rbxassetid://10709819361", ["lucide-dice-3"] = "rbxassetid://10709819508", ["lucide-dice-4"] = "rbxassetid://10709819670", ["lucide-dice-5"] = "rbxassetid://10709819801", ["lucide-dice-6"] = "rbxassetid://10709819896", ["lucide-dices"] = "rbxassetid://10723343321", ["lucide-diff"] = "rbxassetid://10723343416", ["lucide-disc"] = "rbxassetid://10723343537", ["lucide-divide"] = "rbxassetid://10723343805", ["lucide-divide-circle"] = "rbxassetid://10723343636", ["lucide-divide-square"] = "rbxassetid://10723343737", ["lucide-dollar-sign"] = "rbxassetid://10723343958", ["lucide-download"] = "rbxassetid://10723344270", ["lucide-download-cloud"] = "rbxassetid://10723344088", ["lucide-droplet"] = "rbxassetid://10723344432", ["lucide-droplets"] = "rbxassetid://10734883356", ["lucide-drumstick"] = "rbxassetid://10723344737", ["lucide-edit"] = "rbxassetid://10734883598", ["lucide-edit-2"] = "rbxassetid://10723344885", ["lucide-edit-3"] = "rbxassetid://10723345088", ["lucide-egg"] = "rbxassetid://10723345518", ["lucide-egg-fried"] = "rbxassetid://10723345347", ["lucide-electricity"] = "rbxassetid://10723345749", ["lucide-electricity-off"] = "rbxassetid://10723345643", ["lucide-equal"] = "rbxassetid://10723345990", ["lucide-equal-not"] = "rbxassetid://10723345866", ["lucide-eraser"] = "rbxassetid://10723346158", ["lucide-euro"] = "rbxassetid://10723346372", ["lucide-expand"] = "rbxassetid://10723346553", ["lucide-external-link"] = "rbxassetid://10723346684", ["lucide-eye"] = "rbxassetid://10723346959", ["lucide-eye-off"] = "rbxassetid://10723346871", ["lucide-factory"] = "rbxassetid://10723347051", ["lucide-fan"] = "rbxassetid://10723354359", ["lucide-fast-forward"] = "rbxassetid://10723354521", ["lucide-feather"] = "rbxassetid://10723354671", ["lucide-figma"] = "rbxassetid://10723354801", ["lucide-file"] = "rbxassetid://10723374641", ["lucide-file-archive"] = "rbxassetid://10723354921", ["lucide-file-audio"] = "rbxassetid://10723355148", ["lucide-file-audio-2"] = "rbxassetid://10723355026", ["lucide-file-axis-3d"] = "rbxassetid://10723355272", ["lucide-file-badge"] = "rbxassetid://10723355622", ["lucide-file-badge-2"] = "rbxassetid://10723355451", ["lucide-file-bar-chart"] = "rbxassetid://10723355887", ["lucide-file-bar-chart-2"] = "rbxassetid://10723355746", ["lucide-file-box"] = "rbxassetid://10723355989", ["lucide-file-check"] = "rbxassetid://10723356210", ["lucide-file-check-2"] = "rbxassetid://10723356100", ["lucide-file-clock"] = "rbxassetid://10723356329", ["lucide-file-code"] = "rbxassetid://10723356507", ["lucide-file-cog"] = "rbxassetid://10723356830", ["lucide-file-cog-2"] = "rbxassetid://10723356676", ["lucide-file-diff"] = "rbxassetid://10723357039", ["lucide-file-digit"] = "rbxassetid://10723357151", ["lucide-file-down"] = "rbxassetid://10723357322", ["lucide-file-edit"] = "rbxassetid://10723357495", ["lucide-file-heart"] = "rbxassetid://10723357637", ["lucide-file-image"] = "rbxassetid://10723357790", ["lucide-file-input"] = "rbxassetid://10723357933", ["lucide-file-json"] = "rbxassetid://10723364435", ["lucide-file-json-2"] = "rbxassetid://10723364361", ["lucide-file-key"] = "rbxassetid://10723364605", ["lucide-file-key-2"] = "rbxassetid://10723364515", ["lucide-file-line-chart"] = "rbxassetid://10723364725", ["lucide-file-lock"] = "rbxassetid://10723364957", ["lucide-file-lock-2"] = "rbxassetid://10723364861", ["lucide-file-minus"] = "rbxassetid://10723365254", ["lucide-file-minus-2"] = "rbxassetid://10723365086", ["lucide-file-output"] = "rbxassetid://10723365457", ["lucide-file-pie-chart"] = "rbxassetid://10723365598", ["lucide-file-plus"] = "rbxassetid://10723365877", ["lucide-file-plus-2"] = "rbxassetid://10723365766", ["lucide-file-question"] = "rbxassetid://10723365987", ["lucide-file-scan"] = "rbxassetid://10723366167", ["lucide-file-search"] = "rbxassetid://10723366550", ["lucide-file-search-2"] = "rbxassetid://10723366340", ["lucide-file-signature"] = "rbxassetid://10723366741", ["lucide-file-spreadsheet"] = "rbxassetid://10723366962", ["lucide-file-symlink"] = "rbxassetid://10723367098", ["lucide-file-terminal"] = "rbxassetid://10723367244", ["lucide-file-text"] = "rbxassetid://10723367380", ["lucide-file-type"] = "rbxassetid://10723367606", ["lucide-file-type-2"] = "rbxassetid://10723367509", ["lucide-file-up"] = "rbxassetid://10723367734", ["lucide-file-video"] = "rbxassetid://10723373884", ["lucide-file-video-2"] = "rbxassetid://10723367834", ["lucide-file-volume"] = "rbxassetid://10723374172", ["lucide-file-volume-2"] = "rbxassetid://10723374030", ["lucide-file-warning"] = "rbxassetid://10723374276", ["lucide-file-x"] = "rbxassetid://10723374544", ["lucide-file-x-2"] = "rbxassetid://10723374378", ["lucide-files"] = "rbxassetid://10723374759", ["lucide-film"] = "rbxassetid://10723374981", ["lucide-filter"] = "rbxassetid://10723375128", ["lucide-fingerprint"] = "rbxassetid://10723375250", ["lucide-flag"] = "rbxassetid://10723375890", ["lucide-flag-off"] = "rbxassetid://10723375443", ["lucide-flag-triangle-left"] = "rbxassetid://10723375608", ["lucide-flag-triangle-right"] = "rbxassetid://10723375727", ["lucide-flame"] = "rbxassetid://10723376114", ["lucide-flashlight"] = "rbxassetid://10723376471", ["lucide-flashlight-off"] = "rbxassetid://10723376365", ["lucide-flask-conical"] = "rbxassetid://10734883986", ["lucide-flask-round"] = "rbxassetid://10723376614", ["lucide-flip-horizontal"] = "rbxassetid://10723376884", ["lucide-flip-horizontal-2"] = "rbxassetid://10723376745", ["lucide-flip-vertical"] = "rbxassetid://10723377138", ["lucide-flip-vertical-2"] = "rbxassetid://10723377026", ["lucide-flower"] = "rbxassetid://10747830374", ["lucide-flower-2"] = "rbxassetid://10723377305", ["lucide-focus"] = "rbxassetid://10723377537", ["lucide-folder"] = "rbxassetid://10723387563", ["lucide-folder-archive"] = "rbxassetid://10723384478", ["lucide-folder-check"] = "rbxassetid://10723384605", ["lucide-folder-clock"] = "rbxassetid://10723384731", ["lucide-folder-closed"] = "rbxassetid://10723384893", ["lucide-folder-cog"] = "rbxassetid://10723385213", ["lucide-folder-cog-2"] = "rbxassetid://10723385036", ["lucide-folder-down"] = "rbxassetid://10723385338", ["lucide-folder-edit"] = "rbxassetid://10723385445", ["lucide-folder-heart"] = "rbxassetid://10723385545", ["lucide-folder-input"] = "rbxassetid://10723385721", ["lucide-folder-key"] = "rbxassetid://10723385848", ["lucide-folder-lock"] = "rbxassetid://10723386005", ["lucide-folder-minus"] = "rbxassetid://10723386127", ["lucide-folder-open"] = "rbxassetid://10723386277", ["lucide-folder-output"] = "rbxassetid://10723386386", ["lucide-folder-plus"] = "rbxassetid://10723386531", ["lucide-folder-search"] = "rbxassetid://10723386787", ["lucide-folder-search-2"] = "rbxassetid://10723386674", ["lucide-folder-symlink"] = "rbxassetid://10723386930", ["lucide-folder-tree"] = "rbxassetid://10723387085", ["lucide-folder-up"] = "rbxassetid://10723387265", ["lucide-folder-x"] = "rbxassetid://10723387448", ["lucide-folders"] = "rbxassetid://10723387721", ["lucide-form-input"] = "rbxassetid://10723387841", ["lucide-forward"] = "rbxassetid://10723388016", ["lucide-frame"] = "rbxassetid://10723394389", ["lucide-framer"] = "rbxassetid://10723394565", ["lucide-frown"] = "rbxassetid://10723394681", ["lucide-fuel"] = "rbxassetid://10723394846", ["lucide-function-square"] = "rbxassetid://10723395041", ["lucide-gamepad"] = "rbxassetid://10723395457", ["lucide-gamepad-2"] = "rbxassetid://10723395215", ["lucide-gauge"] = "rbxassetid://10723395708", ["lucide-gavel"] = "rbxassetid://10723395896", ["lucide-gem"] = "rbxassetid://10723396000", ["lucide-ghost"] = "rbxassetid://10723396107", ["lucide-gift"] = "rbxassetid://10723396402", ["lucide-gift-card"] = "rbxassetid://10723396225", ["lucide-git-branch"] = "rbxassetid://10723396676", ["lucide-git-branch-plus"] = "rbxassetid://10723396542", ["lucide-git-commit"] = "rbxassetid://10723396812", ["lucide-git-compare"] = "rbxassetid://10723396954", ["lucide-git-fork"] = "rbxassetid://10723397049", ["lucide-git-merge"] = "rbxassetid://10723397165", ["lucide-git-pull-request"] = "rbxassetid://10723397431", ["lucide-git-pull-request-closed"] = "rbxassetid://10723397268", ["lucide-git-pull-request-draft"] = "rbxassetid://10734884302", ["lucide-glass"] = "rbxassetid://10723397788", ["lucide-glass-2"] = "rbxassetid://10723397529", ["lucide-glass-water"] = "rbxassetid://10723397678", ["lucide-glasses"] = "rbxassetid://10723397895", ["lucide-globe"] = "rbxassetid://10723404337", ["lucide-globe-2"] = "rbxassetid://10723398002", ["lucide-grab"] = "rbxassetid://10723404472", ["lucide-graduation-cap"] = "rbxassetid://10723404691", ["lucide-grape"] = "rbxassetid://10723404822", ["lucide-grid"] = "rbxassetid://10723404936", ["lucide-grip-horizontal"] = "rbxassetid://10723405089", ["lucide-grip-vertical"] = "rbxassetid://10723405236", ["lucide-hammer"] = "rbxassetid://10723405360", ["lucide-hand"] = "rbxassetid://10723405649", ["lucide-hand-metal"] = "rbxassetid://10723405508", ["lucide-hard-drive"] = "rbxassetid://10723405749", ["lucide-hard-hat"] = "rbxassetid://10723405859", ["lucide-hash"] = "rbxassetid://10723405975", ["lucide-haze"] = "rbxassetid://10723406078", ["lucide-headphones"] = "rbxassetid://10723406165", ["lucide-heart"] = "rbxassetid://10723406885", ["lucide-heart-crack"] = "rbxassetid://10723406299", ["lucide-heart-handshake"] = "rbxassetid://10723406480", ["lucide-heart-off"] = "rbxassetid://10723406662", ["lucide-heart-pulse"] = "rbxassetid://10723406795", ["lucide-help-circle"] = "rbxassetid://10723406988", ["lucide-hexagon"] = "rbxassetid://10723407092", ["lucide-highlighter"] = "rbxassetid://10723407192", ["lucide-history"] = "rbxassetid://10723407335", ["lucide-home"] = "rbxassetid://10723407389", ["lucide-hourglass"] = "rbxassetid://10723407498", ["lucide-ice-cream"] = "rbxassetid://10723414308", ["lucide-image"] = "rbxassetid://10723415040", ["lucide-image-minus"] = "rbxassetid://10723414487", ["lucide-image-off"] = "rbxassetid://10723414677", ["lucide-image-plus"] = "rbxassetid://10723414827", ["lucide-import"] = "rbxassetid://10723415205", ["lucide-inbox"] = "rbxassetid://10723415335", ["lucide-indent"] = "rbxassetid://10723415494", ["lucide-indian-rupee"] = "rbxassetid://10723415642", ["lucide-infinity"] = "rbxassetid://10723415766", ["lucide-info"] = "rbxassetid://10723415903", ["lucide-inspect"] = "rbxassetid://10723416057", ["lucide-italic"] = "rbxassetid://10723416195", ["lucide-japanese-yen"] = "rbxassetid://10723416363", ["lucide-joystick"] = "rbxassetid://10723416527", ["lucide-key"] = "rbxassetid://10723416652", ["lucide-keyboard"] = "rbxassetid://10723416765", ["lucide-lamp"] = "rbxassetid://10723417513", ["lucide-lamp-ceiling"] = "rbxassetid://10723416922", ["lucide-lamp-desk"] = "rbxassetid://10723417016", ["lucide-lamp-floor"] = "rbxassetid://10723417131", ["lucide-lamp-wall-down"] = "rbxassetid://10723417240", ["lucide-lamp-wall-up"] = "rbxassetid://10723417356", ["lucide-landmark"] = "rbxassetid://10723417608", ["lucide-languages"] = "rbxassetid://10723417703", ["lucide-laptop"] = "rbxassetid://10723423881", ["lucide-laptop-2"] = "rbxassetid://10723417797", ["lucide-lasso"] = "rbxassetid://10723424235", ["lucide-lasso-select"] = "rbxassetid://10723424058", ["lucide-laugh"] = "rbxassetid://10723424372", ["lucide-layers"] = "rbxassetid://10723424505", ["lucide-layout"] = "rbxassetid://10723425376", ["lucide-layout-dashboard"] = "rbxassetid://10723424646", ["lucide-layout-grid"] = "rbxassetid://10723424838", ["lucide-layout-list"] = "rbxassetid://10723424963", ["lucide-layout-template"] = "rbxassetid://10723425187", ["lucide-leaf"] = "rbxassetid://10723425539", ["lucide-library"] = "rbxassetid://10723425615", ["lucide-life-buoy"] = "rbxassetid://10723425685", ["lucide-lightbulb"] = "rbxassetid://10723425852", ["lucide-lightbulb-off"] = "rbxassetid://10723425762", ["lucide-line-chart"] = "rbxassetid://10723426393", ["lucide-link"] = "rbxassetid://10723426722", ["lucide-link-2"] = "rbxassetid://10723426595", ["lucide-link-2-off"] = "rbxassetid://10723426513", ["lucide-list"] = "rbxassetid://10723433811", ["lucide-list-checks"] = "rbxassetid://10734884548", ["lucide-list-end"] = "rbxassetid://10723426886", ["lucide-list-minus"] = "rbxassetid://10723426986", ["lucide-list-music"] = "rbxassetid://10723427081", ["lucide-list-ordered"] = "rbxassetid://10723427199", ["lucide-list-plus"] = "rbxassetid://10723427334", ["lucide-list-start"] = "rbxassetid://10723427494", ["lucide-list-video"] = "rbxassetid://10723427619", ["lucide-list-x"] = "rbxassetid://10723433655", ["lucide-loader"] = "rbxassetid://10723434070", ["lucide-loader-2"] = "rbxassetid://10723433935", ["lucide-locate"] = "rbxassetid://10723434557", ["lucide-locate-fixed"] = "rbxassetid://10723434236", ["lucide-locate-off"] = "rbxassetid://10723434379", ["lucide-lock"] = "rbxassetid://10723434711", ["lucide-log-in"] = "rbxassetid://10723434830", ["lucide-log-out"] = "rbxassetid://10723434906", ["lucide-luggage"] = "rbxassetid://10723434993", ["lucide-magnet"] = "rbxassetid://10723435069", ["lucide-mail"] = "rbxassetid://10734885430", ["lucide-mail-check"] = "rbxassetid://10723435182", ["lucide-mail-minus"] = "rbxassetid://10723435261", ["lucide-mail-open"] = "rbxassetid://10723435342", ["lucide-mail-plus"] = "rbxassetid://10723435443", ["lucide-mail-question"] = "rbxassetid://10723435515", ["lucide-mail-search"] = "rbxassetid://10734884739", ["lucide-mail-warning"] = "rbxassetid://10734885015", ["lucide-mail-x"] = "rbxassetid://10734885247", ["lucide-mails"] = "rbxassetid://10734885614", ["lucide-map"] = "rbxassetid://10734886202", ["lucide-map-pin"] = "rbxassetid://10734886004", ["lucide-map-pin-off"] = "rbxassetid://10734885803", ["lucide-maximize"] = "rbxassetid://10734886735", ["lucide-maximize-2"] = "rbxassetid://10734886496", ["lucide-medal"] = "rbxassetid://10734887072", ["lucide-megaphone"] = "rbxassetid://10734887454", ["lucide-megaphone-off"] = "rbxassetid://10734887311", ["lucide-meh"] = "rbxassetid://10734887603", ["lucide-menu"] = "rbxassetid://10734887784", ["lucide-message-circle"] = "rbxassetid://10734888000", ["lucide-message-square"] = "rbxassetid://10734888228", ["lucide-mic"] = "rbxassetid://10734888864", ["lucide-mic-2"] = "rbxassetid://10734888430", ["lucide-mic-off"] = "rbxassetid://10734888646", ["lucide-microscope"] = "rbxassetid://10734889106", ["lucide-microwave"] = "rbxassetid://10734895076", ["lucide-milestone"] = "rbxassetid://10734895310", ["lucide-minimize"] = "rbxassetid://10734895698", ["lucide-minimize-2"] = "rbxassetid://10734895530", ["lucide-minus"] = "rbxassetid://10734896206", ["lucide-minus-circle"] = "rbxassetid://10734895856", ["lucide-minus-square"] = "rbxassetid://10734896029", ["lucide-monitor"] = "rbxassetid://10734896881", ["lucide-monitor-off"] = "rbxassetid://10734896360", ["lucide-monitor-speaker"] = "rbxassetid://10734896512", ["lucide-moon"] = "rbxassetid://10734897102", ["lucide-more-horizontal"] = "rbxassetid://10734897250", ["lucide-more-vertical"] = "rbxassetid://10734897387", ["lucide-mountain"] = "rbxassetid://10734897956", ["lucide-mountain-snow"] = "rbxassetid://10734897665", ["lucide-mouse"] = "rbxassetid://10734898592", ["lucide-mouse-pointer"] = "rbxassetid://10734898476", ["lucide-mouse-pointer-2"] = "rbxassetid://10734898194", ["lucide-mouse-pointer-click"] = "rbxassetid://10734898355", ["lucide-move"] = "rbxassetid://10734900011", ["lucide-move-3d"] = "rbxassetid://10734898756", ["lucide-move-diagonal"] = "rbxassetid://10734899164", ["lucide-move-diagonal-2"] = "rbxassetid://10734898934", ["lucide-move-horizontal"] = "rbxassetid://10734899414", ["lucide-move-vertical"] = "rbxassetid://10734899821", ["lucide-music"] = "rbxassetid://10734905958", ["lucide-music-2"] = "rbxassetid://10734900215", ["lucide-music-3"] = "rbxassetid://10734905665", ["lucide-music-4"] = "rbxassetid://10734905823", ["lucide-navigation"] = "rbxassetid://10734906744", ["lucide-navigation-2"] = "rbxassetid://10734906332", ["lucide-navigation-2-off"] = "rbxassetid://10734906144", ["lucide-navigation-off"] = "rbxassetid://10734906580", ["lucide-network"] = "rbxassetid://10734906975", ["lucide-newspaper"] = "rbxassetid://10734907168", ["lucide-octagon"] = "rbxassetid://10734907361", ["lucide-option"] = "rbxassetid://10734907649", ["lucide-outdent"] = "rbxassetid://10734907933", ["lucide-package"] = "rbxassetid://10734909540", ["lucide-package-2"] = "rbxassetid://10734908151", ["lucide-package-check"] = "rbxassetid://10734908384", ["lucide-package-minus"] = "rbxassetid://10734908626", ["lucide-package-open"] = "rbxassetid://10734908793", ["lucide-package-plus"] = "rbxassetid://10734909016", ["lucide-package-search"] = "rbxassetid://10734909196", ["lucide-package-x"] = "rbxassetid://10734909375", ["lucide-paint-bucket"] = "rbxassetid://10734909847", ["lucide-paintbrush"] = "rbxassetid://10734910187", ["lucide-paintbrush-2"] = "rbxassetid://10734910030", ["lucide-palette"] = "rbxassetid://10734910430", ["lucide-palmtree"] = "rbxassetid://10734910680", ["lucide-paperclip"] = "rbxassetid://10734910927", ["lucide-party-popper"] = "rbxassetid://10734918735", ["lucide-pause"] = "rbxassetid://10734919336", ["lucide-pause-circle"] = "rbxassetid://10735024209", ["lucide-pause-octagon"] = "rbxassetid://10734919143", ["lucide-pen-tool"] = "rbxassetid://10734919503", ["lucide-pencil"] = "rbxassetid://10734919691", ["lucide-percent"] = "rbxassetid://10734919919", ["lucide-person-standing"] = "rbxassetid://10734920149", ["lucide-phone"] = "rbxassetid://10734921524", ["lucide-phone-call"] = "rbxassetid://10734920305", ["lucide-phone-forwarded"] = "rbxassetid://10734920508", ["lucide-phone-incoming"] = "rbxassetid://10734920694", ["lucide-phone-missed"] = "rbxassetid://10734920845", ["lucide-phone-off"] = "rbxassetid://10734921077", ["lucide-phone-outgoing"] = "rbxassetid://10734921288", ["lucide-pie-chart"] = "rbxassetid://10734921727", ["lucide-piggy-bank"] = "rbxassetid://10734921935", ["lucide-pin"] = "rbxassetid://10734922324", ["lucide-pin-off"] = "rbxassetid://10734922180", ["lucide-pipette"] = "rbxassetid://10734922497", ["lucide-pizza"] = "rbxassetid://10734922774", ["lucide-plane"] = "rbxassetid://10734922971", ["lucide-play"] = "rbxassetid://10734923549", ["lucide-play-circle"] = "rbxassetid://10734923214", ["lucide-plus"] = "rbxassetid://10734924532", ["lucide-plus-circle"] = "rbxassetid://10734923868", ["lucide-plus-square"] = "rbxassetid://10734924219", ["lucide-podcast"] = "rbxassetid://10734929553", ["lucide-pointer"] = "rbxassetid://10734929723", ["lucide-pound-sterling"] = "rbxassetid://10734929981", ["lucide-power"] = "rbxassetid://10734930466", ["lucide-power-off"] = "rbxassetid://10734930257", ["lucide-printer"] = "rbxassetid://10734930632", ["lucide-puzzle"] = "rbxassetid://10734930886", ["lucide-quote"] = "rbxassetid://10734931234", ["lucide-radio"] = "rbxassetid://10734931596", ["lucide-radio-receiver"] = "rbxassetid://10734931402", ["lucide-rectangle-horizontal"] = "rbxassetid://10734931777", ["lucide-rectangle-vertical"] = "rbxassetid://10734932081", ["lucide-recycle"] = "rbxassetid://10734932295", ["lucide-redo"] = "rbxassetid://10734932822", ["lucide-redo-2"] = "rbxassetid://10734932586", ["lucide-refresh-ccw"] = "rbxassetid://10734933056", ["lucide-refresh-cw"] = "rbxassetid://10734933222", ["lucide-refrigerator"] = "rbxassetid://10734933465", ["lucide-regex"] = "rbxassetid://10734933655", ["lucide-repeat"] = "rbxassetid://10734933966", ["lucide-repeat-1"] = "rbxassetid://10734933826", ["lucide-reply"] = "rbxassetid://10734934252", ["lucide-reply-all"] = "rbxassetid://10734934132", ["lucide-rewind"] = "rbxassetid://10734934347", ["lucide-rocket"] = "rbxassetid://10734934585", ["lucide-rocking-chair"] = "rbxassetid://10734939942", ["lucide-rotate-3d"] = "rbxassetid://10734940107", ["lucide-rotate-ccw"] = "rbxassetid://10734940376", ["lucide-rotate-cw"] = "rbxassetid://10734940654", ["lucide-rss"] = "rbxassetid://10734940825", ["lucide-ruler"] = "rbxassetid://10734941018", ["lucide-russian-ruble"] = "rbxassetid://10734941199", ["lucide-sailboat"] = "rbxassetid://10734941354", ["lucide-save"] = "rbxassetid://10734941499", ["lucide-scale"] = "rbxassetid://10734941912", ["lucide-scale-3d"] = "rbxassetid://10734941739", ["lucide-scaling"] = "rbxassetid://10734942072", ["lucide-scan"] = "rbxassetid://10734942565", ["lucide-scan-face"] = "rbxassetid://10734942198", ["lucide-scan-line"] = "rbxassetid://10734942351", ["lucide-scissors"] = "rbxassetid://10734942778", ["lucide-screen-share"] = "rbxassetid://10734943193", ["lucide-screen-share-off"] = "rbxassetid://10734942967", ["lucide-scroll"] = "rbxassetid://10734943448", ["lucide-search"] = "rbxassetid://10734943674", ["lucide-send"] = "rbxassetid://10734943902", ["lucide-separator-horizontal"] = "rbxassetid://10734944115", ["lucide-separator-vertical"] = "rbxassetid://10734944326", ["lucide-server"] = "rbxassetid://10734949856", ["lucide-server-cog"] = "rbxassetid://10734944444", ["lucide-server-crash"] = "rbxassetid://10734944554", ["lucide-server-off"] = "rbxassetid://10734944668", ["lucide-settings"] = "rbxassetid://10734950309", ["lucide-settings-2"] = "rbxassetid://10734950020", ["lucide-share"] = "rbxassetid://10734950813", ["lucide-share-2"] = "rbxassetid://10734950553", ["lucide-sheet"] = "rbxassetid://10734951038", ["lucide-shield"] = "rbxassetid://10734951847", ["lucide-shield-alert"] = "rbxassetid://10734951173", ["lucide-shield-check"] = "rbxassetid://10734951367", ["lucide-shield-close"] = "rbxassetid://10734951535", ["lucide-shield-off"] = "rbxassetid://10734951684", ["lucide-shirt"] = "rbxassetid://10734952036", ["lucide-shopping-bag"] = "rbxassetid://10734952273", ["lucide-shopping-cart"] = "rbxassetid://10734952479", ["lucide-shovel"] = "rbxassetid://10734952773", ["lucide-shower-head"] = "rbxassetid://10734952942", ["lucide-shrink"] = "rbxassetid://10734953073", ["lucide-shrub"] = "rbxassetid://10734953241", ["lucide-shuffle"] = "rbxassetid://10734953451", ["lucide-sidebar"] = "rbxassetid://10734954301", ["lucide-sidebar-close"] = "rbxassetid://10734953715", ["lucide-sidebar-open"] = "rbxassetid://10734954000", ["lucide-sigma"] = "rbxassetid://10734954538", ["lucide-signal"] = "rbxassetid://10734961133", ["lucide-signal-high"] = "rbxassetid://10734954807", ["lucide-signal-low"] = "rbxassetid://10734955080", ["lucide-signal-medium"] = "rbxassetid://10734955336", ["lucide-signal-zero"] = "rbxassetid://10734960878", ["lucide-siren"] = "rbxassetid://10734961284", ["lucide-skip-back"] = "rbxassetid://10734961526", ["lucide-skip-forward"] = "rbxassetid://10734961809", ["lucide-skull"] = "rbxassetid://10734962068", ["lucide-slack"] = "rbxassetid://10734962339", ["lucide-slash"] = "rbxassetid://10734962600", ["lucide-slice"] = "rbxassetid://10734963024", ["lucide-sliders"] = "rbxassetid://10734963400", ["lucide-sliders-horizontal"] = "rbxassetid://10734963191", ["lucide-smartphone"] = "rbxassetid://10734963940", ["lucide-smartphone-charging"] = "rbxassetid://10734963671", ["lucide-smile"] = "rbxassetid://10734964441", ["lucide-smile-plus"] = "rbxassetid://10734964188", ["lucide-snowflake"] = "rbxassetid://10734964600", ["lucide-sofa"] = "rbxassetid://10734964852", ["lucide-sort-asc"] = "rbxassetid://10734965115", ["lucide-sort-desc"] = "rbxassetid://10734965287", ["lucide-speaker"] = "rbxassetid://10734965419", ["lucide-sprout"] = "rbxassetid://10734965572", ["lucide-square"] = "rbxassetid://10734965702", ["lucide-star"] = "rbxassetid://10734966248", ["lucide-star-half"] = "rbxassetid://10734965897", ["lucide-star-off"] = "rbxassetid://10734966097", ["lucide-stethoscope"] = "rbxassetid://10734966384", ["lucide-sticker"] = "rbxassetid://10734972234", ["lucide-sticky-note"] = "rbxassetid://10734972463", ["lucide-stop-circle"] = "rbxassetid://10734972621", ["lucide-stretch-horizontal"] = "rbxassetid://10734972862", ["lucide-stretch-vertical"] = "rbxassetid://10734973130", ["lucide-strikethrough"] = "rbxassetid://10734973290", ["lucide-subscript"] = "rbxassetid://10734973457", ["lucide-sun"] = "rbxassetid://10734974297", ["lucide-sun-dim"] = "rbxassetid://10734973645", ["lucide-sun-medium"] = "rbxassetid://10734973778", ["lucide-sun-moon"] = "rbxassetid://10734973999", ["lucide-sun-snow"] = "rbxassetid://10734974130", ["lucide-sunrise"] = "rbxassetid://10734974522", ["lucide-sunset"] = "rbxassetid://10734974689", ["lucide-superscript"] = "rbxassetid://10734974850", ["lucide-swiss-franc"] = "rbxassetid://10734975024", ["lucide-switch-camera"] = "rbxassetid://10734975214", ["lucide-sword"] = "rbxassetid://10734975486", ["lucide-swords"] = "rbxassetid://10734975692", ["lucide-syringe"] = "rbxassetid://10734975932", ["lucide-table"] = "rbxassetid://10734976230", ["lucide-table-2"] = "rbxassetid://10734976097", ["lucide-tablet"] = "rbxassetid://10734976394", ["lucide-tag"] = "rbxassetid://10734976528", ["lucide-tags"] = "rbxassetid://10734976739", ["lucide-target"] = "rbxassetid://10734977012", ["lucide-tent"] = "rbxassetid://10734981750", ["lucide-terminal"] = "rbxassetid://10734982144", ["lucide-terminal-square"] = "rbxassetid://10734981995", ["lucide-text-cursor"] = "rbxassetid://10734982395", ["lucide-text-cursor-input"] = "rbxassetid://10734982297", ["lucide-thermometer"] = "rbxassetid://10734983134", ["lucide-thermometer-snowflake"] = "rbxassetid://10734982571", ["lucide-thermometer-sun"] = "rbxassetid://10734982771", ["lucide-thumbs-down"] = "rbxassetid://10734983359", ["lucide-thumbs-up"] = "rbxassetid://10734983629", ["lucide-ticket"] = "rbxassetid://10734983868", ["lucide-timer"] = "rbxassetid://10734984606", ["lucide-timer-off"] = "rbxassetid://10734984138", ["lucide-timer-reset"] = "rbxassetid://10734984355", ["lucide-toggle-left"] = "rbxassetid://10734984834", ["lucide-toggle-right"] = "rbxassetid://10734985040", ["lucide-tornado"] = "rbxassetid://10734985247", ["lucide-toy-brick"] = "rbxassetid://10747361919", ["lucide-train"] = "rbxassetid://10747362105", ["lucide-trash"] = "rbxassetid://10747362393", ["lucide-trash-2"] = "rbxassetid://10747362241", ["lucide-tree-deciduous"] = "rbxassetid://10747362534", ["lucide-tree-pine"] = "rbxassetid://10747362748", ["lucide-trees"] = "rbxassetid://10747363016", ["lucide-trending-down"] = "rbxassetid://10747363205", ["lucide-trending-up"] = "rbxassetid://10747363465", ["lucide-triangle"] = "rbxassetid://10747363621", ["lucide-trophy"] = "rbxassetid://10747363809", ["lucide-truck"] = "rbxassetid://10747364031", ["lucide-tv"] = "rbxassetid://10747364593", ["lucide-tv-2"] = "rbxassetid://10747364302", ["lucide-type"] = "rbxassetid://10747364761", ["lucide-umbrella"] = "rbxassetid://10747364971", ["lucide-underline"] = "rbxassetid://10747365191", ["lucide-undo"] = "rbxassetid://10747365484", ["lucide-undo-2"] = "rbxassetid://10747365359", ["lucide-unlink"] = "rbxassetid://10747365771", ["lucide-unlink-2"] = "rbxassetid://10747397871", ["lucide-unlock"] = "rbxassetid://10747366027", ["lucide-upload"] = "rbxassetid://10747366434", ["lucide-upload-cloud"] = "rbxassetid://10747366266", ["lucide-usb"] = "rbxassetid://10747366606", ["lucide-user"] = "rbxassetid://10747373176", ["lucide-user-check"] = "rbxassetid://10747371901", ["lucide-user-cog"] = "rbxassetid://10747372167", ["lucide-user-minus"] = "rbxassetid://10747372346", ["lucide-user-plus"] = "rbxassetid://10747372702", ["lucide-user-x"] = "rbxassetid://10747372992", ["lucide-users"] = "rbxassetid://10747373426", ["lucide-utensils"] = "rbxassetid://10747373821", ["lucide-utensils-crossed"] = "rbxassetid://10747373629", ["lucide-venetian-mask"] = "rbxassetid://10747374003", ["lucide-verified"] = "rbxassetid://10747374131", ["lucide-vibrate"] = "rbxassetid://10747374489", ["lucide-vibrate-off"] = "rbxassetid://10747374269", ["lucide-video"] = "rbxassetid://10747374938", ["lucide-video-off"] = "rbxassetid://10747374721", ["lucide-view"] = "rbxassetid://10747375132", ["lucide-voicemail"] = "rbxassetid://10747375281", ["lucide-volume"] = "rbxassetid://10747376008", ["lucide-volume-1"] = "rbxassetid://10747375450", ["lucide-volume-2"] = "rbxassetid://10747375679", ["lucide-volume-x"] = "rbxassetid://10747375880", ["lucide-wallet"] = "rbxassetid://10747376205", ["lucide-wand"] = "rbxassetid://10747376565", ["lucide-wand-2"] = "rbxassetid://10747376349", ["lucide-watch"] = "rbxassetid://10747376722", ["lucide-waves"] = "rbxassetid://10747376931", ["lucide-webcam"] = "rbxassetid://10747381992", ["lucide-wifi"] = "rbxassetid://10747382504", ["lucide-wifi-off"] = "rbxassetid://10747382268", ["lucide-wind"] = "rbxassetid://10747382750", ["lucide-wrap-text"] = "rbxassetid://10747383065", ["lucide-wrench"] = "rbxassetid://10747383470", ["lucide-x"] = "rbxassetid://10747384394", ["lucide-x-circle"] = "rbxassetid://10747383819", ["lucide-x-octagon"] = "rbxassetid://10747384037", ["lucide-x-square"] = "rbxassetid://10747384217", ["lucide-zoom-in"] = "rbxassetid://10747384552", ["lucide-zoom-out"] = "rbxassetid://10747384679",};
    local function _bV(_bW, _bX, _bY, _bZ)
        local _ca = _bX
        local _cb = _bZ
        local _cc = _bY - _bW
        local _cd = (_ca.x * _cc.x) + (_ca.y * _cc.y) + (_ca.z * _cc.z)
        local _ce = (_ca.x * _cb.x) + (_ca.y * _cb.y) + (_ca.z * _cb.z)
        local _cf = - _cd / _ce
        return _bY + (_cf * _bZ), _cf;
    end;
    function _bs:SetBlur(_cg, _ch)
        local _ci = Instance.new("Part", workspace.Camera);
        local _cj = Instance.new("DepthOfFieldEffect", cloneref(game:GetService("Lighting")));
        local _ck = Instance.new("SurfaceGui", _ci);
        local _cl = Instance.new("BlockMesh");
        _cl.Parent = _ci;
        _ci.Material = Enum.Material.Glass;
        _ci.Transparency = 1;
        _ci.Reflectance = 1;
        _ci.CastShadow = false;
        _ci.Anchored = true;
        _ci.CanCollide = false;
        _ci.CanQuery = false;
        _ci.CollisionGroup = _bs:RandomString();
        _ci.Size = Vector3.new(1, 1, 1) * 0.01;
        _ci.Color = Color3.fromRGB(0, 0, 0);
        _by:Create(_ci, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {Transparency = 0.8;
        }):Play()
        _cj.Enabled = true;
        _cj.FarIntensity = 1;
        _cj.FocusDistance = 0;
        _cj.InFocusRadius = 500;
        _cj.NearIntensity = 1;
        _ck.AlwaysOnTop = true;
        _ck.Adornee = _ci;
        _ck.Active = true;
        _ck.Face = Enum.NormalId.Front;
        _ck.ZIndexBehavior = Enum.ZIndexBehavior.Global;
        _cj.Name = _bs:RandomString();
        _ci.Name = _bs:RandomString();
        _ck.Name = _bs:RandomString();
        local _cm = {Update = nil, Collection = _ck, Enabled = true, Instances = {BlockMesh = _cl, Part = _ci, DepthOfField = _cj, SurfaceGui = _ck,}, Signal = nil};
        local _cB = function()
            local _cp, _cq = pcall(function()
                local _cn = UserSettings():GetService("UserGameSettings")
                local _co = _cn.SavedQualityLevel.Value
                if not _ch then
                    if _co < 8 then
                        _by:Create(_ci, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Transparency = 1;
                        }):Play()
                        _cg.BackgroundTransparency = 0.01
                    else
                        _by:Create(_ci, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Transparency = 0.8;
                        }):Play()
                        _cg.BackgroundTransparency = 0.075
                    end;
                end;
            end)
            local _cr = _cg.AbsolutePosition;
            local _cs = _cr + _cg.AbsoluteSize;
            local _ct = _bE.ScreenPointToRay(_bE, _cr.X, _cr.Y, 1);
            local _cu = _bE.ScreenPointToRay(_bE, _cs.X, _cs.Y, 1);
            local _cv = _bE.CFrame.Position + _bE.CFrame.LookVector * (0.05 - _bE.NearPlaneZ);
            local _cw = _bE.CFrame.LookVector;
            local _cx = _bV(_cv, _cw, _ct.Origin, _ct.Direction);
            local _cy = _bV(_cv, _cw, _cu.Origin, _cu.Direction);
            _cx = _bE.CFrame:PointToObjectSpace(_cx);
            _cy = _bE.CFrame:PointToObjectSpace(_cy);
            local _cz = _cy - _cx;
            local _cA = (_cx + _cy) / 2;
            _cl.Offset = _cA _cl.Scale = _cz / 0.0101;
            _ci.CFrame = _bE.CFrame;
        end
        _cm.Update = _cB;
        _cm.Signal = _bs:Track(_bx.RenderStepped:Connect(_cB));
        pcall(function()
            _cm.Signal2 = _bs:Track(_bE:GetPropertyChangedSignal("CFrame"):Connect(function()
                _ci.CFrame = _bE.CFrame;
            end));
        end)
        _cm.Destroy = function()
            _cm.Signal:Disconnect();
            _cm.Signal2:Disconnect();
            _cm.Update = function()
            end;
            _by:Create(_ci, TweenInfo.new(1), {Transparency = 1}):Play();
            _cj:Destroy();
            _ci:Destroy()
        end;
        return _cm;
    end;
    function _bs:GetIcon(_cC)
        return _bs.Lucide["lucide-" .. tostring(_cC)] or _bs.Lucide[_cC] or _bs.Lucide[tostring(_cC)] or "";
    end;
    function _bs:RandomString()
        return string.char(math.random(60, 120)) .. string.char(math.random(60, 120)) .. string.char(math.random(60, 120)) .. string.char(math.random(60, 120)) .. string.char(math.random(60, 120)) .. string.char(math.random(60, 120)) .. string.char(math.random(60, 120)) .. string.char(math.random(60, 120)) .. string.char(math.random(60, 120)) .. string.char(math.random(60, 120)) .. string.char(math.random(60, 120)) .. string.char(math.random(60, 120)) .. string.char(math.random(60, 120)) .. string.char(math.random(60, 120))
    end;
    function _bs:Rounding(_cD, _cE)
        local _cF = 10^(_cE or 0)
        return math.floor(_cD * _cF + 0.5) / _cF
    end;
    _bs.Theme = {WindowBackgroundColor = Color3.fromRGB(3, 8, 15), HeadText = Color3.fromRGB(225, 248, 255), LineColor = Color3.fromRGB(12, 69, 96), BackgroundColor = Color3.fromRGB(8, 18, 29), SectionColor = Color3.fromRGB(5, 13, 22), Hightlight = Color3.fromRGB(0, 196, 255), StrokeColor = Color3.fromRGB(12, 58, 82), StrokeColor2 = Color3.fromRGB(20, 111, 145), BackgroundColor2 = Color3.fromRGB(9, 25, 39), IconColor = Color3.fromRGB(90, 226, 255),}
    function _bs:SetTheme(_cG)
        _bs.Theme = {WindowBackgroundColor = Color3.fromRGB(3, 8, 15), HeadText = Color3.fromRGB(225, 248, 255), LineColor = Color3.fromRGB(12, 69, 96), BackgroundColor = Color3.fromRGB(8, 18, 29), SectionColor = Color3.fromRGB(5, 13, 22), Hightlight = Color3.fromRGB(0, 196, 255), StrokeColor = Color3.fromRGB(12, 58, 82), StrokeColor2 = Color3.fromRGB(20, 111, 145), BackgroundColor2 = Color3.fromRGB(9, 25, 39), IconColor = Color3.fromRGB(90, 226, 255),}
    end;
    function _bs.new(_cH)
        _cH = _cH or {};
        _cH.Name = _cH.Name or "NEVERZEN";
        _cH.Keybind = _cH.Keybind or Enum.KeyCode.LeftControl;
        _cH.Scale = _cH.Scale or UDim2.new(0, 611, 0, 396);
        _cH.Resizable = _cH.Resizable;
        _cH.Shadow = _cH.Shadow or false;
        _cH.ShowProfile = _cH.ShowProfile or false;
        _cH.Acrylic = _cH.Acrylic or false;
        local _cI = {};
        _cI.SelectedTab = nil;
        _cI.Tabs = {};
        _cI.Config = _cH;
        _cI.Toggle = true;
        _cI.FrameMemory = {WindowBackgroundColor = {}, HeadText = {}, LineColor = {},};
        local _cJ = Instance.new("ScreenGui")
        local _cK = Instance.new("Frame")
        local _cL = Instance.new("UICorner")
        local _cM = Instance.new("UIStroke")
        local _cN = Instance.new("Frame")
        local _cO = Instance.new("TextLabel")
        local _cP = Instance.new("TextLabel")
        local _cQ = Instance.new("Frame")
        local _cR = Instance.new("Frame")
        local _cS = Instance.new("UIListLayout")
        local _cT = Instance.new("Frame")
        local _cU = Instance.new("ImageButton")
        local _cV = Instance.new("UIStroke")
        local _cW = Instance.new("UICorner")
        local _cX = Instance.new("TextBox")
        local _cY = Instance.new("ImageButton")
        local _cZ = Instance.new("Frame")
        local _da = Instance.new("Frame")
        local _db = Instance.new("Frame")
        local _dc = Instance.new("ImageLabel")
        local _dd = Instance.new("UICorner")
        local _de = Instance.new("UIStroke")
        local _df = Instance.new("TextLabel")
        local _dg = Instance.new("UIGradient")
        local _dh = Instance.new("Frame")
        local _di = Instance.new("ScrollingFrame")
        local _dj = Instance.new("UIListLayout")
        local _dk = Instance.new("Frame")
        local _dl = Instance.new("Frame")
        _cJ.Name = _bs:RandomString()
        _h(_cJ)
        _cJ.ResetOnSpawn = false _cJ.IgnoreGuiInset = true _cJ.ZIndexBehavior = Enum.ZIndexBehavior.Global;
        _bs:ConfigureScreenGui(_cJ)
        table.insert(_bs.Guis, _cJ);
        _bs.ProtectGui(_cJ);
        local _dm = 0
        local _dn = 96
        local function _do(_dp)
            if not _dp or not _dp.Parent then
                return
            end
            if not (_dp:IsA("TextLabel") or _dp:IsA("TextButton")) then
                return
            end
            if _dp:IsA("TextBox") then
                return
            end
            if _dp:FindFirstChild("ApexNeonTextMotion") then
                return
            end
            if _dm >= _dn then
                return
            end
            local _dq = 14 pcall(function()
                _dq = _dp.TextSize
            end)
            local _dr = false pcall(function()
                _dr = _dp.TextScaled
            end)
            if _dq < 13 and not _dr then
                return
            end
            if _dp:FindFirstChildOfClass("UIGradient") then
                return
            end
            local _ds = Instance.new("UIGradient")
            _ds.Name = "ApexNeonTextMotion" _ds.Rotation = 0 _ds.Color = ColorSequence.new({ColorSequenceKeypoint.new(0.00, Color3.fromRGB(33, 170, 255)), ColorSequenceKeypoint.new(0.28, Color3.fromRGB(107, 235, 255)), ColorSequenceKeypoint.new(0.52, Color3.fromRGB(235, 252, 255)), ColorSequenceKeypoint.new(0.76, Color3.fromRGB(54, 190, 255)), ColorSequenceKeypoint.new(1.00, Color3.fromRGB(33, 170, 255)),})
            _ds.Parent = _dp _dm += 1
            local _dt = _by:Create(_ds, TweenInfo.new(8.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, - 1, false), {Rotation = 360,})
            _dt:Play()
        end
        local _dv = _cJ.DescendantAdded:Connect(function(_du)
            task.defer(function()
                if _cJ and _cJ.Parent then
                    _do(_du)
                end
            end)
        end)
        for _dw, _dx in ipairs(_cJ:GetDescendants()) do
            _do(_dx)
        end
        _cJ.Destroying:Connect(function()
            if _dv then
                pcall(function()
                    _dv:Disconnect()
                end)
                _dv = nil
            end
        end)
        _cK.Name = _bs:RandomString()
        _cK.Parent = _cJ _cK.BackgroundColor3 = _bs.Theme.WindowBackgroundColor _cK.BackgroundTransparency = 0.1 _cK.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _cK.BorderSizePixel = 0 _cK.ClipsDescendants = true _cK.Position = UDim2.new(0, 177, 0, 177)
        _cK.Size = UDim2.new(0, 0, 0, 0)
        _cK.Active = true table.insert(_cI.FrameMemory.WindowBackgroundColor, _cK)
        if _cH.Shadow then
            local _dy = Instance.new("ImageLabel")
            _dy.Name = _bs:RandomString()
            _dy.Parent = _cK _dy.AnchorPoint = Vector2.new(0.5, 0.5)
            _dy.BackgroundTransparency = 1.000 _dy.BorderSizePixel = 0 _dy.Position = UDim2.new(0.5, 0, 0.5, 0)
            _dy.Rotation = 0.01 _dy.Size = UDim2.new(1, 47, 1, 47)
            _dy.ZIndex = - 1 _dy.Image = "rbxassetid://6015897843" _dy.ImageColor3 = Color3.fromRGB(0, 0, 0)
            _dy.ImageTransparency = 1 _dy.ScaleType = Enum.ScaleType.Slice _dy.SliceCenter = Rect.new(49, 49, 450, 450)
            task.delay(1, function()
                _by:Create(_dy, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {ImageTransparency = 0.75}):Play()
            end)
        end
        _by:Create(_cK, TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = _cH.Scale, Position = UDim2.new(0, 75, 0, 75)}):Play()
        if _cH.Acrylic == nil then
            _cH.Acrylic = true
        end
        if _cH.Acrylic then
            local _dz = _bs:SetBlur(_cK)
            table.insert(_bs.Cleanups, _dz.Destroy);
        end;
        function _cI:SetScale(_dA)
            _cI.Config.Scale = _dA;
            _by:Create(_cK, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Size = _dA,}):Play()
        end;
        function _cI:SetSubTitle(_dB)
            _cP.Text = _dB or ""
        end;
        _cL.CornerRadius = UDim.new(0, 9)
        _cL.Parent = _cK _cM.Transparency = 0.850 _cM.Color = Color3.fromRGB(0, 25, 34)
        _cM.Parent = _cK _cN.Name = _bs:RandomString()
        _cN.Parent = _cK _cN.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _cN.BackgroundTransparency = 1.000 _cN.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _cN.BorderSizePixel = 0 _cN.ClipsDescendants = true _cN.Size = UDim2.new(1, 0, 0, 45)
        _cN.Position = UDim2.new(0, 0, 0, - 50)
        _cN.Active = true task.delay(0.2, function()
            _by:Create(_cN, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(0, 0, 0, 0)}):Play()
        end)
        _cO.Name = _bs:RandomString()
        _cO.Parent = _cN _cO.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _cO.BackgroundTransparency = 1.000 _cO.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _cO.BorderSizePixel = 0 _cO.Position = UDim2.new(0, 10, 0, 3)
        _cO.Size = UDim2.new(0, 160, 1, - 20)
        _cO.Font = Enum.Font.GothamBold _cO.Text = _cH.Name;
        _cO.TextColor3 = _bs.Theme.HeadText _cO.TextScaled = false _cO.TextXAlignment = Enum.TextXAlignment.Left _cO.TextSize = 25.000 _cO.TextWrapped = true table.insert(_cI.FrameMemory.HeadText, _cO)
        task.delay(0.4, function()
            _by:Create(_cO, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(0, 10, 0, 5)}):Play()
        end)
        _cQ.Name = _bs:RandomString()
        _cQ.Parent = _cN _cQ.AnchorPoint = Vector2.new(0, 1)
        _cQ.BackgroundColor3 = _bs.Theme.LineColor _cQ.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _cQ.BorderSizePixel = 0 _cQ.Position = UDim2.new(0, 170, 1, 0)
        _cQ.Size = UDim2.new(1, - 170, 0, 1)
        _cP.Name = _bs:RandomString()
        _cP.Parent = _cN _cP.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _cP.BackgroundTransparency = 1.000 _cP.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _cP.BorderSizePixel = 0 _cP.AnchorPoint = Vector2.new(0, 0.5)
        _cP.Position = UDim2.new(0, 10, 0.7, 0)
        _cP.Size = UDim2.new(0, 160, 0, 15)
        _cP.Font = Enum.Font.GothamMedium _cP.Text = _cH.SubTitle or "" _cP.TextColor3 = _bs.Theme.HeadText _cP.TextSize = 12.000 _cP.TextTransparency = 0.500 _cP.TextXAlignment = Enum.TextXAlignment.Left _cP.ClipsDescendants = true _cR.Parent = _cN _cR.AnchorPoint = Vector2.new(1, 0.5)
        _cR.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _cR.BackgroundTransparency = 1.000 _cR.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _cR.BorderSizePixel = 0 _cR.Position = UDim2.new(1, - 10, - 0.5, 0)
        _cR.Size = UDim2.new(0, 150, 0.5, 0)
        _cR.ZIndex = 5 task.delay(0.6, function()
            _by:Create(_cR, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(1, - 10, 0.5, 0)}):Play()
        end)
        _cS.Parent = _cR _cS.FillDirection = Enum.FillDirection.Horizontal _cS.HorizontalAlignment = Enum.HorizontalAlignment.Right _cS.SortOrder = Enum.SortOrder.LayoutOrder _cS.VerticalAlignment = Enum.VerticalAlignment.Center _cS.Padding = UDim.new(0, 5)
        _cT.Name = _bs:RandomString()
        _cT.Parent = _cR _cT.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _cT.BackgroundTransparency = 1.000 _cT.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _cT.BorderSizePixel = 0 _cT.ClipsDescendants = true _cT.Size = UDim2.new(0, 140, 0, 22)
        _cU.Name = _bs:RandomString()
        _cU.Parent = _cT _cU.AnchorPoint = Vector2.new(1, 0.5)
        _cU.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _cU.BackgroundTransparency = 1.000 _cU.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _cU.BorderSizePixel = 0 _cU.Position = UDim2.new(1, - 2, 0.5, 0)
        _cU.Size = UDim2.new(0.800000012, 0, 0.800000012, 0)
        _cU.SizeConstraint = Enum.SizeConstraint.RelativeYY _cU.Image = "rbxassetid://10734943674" _cU.ImageTransparency = 0.200 _cV.Color = _bs.Theme.LineColor;
        _cV.Parent = _cT _cW.CornerRadius = UDim.new(0, 9)
        _cW.Parent = _cT _cX.Parent = _cT _cX.AnchorPoint = Vector2.new(0, 0.5)
        _cX.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _cX.BackgroundTransparency = 1.000 _cX.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _cX.BorderSizePixel = 0 _cX.Position = UDim2.new(0, 5, 0.5, 0)
        _cX.Size = UDim2.new(1, - 27, 0.649999976, 0)
        _cX.ClearTextOnFocus = false _cX.Font = Enum.Font.GothamMedium _cX.PlaceholderText = "Search" _cX.Text = "" _cX.TextColor3 = Color3.fromRGB(255, 255, 255)
        _cX.TextSize = 14.000 _cX.TextTransparency = 0.200 _cX.TextXAlignment = Enum.TextXAlignment.Left _cX:GetPropertyChangedSignal("Text"):Connect(function()
            if _cI.SelectedTab then
                if _cX.Text:byte() then
                    _cI.SelectedTab.Search(_cX.Text);
                else
                    _cI.SelectedTab.Search(nil);
                end
            end;
        end)
        _cY.Name = _bs:RandomString()
        _cY.Parent = _cR _cY.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _cY.BackgroundTransparency = 1.000 _cY.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _cY.BorderSizePixel = 0 _cY.Size = UDim2.new(1, 0, 1, 0)
        _cY.SizeConstraint = Enum.SizeConstraint.RelativeYY _cY.Image = _bs:GetIcon("scan")
        _cY.ImageTransparency = 0.200 _cZ.Name = _bs:RandomString()
        _cZ.Parent = _cK _cZ.BackgroundColor3 = _bs.Theme.LineColor _cZ.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _cZ.BorderSizePixel = 0 _cZ.Position = UDim2.new(0, 170, 0, 0)
        _cZ.Size = UDim2.new(0, 1, 1, 0)
        _da.Name = _bs:RandomString()
        _da.Parent = _cK _da.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _da.BackgroundTransparency = 1.000 _da.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _da.BorderSizePixel = 0 _da.Position = UDim2.new(- 1, 0, 0, 45)
        _da.Size = UDim2.new(0, 170, 1, - 45)
        task.delay(0.3, function()
            _by:Create(_da, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(0, 0, 0, 45)}):Play()
        end)
        _db.Name = _bs:RandomString()
        _db.Parent = _da _db.AnchorPoint = Vector2.new(0, 1)
        _db.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _db.BackgroundTransparency = 1.000 _db.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _db.BorderSizePixel = 0 _db.Position = UDim2.new(0, 0, 1, 55)
        _db.Size = UDim2.new(1, 0, 0, 45)
        _db.Visible = _cH.ShowProfile task.delay(0.3, function()
            _by:Create(_db, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(0, 0, 1, 0)}):Play()
        end)
        _dc.Name = _bs:RandomString()
        _dc.Parent = _db _dc.Active = true _dc.AnchorPoint = Vector2.new(0, 0.5)
        _dc.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _dc.BackgroundTransparency = 1.000 _dc.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dc.BorderSizePixel = 0 _dc.Position = UDim2.new(0, 5, 1.3, 0)
        _dc.Size = UDim2.new(0, 35, 0, 35)
        pcall(function()
            _dc.Image = _bu:GetUserThumbnailAsync(_bF.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
        end)
        task.delay(0.45, function()
            _by:Create(_dc, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(0, 5, 0.5, 0)}):Play()
        end)
        _dd.CornerRadius = UDim.new(1, 0)
        _dd.Parent = _dc _de.Thickness = 2.000 _de.Color = _bs.Theme.LineColor _de.ApplyStrokeMode = Enum.ApplyStrokeMode.Border _de.Parent = _dc _df.Name = _bs:RandomString()
        _df.Parent = _db _df.AnchorPoint = Vector2.new(0, 0.5)
        _df.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _df.BackgroundTransparency = 1.000 _df.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _df.BorderSizePixel = 0 _df.Position = UDim2.new(0, 47, 1.4, 0)
        _df.Size = UDim2.new(1, - 35, 0, - 25)
        _df.Font = Enum.Font.GothamBold _df.Text = string.sub(_bF.DisplayName, 0, math.round(#_bF.DisplayName / 2)) .. string.rep("*", math.round(#_bF.DisplayName / 2));
        _df.TextColor3 = Color3.fromRGB(206, 206, 206)
        _df.TextSize = 14.000 _df.TextXAlignment = Enum.TextXAlignment.Left task.delay(0.5, function()
            _by:Create(_df, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(0, 47, 0.5, 0)}):Play()
        end)
        _dg.Rotation = 90 _dg.Transparency = NumberSequence.new{NumberSequenceKeypoint.new(0.00, 1.00), NumberSequenceKeypoint.new(0.20, 0.24), NumberSequenceKeypoint.new(0.50, 0.00), NumberSequenceKeypoint.new(0.80, 0.24), NumberSequenceKeypoint.new(1.00, 1.00)}
        _dg.Parent = _df _dh.Name = _bs:RandomString()
        _dh.Parent = _da _dh.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _dh.BackgroundTransparency = 1.000 _dh.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dh.BorderSizePixel = 0 _dh.ClipsDescendants = true _dh.Size = UDim2.new(0, 170, 1.13661206, - 100)
        _di.Name = _bs:RandomString()
        _di.Parent = _dh _di.Active = true _di.AnchorPoint = Vector2.new(0.5, 0.5)
        _di.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _di.BackgroundTransparency = 1.000 _di.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _di.BorderSizePixel = 0 _di.ClipsDescendants = false _di.Position = UDim2.new(- 0.4, 0, 0.5, 0)
        _di.Size = UDim2.new(1, - 5, 1, - 5)
        _di.ZIndex = 2 _di.BottomImage = "" _di.ScrollBarThickness = 0 _di.TopImage = "" task.delay(0.3, function()
            _by:Create(_di, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(0.5, 0, 0.5, 0)}):Play()
        end)
        _dj.Parent = _di _dj.HorizontalAlignment = Enum.HorizontalAlignment.Center _dj.SortOrder = Enum.SortOrder.LayoutOrder _dj.Padding = UDim.new(0, 3)
        _dj:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            _di.CanvasSize = UDim2.fromOffset(0, _dj.AbsoluteContentSize.Y + 5)
        end)
        _dk.Name = _bs:RandomString()
        _dk.Parent = _da _dk.AnchorPoint = Vector2.new(0, 1)
        _dk.BackgroundColor3 = _bs.Theme.LineColor _dk.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dk.BorderSizePixel = 0 _dk.Position = UDim2.new(0, 0, 1, - 45)
        _dk.Size = UDim2.new(0, 170, 0, 1)
        _dk.Visible = _cH.ShowProfile _dl.Name = _bs:RandomString()
        _dl.Parent = _cK _dl.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _dl.BackgroundTransparency = 1.000 _dl.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dl.BorderSizePixel = 0 _dl.Position = UDim2.new(0, 170, 1, 45)
        _dl.Size = UDim2.new(1, - 170, 1, - 45)
        _dl.ZIndex = 2 task.delay(0.3, function()
            _by:Create(_dl, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(0, 170, 0, 45)}):Play()
        end);
        function _cI:StatusBar()
            local _dC = Instance.new("Frame")
            local _dD = Instance.new("UIListLayout")
            _dC.Name = _bs:RandomString();
            _dC.Parent = _cJ;
            _dC.AnchorPoint = Vector2.new(1, 0)
            _dC.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _dC.BackgroundTransparency = 1.000 _dC.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _dC.BorderSizePixel = 0 _dC.Position = UDim2.new(1, - 5, 0, 5)
            _dC.Size = UDim2.new(0, 150, 0, 1)
            _dD.Parent = _dC _dD.HorizontalAlignment = Enum.HorizontalAlignment.Right _dD.SortOrder = Enum.SortOrder.LayoutOrder _dD.Padding = UDim.new(0, 3);
            return{create = function(_dE)
                local _dF = Instance.new("Frame")
                local _dG = Instance.new("UICorner")
                local _dH = Instance.new("TextLabel")
                _dF.Parent = _dC _dF.BackgroundColor3 = _bs.Theme.WindowBackgroundColor _dF.BackgroundTransparency = 0.100 _dF.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _dF.BorderSizePixel = 0 _dF.Size = UDim2.new(0, 250, 0, 20)
                _dG.CornerRadius = UDim.new(0, 9)
                _dG.Parent = _dF _dH.Name = _bs:RandomString()
                _dH.Parent = _dF _dH.AnchorPoint = Vector2.new(0.5, 0.5)
                _dH.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _dH.BackgroundTransparency = 1.000 _dH.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _dH.BorderSizePixel = 0 _dH.Position = UDim2.new(0.5, 0, 0.5, 0)
                _dH.Size = UDim2.new(1, - 10, 0.699999988, 0)
                _dH.Font = Enum.Font.GothamMedium _dH.Text = _dE or "" _dH.TextColor3 = Color3.fromRGB(255, 255, 255)
                _dH.TextSize = 14.000 _dH.TextXAlignment = Enum.TextXAlignment.Left
                return{Visible = function(_dI, _dJ)
                    if _dJ then
                        _dF.Visible = true
                    else
                        _dF.Visible = false
                    end
                end, Text = function(_dK, _dL)
                    _dH.Text = _dL or ""
                end,}
            end,};
        end;
        function _cI:AddLabel(_dM)
            local _dN = Instance.new("TextLabel")
            _dN.Name = _bs:RandomString()
            _dN.Parent = _di _dN.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _dN.BackgroundTransparency = 1.000 _dN.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _dN.BorderSizePixel = 0 _dN.Size = UDim2.new(1, - 17, 0, 15)
            _dN.ZIndex = 5 _dN.Font = Enum.Font.GothamBold _dN.Text = _dM _dN.TextColor3 = Color3.fromRGB(255, 255, 255)
            _dN.TextSize = 14.000 _dN.TextTransparency = 1 _dN.TextXAlignment = Enum.TextXAlignment.Left task.delay(#_cI.Tabs / 5, function()
                _by:Create(_dN, TweenInfo.new(0.45), {TextTransparency = 0.75}):Play()
            end)
            table.insert(_cI.Tabs, {_dN});
        end;
        function _cI:AddTab(_dO)
            _dO = _dO or {};
            _dO.Name = _dO.Name or "Example";
            _dO.Icon = _dO.Icon or "target";
            _dO.SingleMode = _dO.SingleMode or false;
            local _dP = {};
            local _dQ = Instance.new("Frame")
            local _dR = Instance.new("UICorner")
            local _dS = Instance.new("ImageLabel")
            local _dT = Instance.new("TextLabel")
            local _dU = Instance.new("TextLabel")
            local _dV = {shield = "shield", box = "eye", wind = "wind", ["cloud-snow"] = "cloud-snow", music = "music", flame = "flame", layers = "layers", gift = "gift", newspaper = "newspaper", settings = "settings", languages = "languages", target = "target", code = "code", gauge = "gauge", ["arrow-up"] = "arrow-up", plane = "plane",}
            local _dW = {shield = "C", box = "V", wind = "M", ["cloud-snow"] = "S", music = "M", flame = "A", layers = "E", gift = "+", newspaper = "N", settings = "S", languages = "L", target = "C", code = "+", gauge = "G", ["arrow-up"] = "^", plane = "P",}
            local _dX = 0
            local _dY = game:GetService("ContentProvider")
            local function _dZ(_ea)
                local _eb = tostring(_ea or "target")
                local _ec = _dV[_eb] or "target"
                local _ed = _bs.Lucide and _bs.Lucide["lucide-" .. _ec]
                local _ee = _dW[_eb] or "A" _dX += 1
                local _ef = _dX _dS.Image = "" _dS.Visible = false _dS.ImageColor3 = Color3.fromRGB(112, 224, 255)
                _dS.ImageTransparency = 0 _dS.ScaleType = Enum.ScaleType.Fit _dT.Text = _ee _dT.Visible = true
                if type(_ed) ~= "string" or _ed == "" then
                    warn(string.format("[Apex UI] Missing bundled Lucide image for tab icon '%s' (key: %s)", _eb, _ec))
                    return
                end
                _dS.Image = _ed _dS.Visible = true _dT.Visible = false
                local _eg = false task.delay(7, function()
                    if not _eg and _dS.Parent and _ef == _dX then
                        _dS.Visible = true
                    end
                end)
                task.spawn(function()
                    local _eh = false
                    local _ek = pcall(function()
                        _dY:PreloadAsync({_dS}, function(_ei, _ej)
                            if tostring(_ej):find("Success", 1, true) then
                                _eh = true
                            end
                        end)
                    end)
                    if not _dS.Parent or _ef ~= _dX then
                        return
                    end
                    _eg = true
                    if _ek and _eh then
                        _dS.Visible = true _dT.Visible = false
                    else
                        _dS.Image = "" _dS.Visible = false _dT.Visible = true warn(string.format("[Apex UI] Lucide image failed to load for tab '%s': %s", _eb, tostring(_ed)))
                    end
                end)
            end
            _dQ.Name = _bs:RandomString()
            _dQ.Parent = _di _dQ.BackgroundColor3 = _bs.Theme.BackgroundColor2 _dQ.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _dQ.BorderSizePixel = 0 _dQ.Size = UDim2.new(0, 0, 0, 35)
            _dQ.ZIndex = 5 _dR.CornerRadius = UDim.new(0, 9)
            _dR.Parent = _dQ _dS.Name = "ApexTabAssetIcon" _dS.Parent = _dQ _dS.AnchorPoint = Vector2.new(0, 0.5)
            _dS.BackgroundTransparency = 1 _dS.BorderSizePixel = 0 _dS.Position = UDim2.new(0, 6, 0.5, 0)
            _dS.Size = UDim2.fromOffset(23, 23)
            _dS.ZIndex = 6 _dS.ScaleType = Enum.ScaleType.Fit _dS.ImageColor3 = Color3.fromRGB(112, 224, 255)
            _dS.ImageTransparency = 0.06 _dT.Name = "ApexTabIconFallback" _dT.Parent = _dQ _dT.AnchorPoint = Vector2.new(0, 0.5)
            _dT.BackgroundColor3 = Color3.fromRGB(5, 21, 34)
            _dT.BackgroundTransparency = 0.08 _dT.BorderSizePixel = 0 _dT.Position = UDim2.new(0, 6, 0.5, 0)
            _dT.Size = UDim2.fromOffset(23, 23)
            _dT.ZIndex = 6 _dT.Font = Enum.Font.GothamBold _dT.TextColor3 = Color3.fromRGB(112, 224, 255)
            _dT.TextSize = 20 _dT.TextTransparency = 0.12 _dT.TextXAlignment = Enum.TextXAlignment.Center _dT.TextYAlignment = Enum.TextYAlignment.Center _dT.Text = "A"
            local _el = Instance.new("UICorner")
            _el.CornerRadius = UDim.new(1, 0)
            _el.Parent = _dT
            local _em = Instance.new("UIStroke")
            _em.Color = Color3.fromRGB(32, 206, 255)
            _em.Thickness = 1 _em.Transparency = 0.28 _em.Parent = _dT _dZ(_dO.Icon)
            _by:Create(_dS, TweenInfo.new(2.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, - 1, true), {Rotation = 4, ImageColor3 = Color3.fromRGB(75, 188, 255),}):Play()
            _dU.Name = _bs:RandomString()
            _dU.Parent = _dQ _dU.AnchorPoint = Vector2.new(0, 0.5)
            _dU.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _dU.BackgroundTransparency = 1.000 _dU.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _dU.BorderSizePixel = 0 _dU.Position = UDim2.new(0, 37, 0.5, 0)
            _dU.Size = UDim2.new(1, - 45, 0, 15)
            _dU.ZIndex = 5 _dU.Font = Enum.Font.GothamMedium _dU.Text = _dO.Name _dU.TextColor3 = Color3.fromRGB(255, 255, 255)
            _dU.TextScaled = true _dU.TextSize = 14.000 _dU.TextTransparency = 1 _dU.TextWrapped = true _dU.TextXAlignment = Enum.TextXAlignment.Left
            local _en = Instance.new("Frame")
            local _eo = Instance.new("ScrollingFrame")
            local _ep = Instance.new("UIListLayout")
            local _eq = Instance.new("ScrollingFrame")
            local _er = Instance.new("UIListLayout")
            local _es = Instance.new("ScrollingFrame")
            local _et = Instance.new("UIListLayout")
            _en.Name = _bs:RandomString()
            _en.Parent = _dl _en.AnchorPoint = Vector2.new(0.5, 0.5)
            _en.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _en.BackgroundTransparency = 1.000 _en.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _en.BorderSizePixel = 0 _en.ClipsDescendants = true _en.Position = UDim2.new(0.5, 0, 0.5, 0)
            _en.Size = UDim2.new(1, - 2, 1, - 2)
            _en.ZIndex = 4 _es.Name = _bs:RandomString()
            _es.Parent = _en _es.Active = true _es.AnchorPoint = Vector2.new(0.5, 0.5)
            _es.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _es.BackgroundTransparency = 1.000 _es.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _es.BorderSizePixel = 0 _es.ClipsDescendants = false _es.Position = UDim2.new(0.5, 0, 0.5, 0)
            _es.Size = UDim2.new(1, - 1, 1, - 3)
            _es.CanvasSize = UDim2.new(0, 0, 0, 450)
            _es.ScrollBarThickness = 0 _es.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left _et.Parent = _es _et.FillDirection = Enum.FillDirection.Horizontal _et.HorizontalAlignment = Enum.HorizontalAlignment.Center _et.SortOrder = Enum.SortOrder.LayoutOrder _et.Padding = UDim.new(0, 2)
            _eo.Name = _bs:RandomString()
            _eo.Parent = _es _eo.Active = true _eo.AnchorPoint = Vector2.new(0.5, 0.5)
            _eo.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _eo.BackgroundTransparency = 1.000 _eo.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _eo.BorderSizePixel = 0 _eo.ClipsDescendants = false _eo.Position = UDim2.new(0.25, 0, 0.5, 0)
            _eo.Size = UDim2.new(0.5, - 5, 1, - 3)
            _eo.ScrollBarThickness = 0 _eo.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left _ep.Parent = _eo _ep.HorizontalAlignment = Enum.HorizontalAlignment.Center _ep.SortOrder = Enum.SortOrder.LayoutOrder _ep.Padding = UDim.new(0, 5)
            _ep:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                _eo.CanvasSize = UDim2.fromOffset(0, _ep.AbsoluteContentSize.Y + 5)
            end)
            _eq.Name = _bs:RandomString()
            _eq.Parent = _es _eq.Active = true _eq.AnchorPoint = Vector2.new(0.5, 0.5)
            _eq.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _eq.BackgroundTransparency = 1.000 _eq.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _eq.BorderSizePixel = 0 _eq.ClipsDescendants = false _eq.Position = UDim2.new(0.75, 0, 0.5, 0)
            _eq.Size = UDim2.new(0.5, - 5, 1, - 3)
            _eq.ScrollBarThickness = 0 _er.Parent = _eq _er.HorizontalAlignment = Enum.HorizontalAlignment.Center _er.SortOrder = Enum.SortOrder.LayoutOrder _er.Padding = UDim.new(0, 5)
            _er:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                _eq.CanvasSize = UDim2.fromOffset(0, _er.AbsoluteContentSize.Y + 5)
            end)
            task.spawn(function()
                while true do
                    task.wait(0.1)
                    if _cI.Config.Scale.X.Offset <= _bs.MinimumTabSize or _dO.SingleMode then
                        _et.FillDirection = Enum.FillDirection.Vertical _et.HorizontalAlignment = Enum.HorizontalAlignment.Center _et.SortOrder = Enum.SortOrder.LayoutOrder _es.ScrollingEnabled = true _by:Create(_eq, TweenInfo.new(0.2), {Size = UDim2.new(1, - 5, 0, _er.AbsoluteContentSize.Y + 2)}):Play()
                        _by:Create(_eo, TweenInfo.new(0.2), {Size = UDim2.new(1, - 5, 0, _ep.AbsoluteContentSize.Y + 3)}):Play()
                        _by:Create(_et, TweenInfo.new(0.2), {Padding = UDim.new(0, 2)}):Play()
                        _eq.ScrollingEnabled = false _eo.ScrollingEnabled = false _eq.CanvasPosition = Vector2.new(0, 0)
                        _eo.CanvasPosition = Vector2.new(0, 0)
                        _es.CanvasSize = UDim2.fromOffset(0, _et.AbsoluteContentSize.Y)
                    else
                        _es.CanvasSize = UDim2.fromOffset(0, 0)
                        _by:Create(_et, TweenInfo.new(0.2), {Padding = UDim.new(0, 5)}):Play()
                        _by:Create(_eq, TweenInfo.new(0.2), {Size = UDim2.new(0.5, - 5, 1, - 3)}):Play()
                        _by:Create(_eo, TweenInfo.new(0.2), {Size = UDim2.new(0.5, - 5, 1, - 3)}):Play()
                        _es.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left _et.FillDirection = Enum.FillDirection.Horizontal _et.HorizontalAlignment = Enum.HorizontalAlignment.Center _et.SortOrder = Enum.SortOrder.LayoutOrder _es.ScrollingEnabled = false _eq.ScrollingEnabled = true _eo.ScrollingEnabled = true _es.CanvasPosition = Vector2.new(0, 0)
                    end;
                end;
            end);
            local _ev = function(_eu)
                if _eu then
                    _en.Visible = true;
                    _by:Create(_dQ, TweenInfo.new(0.2), {BackgroundTransparency = 0.1}):Play()
                    _by:Create(_dS, TweenInfo.new(0.3), {ImageTransparency = 0, ImageColor3 = Color3.fromRGB(170, 246, 255), Size = UDim2.fromOffset(25, 25), Position = UDim2.new(0, 4, 0.5, 0)}):Play()
                    _by:Create(_dT, TweenInfo.new(0.3), {TextTransparency = 0, TextColor3 = Color3.fromRGB(170, 246, 255), Size = UDim2.fromOffset(25, 25), Position = UDim2.new(0, 4, 0.5, 0)}):Play()
                    _by:Create(_dU, TweenInfo.new(0.1), {TextTransparency = 0.03, Position = UDim2.new(0, 37, 0.5, 0)}):Play()
                else
                    _en.Visible = false;
                    _by:Create(_dQ, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
                    _by:Create(_dS, TweenInfo.new(0.3), {ImageTransparency = 0.22, ImageColor3 = Color3.fromRGB(65, 166, 205), Position = UDim2.new(0, 6, 0.5, 0), Size = UDim2.fromOffset(23, 23)}):Play()
                    _by:Create(_dT, TweenInfo.new(0.3), {TextTransparency = 0.22, TextColor3 = Color3.fromRGB(65, 166, 205), Position = UDim2.new(0, 6, 0.5, 0), Size = UDim2.fromOffset(23, 23)}):Play()
                    _by:Create(_dU, TweenInfo.new(0.1), {TextTransparency = 0.2, Position = UDim2.new(0, 33, 0.5, 0)}):Play()
                end;
            end;
            local _ew = {};
            local _eC = function(_ex)
                if _ex and _ex:byte() then
                    for _ey, _ez in next, _ew do
                        if(_ey % 25) == 1 then
                            task.wait()
                        end
                        if string.find(string.lower(_ez.Name), string.lower(_ex), 1, true) then
                            _ez.Frame.Visible = true;
                            task.wait()
                        else
                            _ez.Frame.Visible = false;
                        end;
                    end;
                else
                    for _eA, _eB in next, _ew do
                        if(_eA % 25) == 1 then
                            task.wait()
                        end
                        _eB.Frame.Visible = true;
                    end;
                end;
            end;
            local _eD = {call = _ev, target = _dQ, Search = _eC,};
            task.delay(#_cI.Tabs / 8, function()
                _by:Create(_dQ, TweenInfo.new(0.35), {Size = UDim2.new(1, 0, 0, 35)}):Play()
            end)
            _ev(_cI.SelectedTab == nil and true)
            table.insert(_cI.Tabs, _eD);
            _cI.SelectedTab = _eD;
            task.delay(0.1, function()
                _cI.SelectedTab = _eD;
            end)
            _bs:NewInput(_dQ, function()
                if not _cJ.Enabled or not _cJ.Parent then
                    return;
                end;
                _cI.SelectedTab = _eD;
                for _eE, _eF in next, _cI.Tabs do
                    if _eF.target == _dQ then
                        _ev(true)
                    else
                        if _eF.call then
                            _eF.call(false)
                        end
                    end;
                end;
            end);
            function _dP:AddSection(_eG)
                _eG = _eG or {};
                _eG.Name = _eG.Name or "Section";
                _eG.Position = _eG.Position or "left";
                local _eH = {};
                local _eI = Instance.new("Frame")
                local _eJ = Instance.new("UICorner")
                local _eK = Instance.new("UIStroke")
                local _eL = Instance.new("Frame")
                local _eM = Instance.new("TextLabel")
                local _eN = Instance.new("Frame")
                local _eO = Instance.new("UIListLayout")
                _eI.Name = _bs:RandomString()
                _eI.Parent = (string.lower(_eG.Position) == "left" and _eo) or _eq;
                _eI.BackgroundColor3 = _bs.Theme.SectionColor _eI.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _eI.BorderSizePixel = 0 _eI.ClipsDescendants = true _eI.Size = UDim2.new(1, 0, 0, 25)
                _eJ.CornerRadius = UDim.new(0, 9)
                _eJ.Parent = _eI _eK.Color = _bs.Theme.BackgroundColor _eK.Parent = _eI _eL.Name = "head" _eL.Parent = _eI _eL.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _eL.BackgroundTransparency = 1.000 _eL.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _eL.BorderSizePixel = 0 _eL.Size = UDim2.new(1, 0, 0, 24)
                _eM.Name = "Label" _eM.Parent = _eL _eM.AnchorPoint = Vector2.new(0.5, 0)
                _eM.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _eM.BackgroundTransparency = 1.000 _eM.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _eM.BorderSizePixel = 0 _eM.Position = UDim2.new(0.5, 0, 0, 2)
                _eM.Size = UDim2.new(1, - 10, 0, 20)
                _eM.Font = Enum.Font.GothamMedium _eM.Text = _eG.Name _eM.TextColor3 = Color3.fromRGB(254, 254, 254)
                _eM.TextSize = 14.000 _eM.TextTransparency = 0.200 _eM.TextXAlignment = Enum.TextXAlignment.Left _eN.Parent = _eL _eN.AnchorPoint = Vector2.new(0, 1)
                _eN.BackgroundColor3 = _bs.Theme.BackgroundColor _eN.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _eN.BorderSizePixel = 0 _eN.Position = UDim2.new(0, 0, 1, 0)
                _eN.Size = UDim2.new(1, 0, 0, 1)
                _eN.ZIndex = 6 _eO.Parent = _eI _eO.HorizontalAlignment = Enum.HorizontalAlignment.Center _eO.SortOrder = Enum.SortOrder.LayoutOrder _eO.Padding = UDim.new(0, 3)
                _eO:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                    _by:Create(_eI, TweenInfo.new(0.3, Enum.EasingStyle.Quint), {Size = UDim2.new(1, 0, 0, _eO.AbsoluteContentSize.Y + 3)}):Play()
                end)
                function _eH:AddDivider(_eP)
                    _eP = _eP or {};
                    _eP.Color = _eP.Color or _bs.Theme.LineColor;
                    _eP.Height = _eP.Height or 1;
                    local _eQ = Instance.new("Frame");
                    local _eR = Instance.new("UICorner");
                    table.insert(_ew, {Frame = _eQ, Name = ""});
                    _eQ.Name = _bs:RandomString();
                    _eQ.Parent = _eI;
                    _eQ.BackgroundColor3 = _eP.Color;
                    _eQ.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _eQ.BorderSizePixel = 0;
                    _eQ.Size = UDim2.new(1, - 10, 0, _eP.Height);
                    _eR.CornerRadius = UDim.new(0, 9);
                    _eR.Parent = _eQ;
                    return{SetColor = function(_eS, _eT)
                        _eP.Color = _eT;
                        _eQ.BackgroundColor3 = _eT;
                    end, SetHeight = function(_eU, _eV)
                        _eP.Height = _eV;
                        _eQ.Size = UDim2.new(1, - 10, 0, _eV);
                    end, Visible = function(_eW, _eX)
                        _eQ.Visible = _eX;
                    end, Destroy = function(_eY)
                        _eQ:Destroy();
                    end};
                end;
                function _eH:AddToggle(_eZ)
                    _eZ = _eZ or {};
                    _eZ.Default = _eZ.Default or false;
                    _eZ.Name = _eZ.Name or "Toggle";
                    _eZ.Callback = _eZ.Callback or function()
                    end;
                    local _fa = Instance.new("Frame")
                    local _fb = Instance.new("TextLabel")
                    local _fc = Instance.new("Frame")
                    local _fd = Instance.new("UICorner")
                    local _fe = Instance.new("Frame")
                    local _ff = Instance.new("UICorner")
                    local _fg = Instance.new("UIStroke")
                    table.insert(_ew, {Frame = _fa, Name = _eZ.Name})
                    _fa.Name = _bs:RandomString()
                    _fa.Parent = _eI _fa.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _fa.BackgroundTransparency = 1.000 _fa.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fa.BorderSizePixel = 0 _fa.Size = UDim2.new(1, - 5, 0, 25)
                    _fb.Name = "Label" _fb.Parent = _fa _fb.AnchorPoint = Vector2.new(0, 0.5)
                    _fb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _fb.BackgroundTransparency = 1.000 _fb.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fb.BorderSizePixel = 0 _fb.Position = UDim2.new(0, 5, 0.5, 0)
                    _fb.Size = UDim2.new(1, - 25, 0.649999976, 0)
                    _fb.Font = Enum.Font.GothamMedium _fb.Text = _eZ.Name _fb.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _fb.TextSize = 14.000 _fb.TextTransparency = 0.100 _fb.TextXAlignment = Enum.TextXAlignment.Left _fc.Name = "sys" _fc.Parent = _fa _fc.AnchorPoint = Vector2.new(1, 0.5)
                    _fc.BackgroundColor3 = _bs.Theme.BackgroundColor _fc.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fc.BorderSizePixel = 0 _fc.Position = UDim2.new(1, - 3, 0.5, 0)
                    _fc.Size = UDim2.new(0, 25, 0, 15)
                    _fd.CornerRadius = UDim.new(1, 0)
                    _fd.Parent = _fc _fe.Name = "color" _fe.Parent = _fc _fe.AnchorPoint = Vector2.new(0.5, 0.5)
                    _fe.BackgroundColor3 = _bs.Theme.Hightlight _fe.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fe.BorderSizePixel = 0 _fe.Position = UDim2.new(0.75, 0, 0.5, 0)
                    _fe.Size = UDim2.new(1, 0, 1, 0)
                    _fe.SizeConstraint = Enum.SizeConstraint.RelativeYY _ff.CornerRadius = UDim.new(1, 0)
                    _ff.Parent = _fe _fg.Color = _bs.Theme.StrokeColor _fg.Parent = _fc
                    local _fi = function(_fh)
                        if _fh then
                            _by:Create(_fe, TweenInfo.new(0.2), {Position = UDim2.new(0.75, 0, 0.5, 0), BackgroundColor3 = _bs.Theme.Hightlight}):Play()
                            _by:Create(_fb, TweenInfo.new(0.4), {TextTransparency = 0.1}):Play()
                        else
                            _by:Create(_fb, TweenInfo.new(0.4), {TextTransparency = 0.4}):Play()
                            _by:Create(_fe, TweenInfo.new(0.2), {Position = UDim2.new(0.25, 0, 0.5, 0), BackgroundColor3 = Color3.fromRGB(152, 152, 152)}):Play()
                        end;
                    end;
                    _fi(_eZ.Default);
                    _bs:NewInput(_fa, function()
                        if not _cJ.Enabled or not _cJ.Parent then
                            return;
                        end;
                        _eZ.Default = not _eZ.Default _fi(_eZ.Default)
                        _eZ.Callback(_eZ.Default, _eZ)
                    end);
                    return{SetValue = function(_fj, _fk)
                        _eZ.Default = _fk _fi(_eZ.Default)
                        _eZ.Callback(_eZ.Default, _eZ)
                    end, Visible = function(_fl, _fm)
                        _fa.Visible = _fm;
                    end,}
                end;
                function _eH:AddLabel(_fn)
                    local _fo = Instance.new("TextLabel")
                    table.insert(_ew, {Frame = _fo, Name = _fn})
                    _fo.Name = _bs:RandomString()
                    _fo.Parent = _eI _fo.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _fo.BackgroundTransparency = 1.000 _fo.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fo.BorderSizePixel = 0 _fo.Size = UDim2.new(1, - 10, 0, 20)
                    _fo.ZIndex = 5 _fo.Font = Enum.Font.GothamBold _fo.Text = _fn _fo.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _fo.TextSize = 13.000 _fo.TextTransparency = 0.200 _fo.TextXAlignment = Enum.TextXAlignment.Left
                    return{SetValue = function(_fp, _fq)
                        _fo.Text = _fq
                    end, Visible = function(_fr, _fs)
                        _fo.Visible = _fs;
                    end,}
                end;
                function _eH:AddButton(_ft)
                    _ft = _ft or {};
                    _ft.Name = _ft.Name or "Button";
                    _ft.Callback = _ft.Callback or function()
                    end;
                    local _fu = Instance.new("Frame")
                    local _fv = Instance.new("TextLabel")
                    local _fw = Instance.new("ImageLabel")
                    local _fx = Instance.new("UICorner")
                    local _fy = Instance.new("UIStroke")
                    table.insert(_ew, {Frame = _fu, Name = _ft.Name})
                    _fu.Name = _bs:RandomString()
                    _fu.Parent = _eI _fu.BackgroundColor3 = _bs.Theme.BackgroundColor _fu.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fu.BorderSizePixel = 0 _fu.Size = UDim2.new(1, - 10, 0, 25)
                    _fv.Name = "Label" _fv.Parent = _fu _fv.AnchorPoint = Vector2.new(0.5, 0.5)
                    _fv.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _fv.BackgroundTransparency = 1.000 _fv.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fv.BorderSizePixel = 0 _fv.Position = UDim2.new(0.5, 0, 0.5, 0)
                    _fv.Size = UDim2.new(1, - 25, 0.649999976, 0)
                    _fv.Font = Enum.Font.GothamMedium _fv.Text = _ft.Name _fv.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _fv.TextSize = 14.000 _fv.TextTransparency = 0.100 _fv.Size = UDim2.new(1, - 52, 0.65, 0)
                    _fv.ZIndex = _fu.ZIndex + 2 _fw.Name = "FingerWatermark" _fw.Parent = _fu _fw.BackgroundTransparency = 1 _fw.BorderSizePixel = 0 _fw.AnchorPoint = Vector2.new(1, 0.5)
                    _fw.Position = UDim2.new(1, - 7, 0.5, 0)
                    _fw.Size = UDim2.fromOffset(30, 30)
                    _fw.Image = _bs.Lucide["lucide-hand"] or _bs.Lucide["lucide-pointer"] or "" _fw.ImageColor3 = _bs.Theme.IconColor _fw.ImageTransparency = 0.78 _fw.ZIndex = _fu.ZIndex + 1 _fx.CornerRadius = UDim.new(0, 9)
                    _fx.Parent = _fu _fy.Color = _bs.Theme.StrokeColor _fy.Parent = _fu
                    local _fz = _bs:NewInput(_fu, function()
                        if not _cJ.Enabled or not _cJ.Parent then
                            return;
                        end;
                        _ft.Callback(_ft);
                    end)
                    _fz.MouseEnter:Connect(function()
                        _by:Create(_fu, TweenInfo.new(0.1), {BackgroundColor3 = _bs.Theme.Hightlight}):Play()
                    end)
                    _fz.MouseLeave:Connect(function()
                        _by:Create(_fu, TweenInfo.new(0.1), {BackgroundColor3 = _bs.Theme.BackgroundColor}):Play()
                    end)
                    return{SetText = function(_fA, _fB)
                        _fv.Text = _fB
                    end, Fire = _ft.Callback, Visible = function(_fC, _fD)
                        _fu.Visible = _fD;
                    end,};
                end;
                function _eH:AddSlider(_fE)
                    _fE = _fE or {};
                    _fE.Name = _fE.Name or "Slider" _fE.Min = _fE.Min or 0;
                    _fE.Max = _fE.Max or 100;
                    _fE.Default = _fE.Default or _fE.Min;
                    _fE.Round = _fE.Round or 0;
                    _fE.Type = _fE.Type or "";
                    _fE.Callback = _fE.Callback or function()
                    end;
                    local _fF = Instance.new("Frame")
                    local _fG = Instance.new("Frame")
                    local _fH = Instance.new("UICorner")
                    local _fI = Instance.new("TextLabel")
                    local _fJ = Instance.new("UIStroke")
                    local _fK = Instance.new("TextLabel")
                    local _fL = Instance.new("Frame")
                    local _fM = Instance.new("UICorner")
                    local _fN = Instance.new("UIStroke")
                    local _fO = Instance.new("Frame")
                    local _fP = Instance.new("UICorner")
                    local _fQ = Instance.new("Frame")
                    local _fR = Instance.new("UICorner")
                    table.insert(_ew, {Frame = _fF, Name = _fE.Name})
                    _fF.Name = _bs:RandomString()
                    _fF.Parent = _eI _fF.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _fF.BackgroundTransparency = 1.000 _fF.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fF.BorderSizePixel = 0 _fF.Size = UDim2.new(1, - 5, 0, 22)
                    _fG.Name = "value" _fG.Parent = _fF _fG.AnchorPoint = Vector2.new(1, 0.5)
                    _fG.BackgroundColor3 = _bs.Theme.BackgroundColor _fG.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fG.BorderSizePixel = 0 _fG.Position = UDim2.new(1, - 3, 0.5, 0)
                    _fG.Size = UDim2.new(0, 35, 0, 15)
                    _fH.CornerRadius = UDim.new(0, 9)
                    _fH.Parent = _fG _fI.Name = "LabelValue" _fI.Parent = _fG _fI.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _fI.BackgroundTransparency = 1.000 _fI.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fI.BorderSizePixel = 0 _fI.Size = UDim2.new(1, 0, 1, 0)
                    _fI.Font = Enum.Font.GothamMedium _fI.Text = tostring(_fE.Default) .. tostring(_fE.Type)
                    _fI.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _fI.TextSize = 10.000 _fI.TextTransparency = 0.250 _fJ.Color = _bs.Theme.StrokeColor _fJ.Parent = _fG _fK.Name = "Label" _fK.Parent = _fF _fK.AnchorPoint = Vector2.new(0, 0.5)
                    _fK.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _fK.BackgroundTransparency = 1.000 _fK.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fK.BorderSizePixel = 0 _fK.Position = UDim2.new(0, 5, 0.5, 0)
                    _fK.Size = UDim2.new(1, - 40, 0.649999976, 0)
                    _fK.Font = Enum.Font.GothamMedium _fK.Text = _fE.Name _fK.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _fK.TextSize = 14.000 _fK.TextTransparency = 0.250 _fK.TextXAlignment = Enum.TextXAlignment.Left _fL.Name = "con" _fL.Parent = _fF _fL.AnchorPoint = Vector2.new(1, 0.5)
                    _fL.BackgroundColor3 = _bs.Theme.BackgroundColor _fL.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fL.BorderSizePixel = 0 _fL.Position = UDim2.new(1, - 40, 0.5, 0)
                    _fL.Size = UDim2.new(1, - 140, 1, - 1)
                    _fM.CornerRadius = UDim.new(1, 0)
                    _fM.Parent = _fL _fN.Color = _bs.Theme.StrokeColor _fN.Parent = _fL
                    local _fS = Instance.new("Frame")
                    _fS.Name = "hitArea" _fS.Parent = _fL _fS.BackgroundTransparency = 1 _fS.AnchorPoint = Vector2.new(0.5, 0.5)
                    _fS.Position = UDim2.new(0.5, 0, 0.5, 0)
                    _fS.Size = UDim2.new(1, 0, 0, _bw.TouchEnabled and 44 or 20)
                    _fS.ZIndex = _fL.ZIndex + 5 _fO.Name = "block" _fO.Parent = _fL _fO.BackgroundColor3 = _bs.Theme.Hightlight _fO.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fO.BorderSizePixel = 0 _fO.Size = UDim2.new(((_fE.Default - _fE.Min) / (_fE.Max - _fE.Min)), 0, 1, 0)
                    _fO.ZIndex = 15 _fO.Active = true _fP.CornerRadius = UDim.new(1, 0)
                    _fP.Parent = _fO _fQ.Name = "move" _fQ.Parent = _fO _fQ.AnchorPoint = Vector2.new(0.5, 0.5)
                    _fQ.BackgroundColor3 = _bs.Theme.Hightlight _fQ.BackgroundTransparency = 1 _fQ.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fQ.BorderSizePixel = 0 _fQ.Position = UDim2.new(1, 0, 0.5, 0)
                    _fQ.Size = UDim2.new(2, 0, 2, 0)
                    _fQ.SizeConstraint = Enum.SizeConstraint.RelativeYY _fR.CornerRadius = UDim.new(1, 0)
                    _fR.Parent = _fQ
                    local _fT = false;
                    local _fZ = function()
                        local _fU = "2." .. string.rep("4", (_fE.Round or 0) + 1) .. tostring(_fE.Type);
                        local _fV = _bC:GetTextSize(_fU, _fI.TextSize, _fI.Font, Vector2.new(math.huge, math.huge));
                        local _fW = _bC:GetTextSize(_fK.Text, _fK.TextSize, _fK.Font, Vector2.new(math.huge, math.huge));
                        local _fX = math.max(_fV.X + 10, 35)
                        local _fY = _fW.X + 10 _fG.Size = UDim2.new(0, _fX, 0, 15)
                        _fL.Position = UDim2.new(1, - (_fX + 8), 0.5, 0)
                        _fL.Size = UDim2.new(1, - (_fY + _fX + 15), 0.200000003, 0)
                    end
                    _fZ()
                    local function _ga(_gb)
                        local _gc = math.clamp((((_gb.Position.X) - _fL.AbsolutePosition.X) / _fL.AbsoluteSize.X), 0, 1);
                        local _gd = ((_fE.Max - _fE.Min) * _gc) + _fE.Min;
                        local _ge = _bs:Rounding(_gd, _fE.Round);
                        local _gf = (_ge - _fE.Min) / (_fE.Max - _fE.Min);
                        _by:Create(_fO, TweenInfo.new(0.04), {Size = UDim2.new(_gf, 0, 1, 0)}):Play();
                        _fI.Text = tostring(_ge) .. tostring(_fE.Type)
                        _fZ()
                        _fE.Callback(_ge, _fE)
                    end;
                    local function _gg(_gh)
                        if _gh.UserInputType == Enum.UserInputType.MouseButton1 or _gh.UserInputType == Enum.UserInputType.Touch then
                            _fT = true _ga(_gh)
                        end
                    end
                    _fL.InputBegan:Connect(_gg)
                    _fS.InputBegan:Connect(_gg)
                    _bs:Track(_bw.InputEnded:Connect(function(_gi)
                        if _gi.UserInputType == Enum.UserInputType.MouseButton1 or _gi.UserInputType == Enum.UserInputType.Touch then
                            _fT = false
                        end
                    end))
                    _bs:Track(_bw.InputChanged:Connect(function(_gj)
                        if _fT then
                            if(_gj.UserInputType == Enum.UserInputType.MouseMovement or _gj.UserInputType == Enum.UserInputType.Touch) then
                                _ga(_gj)
                            end
                        end
                    end));
                    return{SetValue = function(_gk, _gl)
                        _fE.Default = _gl;
                        _fO.Size = UDim2.new(((_fE.Default - _fE.Min) / (_fE.Max - _fE.Min)), 0, 1, 0)
                        _fI.Text = tostring(_fE.Default) .. tostring(_fE.Type)
                        _fZ()
                    end, Fire = _fE.Callback, Visible = function(_gm, _gn)
                        _fF.Visible = _gn;
                    end,};
                end;
                function _eH:AddKeybind(_go)
                    _go = _go or {};
                    _go.Name = _go.Name or "Keybind";
                    _go.Default = _go.Default or nil;
                    _go.Callback = _go.Callback or function()
                    end;
                    local _gp = {One = "1", Two = "2", Three = "3", Four = "4", Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9", Zero = "0", ["Minus"] = "-", ["Plus"] = "+", BackSlash = "\\", Slash = "/", Period = ".", Semicolon = ";", Colon = ":", LeftControl = "LCtrl", RightControl = "RCtrl", LeftShift = "LShift", RightShift = "RShift",};
                    local _gr = function(_gq)
                        if _gq == nil or _gq == Enum.KeyCode.Unknown then
                            return "NONE"
                        end
                        if typeof(_gq) == "EnumItem" then
                            return _gp[_gq.Name] or _gq.Name
                        end
                        return _gp[tostring(_gq)] or string.upper(tostring(_gq))
                    end
                    local _gs = Instance.new("Frame")
                    local _gt = Instance.new("Frame")
                    local _gu = Instance.new("UICorner")
                    local _gv = Instance.new("TextLabel")
                    local _gw = Instance.new("UIStroke")
                    local _gx = Instance.new("TextLabel")
                    table.insert(_ew, {Frame = _gs, Name = _go.Name})
                    _gs.Name = _bs:RandomString()
                    _gs.Parent = _eI _gs.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _gs.BackgroundTransparency = 1.000 _gs.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _gs.BorderSizePixel = 0 _gs.Size = UDim2.new(1, - 5, 0, 25)
                    _gt.Name = "sys" _gt.Parent = _gs _gt.AnchorPoint = Vector2.new(1, 0.5)
                    _gt.BackgroundColor3 = _bs.Theme.BackgroundColor _gt.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _gt.BorderSizePixel = 0 _gt.Position = UDim2.new(1, - 3, 0.5, 0)
                    _gt.Size = UDim2.new(0, 25, 0, 15)
                    _gu.CornerRadius = UDim.new(0, 9)
                    _gu.Parent = _gt _gv.Name = "value" _gv.Parent = _gt _gv.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _gv.BackgroundTransparency = 1.000 _gv.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _gv.BorderSizePixel = 0 _gv.Size = UDim2.new(1, 0, 1, 0)
                    _gv.Font = Enum.Font.GothamMedium _gv.Text = _gr(_go.Default)
                    _gv.TextColor3 = _bs.Theme.Hightlight;
                    _gv.TextSize = 12.000 _gv.TextTransparency = 0.250 _gw.Color = _bs.Theme.StrokeColor _gw.Parent = _gt _gx.Name = "Label" _gx.Parent = _gs _gx.AnchorPoint = Vector2.new(0, 0.5)
                    _gx.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _gx.BackgroundTransparency = 1.000 _gx.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _gx.BorderSizePixel = 0 _gx.Position = UDim2.new(0, 5, 0.5, 0)
                    _gx.Size = UDim2.new(1, - 25, 0.649999976, 0)
                    _gx.Font = Enum.Font.GothamMedium _gx.Text = _go.Name _gx.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _gx.TextSize = 14.000 _gx.TextTransparency = 0.250 _gx.TextXAlignment = Enum.TextXAlignment.Left
                    local _gz = function()
                        local _gy = _bC:GetTextSize(_gv.Text, _gv.TextSize, _gv.Font, Vector2.new(math.huge, math.huge));
                        _by:Create(_gt, TweenInfo.new(0.1), {Size = UDim2.new(0, _gy.X + 10, 0, 15)}):Play();
                    end;
                    _gz();
                    local _gA = _bs:NewInput(_gs)
                    local _gB = false
                    local _gC = nil
                    local function _gD()
                        if _gC then
                            pcall(function()
                                _gC:Disconnect()
                            end)
                            _gC = nil
                        end
                        _gB = false _bs.KeybindCaptureActive = false _gv.Text = _gr(_go.Default)
                        _gz()
                    end
                    _gA.MouseButton1Click:Connect(function()
                        if not _cJ.Enabled or not _cJ.Parent or _gB then
                            return
                        end
                        _gB = true _bs.KeybindCaptureActive = true _gv.Text = "..." _gz()
                        _gC = _bw.InputBegan:Connect(function(_gE)
                            if _gE.UserInputType ~= Enum.UserInputType.Keyboard then
                                return
                            end
                            if _gE.KeyCode == Enum.KeyCode.Escape then
                                _gD()
                                return
                            end
                            if _gE.KeyCode == Enum.KeyCode.Unknown then
                                return
                            end
                            local _gF = _gE.KeyCode
                            if _gF == Enum.KeyCode.Backspace or _gF == Enum.KeyCode.Delete then
                                _gF = Enum.KeyCode.Unknown
                            end
                            if _gC then
                                pcall(function()
                                    _gC:Disconnect()
                                end)
                                _gC = nil
                            end
                            _gB = false _bs.KeybindCaptureActive = false _go.Default = _gF _gv.Text = _gr(_gF)
                            _gz()
                            _go.Callback(_gF, _go)
                        end)
                        _bs:Track(_gC)
                    end)
                    table.insert(_bs.Cleanups, function()
                        if _gC then
                            pcall(function()
                                _gC:Disconnect()
                            end)
                            _gC = nil
                        end
                        if _gB then
                            _bs.KeybindCaptureActive = false _gB = false
                        end
                    end)
                    return{SetValue = function(_gG, _gH)
                        if _gH == nil then
                            _gH = Enum.KeyCode.Unknown
                        end
                        _go.Default = _gH _gv.Text = _gr(_gH)
                        _gz()
                        _go.Callback(_gH, _go)
                    end, Fire = _go.Callback, Visible = function(_gI, _gJ)
                        _gs.Visible = _gJ;
                    end,};
                end;
                function _eH:AddInput(_gK)
                    _gK = _gK or {};
                    _gK.Name = _gK.Name or "Input";
                    _gK.Default = _gK.Default or "";
                    _gK.Placeholder = _gK.Placeholder or "Type here...";
                    _gK.ClearTextOnFocus = _gK.ClearTextOnFocus or false;
                    _gK.Callback = _gK.Callback or function()
                    end;
                    _gK.FireOnEnter = _gK.FireOnEnter or false;
                    _gK.FireOnLostFocus = _gK.FireOnLostFocus or false;
                    _gK.Numeric = _gK.Numeric or false;
                    _gK.MaxLength = _gK.MaxLength or 100;
                    local _gL = Instance.new("Frame");
                    local _gM = Instance.new("TextLabel");
                    local _gN = Instance.new("Frame");
                    local _gO = Instance.new("UICorner");
                    local _gP = Instance.new("UIStroke");
                    local _gQ = Instance.new("TextBox");
                    local _gR = Instance.new("UICorner");
                    table.insert(_ew, {Frame = _gL, Name = _gK.Name});
                    _gL.Name = _bs:RandomString();
                    _gL.Parent = _eI;
                    _gL.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
                    _gL.BackgroundTransparency = 1.000;
                    _gL.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _gL.BorderSizePixel = 0;
                    _gL.Size = UDim2.new(1, - 5, 0, 25);
                    _gM.Name = _bs:RandomString();
                    _gM.Parent = _gL;
                    _gM.AnchorPoint = Vector2.new(0, 0.5);
                    _gM.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
                    _gM.BackgroundTransparency = 1.000;
                    _gM.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _gM.BorderSizePixel = 0;
                    _gM.Position = UDim2.new(0, 5, 0.5, 0);
                    _gM.Size = UDim2.new(0, 80, 0.649999976, 0);
                    _gM.Font = Enum.Font.GothamMedium;
                    _gM.Text = _gK.Name;
                    _gM.TextColor3 = Color3.fromRGB(255, 255, 255);
                    _gM.TextSize = 14.000;
                    _gM.TextTransparency = 0.250;
                    _gM.TextXAlignment = Enum.TextXAlignment.Left;
                    _gN.Name = _bs:RandomString();
                    _gN.Parent = _gL;
                    _gN.AnchorPoint = Vector2.new(1, 0.5);
                    _gN.BackgroundColor3 = _bs.Theme.BackgroundColor;
                    _gN.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _gN.BorderSizePixel = 0;
                    _gN.Position = UDim2.new(1, - 3, 0.5, 0);
                    _gN.Size = UDim2.new(1, - 85, 0, 15);
                    _gO.CornerRadius = UDim.new(0, 9);
                    _gO.Parent = _gN;
                    _gP.Color = _bs.Theme.StrokeColor;
                    _gP.Parent = _gN;
                    _gQ.Name = _bs:RandomString();
                    _gQ.Parent = _gN;
                    _gQ.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
                    _gQ.BackgroundTransparency = 1.000;
                    _gQ.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _gQ.BorderSizePixel = 0;
                    _gQ.Position = UDim2.new(0, 2, 0, 0);
                    _gQ.Size = UDim2.new(1, - 4, 1, 0);
                    _gQ.Font = Enum.Font.GothamMedium;
                    _gQ.Text = _gK.Default;
                    _gQ.TextColor3 = Color3.fromRGB(255, 255, 255);
                    _gQ.TextSize = 12.000;
                    _gQ.TextTransparency = 0.250;
                    _gQ.TextXAlignment = Enum.TextXAlignment.Left;
                    _gQ.PlaceholderText = _gK.Placeholder;
                    _gQ.PlaceholderColor3 = Color3.fromRGB(150, 150, 150);
                    _gQ.ClearTextOnFocus = _gK.ClearTextOnFocus;
                    _gQ.MaxVisibleGraphemes = _gK.MaxLength;
                    if _gK.Numeric then
                        _gQ.Text = tostring(_gK.Default);
                        _gQ:GetPropertyChangedSignal("Text"):Connect(function()
                            local _gS = _gQ.Text
                            local _gT = ""
                            for _gU = 1, #_gS do
                                local _gV = _gS:sub(_gU, _gU)
                                if _gV:match("[0-9]") or _gV == "." or (_gV == "-" and _gU == 1) then
                                    _gT = _gT .. _gV
                                end
                            end
                            if _gT ~= _gS then
                                _gQ.Text = _gT
                            end
                        end)
                    end
                    _gR.CornerRadius = UDim.new(0, 9);
                    _gR.Parent = _gQ;
                    local function _gW()
                        if _gK.Numeric then
                            local _gX = tonumber(_gQ.Text) or 0 _gK.Callback(_gX, _gK)
                        else
                            _gK.Callback(_gQ.Text, _gK)
                        end
                    end
                    local _gY = false _gQ.Focused:Connect(function()
                        _gY = true _by:Create(_gN, TweenInfo.new(0.2), {BackgroundColor3 = _bs.Theme.BackgroundColor2}):Play()
                        _by:Create(_gP, TweenInfo.new(0.2), {Color = _bs.Theme.Hightlight}):Play()
                        _by:Create(_gQ, TweenInfo.new(0.2), {TextTransparency = 0.1}):Play()
                    end)
                    _gQ.FocusLost:Connect(function(_gZ)
                        _gY = false _by:Create(_gN, TweenInfo.new(0.2), {BackgroundColor3 = _bs.Theme.BackgroundColor}):Play()
                        _by:Create(_gP, TweenInfo.new(0.2), {Color = _bs.Theme.StrokeColor}):Play()
                        _by:Create(_gQ, TweenInfo.new(0.2), {TextTransparency = 0.250}):Play()
                        if _gK.FireOnLostFocus or (_gZ and _gK.FireOnEnter) then
                            _gW()
                        end
                    end)
                    if not _gK.Numeric then
                        _gQ:GetPropertyChangedSignal("Text"):Connect(function()
                            if not _gK.FireOnLostFocus and not _gK.FireOnEnter then
                                _gW()
                            end
                        end)
                    else
                        if not _gK.FireOnLostFocus and not _gK.FireOnEnter then
                            _gQ:GetPropertyChangedSignal("Text"):Connect(function()
                                _gW()
                            end)
                        end
                    end
                    _gQ.FocusLost:Connect(function(_ha)
                        if _ha and _gK.FireOnEnter then
                            _gW()
                        end
                    end)
                    return{SetValue = function(_hb, _hc)
                        _gQ.Text = tostring(_hc)
                        if not _gK.FireOnLostFocus and not _gK.FireOnEnter then
                            _gW()
                        end
                    end, GetValue = function(_hd)
                        if _gK.Numeric then
                            return tonumber(_gQ.Text) or 0
                        else
                            return _gQ.Text
                        end
                    end, SetPlaceholder = function(_he, _hf)
                        _gK.Placeholder = _hf _gQ.PlaceholderText = _hf
                    end, Clear = function(_hg)
                        _gQ.Text = ""
                    end, Focus = function(_hh)
                        _gQ:CaptureFocus()
                    end, SetLabel = function(_hi, _hj)
                        _gK.Name = _hj _gM.Text = _hj
                    end, SetMaxLength = function(_hk, _hl)
                        _gK.MaxLength = _hl _gQ.MaxVisibleGraphemes = _hl
                    end, SetNumeric = function(_hm, _hn)
                        _gK.Numeric = _hn
                        if _hn then
                            local _ho = _gQ.Text
                            local _hp = ""
                            for _hq = 1, #_ho do
                                local _hr = _ho:sub(_hq, _hq)
                                if _hr:match("[0-9]") or _hr == "." or (_hr == "-" and _hq == 1) then
                                    _hp = _hp .. _hr
                                end
                            end
                            _gQ.Text = _hp
                        end
                    end, Disable = function(_hs)
                        _gQ.TextEditable = false _gQ.ClearTextOnFocus = false _by:Create(_gQ, TweenInfo.new(0.2), {TextTransparency = 0.5}):Play()
                        _by:Create(_gM, TweenInfo.new(0.2), {TextTransparency = 0.5}):Play()
                    end, Enable = function(_ht)
                        _gQ.TextEditable = true _gQ.ClearTextOnFocus = _gK.ClearTextOnFocus _by:Create(_gQ, TweenInfo.new(0.2), {TextTransparency = 0.250}):Play()
                        _by:Create(_gM, TweenInfo.new(0.2), {TextTransparency = 0.250}):Play()
                    end, Visible = function(_hu, _hv)
                        _gL.Visible = _hv
                    end, Fire = _gK.Callback, FireCallback = _gW};
                end;
                function _eH:AddDropdown(_hw)
                    _hw = _hw or {};
                    _hw.Name = _hw.Name or "Dropdown";
                    _hw.Values = _hw.Values or {};
                    _hw.Default = _hw.Default or {};
                    _hw.Multi = _hw.Multi or false;
                    _hw.Callback = _hw.Callback or function()
                    end;
                    local _hE = function(_hx)
                        if not _hx then
                            return "NONE"
                        end;
                        if typeof(_hx) == "table" then
                            if#_hx > 0 then
                                local _hy = {};
                                for _hz, _hA in next, _hx do
                                    table.insert(_hy, tostring(_hA))
                                end;
                                return table.concat(_hy, " , ")
                            else
                                local _hB = {};
                                for _hC, _hD in next, _hx do
                                    if _hD == true then
                                        table.insert(_hB, tostring(_hC))
                                    end
                                end;
                                return table.concat(_hB, " , ")
                            end;
                        else
                            return tostring(_hx);
                        end;
                    end;
                    local _hF = Instance.new("Frame")
                    local _hG = Instance.new("Frame")
                    local _hH = Instance.new("UICorner")
                    local _hI = Instance.new("TextLabel")
                    local _hJ = Instance.new("UIStroke")
                    local _hK = Instance.new("TextLabel")
                    table.insert(_ew, {Frame = _hF, Name = _hw.Name})
                    _hF.Name = _bs:RandomString()
                    _hF.Parent = _eI _hF.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _hF.BackgroundTransparency = 1.000 _hF.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _hF.BorderSizePixel = 0 _hF.Size = UDim2.new(1, - 5, 0, 25)
                    _hG.Name = _bs:RandomString()
                    _hG.Parent = _hF _hG.AnchorPoint = Vector2.new(1, 0.5)
                    _hG.BackgroundColor3 = _bs.Theme.BackgroundColor _hG.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _hG.BorderSizePixel = 0 _hG.Position = UDim2.new(1, - 3, 0.5, 0)
                    _hG.Size = UDim2.new(0, 55, 0, 15)
                    _hH.CornerRadius = UDim.new(0, 9)
                    _hH.Parent = _hG _hI.Name = _bs:RandomString()
                    _hI.Parent = _hG _hI.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _hI.BackgroundTransparency = 1.000 _hI.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _hI.BorderSizePixel = 0 _hI.Size = UDim2.new(1, 0, 1, 0)
                    _hI.Font = Enum.Font.GothamMedium _hI.Text = _hE(_hw.Default)
                    _hI.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _hI.TextSize = 12.000 _hI.TextTransparency = 0.250 _hJ.Color = _bs.Theme.StrokeColor _hJ.Parent = _hG _hK.Name = _bs:RandomString()
                    _hK.Parent = _hF _hK.AnchorPoint = Vector2.new(0, 0.5)
                    _hK.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _hK.BackgroundTransparency = 1.000 _hK.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _hK.BorderSizePixel = 0 _hK.Position = UDim2.new(0, 5, 0.5, 0)
                    _hK.Size = UDim2.new(1, - 25, 0.649999976, 0)
                    _hK.Font = Enum.Font.GothamMedium _hK.Text = _hw.Name _hK.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _hK.TextSize = 14.000 _hK.TextTransparency = 0.250 _hK.TextXAlignment = Enum.TextXAlignment.Left
                    local _hL = Instance.new("Frame")
                    local _hM = Instance.new("UICorner")
                    local _hN = Instance.new("UIStroke")
                    local _hO = Instance.new("ScrollingFrame")
                    local _hP = Instance.new("UIListLayout")
                    local _hQ = Instance.new("ImageLabel")
                    _hL.Name = _bs:RandomString()
                    _hL.Parent = _cJ _hL.BackgroundColor3 = _bs.Theme.WindowBackgroundColor _hL.BackgroundTransparency = 0.050 _hL.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _hL.BorderSizePixel = 0 _hL.ClipsDescendants = true _hL.Position = UDim2.new(0.518932879, 0, 0.54108721, 0)
                    _hL.Size = UDim2.new(0, 165, 0, 0)
                    _hL.ZIndex = 100 _hL.Visible = false table.insert(_cI.FrameMemory.WindowBackgroundColor, _hL)
                    _hM.CornerRadius = UDim.new(0, 9)
                    _hM.Parent = _hL _hN.Color = _bs.Theme.BackgroundColor _hN.Parent = _hL _hO.Name = _bs:RandomString()
                    _hO.Parent = _hL _hO.Active = true _hO.AnchorPoint = Vector2.new(0.5, 0.5)
                    _hO.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _hO.BackgroundTransparency = 1.000 _hO.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _hO.BorderSizePixel = 0 _hO.ClipsDescendants = false _hO.Position = UDim2.new(0.5, 0, 0.5, 0)
                    _hO.Size = UDim2.new(1, - 5, 1, - 5)
                    _hO.ZIndex = 101 _hO.ScrollBarThickness = 0 _hP.Parent = _hO _hP.HorizontalAlignment = Enum.HorizontalAlignment.Center _hP.SortOrder = Enum.SortOrder.LayoutOrder _hP.Padding = UDim.new(0, 5)
                    _hP:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function(...)
                        _hO.CanvasSize = UDim2.fromOffset(0, _hP.AbsoluteContentSize.Y + 2)
                    end)
                    _hQ.Name = _bs:RandomString()
                    _hQ.Parent = _hL _hQ.AnchorPoint = Vector2.new(0.5, 0.5)
                    _hQ.BackgroundTransparency = 1.000 _hQ.BorderSizePixel = 0 _hQ.Position = UDim2.new(0.5, 0, 0.5, 0)
                    _hQ.Rotation = 0.000 _hQ.Size = UDim2.new(1, 47, 1, 47)
                    _hQ.ZIndex = 99 _hQ.Image = "rbxassetid://6015897843" _hQ.ImageColor3 = Color3.fromRGB(0, 0, 0)
                    _hQ.ImageTransparency = 0.500 _hQ.ScaleType = Enum.ScaleType.Slice _hQ.SliceCenter = Rect.new(49, 49, 450, 450)
                    _hL:GetPropertyChangedSignal("Size"):Connect(function()
                        if _hL.Size.Y.Offset < 5 then
                            _hL.Visible = false
                        else
                            _hL.Visible = true
                        end
                    end);
                    local _hR = {Selected = "rbxassetid://10734923868", Normal = "rbxassetid://10734895856"}
                    local _hT = function()
                        local _hS = _bC:GetTextSize(_hI.Text, _hI.TextSize, _hI.Font, Vector2.new(math.huge, math.huge));
                        _by:Create(_hG, TweenInfo.new(0.1), {Size = UDim2.new(0, _hS.X + 10, 0, 15)}):Play()
                    end;
                    _hT()
                    _bs:Track(_bw.InputBegan:Connect(function(_hU)
                        if _hU.UserInputType ~= Enum.UserInputType.MouseButton1 or _hU.UserInputType ~= Enum.UserInputType.Touch then
                            if not _bs:IsMouseOverFrame(_hL) then
                                _by:Create(_hL, TweenInfo.new(0.1), {Size = UDim2.new(0, 165, 0, 0)}):Play()
                                _hL:SetAttribute("OPENED", false)
                            end;
                        end;
                    end))
                    _bs:Track(_bx.Stepped:Connect(function()
                        if _hL:GetAttribute("OPENED") then
                            _by:Create(_hL, TweenInfo.new(0.1), {Position = UDim2.fromOffset(_hG.AbsolutePosition.X - (_hL.AbsoluteSize.X / 2), _hG.AbsolutePosition.Y), Size = UDim2.new(0, 165, 0, math.clamp(_hP.AbsoluteContentSize.Y + 5, 15, 150))}):Play()
                        else
                            _hL.Position = UDim2.fromOffset(_hG.AbsolutePosition.X - (_hL.AbsoluteSize.X / 2), _hG.AbsolutePosition.Y)
                        end;
                    end));
                    local _ic = function(_hV, _hW)
                        local _hX = Instance.new("Frame")
                        local _hY = Instance.new("ImageLabel")
                        local _hZ = Instance.new("TextLabel")
                        local _ia = Instance.new("UIStroke")
                        local _ib = Instance.new("UICorner")
                        _hX.Name = _bs:RandomString()
                        _hX.Parent = _hO _hX.BackgroundColor3 = _bs.Theme.BackgroundColor2 _hX.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _hX.BorderSizePixel = 0 _hX.Size = UDim2.new(1, 0, 0, 25)
                        _hX.ZIndex = 102 _hY.Name = _bs:RandomString()
                        _hY.Parent = _hX _hY.AnchorPoint = Vector2.new(0, 0.5)
                        _hY.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        _hY.BackgroundTransparency = 1.000 _hY.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _hY.BorderSizePixel = 0 _hY.Position = UDim2.new(0, 2, 0.5, 0)
                        _hY.Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
                        _hY.SizeConstraint = Enum.SizeConstraint.RelativeYY _hY.ZIndex = 102 _hY.ImageTransparency = 0.500 _hZ.Name = _bs:RandomString()
                        _hZ.Parent = _hX _hZ.AnchorPoint = Vector2.new(0, 0.5)
                        _hZ.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        _hZ.BackgroundTransparency = 1.000 _hZ.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _hZ.BorderSizePixel = 0 _hZ.Position = UDim2.new(0, 25, 0.5, 0)
                        _hZ.Size = UDim2.new(1, - 25, 0.649999976, 0)
                        _hZ.ZIndex = 102 _hZ.Font = Enum.Font.GothamMedium _hZ.Text = tostring(_hV)
                        _hZ.TextColor3 = Color3.fromRGB(255, 255, 255)
                        _hZ.TextSize = 12.000 _hZ.TextTransparency = 0.500 _hZ.TextXAlignment = Enum.TextXAlignment.Left _ia.Transparency = 0.850 _ia.Color = _bs.Theme.StrokeColor2 _ia.Parent = _hX _ib.CornerRadius = UDim.new(0, 9)
                        _ib.Parent = _hX
                        return _hX, _hY
                    end;
                    local _iw = function()
                        for _id, _ie in next, _hO:GetChildren() do
                            if _ie:IsA("Frame") then
                                _ie:Destroy()
                            end;
                        end;
                        local _if = (typeof(_hw.Default) == "table" and table.clone(_hw.Default)) or _hw.Default;
                        local _ig;
                        if _hw.Multi then
                            if typeof(_if) == "table" and #_if > 0 then
                                local _ih = {};
                                for _ii, _ij in next, _if do
                                    _ih[_ij] = true;
                                end;
                                table.clear(_if)
                                _if = {};
                                _if = _ih;
                            end;
                        end;
                        _hw.Default = _if;
                        for _ik, _il in next, _hw.Values do
                            local _im = _hw.Default == _il or (typeof(_if) == "table" and (_hw.Default[_il] or table.find(_hw.Default, _il)));
                            local _in, _io = _ic(_il, _im);
                            local _ir = function(_ip)
                                local _iq = _by:Create(_io, TweenInfo.new(0.4), {Rotation = (_ip and 180) or - 180});
                                _iq:Play()
                                _iq.Completed:Connect(function()
                                    _io.Rotation = 0
                                end)
                            end;
                            local _it = function(_is)
                                if _is then
                                    if _io.Image ~= _hR.Selected then
                                        _ir(true)
                                    end
                                    _io.Image = _hR.Selected _io.ImageTransparency = 0.1 _io.ImageColor3 = _bs.Theme.Hightlight;
                                else
                                    if _io.Image ~= _hR.Normal then
                                        _ir(false)
                                    end
                                    _io.Image = _hR.Normal _io.ImageTransparency = 0.5 _io.ImageColor3 = Color3.fromRGB(255, 255, 255);
                                end;
                            end;
                            if _im then
                                _ig = _it;
                                _it(true)
                            else
                                _it(false)
                            end;
                            _bs:NewInput(_in, function()
                                if not _cJ.Enabled or not _cJ.Parent then
                                    return;
                                end;
                                if _hw.Multi then
                                    _hw.Default[_il] = not (_hw.Default[_il] or table.find(_hw.Default, _il));
                                    _it(_hw.Default[_il])
                                    if#_hw.Default > 0 then
                                        for _iu, _iv in ipairs(_hw.Default) do
                                            table.remove(_hw.Default, _iu)
                                        end
                                    end;
                                    _hI.Text = _hE(_hw.Default)
                                    _hT()
                                    _hw.Callback(_hw.Default)
                                else
                                    _hw.Default = _il;
                                    if _ig then
                                        _ig(false)
                                    end;
                                    _it(true)
                                    _ig = _it;
                                    _hI.Text = _hE(_hw.Default)
                                    _hT()
                                    _hw.Callback(_hw.Default)
                                end;
                            end);
                        end;
                    end;
                    local _ix = _bs:NewInput(_hF);
                    _hL:SetAttribute("OPENED", false)
                    _ix.MouseButton1Click:Connect(function()
                        if not _cJ.Enabled or not _cJ.Parent then
                            return;
                        end;
                        _hL:SetAttribute("OPENED", true)
                        _by:Create(_hL, TweenInfo.new(0.1), {Size = UDim2.new(0, 165, 0, math.clamp(_hP.AbsoluteContentSize.Y, 15, 150))}):Play()
                        _iw()
                    end);
                    return{SetValue = function(_iy, _iz)
                        _hw.Default = _iz;
                        _hI.Text = _hE(_iz)
                        _hT();
                    end, SetValues = function(_iA, _iB)
                        _hw.Values = _iB
                    end, Fire = _hw.Callback, Visible = function(_iC, _iD)
                        _hF.Visible = _iD;
                    end,};
                end;
                function _eH:AddColorPicker(_iE)
                    _iE = _iE or {};
                    _iE.Name = _iE.Name or "Color";
                    _iE.Default = _iE.Default or Color3.fromRGB(255, 255, 255);
                    _iE.Callback = _iE.Callback or function()
                    end;
                    local _iF = _iE.Default;
                    local _iG = Instance.new("Frame")
                    local _iH = Instance.new("TextLabel")
                    local _iI = Instance.new("Frame")
                    local _iJ = Instance.new("UICorner")
                    local _iK = Instance.new("UIStroke")
                    table.insert(_ew, {Frame = _iG, Name = _iE.Name})
                    _iG.Name = _bs:RandomString()
                    _iG.Parent = _eI _iG.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _iG.BackgroundTransparency = 1 _iG.BorderSizePixel = 0 _iG.Size = UDim2.new(1, - 5, 0, 25)
                    _iH.Parent = _iG _iH.AnchorPoint = Vector2.new(0, 0.5)
                    _iH.BackgroundTransparency = 1 _iH.BorderSizePixel = 0 _iH.Position = UDim2.new(0, 5, 0.5, 0)
                    _iH.Size = UDim2.new(1, - 35, 0.65, 0)
                    _iH.Font = Enum.Font.GothamMedium _iH.Text = _iE.Name _iH.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _iH.TextSize = 14 _iH.TextTransparency = 0.25 _iH.TextXAlignment = Enum.TextXAlignment.Left _iI.Name = "Swatch" _iI.Parent = _iG _iI.AnchorPoint = Vector2.new(1, 0.5)
                    _iI.BackgroundColor3 = _iF _iI.BorderSizePixel = 0 _iI.Position = UDim2.new(1, - 3, 0.5, 0)
                    _iI.Size = UDim2.new(0, 28, 0, 15)
                    _iJ.CornerRadius = UDim.new(0, 9)
                    _iJ.Parent = _iI _iK.Color = _bs.Theme.StrokeColor _iK.Parent = _iI
                    local _iL = Instance.new("Frame")
                    local _iM = Instance.new("UICorner")
                    local _iN = Instance.new("UIStroke")
                    local _iO = Instance.new("Frame")
                    local _iP = Instance.new("UIGradient")
                    local _iQ = Instance.new("Frame")
                    local _iR = Instance.new("UIGradient")
                    local _iS = Instance.new("Frame")
                    local _iT = Instance.new("UICorner")
                    local _iU = Instance.new("Frame")
                    local _iV = Instance.new("UIGradient")
                    local _iW = Instance.new("UICorner")
                    local _iX = Instance.new("Frame")
                    local _iY = Instance.new("UICorner")
                    local _iZ = Instance.new("Frame")
                    local _ja = Instance.new("UIListLayout")
                    local _jb = Instance.new("Frame")
                    local _jc = Instance.new("UICorner")
                    local _jd = Instance.new("UIStroke")
                    local _je = Instance.new("TextBox")
                    _iL.Name = _bs:RandomString()
                    _iL.Parent = _cJ _iL.BackgroundColor3 = _bs.Theme.WindowBackgroundColor _iL.BackgroundTransparency = 0.05 _iL.BorderSizePixel = 0 _iL.Size = UDim2.new(0, 165, 0, 175)
                    _iL.ZIndex = 200 _iL.Visible = false _iL.ClipsDescendants = true _iM.CornerRadius = UDim.new(0, 9)
                    _iM.Parent = _iL _iN.Color = _bs.Theme.BackgroundColor _iN.Parent = _iL _iO.Name = "SVField" _iO.Parent = _iL _iO.BackgroundColor3 = Color3.fromHSV(0, 1, 1)
                    _iO.BorderSizePixel = 0 _iO.Position = UDim2.new(0, 8, 0, 8)
                    _iO.Size = UDim2.new(1, - 16, 0, 100)
                    _iO.ZIndex = 201 _iO.ClipsDescendants = true
                    local _jf = Instance.new("UICorner")
                    _jf.CornerRadius = UDim.new(0, 9)
                    _jf.Parent = _iO _iP.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))}
                    _iP.Transparency = NumberSequence.new{NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)}
                    _iP.Rotation = 0 _iP.Parent = _iO _iQ.BackgroundColor3 = Color3.new(0, 0, 0)
                    _iQ.BorderSizePixel = 0 _iQ.Size = UDim2.fromScale(1, 1)
                    _iQ.ZIndex = 202 _iQ.Parent = _iO
                    local _jg = Instance.new("UICorner")
                    _jg.CornerRadius = UDim.new(0, 9)
                    _jg.Parent = _iQ _iR.Transparency = NumberSequence.new{NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)}
                    _iR.Rotation = 90 _iR.Parent = _iQ _iS.BackgroundColor3 = Color3.new(1, 1, 1)
                    _iS.BorderSizePixel = 0 _iS.AnchorPoint = Vector2.new(0.5, 0.5)
                    _iS.Size = UDim2.fromOffset(8, 8)
                    _iS.ZIndex = 205 _iS.Parent = _iO _iT.CornerRadius = UDim.new(1, 0)
                    _iT.Parent = _iS
                    local _jh = Instance.new("UIStroke")
                    _jh.Color = Color3.new(0, 0, 0)
                    _jh.Thickness = 1.5 _jh.Parent = _iS _iU.Parent = _iL _iU.BackgroundColor3 = Color3.new(1, 1, 1)
                    _iU.BorderSizePixel = 0 _iU.Position = UDim2.new(0, 8, 0, 116)
                    _iU.Size = UDim2.new(1, - 16, 0, 10)
                    _iU.ZIndex = 201 _iW.CornerRadius = UDim.new(1, 0)
                    _iW.Parent = _iU _iV.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)), ColorSequenceKeypoint.new(0.167, Color3.fromHSV(0.167, 1, 1)), ColorSequenceKeypoint.new(0.333, Color3.fromHSV(0.333, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.5, 1, 1)), ColorSequenceKeypoint.new(0.667, Color3.fromHSV(0.667, 1, 1)), ColorSequenceKeypoint.new(0.833, Color3.fromHSV(0.833, 1, 1)), ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 1, 1)),}
                    _iV.Parent = _iU _iX.BackgroundColor3 = Color3.new(1, 1, 1)
                    _iX.BorderSizePixel = 0 _iX.AnchorPoint = Vector2.new(0.5, 0.5)
                    _iX.Size = UDim2.fromOffset(6, 14)
                    _iX.Position = UDim2.new(0, 0, 0.5, 0)
                    _iX.ZIndex = 205 _iX.Parent = _iU _iY.CornerRadius = UDim.new(0, 9)
                    _iY.Parent = _iX
                    local _ji = Instance.new("UIStroke")
                    _ji.Color = Color3.new(0, 0, 0)
                    _ji.Thickness = 1 _ji.Parent = _iX _jb.Parent = _iL _jb.BackgroundColor3 = _bs.Theme.BackgroundColor _jb.BorderSizePixel = 0 _jb.Position = UDim2.new(0, 8, 0, 134)
                    _jb.Size = UDim2.new(1, - 16, 0, 16)
                    _jb.ZIndex = 201 _jc.CornerRadius = UDim.new(0, 9)
                    _jc.Parent = _jb _jd.Color = _bs.Theme.StrokeColor _jd.Parent = _jb _je.Parent = _jb _je.BackgroundTransparency = 1 _je.BorderSizePixel = 0 _je.Position = UDim2.new(0, 5, 0, 0)
                    _je.Size = UDim2.new(1, - 10, 1, 0)
                    _je.Font = Enum.Font.GothamMedium _je.Text = _iF:ToHex():upper()
                    _je.TextColor3 = Color3.new(1, 1, 1)
                    _je.TextTransparency = 0.2 _je.TextSize = 11 _je.TextXAlignment = Enum.TextXAlignment.Left _je.ZIndex = 202 _je.ClearTextOnFocus = false _je.MaxVisibleGraphemes = 6
                    local _jj = Instance.new("Frame")
                    _jj.Parent = _iL _jj.BackgroundTransparency = 1 _jj.BorderSizePixel = 0 _jj.Position = UDim2.new(0, 8, 0, 156)
                    _jj.Size = UDim2.new(1, - 16, 0, 13)
                    _jj.ZIndex = 201
                    local _jk = Instance.new("Frame")
                    _jk.Parent = _jj _jk.BackgroundColor3 = _iF _jk.BorderSizePixel = 0 _jk.AnchorPoint = Vector2.new(1, 0.5)
                    _jk.Position = UDim2.new(1, 0, 0.5, 0)
                    _jk.Size = UDim2.fromOffset(28, 13)
                    _jk.ZIndex = 202
                    local _jl = Instance.new("UICorner")
                    _jl.CornerRadius = UDim.new(0, 9)
                    _jl.Parent = _jk
                    local _jm = Instance.new("TextLabel")
                    _jm.Parent = _jj _jm.BackgroundTransparency = 1 _jm.BorderSizePixel = 0 _jm.AnchorPoint = Vector2.new(0, 0.5)
                    _jm.Position = UDim2.new(0, 0, 0.5, 0)
                    _jm.Size = UDim2.new(1, - 36, 1, 0)
                    _jm.Font = Enum.Font.GothamMedium _jm.TextColor3 = Color3.new(1, 1, 1)
                    _jm.TextTransparency = 0.4 _jm.TextSize = 10 _jm.TextXAlignment = Enum.TextXAlignment.Left _jm.ZIndex = 202
                    local function _jn(_jo)
                        return math.round(_jo.R * 255) .. ", " .. math.round(_jo.G * 255) .. ", " .. math.round(_jo.B * 255)
                    end
                    local _jp, _jq, _jr = Color3.toHSV(_iF)
                    local function _js(_jt, _ju, _jv)
                        _jp, _jq, _jr = _jt, _ju, _jv _iF = Color3.fromHSV(_jt, _ju, _jv)
                        _iI.BackgroundColor3 = _iF _jk.BackgroundColor3 = _iF _iO.BackgroundColor3 = Color3.fromHSV(_jt, 1, 1)
                        _je.Text = _iF:ToHex():upper()
                        _jm.Text = _jn(_iF)
                        _iS.Position = UDim2.new(_ju, 0, 1 - _jv, 0)
                        _iX.Position = UDim2.new(_jt, 0, 0.5, 0)
                        _iE.Callback(_iF, _iE)
                    end
                    _js(_jp, _jq, _jr)
                    local _jw = false
                    local _jx = false _bs:Track(_iO.InputBegan:Connect(function(_jy)
                        if _jy.UserInputType == Enum.UserInputType.MouseButton1 or _jy.UserInputType == Enum.UserInputType.Touch then
                            _jw = true
                            local _jz = _jy.Position - _iO.AbsolutePosition
                            local _jA = math.clamp(_jz.X / _iO.AbsoluteSize.X, 0, 1)
                            local _jB = math.clamp(1 - (_jz.Y / _iO.AbsoluteSize.Y), 0, 1)
                            _js(_jp, _jA, _jB)
                        end
                    end))
                    _bs:Track(_iU.InputBegan:Connect(function(_jC)
                        if _jC.UserInputType == Enum.UserInputType.MouseButton1 or _jC.UserInputType == Enum.UserInputType.Touch then
                            _jx = true
                            local _jD = _jC.Position - _iU.AbsolutePosition
                            local _jE = math.clamp(_jD.X / _iU.AbsoluteSize.X, 0, 1)
                            _js(_jE, _jq, _jr)
                        end
                    end))
                    _bs:Track(_bw.InputEnded:Connect(function(_jF)
                        if _jF.UserInputType == Enum.UserInputType.MouseButton1 or _jF.UserInputType == Enum.UserInputType.Touch then
                            _jw = false _jx = false
                        end
                    end))
                    _bs:Track(_bw.InputChanged:Connect(function(_jG)
                        if _jG.UserInputType == Enum.UserInputType.MouseMovement or _jG.UserInputType == Enum.UserInputType.Touch then
                            if _jw then
                                local _jH = _jG.Position - _iO.AbsolutePosition
                                local _jI = math.clamp(_jH.X / _iO.AbsoluteSize.X, 0, 1)
                                local _jJ = math.clamp(1 - (_jH.Y / _iO.AbsoluteSize.Y), 0, 1)
                                _js(_jp, _jI, _jJ)
                            elseif _jx then
                                local _jK = _jG.Position - _iU.AbsolutePosition
                                local _jL = math.clamp(_jK.X / _iU.AbsoluteSize.X, 0, 1)
                                _js(_jL, _jq, _jr)
                            end
                        end
                    end))
                    _je.FocusLost:Connect(function()
                        local _jM = _je.Text:gsub("#", "")
                        if#_jM == 6 then
                            local _jN, _jO = pcall(function()
                                return Color3.fromHex(_jM)
                            end)
                            if _jN then
                                local _jP, _jQ, _jR = Color3.toHSV(_jO)
                                _js(_jP, _jQ, _jR)
                            end
                        end
                        _je.Text = _iF:ToHex():upper()
                    end)
                    local _jS = false
                    local function _jT()
                        _iL.Position = UDim2.fromOffset(_iI.AbsolutePosition.X + _iI.AbsoluteSize.X - _iL.AbsoluteSize.X, _iI.AbsolutePosition.Y + _iI.AbsoluteSize.Y + 4)
                    end
                    _bs:NewInput(_iI, function()
                        if not _cJ.Enabled or not _cJ.Parent then
                            return
                        end
                        _jS = not _jS
                        if _jS then
                            _jT()
                            _iL.Visible = true
                        else
                            _iL.Visible = false
                        end
                    end)
                    _bw.InputBegan:Connect(function(_jU)
                        if _jU.UserInputType == Enum.UserInputType.MouseButton1 or _jU.UserInputType == Enum.UserInputType.Touch then
                            if _jS and not _bs:IsMouseOverFrame(_iL) and not _bs:IsMouseOverFrame(_iI) then
                                _jS = false _iL.Visible = false
                            end
                        end
                    end)
                    return{SetValue = function(_jV, _jW)
                        local _jX, _jY, _jZ = Color3.toHSV(_jW)
                        _js(_jX, _jY, _jZ)
                    end, GetValue = function(_ka)
                        return _iF
                    end, Fire = _iE.Callback, Visible = function(_kb, _kc)
                        _iG.Visible = _kc
                    end,}
                end;
                return _eH;
            end;
            function _dP:Rename(_kd)
                _dU.Text = _kd;
            end;
            function _dP:Icon(_ke)
                _dZ(_ke)
            end;
            _dP.Frame = _en _dP.Button = _dQ _dP.ConfigName = _dO.Name
            return _dP;
        end;
        local _kf;
        local _kh = function(_kg)
            if _kf then
                _kf.Visible = (_kg and true) or false;
            end;
            if not _kg then
                _by:Create(_cK, TweenInfo.new(0.7, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.fromOffset(210, 44)}):Play()
                _by:Create(_da, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(- 1, 0, 0, 45)}):Play()
                _by:Create(_db, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(0, 0, 1, 55)}):Play()
                _by:Create(_dl, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(1, 170, 0, 45)}):Play()
                _by:Create(_cT, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Size = UDim2.new(0, 0, 0, 22)}):Play()
                _by:Create(_cV, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Transparency = 1}):Play()
            else
                _by:Create(_cV, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Transparency = 0}):Play()
                _by:Create(_cT, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Size = UDim2.new(0, 140, 0, 22)}):Play()
                _by:Create(_db, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(0, 0, 1, 0)}):Play()
                _by:Create(_da, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(0, 0, 0, 45)}):Play()
                _by:Create(_dl, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.new(0, 170, 0, 45)}):Play()
                _by:Create(_cK, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = _cI.Config.Scale}):Play()
            end;
        end;
        _cY.MouseButton1Click:Connect(function()
            _cI.Toggle = not _cI.Toggle;
            _kh(_cI.Toggle)
        end)
        _G.NZ_RESET = function(_ki)
            _by:Create(_cK, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {Position = UDim2.fromOffset(115, 155)}):Play()
        end;
        _bs:Track(_bw.InputBegan:Connect(function(_kj, _kk)
            if _kk or _bs.KeybindCaptureActive or _bw:GetFocusedTextBox() then
                return
            end
            if _kj.UserInputType ~= Enum.UserInputType.Keyboard then
                return
            end
            if _kj.KeyCode == _cI.Config.Keybind then
                _cI.Toggle = not _cI.Toggle _kh(_cI.Toggle)
            end
        end))
        if _cH.Resizable then
            local _kl = Instance.new("TextButton")
            local _km = false;
            _kl.Name = _bs:RandomString();
            _kl.Parent = _cK _kl.AnchorPoint = Vector2.new(0.5, 0.5)
            _kl.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _kl.BackgroundTransparency = 1.000 _kl.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _kl.BorderSizePixel = 0 _kl.Position = UDim2.new(1, 0, 1, 0)
            _kl.Rotation = 0.010 _kl.Size = UDim2.new(0.075000003, 0, 0.075000003, 0)
            _kl.SizeConstraint = Enum.SizeConstraint.RelativeYY _kl.ZIndex = 100 _kl.Font = Enum.Font.SourceSans _kl.Text = "" _kl.TextColor3 = Color3.fromRGB(0, 0, 0)
            _kl.TextSize = 14.000 _kl.Active = true _kf = _kl;
            local _kn = Instance.new("ImageLabel", _kl)
            _kn.BackgroundTransparency = 1 _kn.Size = UDim2.fromOffset(10, 10)
            _kn.ZIndex = _kl.ZIndex + 1 _kn.Image = _bs:GetIcon("minimize-2")
            _kn.Position = UDim2.fromScale(0.5, 0.5)
            _kn.AnchorPoint = Vector2.new(0.5, 0.5)
            _kl.InputBegan:Connect(function(_ko)
                if _ko.UserInputType == Enum.UserInputType.MouseButton1 or _ko.UserInputType == Enum.UserInputType.Touch then
                    _km = true
                    if _bw.TouchEnabled then
                        _kl.Size = UDim2.new(0.15000003, 85, 0.15000003, 85)
                    end
                end
            end)
            _kl.InputEnded:Connect(function(_kp)
                if _kp.UserInputType == Enum.UserInputType.MouseButton1 or _kp.UserInputType == Enum.UserInputType.Touch then
                    _km = false _kl.Size = UDim2.new(0.075000003, 0, 0.075000003, 0)
                end
            end)
            _bs:Track(_bw.InputChanged:Connect(function(_kq)
                if _km and (_kq.UserInputType == Enum.UserInputType.MouseMovement or _kq.UserInputType == Enum.UserInputType.Touch) and _cI.Toggle then
                    local _kr = _kq.Position;
                    local _ks = (_kr.X - _cK.AbsolutePosition.X)
                    local _kt = (_kr.Y - _cK.AbsolutePosition.Y)
                    if _ks < 390 then
                        _ks = 390
                    end
                    if _kt < 240 then
                        _kt = 240
                    end
                    local _ku = UDim2.new(0, _ks, 0, _kt)
                    local _kv = UDim2.fromOffset(- (_cK.AbsoluteSize.X - _ks) / 2, - (_cK.AbsoluteSize.Y - _kt) / 2);
                    _by:Create(_cK, TweenInfo.new(0.05), {Size = _ku,}):Play();
                    _cI.Config.Scale = _ku
                end;
            end));
        end;
        local _kw = nil
        local _kx = 0.2
        local _ky = nil
        local _kz = nil
        local function _kA(_kB)
            local _kC = _kB.Position - _ky
            local _kD = UDim2.new(_kz.X.Scale, math.max(_kz.X.Offset + _kC.X, - 10), _kz.Y.Scale, _kz.Y.Offset + _kC.Y)
            game:GetService("TweenService"):Create(_cK, TweenInfo.new(_kx), {Position = _kD}):Play()
        end
        _cN.InputBegan:Connect(function(_kE)
            if(_kE.UserInputType == Enum.UserInputType.MouseButton1 or _kE.UserInputType == Enum.UserInputType.Touch) then
                _kw = true _ky = _kE.Position _kz = _cK.Position _kE.Changed:Connect(function()
                    if _kE.UserInputState == Enum.UserInputState.End then
                        _kw = false
                    end
                end)
            end
        end)
        _bs:Track(_bw.InputChanged:Connect(function(_kF)
            if _kF.UserInputType == Enum.UserInputType.MouseMovement or _kF.UserInputType == Enum.UserInputType.Touch then
                if _kw then
                    _kA(_kF)
                end
            end
        end))
        return _cI;
    end;
    local _kG = {Registry = {}, Values = {}, Auto = true, Dirty = false, DirtyAt = 0, Loading = false, CurrentApplyKey = nil, ApplyCallbackSeen = {}, Folder = "ApexHub_AutoConfig", FileName = "ApexHub_AutoProfile_v2_11.json", LegacyFiles = {"Apex/auto.json", "InvisReborn/auto.json"},}
    _bs.SaveManager = _kG
    local _kH = game:GetService("HttpService")
    local function _kI(_kJ)
        local _kK, _kL = pcall(typeof, _kJ)
        if _kK and _kL == "EnumItem" then
            local _kM, _kN = pcall(tostring, _kJ)
            if _kM and type(_kN) == "string" then
                local _kO, _kP = _kN:match("^Enum%.([%w_]+)%.(.+)$")
                if _kO and _kP then
                    return{__enum = _kO, name = _kP}
                end
            end
            return{__enum = "__unresolved", name = tostring(_kJ)}
        end
        return _kJ
    end
    local function _kQ(_kR)
        if type(_kR) == "table" and _kR.__enum then
            if _kR.__enum == "__unresolved" then
                return nil
            end
            local _kT, _kU = pcall(function()
                local _kS = Enum[_kR.__enum]
                return _kS and _kS[_kR.name]
            end)
            return _kT and _kU or nil
        end
        return _kR
    end
    local function _kV()
        return type(writefile) == "function" and type(readfile) == "function"
    end
    local function _kW(_kX)
        if type(isfile) == "function" then
            local _kY, _kZ = pcall(isfile, _kX)
            if _kY and _kZ == true then
                return true
            end
        end
        local _la, _lb = pcall(readfile, _kX)
        return _la and type(_lb) == "string"
    end
    local function _lc(_ld)
        if type(isfolder) == "function" then
            local _le, _lf = pcall(isfolder, _ld)
            if _le and _lf == true then
                return true
            end
        end
        if type(makefolder) == "function" then
            pcall(makefolder, _ld)
        end
        if type(isfolder) == "function" then
            local _lg, _lh = pcall(isfolder, _ld)
            if _lg then
                return _lh == true
            end
        end
        return true
    end
    local function _li()
        if not _kV() then
            return false
        end
        if not _lc(_kG.Folder) then
            return false
        end
        return true
    end
    local function _lj(_lk, _ll)
        if not _kV() then
            return false, "readfile/writefile are unavailable"
        end
        local _lm = false
        local _ln = nil _lm = _kW(_lk)
        if _lm then
            local _lo, _lp = pcall(readfile, _lk)
            if _lo and type(_lp) == "string" then
                _ln = _lp
            end
        end
        local _lq, _lr = pcall(writefile, _lk, _ll)
        local _ls, _lt = pcall(readfile, _lk)
        if _lq and _ls and _lt == _ll then
            return true
        end
        if _lm and _ln == nil then
            return false, "overwrite failed and the existing file could not be backed up: " .. tostring(_lr or _lt)
        end
        if _lm and type(delfile) == "function" then
            local _lu, _lv = pcall(delfile, _lk)
            if _lu then
                local _lw, _lx = pcall(writefile, _lk, _ll)
                local _ly, _lz = pcall(readfile, _lk)
                if _lw and _ly and _lz == _ll then
                    return true
                end
                pcall(function()
                    local _lA = false pcall(function()
                        _lA = isfile(_lk)
                    end)
                    if _lA then
                        pcall(delfile, _lk)
                    end
                    writefile(_lk, _ln)
                end)
                return false, "could not recreate the file after removing the old copy: " .. tostring(_lx or _lz or _lv)
            end
            return false, "executor could not remove the old file for overwrite: " .. tostring(_lv)
        end
        return false, tostring(_lr or _lt or "file contents did not match after write")
    end
    local function _lB(_lC)
        local _lD = tostring(_lC or ""):gsub("[%c\\/:%*%?\"<>|]", ""):gsub("^%s+", ""):gsub("%s+$", "")
        return _lD:sub(1, 48)
    end
    function _kG:Wrap(_lE, _lF)
        local _lG = {}
        for _lH, _lI in ipairs({"AddToggle", "AddSlider", "AddDropdown", "AddKeybind", "AddInput"}) do
            local _lJ = _lE[_lI]
            if type(_lJ) == "function" then
                _lE[_lI] = function(_lK, _lL)
                    if _lL.NoSave then
                        return _lJ(_lK, _lL)
                    end
                    local _lM = _lF .. "/" .. tostring(_lL.Name)
                    _lG[_lM] = (_lG[_lM] or 0) + 1
                    local _lN = _lG[_lM] > 1 and (_lM .. "#" .. _lG[_lM]) or _lM _kG.Values[_lN] = _lL.Default
                    local _lO = _lL.Callback _lL.Callback = function(_lP, ...)
                        if _kG.Loading then
                            if _kG.CurrentApplyKey == _lN then
                                _kG.ApplyCallbackSeen[_lN] = true
                            end
                        else
                            _kG.Values[_lN] = _lP _kG.Dirty = true _kG.DirtyAt = os.clock()
                        end
                        if _lO then
                            return _lO(_lP, ...)
                        end
                    end
                    local _lQ = _lJ(_lK, _lL)
                    _kG.Registry[_lN] = {Widget = _lQ, Callback = _lO}
                    if _lI == "AddInput" and _lQ and _lQ.Instance and type(_lQ.Instance.GetPropertyChangedSignal) == "function" then
                        local _lT = _lQ.Instance:GetPropertyChangedSignal("Text"):Connect(function()
                            if _kG.Loading then
                                return
                            end
                            local _lR, _lS = pcall(function()
                                return _lQ:GetValue()
                            end)
                            if _lR then
                                _kG.Values[_lN] = _lS _kG.Dirty = true _kG.DirtyAt = os.clock()
                            end
                        end)
                        if _bs and type(_bs.Track) == "function" then
                            _bs:Track(_lT)
                        end
                    end
                    return _lQ
                end
            end
        end
    end
    function _kG:Snapshot()
        local _lU = {}
        for _lV, _lW in pairs(self.Values) do
            local _lX = self.Registry[_lV]
            local _lY = _lX and _lX.Widget
            if _lY then
                local _lZ, _ma = pcall(function()
                    if type(_lY.GetValue) == "function" then
                        return _lY:GetValue()
                    end
                    if _lY.Value ~= nil then
                        return _lY.Value
                    end
                    return nil
                end)
                if _lZ and _ma ~= nil then
                    _lW = _ma self.Values[_lV] = _ma
                end
            end
            if _lW ~= nil then
                _lU[_lV] = _kI(_lW)
            end
        end
        return _lU
    end
    function _kG:Apply(_mb)
        local _mc = 0 self.Loading = true
        for _md, _me in pairs(_mb) do
            local _mf = self.Registry[_md]
            if _mf then
                local _mg = _kQ(_me)
                if _mg ~= nil then
                    self.Values[_md] = _mg self.CurrentApplyKey = _md self.ApplyCallbackSeen[_md] = false
                    if _mf.Widget and type(_mf.Widget.SetValue) == "function" then
                        pcall(_mf.Widget.SetValue, _mf.Widget, _mg)
                    end
                    if not self.ApplyCallbackSeen[_md] and _mf.Callback then
                        pcall(_mf.Callback, _mg)
                    end
                    self.CurrentApplyKey = nil _mc += 1
                end
            end
        end
        self.CurrentApplyKey = nil self.Loading = false self.Dirty = false
        return _mc
    end
    function _kG:WriteFile(_mh, _mi)
        if not _li() then
            return false, "file functions or folder support are unavailable"
        end
        local _mj, _mk = pcall(function()
            return _kH:JSONEncode({version = 3, profile = "ApexAuto", values = _mi})
        end)
        if not _mj or type(_mk) ~= "string" then
            return false, "could not encode the save data: " .. tostring(_mk)
        end
        local _ml, _mm = _lj(_mh, _mk)
        if not _ml then
            return false, _mm
        end
        return true
    end
    function _kG:ReadFile(_mn)
        if not _kV() then
            return nil
        end
        local _mo, _mp = pcall(function()
            if not _kW(_mn) then
                return nil
            end
            return _kH:JSONDecode(readfile(_mn))
        end)
        return _mo and type(_mp) == "table" and type(_mp.values) == "table" and _mp.values or nil
    end
    function _kG:GetPath()
        return self.Folder .. "/" .. self.FileName
    end
    function _kG:Boot()
        if not _li() then
            self.Auto = false warn("[Apex] Automatic profile unavailable: executor file APIs are missing.")
            return false
        end
        self.Auto = true
        local _mq = self:GetPath()
        local _mr = self:ReadFile(_mq)
        if not _mr then
            for _ms, _mt in ipairs(self.LegacyFiles) do
                local _mu = self:ReadFile(_mt)
                if _mu then
                    local _mv = self:WriteFile(_mq, _mu)
                    if _mv then
                        _mr = _mu self.MigratedFrom = _mt
                        break
                    end
                end
            end
        end
        if _mr then
            self.LoadedCount = self:Apply(_mr)
        else
            self.LoadedCount = 0
        end
        self.Auto = true self.Dirty = true self.DirtyAt = os.clock() - 1.25
        return true
    end
    task.spawn(function()
        while task.wait(0.5) do
            if _kG.Auto and _kG.Dirty and os.clock() - _kG.DirtyAt >= 0.75 then
                local _mw = _kG:WriteFile(_kG:GetPath(), _kG:Snapshot())
                if _mw then
                    _kG.Dirty = false _kG.LastSaveAt = os.clock()
                    _kG.SaveWarningShown = false
                else
                    _kG.DirtyAt = os.clock()
                    if not _kG.SaveWarningShown then
                        _kG.SaveWarningShown = true warn("[Apex] Automatic profile could not write its file; it will retry.")
                    end
                end
            end
        end
    end)
    local _mx = _bs.new function _bs.new(_my)
        local _mz = _mx(_my)
        local _mA = _mz.AddTab _mz.AddTab = function(_mB, _mC)
            local _mD = _mA(_mB, _mC)
            local _mE = _mD.AddSection _mD.AddSection = function(_mF, _mG)
                local _mH = _mE(_mF, _mG)
                _kG:Wrap(_mH, tostring(_mC.Name) .. "/" .. tostring(_mG.Name))
                return _mH
            end
            return _mD
        end
        return _mz
    end;
    function _bs:CreateNotifier()
        local _mI = Instance.new("ScreenGui")
        local _mJ = Instance.new("Frame")
        local _mK = Instance.new("UIListLayout")
        _mI.Name = _bs:RandomString()
        _h(_mI)
        _mI.ResetOnSpawn = false _mI.IgnoreGuiInset = true _mI.ZIndexBehavior = Enum.ZIndexBehavior.Global _bs:ConfigureScreenGui(_mI)
        table.insert(_bs.Guis, _mI)
        _bs.ProtectGui(_mI)
        _mJ.Name = _bs:RandomString()
        _mJ.Parent = _mI _mJ.AnchorPoint = Vector2.new(1, 1)
        _mJ.BackgroundTransparency = 1 _mJ.BorderSizePixel = 0 _mJ.Position = UDim2.new(1, - 12, 1, - 12)
        _mJ.Size = UDim2.new(0, 320, 1, - 24)
        _mJ.ZIndex = 100 _mK.Parent = _mJ _mK.HorizontalAlignment = Enum.HorizontalAlignment.Right _mK.SortOrder = Enum.SortOrder.LayoutOrder _mK.VerticalAlignment = Enum.VerticalAlignment.Bottom _mK.Padding = UDim.new(0, 7)
        local function _mL(_mM, ...)
            if type(_mM) == "function" then
                local _mN, _mO = pcall(_mM, ...)
                if not _mN then
                    warn("[Apex] Notification callback failed: " .. tostring(_mO))
                end
            end
        end
        local function _mP(_mQ)
            if type(_mQ) == "table" then
                local _mR = table.clone(_mQ)
                if _mR.Mode == nil and _mR.Type == nil and _mR.Kind == nil then
                    if _mR.YesNo == true then
                        _mR.Mode = "Confirm"
                    elseif _mR.Persistent == true or _mR.UntilOK == true then
                        _mR.Mode = "Sticky"
                    else
                        _mR.Mode = "Timed"
                    end
                end
                return _mR
            end
            return{Mode = "Timed", Duration = tonumber(_mQ) or 5,}
        end
        local function _mS(_mT, _mU, _mV, _mW, _mX, _mY)
            local _mZ = Instance.new("TextButton")
            _mZ.Name = _mU .. "Button" _mZ.Parent = _mT _mZ.Position = _mV _mZ.Size = _mW _mZ.BackgroundColor3 = _mX _mZ.BorderSizePixel = 0 _mZ.AutoButtonColor = true _mZ.Font = Enum.Font.GothamBold _mZ.Text = _mU _mZ.TextColor3 = Color3.fromRGB(248, 248, 255)
            _mZ.TextSize = 12 _mZ.ZIndex = 105
            local _na = Instance.new("UICorner")
            _na.CornerRadius = UDim.new(0, 9)
            _na.Parent = _mZ _mZ.Activated:Connect(_mY)
            return _mZ
        end
        local _nb = {}
        function _nb.new(_nc, _nd, _ne)
            local _nf = _mP(_ne)
            local _ng = string.lower(tostring(_nf.Mode or _nf.Type or _nf.Kind or "timed"))
            local _nh = _ng:gsub("[%s_%-]", "")
            local _ni = _nh == "confirm" or _nh == "yesno" or _nh == "yes/no"
            local _nj = _nh == "sticky" or _nh == "persistent" or _nh == "untilok" or _nh == "untilokay"
            local _nk = tostring(_nc or "Apex")
            local _nl = tostring(_nd or "")
            local _nm = tonumber(_nf.Duration or _nf.Seconds or _nf.AutoCloseAfter)
            local _nn = _bC:GetTextSize(_nl, 12, Enum.Font.GothamMedium, Vector2.new(270, 1000))
            local _no = math.clamp(_nn.Y, 18, 84)
            local _np = (_ni or _nj) and 30 or 0
            local _nq = 12 + 22 + 6 + _no + (_np > 0 and 9 + _np or 0) + 12
            local _nr = math.max(64, _nq)
            local _ns = Instance.new("Frame")
            _ns.Name = _bs:RandomString()
            _ns.Parent = _mJ _ns.BackgroundColor3 = _bs.Theme.WindowBackgroundColor _ns.BackgroundTransparency = 0.06 _ns.BorderSizePixel = 0 _ns.Size = UDim2.new(0, 300, 0, 0)
            _ns.ClipsDescendants = true _ns.ZIndex = 101
            local _nt = Instance.new("UICorner")
            _nt.CornerRadius = UDim.new(0, 9)
            _nt.Parent = _ns
            local _nu = Instance.new("UIStroke")
            _nu.Color = _bs.Theme.Hightlight _nu.Transparency = 0.48 _nu.Thickness = 1 _nu.Parent = _ns
            local _nv = Instance.new("Frame")
            _nv.Name = "AccentBar" _nv.Parent = _ns _nv.BackgroundColor3 = _bs.Theme.Hightlight _nv.BorderSizePixel = 0 _nv.Size = UDim2.new(0, 3, 1, - 18)
            _nv.Position = UDim2.new(0, 0, 0, 9)
            _nv.ZIndex = 102
            local _nw = Instance.new("UICorner")
            _nw.CornerRadius = UDim.new(1, 0)
            _nw.Parent = _nv
            local _nx = Instance.new("TextLabel")
            _nx.Name = "Header" _nx.Parent = _ns _nx.BackgroundTransparency = 1 _nx.BorderSizePixel = 0 _nx.Position = UDim2.fromOffset(12, 8)
            _nx.Size = UDim2.new(1, - 50, 0, 22)
            _nx.Font = Enum.Font.GothamBold _nx.Text = _nk _nx.TextColor3 = _bs.Theme.HeadText or Color3.fromRGB(245, 246, 255)
            _nx.TextSize = 13 _nx.TextTruncate = Enum.TextTruncate.AtEnd _nx.TextXAlignment = Enum.TextXAlignment.Left _nx.ZIndex = 103
            local _ny = Instance.new("TextLabel")
            _ny.Name = "Body" _ny.Parent = _ns _ny.BackgroundTransparency = 1 _ny.BorderSizePixel = 0 _ny.Position = UDim2.fromOffset(12, 33)
            _ny.Size = UDim2.new(1, - 24, 0, _no)
            _ny.Font = Enum.Font.GothamMedium _ny.Text = _nl _ny.TextColor3 = Color3.fromRGB(214, 219, 235)
            _ny.TextSize = 12 _ny.TextTransparency = 0.12 _ny.TextWrapped = true _ny.TextXAlignment = Enum.TextXAlignment.Left _ny.TextYAlignment = Enum.TextYAlignment.Top _ny.ZIndex = 103
            local _nz = false
            local function _nA(_nB)
                if _nz then
                    return
                end
                _nz = true
                if not _ns.Parent then
                    return
                end
                local _nC = _by:Create(_ns, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, _nr), BackgroundTransparency = 1,})
                _nC:Play()
                task.delay(0.23, function()
                    if _ns and _ns.Parent then
                        _ns:Destroy()
                    end
                end)
            end
            local _nD = Instance.new("TextButton")
            _nD.Name = "CloseButton" _nD.Parent = _ns _nD.BackgroundTransparency = 1 _nD.BorderSizePixel = 0 _nD.Position = UDim2.new(1, - 30, 0, 6)
            _nD.Size = UDim2.fromOffset(22, 22)
            _nD.Font = Enum.Font.GothamBold _nD.Text = "\\195\\151" _nD.TextColor3 = Color3.fromRGB(166, 174, 196)
            _nD.TextSize = 19 _nD.ZIndex = 106 _nD.Activated:Connect(function()
                if _nz then
                    return
                end
                _nA("x")
                _mL(_nf.OnClose, "x")
            end)
            if _ni or _nj then
                local _nE = 33 + _no + 9
                local _nF = Instance.new("Frame")
                _nF.Name = "ActionRow" _nF.Parent = _ns _nF.BackgroundTransparency = 1 _nF.BorderSizePixel = 0 _nF.Position = UDim2.new(0, 12, 0, _nE)
                _nF.Size = UDim2.new(1, - 24, 0, 30)
                _nF.ZIndex = 104
                if _ni then
                    local _nG = _mS(_nF, tostring(_nf.YesText or "YES"), UDim2.new(0, 0, 0, 0), UDim2.new(0.5, - 4, 1, 0), Color3.fromRGB(104, 83, 184), function()
                        if _nz then
                            return
                        end
                        _nA("yes")
                        _mL(_nf.OnYes or _nf.OnAccept, true)
                    end)
                    _nG.Name = "YesButton"
                    local _nH = _mS(_nF, tostring(_nf.NoText or "NO"), UDim2.new(0.5, 4, 0, 0), UDim2.new(0.5, - 4, 1, 0), Color3.fromRGB(54, 60, 78), function()
                        if _nz then
                            return
                        end
                        _nA("no")
                        _mL(_nf.OnNo or _nf.OnDecline, false)
                    end)
                    _nH.Name = "NoButton"
                else
                    _mS(_nF, tostring(_nf.OKText or "OK"), UDim2.new(1, - 86, 0, 0), UDim2.fromOffset(86, 30), Color3.fromRGB(104, 83, 184), function()
                        if _nz then
                            return
                        end
                        _nA("ok")
                        _mL(_nf.OnOK or _nf.OnAccept, true)
                    end).Name = "OKButton"
                end
            end
            _by:Create(_ns, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 300, 0, _nr)}):Play()
            if not _nj and (not _ni or _nm and _nm > 0) then
                local _nI = math.max(0.1, _nm or 5)
                task.delay(_nI, function()
                    if not _nz then
                        _nA("timeout")
                        _mL(_nf.OnTimeout, _nI)
                    end
                end)
            end
            return _ns
        end
        function _nb.timed(_nJ, _nK, _nL, _nM)
            return _nb.new(_nJ, _nK, {Mode = "Timed", Duration = _nL, OnTimeout = _nM,})
        end
        function _nb.sticky(_nN, _nO, _nP)
            return _nb.new(_nN, _nO, {Mode = "Sticky", OnOK = _nP,})
        end
        function _nb.confirm(_nQ, _nR, _nS, _nT)
            return _nb.new(_nQ, _nR, {Mode = "Confirm", OnYes = _nS, OnNo = _nT,})
        end
        _nb.untilok = _nb.sticky _nb.yesno = _nb.confirm _nb.auto = _nb.timed
        return _nb
    end;
    function _bs:Unload()
        for _nU, _nV in next, _bs.Cleanups do
            pcall(_nV);
        end;
        table.clear(_bs.Cleanups);
        for _nW, _nX in next, _bs.Connections do
            pcall(function()
                _nX:Disconnect();
            end)
        end;
        table.clear(_bs.Connections);
        for _nY, _nZ in next, _bs.Guis do
            pcall(function()
                _nZ:Destroy();
            end)
        end;
        table.clear(_bs.Guis);
    end;
end
local _oa = _bs:CreateNotifier()
if not _br then
    _bq.Close()
    _oa.new("Apex", "Your executor was not supported.", 10)
    return
end
local _ob = {CurrentCamera = nil, ServerStatsItem = nil, SwordAPI = nil, swordInstancesInstance = nil, swordInstances = nil, SwordController = nil, Replion = nil, Runtime = nil,}
local _oc = {ParryFunction = nil, ParryRemote = nil, ParryIndex = 0.500,}
local function _od()
    local _oe = {ParryFunction = nil, ParryRemote = nil,}
    for _of, _og in pairs(getgc(true)) do
        if type(_og) == "function" and islclosure(_og) then
            local _oh = debug.getupvalues(_og)
            if#_oh == 9 and (typeof(_oh[1]) == "Instance" and typeof(_oh[5]) == "table" and typeof(_oh[8]) == "string") then
                _oe.ParryFunction = _og
            end
        elseif type(_og) == "table" then
            local _oi, _oj = rawget(_og, 2), rawget(_og, 3)
            if not _oe.ParryRemote and type(_oi) == "function" and type(_oj) == "string" and type(rawget(_og, 0)) == "table" then
                if string.len(_oj) >= 36 and string.sub(_oj, 9, 9) == "-" then
                    local _ok = _bt.Packages
                    local _ol = "RE/" .. _oi(string.gsub(_oj, "-", ""), _oj)
                    local _om = _ok._Index["sleitnick_net@0.1.0"].net:FindFirstChild(_ol)
                    _oe.ParryRemote = _om
                end
            end
        end
        if _oe.ParryFunction and _oe.ParryRemote then
            break
        end
    end
    return _oe
end
_oa.new("Apex", "Attempting to fetch game data", 5)
local _on = _od()
_oc.ParryFunction = _on.ParryFunction _oc.ParryRemote = _on.ParryRemote
if _oc.ParryFunction and _oc.ParryRemote then
    _oa.new("Apex", "Successfully fetched game data.", 5)
else
    _oa.new("Apex", "Failed to fetch game data, please check developer console.", 5)
end
print(string.format("[Apex]:[DEBUG]\\010ParryFunction: %s\\010ParryRemote: %s", tostring(_oc.ParryFunction), tostring(_oc.ParryRemote)))
_oa.new("Apex", "Attempting to load main script.", 5)
_ob.CurrentCamera = _bB.CurrentCamera _ob.ServerStatsItem = _bv.Network.ServerStatsItem _ob.SwordAPI = _bt.Shared.SwordAPI _ob.swordInstancesInstance = _bt.Shared.ReplicatedInstances.Swords _ob.DebugFlags = require(_bt.Shared.DebugFlags)
_ob.ThreadSafeTargetingHelper = require(_bt.Shared.ThreadSafeTargetingHelper) do
    local _oo = (getthreadidentity and getthreadidentity()) or 2
    if setthreadidentity then
        setthreadidentity(2)
    end
    _ob.swordInstances = require(_ob.swordInstancesInstance)
    if setthreadidentity then
        setthreadidentity(_oo)
    end
end
_ob.SwordController = nil _ob.Runtime = _bB:WaitForChild("Runtime") do
    for _op, _oq in pairs(getconnections(_bt.Remotes.FireSwordInfo.OnClientEvent)) do
        if _oq.Function and islclosure(_oq.Function) then
            local _or = debug.getupvalues(_oq.Function)
            if#_or == 1 and type(_or[1]) == "table" then
                _ob.SwordController = _or[1]
                break
            end
        end
    end
end
local _os = {Player = {LocalPlayer = _bu.LocalPlayer, Character = nil, Humanoid = nil,}, Connections = {}, Balls = _bB:WaitForChild("Balls"), Parry = {}, Global = {LastInput = nil, AutoParryParried = false, Parries = 0, SuccessParries = 0, TornadoTime = 0, LerpRadians = 0, lastParryTime = 0, AutoParryCurrentAccuracy = 0, AutoSpamParryCurrentAccuracy = 0, AutoSpamBallSpeed = 0, TelekinesisActive = false, TelekinesisOwner = nil,}, Config = {AutoParry = {Enabled = false, AntiCurveEnabled = true, AnimationFix = false}, LobbyAutoParry = {Enabled = false, AntiCurveEnabled = true, AnimationFix = false}, AutoSpamParry = {Enabled = false, Keybind = nil, DetectionMode = "Speed", AnimationFix = false, Spamming = false, Threshold = 3, SpeedLevel = 3, NetworkSafe = true, SendLimitKbps = 705, CPS = 140, FastBallBoostMax = 12, FastBallSpamThreshold = 500}, Tools = {AntiLag = false, AutoAbility = false, TelekinesisDetection = true, FOV = false, FOVValue = 90, OpenSelectMode = false, FakeAdminAP = false}, ManualSpamParry = {Spamming = false, SpeedLevel = 4, UI = false, Keybind = nil, AnimationFix = false}, TriggerBot = {Enabled = false, UI = false, Keybind = nil, AnimationFix = false, InfinityDetection = false}, BallStats = {Enabled = false}, ClientStats = {Enabled = false}, Animation = {GrabParry = nil, AnimationCache = {}, AnimationDelay = 1, SpamAnimationParries = 0, AnimationSpammingMode = false,}, ParrySettings = {Detections = {InfinityBall = {Enabled = false, Flag = false}, DeathSlashBall = {Enabled = false, Flag = false}, TimeHole = {Enabled = false, Flag = false}, SlashesofFury = {Enabled = false, Flag = false, Count = 0}, Tornado = {Enabled = false}, Phantom = {Enabled = false}, GuardianDragon = {Enabled = false}, Staff = {Enabled = false, Kick = false, MinRank = 10, GroupId = 12836673}}, AutoParryAccuracy = 50, AutoParryRangeMultiplier = 0, AutoParryAutoAccuracy = false, ParryMethod = "Blatant", SlashesofFuryDetectionMaxParryCount = 36, SlashesofFuryDetectionParryDelay = 0.03, ParryCurveDirection = "Camera", FastBallProtection = false, LobbyAutoParryAccuracy = 50, VisualiserParries = 0, SafeMode = true}}}
local _ot = false
local _ou = {VisualisersEnabled = false, VisualiserService = {}, HitEffectEnabled = false, HitEffectService = {BallEffects = {}}, VisualParts = {}}
function _ou.VisualiserService:ClearAll()
    for _ov, _ow in pairs(_ou.VisualParts) do
        if _ow and _ow.Parent then
            _ow:Destroy()
        end
    end
    _ou.VisualParts = {}
end
local _ox = {Enabled = false, Targets = {SwordModel = {Enabled = false, ModelName = ""}, SwordAnimation = {Enabled = false, AnimationName = ""}, SwordFX = {Enabled = false, FXName = ""}}, System = {SlashName = "SlashEffect", parrySuccessAllConnection = nil, parrySuccessClientConnection = nil, playParryFunc = nil, lastOtherParryTimestamp = 0, OriginalEquipSwordTo = nil, functions = {}}}
local _oy = {NoRenderEnabled = false, HideServerRendering = false} do
    local _oz = {}
    _bs.Apex = _oz
    local _oA = _bu.LocalPlayer
    local _oB = game:GetService("HttpService")
    local _oC = _bw
    local _oD = Vector2.new
    local _oE = {Name = "APEX", Folder = "Apex", OldFolder = "InvisReborn", LoadstringUrl = "", GameIdFallback = 4777817887, MainPlaceId = 13772394625, DefaultWindow = Vector2.new(700, 560), MinWindow = Vector2.new(400, 300), Accent = Color3.fromRGB(0, 196, 255), Surface = Color3.fromRGB(4, 11, 19), Row = Color3.fromRGB(9, 25, 39), Hover = Color3.fromRGB(14, 51, 72), Text = Color3.fromRGB(225, 248, 255), SubText = Color3.fromRGB(125, 169, 190), Good = Color3.fromRGB(76, 230, 208), Bad = Color3.fromRGB(255, 107, 129),}
    _oz.Cfg = _oE
    local function _oF(_oG, _oH, _oI, _oJ, _oK)
        local _oL = _by:Create(_oG, TweenInfo.new(_oH, _oJ or Enum.EasingStyle.Quint, _oK or Enum.EasingDirection.Out), _oI)
        _oL:Play()
        return _oL
    end
    local function _oM(_oN)
        table.insert(_bs.Cleanups, _oN)
    end
    local function _oO()
        return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
    end
    local function _oP(_oQ)
        if type(makefolder) ~= "function" then
            return
        end
        local _oR = false
        if type(isfolder) == "function" then
            pcall(function()
                _oR = isfolder(_oQ)
            end)
        end
        if not _oR then
            pcall(makefolder, _oQ)
        end
    end
    local function _oS(_oT)
        if not _oO() then
            return nil
        end
        local _oU, _oV = pcall(function()
            if isfile(_oT) then
                return readfile(_oT)
            end
            return nil
        end)
        return _oU and _oV or nil
    end
    local function _oW(_oX, _oY)
        if not _oO() then
            return false, "file functions are unavailable"
        end
        local _oZ, _pa = pcall(writefile, _oX, _oY)
        if not _oZ then
            return false, tostring(_pa)
        end
        local _pb = true pcall(function()
            _pb = isfile(_oX)
        end)
        if not _pb then
            return false, "file was not created"
        end
        return true
    end
    local function _pc(_pd, _pe)
        pcall(function()
            _oa.new(_oE.Name, _pd, _pe or 4)
        end)
    end
    local function _pf()
        local _pg = _bB.CurrentCamera
        return _pg and _pg.ViewportSize or _oD(1280, 720)
    end
    local function _ph(_pi)
        return _pi.UserInputType == Enum.UserInputType.MouseButton1 or _pi.UserInputType == Enum.UserInputType.Touch
    end
    local function _pj(_pk)
        if _pk.UserInputType == Enum.UserInputType.Touch then
            return _oD(_pk.Position.X, _pk.Position.Y)
        end
        return _oC:GetMouseLocation()
    end
    local function _pl(_pm, _pn, _po)
        local _pp = Instance.new(_pm)
        for _pq, _pr in pairs(_pn or {}) do
            _pp[_pq] = _pr
        end
        _pp.Parent = _po
        return _pp
    end
    local function _ps(_pt, _pu)
        _pu = tonumber(_pu) or 8
        local _pv
        if _pu >= 100 then
            _pv = 999
        else
            _pv = 9
        end
        return _pl("UICorner", {CornerRadius = UDim.new(0, _pv)}, _pt)
    end
    local function _pw(_px, _py)
        local _pz = Instance.new("ScreenGui")
        _pz.Name = _px _pz.ResetOnSpawn = false _pz.IgnoreGuiInset = true _pz.ZIndexBehavior = Enum.ZIndexBehavior.Sibling _pz.DisplayOrder = _py or 2147483647 pcall(function()
            _pz.AutoLocalize = false
        end)
        pcall(_bs.ProtectGui, _pz)
        _h(_pz)
        table.insert(_bs.Guis, _pz)
        return _pz
    end
    local _pA = {}
    local function _pB(_pC, _pD)
        local _pE = _pl("UIStroke", {Color = Color3.new(1, 1, 1), Thickness = _pD or 1.6, Transparency = 0.15, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,}, _pC)
        local _pF = _pl("UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, _oE.Accent), ColorSequenceKeypoint.new(0.35, Color3.fromRGB(0, 128, 255)), ColorSequenceKeypoint.new(0.7, Color3.fromRGB(135, 245, 255)), ColorSequenceKeypoint.new(1, _oE.Accent),}),}, _pE)
        _pA[_pF] = true
        return _pE
    end
    _bs:Track(_bx.RenderStepped:Connect(function(_pG)
        for _pH in pairs(_pA) do
            if _pH.Parent then
                _pH.Rotation = (_pH.Rotation + _pG * 70) % 360
            else
                _pA[_pH] = nil
            end
        end
    end))
    local function _pI(_pJ)
        local _pK = _pl("UIScale", {Scale = 0.88}, _pJ)
        _oF(_pK, 0.38, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    end
    local function _pL(_pM)
        _pM.ClipsDescendants = true _pM.AutoButtonColor = false _pM:SetAttribute("Base", _pM.BackgroundColor3)
        local _pN = _pl("UIScale", {Scale = 1}, _pM)
        _pM.MouseEnter:Connect(function()
            _oF(_pM, 0.12, {BackgroundColor3 = _pM:GetAttribute("Base"):Lerp(Color3.new(1, 1, 1), 0.12)})
        end)
        _pM.MouseLeave:Connect(function()
            _oF(_pM, 0.18, {BackgroundColor3 = _pM:GetAttribute("Base")})
            _oF(_pN, 0.12, {Scale = 1})
        end)
        _pM.InputBegan:Connect(function(_pO)
            if not _ph(_pO) then
                return
            end
            _oF(_pN, 0.08, {Scale = 0.97})
            local _pP = _pj(_pO) - _pM.AbsolutePosition
            local _pQ = math.max(_pM.AbsoluteSize.X, _pM.AbsoluteSize.Y) * 2.4
            local _pR = _pl("Frame", {AnchorPoint = _oD(0.5, 0.5), Position = UDim2.fromOffset(_pP.X, _pP.Y), Size = UDim2.fromOffset(0, 0), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.78, BorderSizePixel = 0, Active = false, ZIndex = _pM.ZIndex + 1,}, _pM)
            _ps(_pR, 999)
            _oF(_pR, 0.5, {Size = UDim2.fromOffset(_pQ, _pQ), BackgroundTransparency = 1})
            task.delay(0.55, function()
                _pR:Destroy()
            end)
        end)
        _pM.InputEnded:Connect(function(_pS)
            if _ph(_pS) then
                _oF(_pN, 0.12, {Scale = 1})
            end
        end)
    end
    local function _pT(_pU, _pV)
        _pU:SetAttribute("Base", _pV)
        _oF(_pU, 0.15, {BackgroundColor3 = _pV})
    end
    local function _pW(_pX, _pY, _pZ)
        _pZ = _pZ or {}
        local _qa = _pl("TextButton", {Text = _pY, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = _oE.Text, BackgroundColor3 = _pZ.Color or _oE.Row, BorderSizePixel = 0, Size = _pZ.Size or UDim2.new(1, 0, 0, 34), Position = _pZ.Position or UDim2.new(), AnchorPoint = _pZ.AnchorPoint or _oD(0, 0), ZIndex = _pZ.ZIndex or 2, LayoutOrder = _pZ.LayoutOrder or 0,}, _pX)
        _ps(_qa, 8)
        _pL(_qa)
        return _qa
    end
    local function _qb(_qc, _qd, _qe)
        _qd.InputBegan:Connect(function(_qf)
            if not _ph(_qf) then
                return
            end
            local _qg = _pj(_qf)
            local _qh = _qc.Position
            local _qi = false
            local _qj, _qk _qj = _oC.InputChanged:Connect(function(_ql)
                if _ql.UserInputType == Enum.UserInputType.MouseMovement or _ql == _qf then
                    local _qm = _pj(_ql) - _qg
                    if _qm.Magnitude > 4 then
                        _qi = true
                    end
                    if _qi then
                        _qc.Position = UDim2.new(_qh.X.Scale, _qh.X.Offset + _qm.X, _qh.Y.Scale, _qh.Y.Offset + _qm.Y)
                    end
                end
            end)
            _qk = _oC.InputEnded:Connect(function(_qn)
                if _qn == _qf or (_qf.UserInputType == Enum.UserInputType.MouseButton1 and _qn.UserInputType == Enum.UserInputType.MouseButton1) then
                    _qj:Disconnect()
                    _qk:Disconnect()
                    if _qi then
                        local _qo = _pf()
                        local _qp, _qq = _qc.AbsolutePosition, _qc.AbsoluteSize
                        local _qr = math.clamp(_qp.X, - _qq.X + 40, _qo.X - 40)
                        local _qs = math.clamp(_qp.Y, 0, _qo.Y - 40)
                        if _qr ~= _qp.X or _qs ~= _qp.Y then
                            local _qt = _qc.Position _qc.Position = UDim2.new(_qt.X.Scale, _qt.X.Offset + (_qr - _qp.X), _qt.Y.Scale, _qt.Y.Offset + (_qs - _qp.Y))
                        end
                    elseif _qe then
                        _qe()
                    end
                end
            end)
        end)
    end
    function _oz.GetDevice()
        local _qu, _qv, _qw, _qx = _oC.TouchEnabled, _oC.KeyboardEnabled, _oC.MouseEnabled, _oC.GamepadEnabled
        local _qy = {}
        if _qu and not (_qv and _qw) then
            _qy.Kind = "phone" _qy.Label = "Phone / Tablet" _qy.Controls = "Touch: thumbstick moves, the fly pad gives UP / DOWN" _qy.IconName = "smartphone"
        elseif not _qu and not _qv and not _qw and _qx then
            _qy.Kind = "controller" _qy.Label = "Controller" _qy.Controls = "Gamepad: left stick moves, fly UP / DOWN on the fly pad" _qy.IconName = "gauge"
        else
            _qy.Kind = "computer" _qy.Label = "Computer" _qy.Controls = "Keyboard + mouse: WASD, Space = up, Left Ctrl = down" _qy.IconName = "monitor"
        end
        _qy.Icon = _bs.Lucide["lucide-" .. _qy.IconName] _qy.Viewport = _pf()
        return _qy
    end
    function _oz.BuildDeviceSection(_qz)
        local _qA = _oz.GetDevice()
        local _qB = _qz:AddSection({Name = "Device", Icon = _qA.IconName})
        _qB:AddLabel(string.format("%s  |  %s  |  screen %.0f x %.0f", _qA.Label, _qA.Controls, _qA.Viewport.X, _qA.Viewport.Y), _qA.Label)
        return _qB
    end
    local _qC = {Hover = {}, Bound = {}, Watched = {}, Conns = {}, Shapes = {}, Enabled = false, Started = false, Hidden = false, Current = nil, Locked = nil,}
    _oz.Cursor = _qC
    local _qD = {ns = 5, ew = 5, nwse = 5, nesw = 5, ibeam = 3, hand = 2}
    local _qE = {ibeam = {{_oD(16, 7), _oD(16, 25)}, {_oD(11, 7), _oD(21, 7)}, {_oD(11, 25), _oD(21, 25)}}, ns = {{_oD(16, 6), _oD(16, 26)}, {_oD(16, 6), _oD(11, 11)}, {_oD(16, 6), _oD(21, 11)}, {_oD(16, 26), _oD(11, 21)}, {_oD(16, 26), _oD(21, 21)}}, ew = {{_oD(6, 16), _oD(26, 16)}, {_oD(6, 16), _oD(11, 11)}, {_oD(6, 16), _oD(11, 21)}, {_oD(26, 16), _oD(21, 11)}, {_oD(26, 16), _oD(21, 21)}}, nwse = {{_oD(8, 8), _oD(24, 24)}, {_oD(8, 8), _oD(8, 15)}, {_oD(8, 8), _oD(15, 8)}, {_oD(24, 24), _oD(24, 17)}, {_oD(24, 24), _oD(17, 24)}}, nesw = {{_oD(24, 8), _oD(8, 24)}, {_oD(24, 8), _oD(24, 15)}, {_oD(24, 8), _oD(17, 8)}, {_oD(8, 24), _oD(8, 17)}, {_oD(8, 24), _oD(15, 24)}},}
    local function _qF(_qG, _qH, _qI, _qJ, _qK, _qL)
        local _qM = _qI - _qH
        local _qN = _qM.Magnitude
        if _qN < 0.5 then
            return
        end
        local _qO = (_qH + _qI) / 2 _pl("Frame", {AnchorPoint = _oD(0.5, 0.5), Position = UDim2.fromOffset(_qO.X, _qO.Y), Size = UDim2.fromOffset(_qJ, _qN + _qJ), Rotation = math.deg(math.atan2(_qM.X, - _qM.Y)), BackgroundColor3 = _qK, BorderSizePixel = 0, Active = false, ZIndex = _qL,}, _qG)
    end
    function _qC.Build()
        if _qC.Gui then
            return
        end
        local _qP = _pw("ApexCursor", 2147483647)
        local _qQ = _pl("Frame", {Name = "Holder", BackgroundTransparency = 1, Size = UDim2.fromOffset(32, 32), Visible = false, Active = false,}, _qP)
        for _qR, _qS in pairs(_qE) do
            local _qT = _pl("Frame", {Name = _qR, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Visible = false, Active = false}, _qQ)
            for _qU, _qV in ipairs(_qS) do
                _qF(_qT, _qV[1], _qV[2], 5, Color3.new(0, 0, 0), 1)
            end
            for _qW, _qX in ipairs(_qS) do
                _qF(_qT, _qX[1], _qX[2], 2.5, Color3.new(1, 1, 1), 2)
            end
            _qC.Shapes[_qR] = {Frame = _qT, Hot = _oD(16, 16)}
        end
        local _qY = _pl("Frame", {Name = "hand", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Visible = false, Active = false}, _qQ)
        local _qZ = _pl("Frame", {Position = UDim2.fromOffset(5, 14), Size = UDim2.fromOffset(19, 13), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Active = false, ZIndex = 1,}, _qY)
        _ps(_qZ, 5)
        _pl("UIStroke", {Color = Color3.new(0, 0, 0), Thickness = 1.5}, _qZ)
        local _ra = _pl("Frame", {Position = UDim2.fromOffset(9, 3), Size = UDim2.fromOffset(5, 15), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Active = false, ZIndex = 2,}, _qY)
        _ps(_ra, 3)
        _pl("UIStroke", {Color = Color3.new(0, 0, 0), Thickness = 1.5}, _ra)
        _qC.Shapes.hand = {Frame = _qY, Hot = _oD(11, 3)}
        _qC.Gui, _qC.Holder = _qP, _qQ
    end
    local function _rb(_rc)
        local _rd = _rc
        while _rd and _rd ~= game do
            if _rd:IsA("GuiObject") then
                if not _rd.Visible then
                    return false
                end
            elseif _rd:IsA("ScreenGui") then
                return _rd.Enabled
            end
            _rd = _rd.Parent
        end
        return _rc.Parent ~= nil
    end
    local function _re()
        if _qC.Locked then
            return _qC.Locked
        end
        local _rf, _rg = nil, 0
        for _rh, _ri in pairs(_qC.Hover) do
            if _rb(_rh) then
                local _rj = _qD[_ri] or 1
                if _rj > _rg then
                    _rf, _rg = _ri, _rj
                end
            else
                _qC.Hover[_rh] = nil
            end
        end
        return _rf
    end
    local function _rk(_rl)
        _qC.Current = _rl
        for _rm, _rn in pairs(_qC.Shapes) do
            if _rn and _rn.Frame then
                _rn.Frame.Visible = false
            end
        end
        if _qC.Holder then
            _qC.Holder.Visible = false
        end
        if _oC.MouseEnabled then
            pcall(function()
                _oC.MouseIconEnabled = true
            end)
        end
        _qC.Hidden = false
    end
    function _qC.Bind(_ro, _rp)
        if _qC.Bound[_ro] then
            return
        end
        _qC.Bound[_ro] = true
        local _rq = _ro.MouseEnter:Connect(function()
            _qC.Hover[_ro] = _rp
        end)
        local _rr = _ro.MouseLeave:Connect(function()
            _qC.Hover[_ro] = nil
        end)
        local _rs _rs = _ro.Destroying:Connect(function()
            _qC.Hover[_ro] = nil _qC.Bound[_ro] = nil _rq:Disconnect()
            _rr:Disconnect()
            _rs:Disconnect()
        end)
        table.insert(_qC.Conns, _rq)
        table.insert(_qC.Conns, _rr)
    end
    local function _rt(_ru)
        if not _ru.Parent or _ru:GetAttribute("ApexNoCursor") then
            return
        end
        if _ru:IsA("TextBox") then
            _qC.Bind(_ru, "ibeam")
        elseif _ru:IsA("TextButton") or _ru:IsA("ImageButton") then
            _qC.Bind(_ru, "hand")
        end
    end
    function _qC.Watch(_rv)
        if not _qC.Started or _qC.Watched[_rv] then
            return
        end
        _qC.Watched[_rv] = true
        for _rw, _rx in ipairs(_rv:GetDescendants()) do
            _rt(_rx)
        end
        table.insert(_qC.Conns, _rv.DescendantAdded:Connect(function(_ry)
            task.defer(_rt, _ry)
        end))
    end
    function _qC.Start()
        if _qC.Started or not _qC.Enabled then
            return
        end
        _qC.Build()
        _qC.Started = true _qC.Conn = _bx.RenderStepped:Connect(function()
            local _rz = _re()
            _rk(_rz)
            if _rz then
                local _rA = _oC:GetMouseLocation()
                local _rB = _qC.Shapes[_rz].Hot _qC.Holder.Position = UDim2.fromOffset(_rA.X - _rB.X, _rA.Y - _rB.Y)
            end
        end)
        _bs:Track(_qC.Conn)
        _oM(function()
            _qC.Stop()
        end)
    end
    function _qC.Stop()
        if _qC.Conn then
            _qC.Conn:Disconnect()
            _qC.Conn = nil
        end
        for _rC, _rD in ipairs(_qC.Conns) do
            pcall(function()
                _rD:Disconnect()
            end)
        end
        table.clear(_qC.Conns)
        table.clear(_qC.Hover)
        table.clear(_qC.Bound)
        table.clear(_qC.Watched)
        _qC.Locked = nil
        if _qC.Holder then
            _rk(nil)
        end
        if _qC.Gui then
            _qC.Gui:Destroy()
            _qC.Gui, _qC.Holder = nil, nil table.clear(_qC.Shapes)
        end
        _qC.Started = false _qC.Current = nil
    end
    function _qC.SetEnabled(_rE)
        _qC.Enabled = false _qC.Stop()
        if _oC.MouseEnabled then
            pcall(function()
                _oC.MouseIconEnabled = true
            end)
        end
    end
    local _rF, _rG, _rH = 12, 16, 6
    local _rI = {{name = "E", dx = 1, dy = 0, kind = "ew", anchor = _oD(1, 0), pos = UDim2.new(1, 0, 0, _rF), size = UDim2.new(0, _rH, 1, - (_rF + _rG))}, {name = "W", dx = - 1, dy = 0, kind = "ew", anchor = _oD(0, 0), pos = UDim2.new(0, 0, 0, _rF), size = UDim2.new(0, _rH, 1, - (_rF + _rG))}, {name = "N", dx = 0, dy = - 1, kind = "ns", anchor = _oD(0, 0), pos = UDim2.new(0, _rF, 0, 0), size = UDim2.new(1, - (2 * _rF), 0, 4)}, {name = "S", dx = 0, dy = 1, kind = "ns", anchor = _oD(0, 1), pos = UDim2.new(0, _rG, 1, 0), size = UDim2.new(1, - (2 * _rG), 0, _rH)}, {name = "NE", dx = 1, dy = - 1, kind = "nesw", anchor = _oD(1, 0), pos = UDim2.new(1, 0, 0, 0), size = UDim2.fromOffset(_rF, _rF)}, {name = "NW", dx = - 1, dy = - 1, kind = "nwse", anchor = _oD(0, 0), pos = UDim2.new(0, 0, 0, 0), size = UDim2.fromOffset(_rF, _rF)}, {name = "SE", dx = 1, dy = 1, kind = "nwse", anchor = _oD(1, 1), pos = UDim2.new(1, 0, 1, 0), size = UDim2.fromOffset(_rG, _rG)}, {name = "SW", dx = - 1, dy = 1, kind = "nesw", anchor = _oD(0, 1), pos = UDim2.new(0, 0, 1, 0), size = UDim2.fromOffset(_rG, _rG)},}
    function _oz.MakeResizable(_rJ, _rK)
        _rK = _rK or {}
        local _rL = _rK.MinSize or _oE.MinWindow
        local _rM, _rN, _rO = {}, {}, {}
        local _rP = nil
        local _rQ, _rR = nil, nil
        local _rS = true
        for _rT, _rU in ipairs(_rJ:GetChildren()) do
            if _rU:IsA("UIAspectRatioConstraint") then
                table.insert(_rO, {obj = _rU, prop = "Enabled", old = _rU.Enabled})
                _rU.Enabled = false
            elseif _rU:IsA("UISizeConstraint") then
                table.insert(_rO, {obj = _rU, prop = "MinSize", old = _rU.MinSize})
                table.insert(_rO, {obj = _rU, prop = "MaxSize", old = _rU.MaxSize})
                _rU.MinSize = _rL _rU.MaxSize = _oD(100000, 100000)
            end
        end
        local function _rV(_rW)
            local _rX = _rP
            if not _rX then
                return
            end
            local _rY = _rW - _rX.start
            local _rZ = _pf()
            local _sa = (_rK.MaxSize and _rK.MaxSize.X) or (_rZ.X - 8)
            local _sb = (_rK.MaxSize and _rK.MaxSize.Y) or (_rZ.Y - 8)
            local _sc = math.clamp(_rX.absSize.X + _rY.X * _rX.def.dx, _rL.X, math.max(_rL.X, _sa))
            local _sd = math.clamp(_rX.absSize.Y + _rY.Y * _rX.def.dy, _rL.Y, math.max(_rL.Y, _sb))
            local _se, _sf = _sc - _rX.absSize.X, _sd - _rX.absSize.Y
            local _sg, _sh = _rJ.AnchorPoint.X, _rJ.AnchorPoint.Y
            local _si = _rX.def.dx == 1 and _sg * _se or (_rX.def.dx == - 1 and (_sg - 1) * _se or 0)
            local _sj = _rX.def.dy == 1 and _sh * _sf or (_rX.def.dy == - 1 and (_sh - 1) * _sf or 0)
            _rJ.Size = UDim2.fromOffset(_sc / _rX.sfx, _sd / _rX.sfy)
            _rJ.Position = UDim2.new(_rX.pos.X.Scale, _rX.pos.X.Offset + _si / _rX.sfx, _rX.pos.Y.Scale, _rX.pos.Y.Offset + _sj / _rX.sfy)
        end
        local function _sk(_sl, _sm, _sn)
            if not _rS or not _rJ.Visible then
                return
            end
            local _so = _rJ.AbsoluteSize
            local _sp = _rJ.Size
            local _sq = (_sp.X.Scale == 0 and _sp.X.Offset > 0) and _so.X / _sp.X.Offset or 1
            local _sr = (_sp.Y.Scale == 0 and _sp.Y.Offset > 0) and _so.Y / _sp.Y.Offset or 1
            if _sq <= 0 then
                _sq = 1
            end
            if _sr <= 0 then
                _sr = 1
            end
            _rP = {handle = _sm, def = _sl, input = _sn, start = _pj(_sn), absSize = _so, pos = _rJ.Position, sfx = _sq, sfy = _sr}
            _qC.Locked = _sl.kind _oF(_sm, 0.08, {BackgroundTransparency = 0.3})
            local _ss, _st _ss = _oC.InputChanged:Connect(function(_su)
                if _rP and (_su.UserInputType == Enum.UserInputType.MouseMovement or _su == _rP.input) then
                    _rV(_pj(_su))
                end
            end)
            _st = _oC.InputEnded:Connect(function(_sv)
                if _rP and (_sv == _rP.input or (_rP.input.UserInputType == Enum.UserInputType.MouseButton1 and _sv.UserInputType == Enum.UserInputType.MouseButton1)) then
                    _ss:Disconnect()
                    _st:Disconnect()
                    _rQ, _rR = nil, nil
                    local _sw = _rP.handle _rP = nil _qC.Locked = nil _oF(_sw, 0.2, {BackgroundTransparency = 1})
                    if _rK.OnResizeEnd then
                        pcall(_rK.OnResizeEnd, _rJ.AbsoluteSize)
                    end
                end
            end)
            _rQ, _rR = _ss, _st
        end
        for _sx, _sy in ipairs(_rI) do
            local _sz = _pl("TextButton", {Name = "ApexResize" .. _sy.name, Text = "", AutoButtonColor = false, BackgroundColor3 = _oE.Accent, BackgroundTransparency = 1, BorderSizePixel = 0, AnchorPoint = _sy.anchor, Position = _sy.pos, Size = _sy.size, ZIndex = 1000, Active = true,}, nil)
            _sz:SetAttribute("ApexNoCursor", true)
            _sz.Parent = _rJ _qC.Bind(_sz, _sy.kind)
            table.insert(_rM, _sz)
            table.insert(_rN, _sz.MouseEnter:Connect(function()
                _oF(_sz, 0.12, {BackgroundTransparency = 0.55})
            end))
            table.insert(_rN, _sz.MouseLeave:Connect(function()
                if not (_rP and _rP.handle == _sz) then
                    _oF(_sz, 0.18, {BackgroundTransparency = 1})
                end
            end))
            table.insert(_rN, _sz.InputBegan:Connect(function(_sA)
                if _rS and _rJ.Visible and _ph(_sA) and not _rP then
                    _sk(_sy, _sz, _sA)
                end
            end))
        end
        local _sB = _pl("Frame", {Name = "ApexGrip", BackgroundTransparency = 1, AnchorPoint = _oD(1, 1), Position = UDim2.new(1, - 3, 1, - 3), Size = UDim2.fromOffset(12, 12), Active = false, ZIndex = 999,}, nil)
        _sB:SetAttribute("ApexNoCursor", true)
        for _sC, _sD in ipairs({_oD(10, 10), _oD(5, 10), _oD(10, 5)}) do
            local _sE = _pl("Frame", {Position = UDim2.fromOffset(_sD.X - 1, _sD.Y - 1), Size = UDim2.fromOffset(2, 2), BackgroundColor3 = _oE.SubText, BackgroundTransparency = 0.35, BorderSizePixel = 0, Active = false, ZIndex = 999,}, _sB)
            _ps(_sE, 1)
        end
        _sB.Parent = _rJ
        local function _sF()
            local _sG = _pf()
            local _sH = _rJ.AbsoluteSize
            local _sI = _rJ.Size
            local _sJ = (_sI.X.Scale == 0 and _sI.X.Offset > 0) and _sH.X / _sI.X.Offset or 1
            local _sK = (_sI.Y.Scale == 0 and _sI.Y.Offset > 0) and _sH.Y / _sI.Y.Offset or 1
            local _sL, _sM = math.min(_sH.X, _sG.X - 8), math.min(_sH.Y, _sG.Y - 8)
            if _sL ~= _sH.X or _sM ~= _sH.Y then
                _rJ.Size = UDim2.fromOffset(_sL / math.max(_sJ, 0.01), _sM / math.max(_sK, 0.01))
            end
        end
        local _sN = _bB.CurrentCamera
        if _sN then
            table.insert(_rN, _sN:GetPropertyChangedSignal("ViewportSize"):Connect(_sF))
        end
        local _sO = {}
        function _sO.SetVisible(_sP)
            _rS = _sP == true
            if not _rS then
                if _rQ then
                    pcall(function()
                        _rQ:Disconnect()
                    end)
                end
                if _rR then
                    pcall(function()
                        _rR:Disconnect()
                    end)
                end
                _rQ, _rR = nil, nil _rP = nil _qC.Locked = nil
            end
            for _sQ, _sR in ipairs(_rM) do
                if _sR and _sR.Parent then
                    _sR.Visible = _rS _sR.Active = _rS
                end
            end
            if _sB and _sB.Parent then
                _sB.Visible = _rS
            end
        end
        function _sO.Destroy()
            if _rQ then
                pcall(function()
                    _rQ:Disconnect()
                end)
            end
            if _rR then
                pcall(function()
                    _rR:Disconnect()
                end)
            end
            _rQ, _rR = nil, nil _rP = nil
            for _sS, _sT in ipairs(_rN) do
                pcall(function()
                    _sT:Disconnect()
                end)
            end
            for _sU, _sV in ipairs(_rM) do
                pcall(function()
                    _sV:Destroy()
                end)
            end
            pcall(function()
                _sB:Destroy()
            end)
            for _sW, _sX in ipairs(_rO) do
                pcall(function()
                    _sX.obj[_sX.prop] = _sX.old
                end)
            end
            _qC.Locked = nil
        end
        _sO.Fit = _sF
        return _sO
    end
    function _oz.GetMainGui()
        if _oz.MainGui and _oz.MainGui.Parent then
            return _oz.MainGui
        end
        local _sY = _oA:FindFirstChildOfClass("PlayerGui")
        for _sZ, _ta in ipairs({_bA, _sY}) do
            if _ta then
                local _tb = _ta:FindFirstChild("ApexEasternUI", true)
                if _tb and _tb:IsA("ScreenGui") then
                    _oz.MainGui = _tb
                    return _tb
                end
            end
        end
        return nil
    end
    function _oz.ToggleWindow()
        local _tc = _oz.GetMainGui()
        if _tc then
            _tc.Enabled = not _tc.Enabled
            if _oz.Orb then
                _oz.Orb.Visible = not _tc.Enabled
            end
        else
            _pc("Window not found (native UI uses its own key).", 3)
        end
    end
    local function _td()
        return _oE.Folder .. "/window_" .. _oz.GetDevice().Kind .. ".txt"
    end
    local function _te(_tf, _tg)
        for _th, _ti in ipairs(_tf:GetDescendants()) do
            if _ti:IsA("Frame") and _ti.Name == "WindowMount" then
                return _ti, "xexro-window-mount"
            end
        end
        local _tj, _tk
        for _tl, _tm in ipairs(_tf:GetDescendants()) do
            if _tm:IsA("Frame") or _tm:IsA("CanvasGroup") then
                local _tn = _tm.Size
                if _tn.X.Scale == 0 and _tn.Y.Scale == 0 and math.abs(_tn.X.Offset - _tg.X) < 1 and math.abs(_tn.Y.Offset - _tg.Y) < 1 then
                    local _to, _tp = 0, _tm
                    while _tp and _tp ~= _tf do
                        _to += 1 _tp = _tp.Parent
                    end
                    if not _tk or _to < _tk then
                        _tj, _tk = _tm, _to
                    end
                end
            end
        end
        if _tj then
            return _tj, "exact-fallback"
        end
        local _tq
        for _tr, _ts in ipairs(_tf:GetDescendants()) do
            if _ts:IsA("Frame") or _ts:IsA("CanvasGroup") then
                local _tt = _ts.AbsoluteSize
                local _tu = math.abs(_tt.X - _tg.X) + math.abs(_tt.Y - _tg.Y)
                if _tu < (_tg.X + _tg.Y) * 0.2 and (not _tq or _tu < _tq) then
                    _tj, _tq = _ts, _tu
                end
            end
        end
        return _tj, _tj and "approximate-fallback" or nil
    end
    local function _tv(_tw)
        local _tx = {}
        for _ty, _tz in ipairs(_tw:GetDescendants()) do
            if _tz:IsA("GuiObject") and not _tz:GetAttribute("ApexNoCursor") then
                _tx[_tz] = _tz.AbsoluteSize
            end
        end
        return _tx
    end
    function _oz.SaveWindowSize(_tA)
        _oP(_oE.Folder)
        local _tB = _tA.Size
        local _tC = _tB.X.Scale == 0 and _tB.X.Offset or _tA.AbsoluteSize.X
        local _tD = _tB.Y.Scale == 0 and _tB.Y.Offset or _tA.AbsoluteSize.Y _oW(_td(), string.format("%d,%d", math.floor(_tC + 0.5), math.floor(_tD + 0.5)))
    end
    function _oz.ResetWindowSize()
        local _tE = _oz.MainFrame
        if not _tE or not _tE.Parent then
            _pc("Window frame not attached.", 3)
            return
        end
        local _tF = _pf()
        local _tG = math.min(_oE.DefaultWindow.X, _tF.X - 24)
        local _tH = math.min(_oE.DefaultWindow.Y, _tF.Y - 24)
        _oF(_tE, 0.25, {Size = UDim2.fromOffset(_tG, _tH)})
        task.delay(0.3, function()
            _oz.SaveWindowSize(_tE)
        end)
        _pc("Window size reset.", 3)
    end
    function _oz.AttachWindow()
        task.spawn(function()
            _qC.Start()
            local _tI
            for _tJ = 1, 100 do
                _tI = _oz.GetMainGui()
                if _tI then
                    break
                end
                task.wait(0.1)
            end
            if not _tI then
                return
            end
            _qC.Watch(_tI)
            local _tK, _tL = _te(_tI, _oE.DefaultWindow)
            if not _tK then
                warn("[Apex] main window frame not found; resize is unavailable")
                _pc("Resize unavailable: window frame not found.", 5)
                return
            end
            local _tM, _tN = _tK.AbsoluteSize, 0
            for _tO = 1, 60 do
                task.wait(0.1)
                local _tP = _tK.AbsoluteSize
                if(_tP - _tM).Magnitude < 0.5 then
                    _tN += 1
                    if _tN >= 4 then
                        break
                    end
                else
                    _tN = 0
                end
                _tM = _tP
            end
            local _tQ = _tv(_tK)
            local _tR = _tK.Size _tK.Size = _tR + UDim2.fromOffset(48, 32)
            _bx.RenderStepped:Wait()
            _bx.RenderStepped:Wait()
            local _tS = 0
            for _tT, _tU in pairs(_tQ) do
                if _tT.Parent and (_tT.AbsoluteSize - _tU).Magnitude > 1 then
                    _tS += 1
                end
            end
            _tK.Size = _tR _bx.RenderStepped:Wait()
            if _tS < 4 then
                warn(string.format("[Apex] reflow probe failed (%d children followed, frame match: %s); resize disabled", _tS, tostring(_tL)))
                _pc("Resize unavailable: this UI skin does not reflow.", 6)
                return
            end
            _oz.MainFrame = _tK
            local _tV = _oS(_td())
            local _tW, _tX = tostring(_tV or ""):match("^(%d+),(%d+)$")
            local _tY = _pf()
            local _tZ = tonumber(_tW) or math.min(_oE.DefaultWindow.X, _tY.X - 24)
            local _ua = tonumber(_tX) or math.min(_oE.DefaultWindow.Y, _tY.Y - 24)
            _tZ = math.clamp(_tZ, _oE.MinWindow.X, math.max(_oE.MinWindow.X, _tY.X - 8))
            _ua = math.clamp(_ua, _oE.MinWindow.Y, math.max(_oE.MinWindow.Y, _tY.Y - 8))
            _tK.Size = UDim2.fromOffset(_tZ, _ua)
            _oz.Resizer = _oz.MakeResizable(_tK, {MinSize = _oE.MinWindow, OnResizeEnd = function(_ub)
                _oz.SaveWindowSize(_tK)
                if _oz.EasternWindowResizeCallback then
                    pcall(_oz.EasternWindowResizeCallback, _ub)
                end
            end,})
            local function _uc()
                if not _oz.Resizer then
                    return
                end
                local _ud = _tK.AbsoluteSize
                local _ue = _tK.Visible and _ud.X >= 280 and _ud.Y >= 140 _oz.Resizer.SetVisible(_ue)
            end
            local _uf = _tK:GetPropertyChangedSignal("AbsoluteSize"):Connect(_uc)
            local _ug = _tK:GetPropertyChangedSignal("Visible"):Connect(_uc)
            _bs:Track(_uf)
            _bs:Track(_ug)
            _uc()
            _oM(function()
                pcall(function()
                    _uf:Disconnect()
                end)
                pcall(function()
                    _ug:Disconnect()
                end)
            end)
            _oM(function()
                if _oz.Resizer then
                    _oz.Resizer.Destroy()
                    _oz.Resizer = nil
                end
            end)
        end)
    end
    function _oz.BuildOrb()
        if _oz.OrbGui then
            return
        end
        local _uh = _oz.GetDevice()
        local _ui = _pw("ApexOrb", 2147483646)
        _oz.OrbGui = _ui
        local _uj = _pl("ImageButton", {Name = "Orb", AutoButtonColor = false, Image = "", BackgroundColor3 = _oE.Surface, BorderSizePixel = 0, Size = UDim2.fromOffset(48, 48), Position = UDim2.new(0, 14, 0.5, - 24), Visible = _uh.Kind ~= "computer",}, _ui)
        _ps(_uj, 24)
        _pB(_uj)
        local _uk = _pl("UIScale", {Scale = 1}, _uj)
        _pl("ImageLabel", {BackgroundTransparency = 1, AnchorPoint = _oD(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(24, 24), Image = _uh.Icon or "", ImageColor3 = _oE.Accent, Active = false,}, _uj)
        _qb(_uj, _uj, function()
            _oz.ToggleWindow()
        end)
        _oz.Orb = _uj task.spawn(function()
            while _uj.Parent do
                _oF(_uk, 1.2, {Scale = 1.07}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                task.wait(1.2)
                if not _uj.Parent then
                    break
                end
                _oF(_uk, 1.2, {Scale = 1}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                task.wait(1.2)
            end
        end)
        _qC.Watch(_ui)
    end
    function _oz.SetOrbVisible(_ul)
        if _oz.Orb then
            _oz.Orb.Visible = _ul and true or false
        end
    end
    function _oz.MigrateOldSaves()
        if not _oO() then
            return
        end
        pcall(function()
            _oP(_oE.Folder)
            for _um, _un in ipairs({"auto.json", "auto_enabled.txt", "unlockall.json"}) do
                local _uo, _up = _oE.OldFolder .. "/" .. _un, _oE.Folder .. "/" .. _un
                if isfile(_uo) and not isfile(_up) then
                    _oW(_up, readfile(_uo))
                end
            end
        end)
    end
    local _uq = {Speed = {Enabled = false, Value = 50}, Jump = {Enabled = false, Value = 100, AutoEnabled = false, AutoKey = Enum.KeyCode.J, UIEnabled = true, NextAutoJumpAt = 0,}, Fly = {Enabled = false, Speed = 80, Key = Enum.KeyCode.G, Up = false, Down = false, PadEnabled = _oC.TouchEnabled and not _oC.MouseEnabled}, OrigSpeed = setmetatable({}, {__mode = "k"}), OrigJump = setmetatable({}, {__mode = "k"}), Syncing = false,}
    _oz.Move = _uq
    local function _ur()
        local _us = _oA.Character
        if not _us then
            return nil
        end
        local _ut = _us:FindFirstChildOfClass("Humanoid")
        local _uu = _us:FindFirstChild("HumanoidRootPart")
        if not _ut or not _uu or _ut.Health <= 0 then
            return nil
        end
        return _us, _ut, _uu
    end
    local _uv = nil
    local function _uw()
        if _uv == nil then
            _uv = false pcall(function()
                local _ux = require(_oA:WaitForChild("PlayerScripts", 3):WaitForChild("PlayerModule", 3))
                _uv = _ux:GetControls()
            end)
        end
        if _uv then
            local _uy, _uz = pcall(function()
                return _uv:GetMoveVector()
            end)
            if _uy and typeof(_uz) == "Vector3" then
                return _uz
            end
        end
        return nil
    end
    local _uA, _uB
    local function _uC()
        if _uA then
            _uA:Destroy()
            _uA = nil
        end
        if _uB then
            _uB:Destroy()
            _uB = nil
        end
        local _uD, _uE = _ur()
        if _uE then
            pcall(function()
                _uE.PlatformStand = false
            end)
        end
    end
    local function _uF(_uG, _uH)
        _uC()
        _uA = Instance.new("BodyVelocity")
        _uA.Name = _oB:GenerateGUID(false)
        _uA.MaxForce = Vector3.new(1e9, 1e9, 1e9)
        _uA.Velocity = Vector3.zero _uA.Parent = _uG _uB = Instance.new("BodyGyro")
        _uB.Name = _oB:GenerateGUID(false)
        _uB.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
        _uB.P = 9e4 _uB.CFrame = _uG.CFrame _uB.Parent = _uG _uH.PlatformStand = true
    end
    local function _uI(_uJ)
        local _uK, _uL, _uM = _ur()
        if _uL then
            if _uq.Speed.Enabled then
                if _uq.OrigSpeed[_uL] == nil then
                    _uq.OrigSpeed[_uL] = _uL.WalkSpeed
                end
                if _uL.WalkSpeed ~= _uq.Speed.Value then
                    _uL.WalkSpeed = _uq.Speed.Value
                end
            elseif _uq.OrigSpeed[_uL] ~= nil then
                _uL.WalkSpeed = _uq.OrigSpeed[_uL] _uq.OrigSpeed[_uL] = nil
            end
            if _uq.Jump.Enabled then
                if _uq.OrigJump[_uL] == nil then
                    _uq.OrigJump[_uL] = {Power = _uL.JumpPower, UsePower = _uL.UseJumpPower}
                end
                if not _uL.UseJumpPower then
                    _uL.UseJumpPower = true
                end
                if _uL.JumpPower ~= _uq.Jump.Value then
                    _uL.JumpPower = _uq.Jump.Value
                end
            elseif _uq.OrigJump[_uL] ~= nil then
                _uL.UseJumpPower = _uq.OrigJump[_uL].UsePower _uL.JumpPower = _uq.OrigJump[_uL].Power _uq.OrigJump[_uL] = nil
            end
            if _uq.Jump.AutoEnabled then
                local _uN = os.clock()
                if _uN >= (_uq.Jump.NextAutoJumpAt or 0) and _uL.FloorMaterial ~= Enum.Material.Air and _uL:GetState() ~= Enum.HumanoidStateType.Jumping and not _uL.Sit then
                    _uq.Jump.NextAutoJumpAt = _uN + 0.16 pcall(function()
                        _uL.Jump = true _uL:ChangeState(Enum.HumanoidStateType.Jumping)
                    end)
                end
            else
                _uq.Jump.NextAutoJumpAt = 0
            end
        end
        if _uq.Fly.Enabled and _uL and _uM then
            if not _uA or _uA.Parent ~= _uM then
                _uF(_uM, _uL)
            end
            local _uO = _bB.CurrentCamera
            if _uO then
                local _uP = _uw()
                local _uQ
                if _uP then
                    _uQ = _uO.CFrame:VectorToWorldSpace(Vector3.new(_uP.X, 0, _uP.Z))
                else
                    _uQ = _uL.MoveDirection
                end
                local _uR = _oC:GetFocusedTextBox() ~= nil
                local _uS = 0
                if _uq.Fly.Up or (not _uR and _oC:IsKeyDown(Enum.KeyCode.Space)) then
                    _uS += 1
                end
                if _uq.Fly.Down or (not _uR and _oC:IsKeyDown(Enum.KeyCode.LeftControl)) then
                    _uS -= 1
                end
                local _uT = _uQ + Vector3.new(0, _uS, 0)
                if _uT.Magnitude > 1 then
                    _uT = _uT.Unit
                end
                _uT = _uT * _uq.Fly.Speed
                local _uU = 1 - math.exp(- _uJ * 14)
                _uA.Velocity = _uA.Velocity:Lerp(_uT, _uU)
                local _uV = _uO.CFrame.LookVector
                local _uW = Vector3.new(_uV.X, 0, _uV.Z)
                if _uW.Magnitude > 0.05 then
                    _uB.CFrame = CFrame.lookAt(_uM.Position, _uM.Position + _uW)
                end
            end
        elseif _uA then
            _uC()
        end
    end
    function _uq.RefreshPad()
        local _uX = _oz.FlyPad
        if not _uX then
            return
        end
        _uX.Frame.Visible = _uq.Fly.PadEnabled _uX.Toggle.Text = _uq.Fly.Enabled and "FLY ON" or "FLY" _pT(_uX.Toggle, _uq.Fly.Enabled and _oE.Good or _oE.Row)
        _uX.Toggle.TextColor3 = _uq.Fly.Enabled and Color3.fromRGB(8, 20, 14) or _oE.Text
        local _uY = _uq.Fly.Enabled and 0 or 0.55 _uX.Up.BackgroundTransparency = _uY _uX.Down.BackgroundTransparency = _uY
    end
    function _uq.SetFly(_uZ, _va)
        _uq.Fly.Enabled = _uZ and true or false
        if not _uq.Fly.Enabled then
            _uq.Fly.Up, _uq.Fly.Down = false, false _uC()
        end
        if not _va and _uq.FlyWidget and type(_uq.FlyWidget.SetValue) == "function" then
            _uq.Syncing = true pcall(_uq.FlyWidget.SetValue, _uq.FlyWidget, _uq.Fly.Enabled)
            _uq.Syncing = false
        end
        _uq.RefreshPad()
    end
    function _uq.SetPadEnabled(_vb)
        _uq.Fly.PadEnabled = _vb and true or false _uq.RefreshPad()
    end
    function _uq.RefreshAutoJump()
        local _vc = _oz.AutoJumpPad
        if not _vc then
            return
        end
        _vc.Frame.Visible = _uq.Jump.UIEnabled == true _vc.Toggle.Text = _uq.Jump.AutoEnabled and "AUTO JUMP  ON" or "AUTO JUMP  OFF" _pT(_vc.Toggle, _uq.Jump.AutoEnabled and _oE.Good or _oE.Row)
        _vc.Toggle.TextColor3 = _uq.Jump.AutoEnabled and Color3.fromRGB(8, 20, 14) or _oE.Text
    end
    function _uq.SetAutoJump(_vd, _ve)
        _uq.Jump.AutoEnabled = _vd == true
        if not _uq.Jump.AutoEnabled then
            _uq.Jump.NextAutoJumpAt = 0
        end
        if not _ve and _uq.AutoJumpWidget and type(_uq.AutoJumpWidget.SetValue) == "function" then
            _uq.Syncing = true pcall(_uq.AutoJumpWidget.SetValue, _uq.AutoJumpWidget, _uq.Jump.AutoEnabled)
            _uq.Syncing = false
        end
        _uq.RefreshAutoJump()
    end
    function _uq.SetAutoJumpUI(_vf)
        _uq.Jump.UIEnabled = _vf == true _uq.RefreshAutoJump()
    end
    function _oz.BuildAutoJumpPad()
        if _oz.AutoJumpPad then
            return
        end
        local _vg = _pw("ApexAutoJumpPad", 2147483644)
        _oz.AutoJumpPadGui = _vg
        local _vh = _pl("Frame", {Name = "AutoJumpPad", BackgroundColor3 = _oE.Surface, BorderSizePixel = 0, AnchorPoint = _oD(1, 1), Position = UDim2.new(1, - 16, 1, - 178), Size = UDim2.fromOffset(148, 48), Visible = _uq.Jump.UIEnabled, Active = true,}, _vg)
        _ps(_vh, 13)
        _pB(_vh, 1.5)
        local _vi = _pl("TextButton", {Name = "Grip", Text = "APEX", Font = Enum.Font.GothamBlack, TextSize = 8, TextColor3 = _oE.SubText, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 12), Position = UDim2.fromOffset(0, 1), AutoButtonColor = false,}, _vh)
        local _vj = _pW(_vh, "AUTO JUMP  ON", {Size = UDim2.new(1, - 12, 0, 27), Position = UDim2.fromOffset(6, 17), Color = _uq.Jump.AutoEnabled and _oE.Good or _oE.Row,})
        _vj.TextSize = 11 _vj.Activated:Connect(function()
            _uq.SetAutoJump(not _uq.Jump.AutoEnabled)
        end)
        _qb(_vh, _vi)
        _oz.AutoJumpPad = {Frame = _vh, Toggle = _vj, Grip = _vi}
        _uq.RefreshAutoJump()
        _qC.Watch(_vg)
    end
    function _oz.BuildFlyPad()
        if _oz.FlyPad then
            return
        end
        local _vk = _pw("ApexFlyPad", 2147483644)
        _oz.FlyPadGui = _vk
        local _vl = _pl("Frame", {Name = "Pad", BackgroundColor3 = _oE.Surface, BorderSizePixel = 0, AnchorPoint = _oD(1, 0.5), Position = UDim2.new(1, - 12, 0.5, 0), Size = UDim2.fromOffset(68, 214), Visible = false, Active = true,}, _vk)
        _ps(_vl, 14)
        _pB(_vl)
        local _vm = _pl("TextButton", {Name = "Grip", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20)}, _vl)
        _pl("Frame", {AnchorPoint = _oD(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(26, 3), BackgroundColor3 = _oE.SubText, BackgroundTransparency = 0.4, BorderSizePixel = 0, Active = false,}, _vm)
        _qb(_vl, _vm)
        local function _vn(_vo, _vp, _vq)
            local _vr = _pW(_vl, "", {Size = UDim2.fromOffset(52, 52), Position = UDim2.new(0.5, 0, 0, _vo), AnchorPoint = _oD(0.5, 0), Color = _oE.Row})
            local _vs = _bs.Lucide[_vp]
            if _vs then
                _pl("ImageLabel", {BackgroundTransparency = 1, AnchorPoint = _oD(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(26, 26), Image = _vs, ImageColor3 = _oE.Text, Active = false, ZIndex = 3,}, _vr)
            else
                _vr.Text = _vq
            end
            return _vr
        end
        local _vt = _vn(24, "lucide-chevron-up", "UP")
        local _vu = _pW(_vl, "FLY", {Size = UDim2.fromOffset(52, 40), Position = UDim2.new(0.5, 0, 0, 82), AnchorPoint = _oD(0.5, 0), Color = _oE.Row})
        local _vv = _vn(128, "lucide-chevron-down", "DOWN")
        local _vw, _vx _vt.InputBegan:Connect(function(_vy)
            if _ph(_vy) and _uq.Fly.Enabled then
                _vw = _vy _uq.Fly.Up = true
            end
        end)
        _vv.InputBegan:Connect(function(_vz)
            if _ph(_vz) and _uq.Fly.Enabled then
                _vx = _vz _uq.Fly.Down = true
            end
        end)
        _bs:Track(_oC.InputEnded:Connect(function(_vA)
            if _vw and (_vA == _vw or (_vw.UserInputType == Enum.UserInputType.MouseButton1 and _vA.UserInputType == Enum.UserInputType.MouseButton1)) then
                _vw = nil _uq.Fly.Up = false
            end
            if _vx and (_vA == _vx or (_vx.UserInputType == Enum.UserInputType.MouseButton1 and _vA.UserInputType == Enum.UserInputType.MouseButton1)) then
                _vx = nil _uq.Fly.Down = false
            end
        end))
        _vu.Activated:Connect(function()
            _uq.SetFly(not _uq.Fly.Enabled)
        end)
        _oz.FlyPad = {Frame = _vl, Up = _vt, Down = _vv, Toggle = _vu}
        _uq.RefreshPad()
        _qC.Watch(_vk)
    end
    function _uq.Start()
        if _uq.Started then
            return
        end
        _uq.Started = true _bs:Track(_bx.Heartbeat:Connect(function(_vB)
            local _vC, _vD = pcall(_uI, _vB)
            if not _vC and not _uq.WarnedStep then
                _uq.WarnedStep = true warn("[Apex] movement step error: " .. tostring(_vD))
            end
        end))
        _bs:Track(_oC.InputBegan:Connect(function(_vE, _vF)
            if _vF or _bs.KeybindCaptureActive or _oC:GetFocusedTextBox() then
                return
            end
            if _vE.UserInputType == Enum.UserInputType.Keyboard then
                if _uq.Fly.Key ~= Enum.KeyCode.Unknown and _vE.KeyCode == _uq.Fly.Key then
                    _uq.SetFly(not _uq.Fly.Enabled)
                end
                if _uq.Jump.AutoKey ~= Enum.KeyCode.Unknown and _vE.KeyCode == _uq.Jump.AutoKey then
                    _uq.SetAutoJump(not _uq.Jump.AutoEnabled)
                end
            end
        end))
        _oM(function()
            _uC()
            _uq.SetAutoJump(false)
            if _oz.AutoJumpPadGui and _oz.AutoJumpPadGui.Parent then
                pcall(function()
                    _oz.AutoJumpPadGui:Destroy()
                end)
            end
            for _vG, _vH in pairs(_uq.OrigSpeed) do
                pcall(function()
                    _vG.WalkSpeed = _vH
                end)
            end
            for _vI, _vJ in pairs(_uq.OrigJump) do
                pcall(function()
                    _vI.UseJumpPower = _vJ.UsePower _vI.JumpPower = _vJ.Power
                end)
            end
            table.clear(_uq.OrigSpeed)
            table.clear(_uq.OrigJump)
        end)
    end
    function _oz.BuildMovementTab(_vK)
        local _vL = _oz.GetDevice()
        local _vM = _vK:AddSection({Name = "Speed", Icon = "gauge"})
        _vM:AddToggle({Name = "Speed Boost", Default = false, Callback = function(_vN)
            _uq.Speed.Enabled = _vN and true or false
        end,})
        _vM:AddSlider({Name = "Walk Speed", Min = 16, Max = 300, Round = 0, Default = _uq.Speed.Value, Callback = function(_vO)
            _uq.Speed.Value = math.clamp(tonumber(_vO) or 16, 0, 1000)
        end,})
        local _vP = _vK:AddSection({Name = "Jump", Icon = "arrow-up"})
        _vP:AddToggle({Name = "Jump Boost", Default = false, Callback = function(_vQ)
            _uq.Jump.Enabled = _vQ and true or false
        end,})
        _vP:AddSlider({Name = "Jump Power", Min = 50, Max = 500, Round = 0, Default = _uq.Jump.Value, Callback = function(_vR)
            _uq.Jump.Value = math.clamp(tonumber(_vR) or 50, 0, 2000)
        end,})
        _uq.AutoJumpWidget = _vP:AddToggle({Name = "Auto Jump", Default = _uq.Jump.AutoEnabled, Callback = function(_vS)
            if _uq.Syncing then
                return
            end
            _uq.SetAutoJump(_vS, true)
        end,})
        _vP:AddKeybind({Name = "Auto Jump Keybind", Default = _uq.Jump.AutoKey, Callback = function(_vT)
            _uq.Jump.AutoKey = _vT or Enum.KeyCode.Unknown
        end,})
        _vP:AddToggle({Name = "Auto Jump On-screen UI", Default = _uq.Jump.UIEnabled, Callback = function(_vU)
            _uq.SetAutoJumpUI(_vU)
        end,})
        local _vV = _vK:AddSection({Name = "Fly", Icon = "plane"})
        _uq.FlyWidget = _vV:AddToggle({Name = "Fly", Default = false, Callback = function(_vW)
            if _uq.Syncing then
                return
            end
            _uq.SetFly(_vW, true)
        end,})
        _vV:AddSlider({Name = "Fly Speed", Min = 10, Max = 300, Round = 0, Default = _uq.Fly.Speed, Callback = function(_vX)
            _uq.Fly.Speed = math.clamp(tonumber(_vX) or 10, 1, 1000)
        end,})
        _vV:AddKeybind({Name = "Fly Keybind", Default = _uq.Fly.Key, Callback = function(_vY)
            _uq.Fly.Key = _vY or Enum.KeyCode.Unknown
        end,})
        _vV:AddToggle({Name = "Fly Pad Buttons", Default = _uq.Fly.PadEnabled, Callback = function(_vZ)
            _uq.SetPadEnabled(_vZ)
        end,})
        _vV:AddLabel(_vL.Kind == "phone" and "Thumbstick flies along the camera direction (look up + push forward = climb). Hold UP / DOWN on the fly pad for straight vertical moves." or "WASD flies along the camera direction. Space = up, Left Ctrl = down. The keybind above toggles fly.", "How to fly")
    end
    local _wa = {}
    _oz.AutoExec = _wa
    local _wb = _oE.Folder .. "/autoexec_enabled.txt"
    local _wc = _oE.Folder .. "/bladeball_gameid.txt"
    local _wd = _oE.Folder .. "/autoexec_bootstrap.lua"
    local _we = "../autoexec/Apex_AutoExec.lua"
    local _wf = _oE.Folder .. "/loadstring_url.txt"
    local function _wg(_wh)
        return type(_wh) == "string" and _wh:match("^https://raw%.githubusercontent%.com/foreverspacexc%-blip/Apex/[A-Za-z0-9_./%-]+$") ~= nil
    end
    local function _wi()
        local _wj = _oS(_wf)
        if _wg(_wj) then
            _oE.LoadstringUrl = _wj
        end
        return _oE.LoadstringUrl
    end
    function _wa.SetLoadstringUrl(_wk)
        _wk = tostring(_wk or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if not _wg(_wk) then
            return false, "Use a raw.githubusercontent.com URL inside foreverspacexc-blip/Apex."
        end
        _oP(_oE.Folder)
        local _wl, _wm = _oW(_wf, _wk)
        if not _wl then
            return false, _wm or "Unable to save Apex URL."
        end
        _oE.LoadstringUrl = _wk
        return true, "Apex URL saved."
    end
    function _wa.InBladeBall()
        if game.PlaceId == _oE.MainPlaceId then
            return true
        end
        return _bt:FindFirstChild("ServerInfo") ~= nil and _bt:FindFirstChild("Controllers") ~= nil
    end
    function _wa.GameId()
        local _wn = tonumber(_oS(_wc) or "")
        if _wn and _wn > 0 then
            return _wn, "learned in Blade Ball"
        end
        return _oE.GameIdFallback, "fallback, unverified"
    end
    function _wa.Learn()
        if game.GameId and game.GameId > 0 and _wa.InBladeBall() then
            _oP(_oE.Folder)
            _oW(_wc, string.format("%.0f", game.GameId))
            return game.GameId
        end
        return nil
    end
    function _wa.Bootstrap()
        local _wo = _wa.GameId()
        local _wp = _wi()
        if not _wg(_wp) then
            return nil
        end
        return string.format("-- Apex auto execute (generated). Runs only inside Blade Ball (GameId %.0f).\\010if game.GameId ~= %.0f then return end\\010if not game:IsLoaded() then game.Loaded:Wait() end\\010local g = getgenv()\\010if g.ApexAutoExecJob == game.JobId then return end\\010g.ApexAutoExecJob = game.JobId\\010loadstring(game:HttpGet(%q))()\\010", _wo, _wo, _wp)
    end
    function _wa.Enabled()
        return _oS(_wb) == "1"
    end
    function _wa.Apply(_wq)
        if _wq and not _wg(_wi()) then
            return false, "Set the Apex Raw URL first. The old INVISHUB URL has been removed."
        end
        if not _oO() then
            return false, "file functions are unavailable"
        end
        _oP(_oE.Folder)
        local _wr, _ws = _oW(_wb, _wq and "1" or "0")
        if not _wr then
            return false, _ws
        end
        if not _wq then
            pcall(function()
                if type(delfile) == "function" then
                    if isfile(_we) then
                        delfile(_we)
                    end
                    if isfile(_wd) then
                        delfile(_wd)
                    end
                end
            end)
            return true, "off"
        end
        _wa.Learn()
        local _wt = _wa.Bootstrap()
        if type(_wt) ~= "string" or _wt == "" then
            return false, "Set a valid Apex Raw URL first."
        end
        _oW(_wd, _wt)
        local _wu = {}
        local _wv = queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport)
        if type(_wv) == "function" and pcall(_wv, _wt) then
            table.insert(_wu, "queue_on_teleport")
        end
        if(_oW(_we, _wt)) then
            table.insert(_wu, "executor autoexec folder")
        end
        if#_wu == 0 then
            return true, "bootstrap saved to " .. _wd .. " (copy it into your executor's autoexec folder)"
        end
        return true, table.concat(_wu, " + ")
    end
    function _wa.OnLoad()
        if not _wa.Enabled() then
            return
        end
        if not _wg(_wi()) then
            pcall(function()
                if type(delfile) == "function" then
                    if isfile(_we) then
                        delfile(_we)
                    end
                    if isfile(_wd) then
                        delfile(_wd)
                    end
                end
            end)
            pcall(function()
                _oW(_wb, "0")
            end)
            pcall(function()
                _pc("Old loader cleared. Set the Apex Raw URL before enabling Auto Execute again.", 7)
            end)
            return
        end
        local _ww, _wx = _wa.Apply(true)
        if not _ww then
            pcall(function()
                _pc("Auto execute paused: " .. tostring(_wx), 6)
            end)
        end
    end
    function _wa.Copy()
        local _wy = _wi()
        if not _wg(_wy) then
            return false
        end
        local _wz = setclipboard or toclipboard or (syn and syn.write_clipboard) or (Clipboard and Clipboard.set)
        if type(_wz) ~= "function" then
            return false
        end
        return pcall(_wz, "loadstring(game:HttpGet(\"" .. _wy .. "\"))()")
    end
    function _oz.BuildAutoExecSection(_wA)
        local _wB, _wC = _wa.GameId()
        _wA:AddInput({Name = "Apex Raw Loadstring URL", Default = _wi(), Placeholder = "https://raw.githubusercontent.com/foreverspacexc-blip/Apex/main/your-file.lua", FireOnEnter = true, FireOnLostFocus = true, Callback = function(_wD)
            local _wE, _wF = _wa.SetLoadstringUrl(_wD)
            _pc(_wE and _wF or tostring(_wF), 6)
        end,})
        _wA:AddToggle({Name = "Auto Execute (Blade Ball)", NoSave = true, Default = _wa.Enabled(), Callback = function(_wG)
            local _wH, _wI = _wa.Apply(_wG)
            if _wH then
                _pc(_wG and ("Auto execute ON via " .. _wI) or "Auto execute OFF.", 6)
            else
                _pc("Auto execute failed: " .. tostring(_wI), 6)
            end
        end,})
        _wA:AddButton({Name = "Copy Loadstring", Callback = function()
            _pc(_wa.Copy() and "Loadstring copied." or "Clipboard is not available in this executor.", 3)
        end,})
        _wA:AddLabel(string.format("Runs the loadstring only when game.GameId matches (GameId %.0f, %s; PlaceId is not used). queue_on_teleport covers teleports; a fresh rejoin needs the executor's autoexec folder.", _wB, _wC), "Auto Execute")
    end
    function _oz.BuildConfigSection(_wJ)
        local _wK = _bs.SaveManager _wJ:AddLabel("Auto Load and Auto Save are always enabled. Your latest settings are restored automatically when Apex starts.", "Automatic Profile")
        _wJ:AddLabel("Profile file: " .. _wK:GetPath(), "Storage")
        _wJ:AddLabel("Changes are saved automatically. No manual Save, Load, or Save List controls are used.", "Status")
    end
    function _oz.BuildWindowSection(_wL)
        _wL:AddToggle({Name = "Apex Orb", NoSave = true, Default = _oz.GetDevice().Kind ~= "computer", Callback = function(_wM)
            _oz.SetOrbVisible(_wM)
        end,})
        if _oC.MouseEnabled then
            _wL:AddLabel("Native mouse cursor stays visible over buttons, sliders and text fields.", "Mouse Input")
        end
        _wL:AddButton({Name = "Reset Window Size", Callback = function()
            _oz.ResetWindowSize()
        end,})
        _wL:AddLabel("Drag any edge or corner of the window to resize it (mouse or touch). Size is remembered per device.", "Window")
    end
    function _oz.Init()
        if _oz.Started then
            return
        end
        _oz.Started = true _qC.Start()
        _oz.BuildOrb()
        _oz.BuildFlyPad()
        _oz.BuildAutoJumpPad()
        _uq.Start()
        _uq.RefreshPad()
        _uq.RefreshAutoJump()
        _wa.OnLoad()
    end
end do
    local _wN = _bs.Apex
    local _wO = game:GetService("Lighting")
    local _wP = Vector3.new
    local _wQ = Color3.fromRGB(255, 200, 90)
    local _wR = {Active = nil, Precip = 1, Boost = 1, Syncing = false, Widgets = {}}
    _wN.Shader = _wR
    local _wS = {SnowDusk = {Label = "Snow Dusk", Precip = "snow", Clock = 18.3, Brightness = 1.4, Ambient = Color3.fromRGB(55, 70, 125), Outdoor = Color3.fromRGB(70, 90, 150), ShiftTop = Color3.fromRGB(70, 100, 200), ShiftBottom = Color3.fromRGB(40, 50, 110), Fog = Color3.fromRGB(55, 75, 140), FogStart = 80, FogEnd = 900, Exposure = 0.2, Atmo = {Color = Color3.fromRGB(70, 100, 190), Decay = Color3.fromRGB(25, 40, 100), Density = 0.35, Haze = 1.6, Glare = 0, Offset = 0.1}, Saturation = 0.35, Contrast = 0.12, Tint = Color3.fromRGB(235, 240, 255), Bloom = {Intensity = 0.5, Size = 28, Threshold = 1.0}, Lights = "yellow",}, RainNight = {Label = "Rain Night", Precip = "rain", Clock = 0, Brightness = 0.6, Ambient = Color3.fromRGB(22, 26, 40), Outdoor = Color3.fromRGB(28, 32, 48), ShiftTop = Color3.fromRGB(0, 0, 0), ShiftBottom = Color3.fromRGB(0, 0, 0), Fog = Color3.fromRGB(8, 10, 14), FogStart = 40, FogEnd = 650, Exposure = 0, Atmo = {Color = Color3.fromRGB(14, 16, 22), Decay = Color3.fromRGB(4, 5, 8), Density = 0.4, Haze = 2.2, Glare = 0, Offset = 0}, Saturation = 0.4, Contrast = 0.15, Tint = Color3.fromRGB(255, 250, 235), Bloom = {Intensity = 0.7, Size = 30, Threshold = 0.9}, Lights = "yellow",}, NightVivid = {Label = "Night Vivid", Precip = nil, Clock = 0.5, Brightness = 1.0, Ambient = Color3.fromRGB(40, 48, 85), Outdoor = Color3.fromRGB(48, 58, 100), ShiftTop = Color3.fromRGB(0, 0, 0), ShiftBottom = Color3.fromRGB(0, 0, 0), Fog = Color3.fromRGB(20, 26, 50), FogStart = 120, FogEnd = 1200, Exposure = 0.15, Atmo = {Color = Color3.fromRGB(35, 45, 90), Decay = Color3.fromRGB(10, 14, 36), Density = 0.25, Haze = 1.2, Glare = 0, Offset = 0}, Saturation = 0.45, Contrast = 0.15, Tint = Color3.fromRGB(245, 245, 255), Bloom = {Intensity = 0.6, Size = 30, Threshold = 0.95}, Lights = "boost", LightBoost = 1.8,},}
    _wR.Presets = _wS
    local _wT = {"SnowDusk", "RainNight", "NightVivid"}
    local _wU = {"ClockTime", "Brightness", "Ambient", "OutdoorAmbient", "ColorShift_Top", "ColorShift_Bottom", "FogColor", "FogStart", "FogEnd", "ExposureCompensation",}
    local _wV, _wW, _wX = nil, nil, nil
    local _wY = {}
    local _wZ = setmetatable({}, {__mode = "k"})
    local _xa = {}
    local _xb = false
    local _xc, _xd = nil, {}
    local _xe = 0
    local function _xf(_xg)
        return _xg:IsA("PointLight") or _xg:IsA("SpotLight") or _xg:IsA("SurfaceLight")
    end
    local function _xh(_xi, _xj)
        if not _wZ[_xi] then
            _wZ[_xi] = {Color = _xi.Color, Brightness = _xi.Brightness}
        end
        if _xj.Lights == "yellow" then
            _xi.Color = _wQ
        elseif _xj.Lights == "boost" then
            _xi.Brightness = _wZ[_xi].Brightness * _xj.LightBoost
        end
    end
    local function _xk()
        for _xl, _xm in pairs(_wZ) do
            pcall(function()
                _xl.Color = _xm.Color _xl.Brightness = _xm.Brightness
            end)
        end
        table.clear(_wZ)
    end
    local function _xn(_xo, _xp)
        task.spawn(function()
            local _xq = _bB:GetDescendants()
            for _xr, _xs in ipairs(_xq) do
                if _xe ~= _xp then
                    return
                end
                if _xf(_xs) then
                    pcall(_xh, _xs, _xo)
                end
                if _xr % 2000 == 0 then
                    task.wait()
                end
            end
        end)
    end
    local function _xt(_xu, _xv)
        local _xw = _wY[_xv]
        if _xw and _xw.Parent then
            return _xw
        end
        _xw = Instance.new(_xu)
        _xw.Name = _xv _xw.Parent = _wO _wY[_xv] = _xw
        return _xw
    end
    local function _xx(_xy)
        _xb = true
        local _xz = _wO _xz.ClockTime = _xy.Clock _xz.Brightness = _xy.Brightness _xz.Ambient = _xy.Ambient _xz.OutdoorAmbient = _xy.Outdoor _xz.ColorShift_Top = _xy.ShiftTop _xz.ColorShift_Bottom = _xy.ShiftBottom _xz.FogColor = _xy.Fog _xz.FogStart = _xy.FogStart _xz.FogEnd = _xy.FogEnd _xz.ExposureCompensation = _xy.Exposure
        local _xA = _xz:FindFirstChildOfClass("Atmosphere")
        if _xA and _xA ~= _wX then
            if not _wW then
                _wW = {obj = _xA, Color = _xA.Color, Decay = _xA.Decay, Density = _xA.Density, Haze = _xA.Haze, Glare = _xA.Glare, Offset = _xA.Offset,}
            end
        elseif not _xA then
            _wX = Instance.new("Atmosphere")
            _wX.Name = "ApexShaderAtmosphere" _wX.Parent = _xz _xA = _wX
        end
        local _xB = _xy.Atmo _xA.Color, _xA.Decay, _xA.Density, _xA.Haze, _xA.Glare, _xA.Offset = _xB.Color, _xB.Decay, _xB.Density, _xB.Haze, _xB.Glare, _xB.Offset
        local _xC = _xt("ColorCorrectionEffect", "ApexShaderCC")
        _xC.Saturation = _xy.Saturation * _wR.Boost _xC.Contrast = _xy.Contrast * _wR.Boost _xC.TintColor = _xy.Tint _xC.Enabled = true
        local _xD = _xt("BloomEffect", "ApexShaderBloom")
        _xD.Intensity, _xD.Size, _xD.Threshold = _xy.Bloom.Intensity, _xy.Bloom.Size, _xy.Bloom.Threshold _xD.Enabled = true _xb = false
    end
    local function _xE(_xF, _xG)
        local _xH = Instance.new("ParticleEmitter")
        _xH.Texture = "rbxasset://textures/particles/sparkles_main.dds" _xH.EmissionDirection = Enum.NormalId.Bottom _xH.LockedToPart = false _xH.Shape = Enum.ParticleEmitterShape.Box _xH.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume _xH.Parent = _xF
        for _xI, _xJ in pairs(_xG) do
            _xH[_xI] = _xJ
        end
        return _xH
    end
    local function _xK(_xL)
        local _xM = _bB.CurrentCamera
        if not _xM then
            return
        end
        if _xc then
            _xc:Destroy()
        end
        table.clear(_xd)
        _xc = Instance.new("Part")
        _xc.Name = "ApexPrecip" _xc.Anchored, _xc.CanCollide, _xc.CanQuery, _xc.CanTouch = true, false, false, false _xc.Transparency = 1 _xc.Size = _wP(160, 1, 160)
        _xc.Parent = _xM
        if _xL == "snow" then
            _xd.Snow = {base = 420, em = _xE(_xc, {Rate = 420, Lifetime = NumberRange.new(6, 8), Speed = NumberRange.new(6, 11), SpreadAngle = Vector2.new(25, 25), Size = NumberSequence.new(0.35), Transparency = NumberSequence.new(0.15), LightEmission = 0.35, Acceleration = _wP(4, - 1, 2), RotSpeed = NumberRange.new(- 60, 60), Rotation = NumberRange.new(0, 360),})}
        elseif _xL == "rain" then
            _xd.Drops = {base = 700, em = _xE(_xc, {Rate = 700, Lifetime = NumberRange.new(1.4, 1.8), Speed = NumberRange.new(30, 48), SpreadAngle = Vector2.new(3, 3), Size = NumberSequence.new(0.1), Transparency = NumberSequence.new(0.35), LightEmission = 0.2, Acceleration = _wP(- 6, - 20, 0),})}
            _xd.Streaks = {base = 1250, em = _xE(_xc, {Rate = 1250, Lifetime = NumberRange.new(0.7, 0.9), Speed = NumberRange.new(95, 130), SpreadAngle = Vector2.new(2, 2), Size = NumberSequence.new(0.35), Squash = NumberSequence.new(2), Transparency = NumberSequence.new(0.45), LightEmission = 0.3, Orientation = Enum.ParticleOrientation.VelocityParallel, Acceleration = _wP(- 10, - 40, 0),})}
        end
    end
    local function _xN()
        for _xO, _xP in pairs(_xd) do
            _xP.em.Rate = _xP.base * _wR.Precip
        end
    end
    function _wR.Stop()
        _xe += 1 _wR.Active = nil
        for _xQ, _xR in ipairs(_xa) do
            pcall(function()
                _xR:Disconnect()
            end)
        end
        table.clear(_xa)
        if _wV then
            _xb = true
            for _xS, _xT in ipairs(_wU) do
                pcall(function()
                    _wO[_xT] = _wV[_xT]
                end)
            end
            _xb = false _wV = nil
        end
        if _wW then
            local _xU = _wW pcall(function()
                _xU.obj.Color, _xU.obj.Decay, _xU.obj.Density, _xU.obj.Haze, _xU.obj.Glare, _xU.obj.Offset = _xU.Color, _xU.Decay, _xU.Density, _xU.Haze, _xU.Glare, _xU.Offset
            end)
            _wW = nil
        end
        if _wX then
            _wX:Destroy()
            _wX = nil
        end
        for _xV, _xW in pairs(_wY) do
            pcall(function()
                _xW:Destroy()
            end)
            _wY[_xV] = nil
        end
        _xk()
        if _xc then
            _xc:Destroy()
            _xc = nil
        end
        table.clear(_xd)
    end
    function _wR.Start(_xX)
        local _xY = _wS[_xX]
        if not _xY then
            return
        end
        if not _wV then
            _wV = {}
            for _xZ, _ya in ipairs(_wU) do
                _wV[_ya] = _wO[_ya]
            end
        else
            _xk()
        end
        _xe += 1
        local _yb = _xe _wR.Active = _xX
        if _wN.DisableAntiLag then
            pcall(_wN.DisableAntiLag)
        end
        _xx(_xY)
        _xK(_xY.Precip)
        _xN()
        _xn(_xY, _yb)
        for _yc, _yd in ipairs(_xa) do
            pcall(function()
                _yd:Disconnect()
            end)
        end
        table.clear(_xa)
        for _ye, _yf in ipairs({"ClockTime", "Brightness", "Ambient", "OutdoorAmbient"}) do
            table.insert(_xa, _wO:GetPropertyChangedSignal(_yf):Connect(function()
                if _xb or _wR.Active ~= _xX then
                    return
                end
                _xb = true pcall(function()
                    _wO.ClockTime = _xY.Clock _wO.Brightness = _xY.Brightness _wO.Ambient = _xY.Ambient _wO.OutdoorAmbient = _xY.Outdoor
                end)
                _xb = false
            end))
        end
        table.insert(_xa, _bB.DescendantAdded:Connect(function(_yg)
            if _wR.Active == _xX and _xf(_yg) then
                task.defer(function()
                    pcall(_xh, _yg, _xY)
                end)
            end
        end))
        table.insert(_xa, _bx.RenderStepped:Connect(function()
            local _yh = _bB.CurrentCamera
            if not _yh or _wR.Active ~= _xX then
                return
            end
            if _xY.Precip and (not _xc or not _xc.Parent or _xc.Parent ~= _yh) then
                _xK(_xY.Precip)
                _xN()
            end
            if _xc then
                local _yi = _bu.LocalPlayer
                local _yj = _yi and _yi.Character
                local _yk = _yj and _yj:FindFirstChild("HumanoidRootPart")
                local _yl = _yk and _yk.Position or _yh.CFrame.Position _xc.CFrame = CFrame.new(_yl + _wP(0, 42, 0))
            end
        end))
    end
    function _wR.Retune()
        if not _wR.Active then
            return
        end
        local _ym = _wS[_wR.Active] _xb = true
        local _yn = _wY.ApexShaderCC
        if _yn and _yn.Parent then
            _yn.Saturation = _ym.Saturation * _wR.Boost _yn.Contrast = _ym.Contrast * _wR.Boost
        end
        _xb = false _xN()
    end
    function _wR.Select(_yo, _yp)
        if _wR.Syncing then
            return
        end
        if _yp then
            _wR.Start(_yo)
            _wR.Syncing = true
            for _yq, _yr in ipairs(_wT) do
                local _ys = _wR.Widgets[_yr]
                if _yr ~= _yo and _ys and type(_ys.SetValue) == "function" then
                    pcall(_ys.SetValue, _ys, false)
                end
            end
            _wR.Syncing = false
        elseif _wR.Active == _yo then
            _wR.Stop()
        end
    end
    table.insert(_bs.Cleanups, function()
        _wR.Stop()
    end)
    function _wN.BuildShaderTab(_yt)
        local _yu = _yt:AddSection({Name = "Presets", Icon = "cloud-snow"})
        for _yv, _yw in ipairs(_wT) do
            _wR.Widgets[_yw] = _yu:AddToggle({Name = _wS[_yw].Label, Default = false, Callback = function(_yx)
                _wR.Select(_yw, _yx and true or false)
            end,})
        end
        local _yy = _yt:AddSection({Name = "Tuning", Icon = "gauge"})
        _yy:AddSlider({Name = "Precipitation", Min = 0, Max = 200, Round = 0, Default = 100, Callback = function(_yz)
            _wR.Precip = math.clamp((tonumber(_yz) or 100) / 100, 0, 2)
            _wR.Retune()
        end,})
        _yy:AddSlider({Name = "Color Boost", Min = 0, Max = 200, Round = 0, Default = 100, Callback = function(_yA)
            _wR.Boost = math.clamp((tonumber(_yA) or 100) / 100, 0, 2)
            _wR.Retune()
        end,})
    end
end
local function _yB()
    local _yC = _bs.Apex
    local _yD = _bw
    local _yE = _by
    local _yF = assert(_bs.SaveManager, "SaveManager was not initialized")
    local _yG = Color3.fromRGB(30, 205, 255)
    local _yH = Color3.fromRGB(205, 249, 255)
    local _yI = Color3.fromRGB(0, 123, 255)
    local _yJ = Color3.fromRGB(0, 232, 255)
    local _yK = Color3.fromRGB(3, 7, 13)
    local _yL = Color3.fromRGB(7, 16, 26)
    local _yM = Color3.fromRGB(11, 27, 42)
    local _yN = Color3.fromRGB(225, 248, 255)
    local _yO = Color3.fromRGB(120, 164, 187)
    local _yP = {}
    local _yQ, _yR = {}, {}
    local _yS = {}
    local _yT = {}
    local _yU = {Color3.fromRGB(150, 232, 255), Color3.fromRGB(145, 255, 215), Color3.fromRGB(207, 184, 255), Color3.fromRGB(255, 220, 151), Color3.fromRGB(255, 174, 211), Color3.fromRGB(175, 222, 255),}
    local _yV = nil
    local _yW = false
    local _yX = UDim2.fromOffset(700, 560)
    local function _yY(_yZ, _za, _zb, _zc, _zd)
        if not _yZ then
            return
        end
        table.insert(_yS, {Object = _yZ, BaseColor = _za, AccentColor = _zb or _yH, Phase = _zc or (#_yS * 0.47), PaletteIndex = (#_yS % #_yU) + 1, BasePosition = _yZ:IsA("GuiObject") and _yZ.Position or nil, FloatAmount = tonumber(_zd) or 0,})
    end
    local function _ze(_zf, _zg)
        if not _zf then
            return
        end
        table.insert(_yT, {Object = _zf, Phase = tonumber(_zg) or (#_yT * 0.39), PaletteIndex = (#_yT % #_yU) + 1,})
    end
    local function _zh(_zi, _zj)
        local _zk = _zi:Connect(_zj)
        table.insert(_yP, _zk)
        return _zk
    end
    local function _zl(_zm, _zn, _zo)
        local _zp = Instance.new(_zm)
        for _zq, _zr in pairs(_zn or {}) do
            _zp[_zq] = _zr
        end
        _zp.Parent = _zo
        return _zp
    end
    local function _zs(_zt, _zu)
        _zu = tonumber(_zu) or 8
        local _zv
        if _zu >= 100 then
            _zv = 999
        else
            _zv = 9
        end
        _zl("UICorner", {CornerRadius = UDim.new(0, _zv)}, _zt)
    end
    local function _zw(_zx, _zy, _zz, _zA)
        return _zl("UIStroke", {Color = _zy or _yG, Thickness = _zz or 1, Transparency = _zA or 0.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,}, _zx)
    end
    local function _zB(_zC, _zD, _zE, _zF, _zG)
        local _zI, _zJ = pcall(function()
            local _zH = _yE:Create(_zC, TweenInfo.new(_zD, _zF or Enum.EasingStyle.Quint, _zG or Enum.EasingDirection.Out), _zE)
            _zH:Play()
            return _zH
        end)
        return _zI and _zJ or nil
    end
    local function _zK(_zL, _zM, _zN, _zO, _zP, _zQ)
        local _zR = _zl("TextLabel", {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, _zN + 8), Font = _zP or Enum.Font.GothamMedium, Text = tostring(_zM or ""), TextSize = _zN or 12, TextColor3 = _zO or _yN, TextXAlignment = _zQ or Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y,}, _zL)
        _yY(_zR, _zO or _yN, Color3.fromRGB(24, 218, 255), #_yS * 0.29, 0)
        return _zR
    end
    local function _zS(_zT, _zU, _zV, _zW, _zX)
        local _zY = _zl("TextButton", {AutoButtonColor = false, Text = _zU or "", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = _yN, BackgroundColor3 = _zX and Color3.fromRGB(7, 42, 62) or _yM, BorderSizePixel = 0, Size = UDim2.new(0, _zV or 82, 0, 30),}, _zT)
        _zs(_zY, 8)
        _zw(_zY, _zX and _yI or _yG, 1, 0.66)
        _yY(_zY, _yN, Color3.fromRGB(24, 218, 255), #_yS * 0.41, 0)
        local _zZ = _zl("UIScale", {Scale = 1}, _zY)
        _zh(_zY.MouseEnter, function()
            _zB(_zY, 0.12, {BackgroundColor3 = _zX and Color3.fromRGB(0, 86, 125) or Color3.fromRGB(16, 43, 60)})
            _zB(_zZ, 0.12, {Scale = 1.025})
        end)
        _zh(_zY.MouseLeave, function()
            _zB(_zY, 0.14, {BackgroundColor3 = _zX and Color3.fromRGB(7, 42, 62) or _yM})
            _zB(_zZ, 0.12, {Scale = 1})
        end)
        _zh(_zY.InputBegan, function(_Aa)
            if _Aa.UserInputType == Enum.UserInputType.MouseButton1 or _Aa.UserInputType == Enum.UserInputType.Touch then
                _zB(_zZ, 0.07, {Scale = 0.96})
            end
        end)
        _zh(_zY.InputEnded, function(_Ab)
            if _Ab.UserInputType == Enum.UserInputType.MouseButton1 or _Ab.UserInputType == Enum.UserInputType.Touch then
                _zB(_zZ, 0.12, {Scale = 1})
            end
        end)
        if _zW then
            _zh(_zY.Activated, _zW)
        end
        return _zY
    end
    local _Ac = Instance.new("ScreenGui")
    _Ac.Name = "ApexEasternUI" _Ac.ResetOnSpawn = false _Ac.IgnoreGuiInset = true _Ac.ZIndexBehavior = Enum.ZIndexBehavior.Sibling _Ac.DisplayOrder = 2147483647 pcall(function()
        _Ac.AutoLocalize = false
    end)
    pcall(_bs.ProtectGui, _Ac)
    pcall(_bs.ConfigureScreenGui, _bs, _Ac)
    _h(_Ac)
    _yC.MainGui = _Ac table.insert(_bs.Guis, _Ac)
    local _Ad = _zl("Frame", {Name = "WindowMount", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = _yX, BackgroundColor3 = _yK, BorderSizePixel = 0, ClipsDescendants = true,}, _Ac)
    _zs(_Ad, 16)
    local _Ae = _zw(_Ad, _yG, 1.5, 0.24)
    local _Af = _zl("UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, _yG), ColorSequenceKeypoint.new(0.35, _yI), ColorSequenceKeypoint.new(0.68, _yJ), ColorSequenceKeypoint.new(1, _yG),})}, _Ae)
    _zl("UIStroke", {Color = Color3.fromRGB(0, 137, 194), Thickness = 5, Transparency = 0.9}, _Ad)
    local _Ag = _zl("UIGradient", {Rotation = 28, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(3, 7, 13)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 27, 49)), ColorSequenceKeypoint.new(1, Color3.fromRGB(3, 13, 24)),})}, _Ad)
    local _Ah = _zl("Frame", {Name = "EasternHeader", Size = UDim2.new(1, 0, 0, 62), BackgroundColor3 = Color3.fromRGB(5, 14, 24), BorderSizePixel = 0,}, _Ad)
    local _Ai = _zl("Frame", {Position = UDim2.new(0, 0, 1, - 1), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = _yG, BackgroundTransparency = 0.48, BorderSizePixel = 0}, _Ah)
    local _Aj = _zl("Frame", {Position = UDim2.fromOffset(14, 10), Size = UDim2.fromOffset(40, 40), BackgroundColor3 = Color3.fromRGB(6, 35, 53), BorderSizePixel = 0}, _Ah)
    _zs(_Aj, 12);
    _zw(_Aj, _yG, 1, 0.35)
    local _Ak = _zl("TextLabel", {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Text = "\\229\\164\\169", Font = Enum.Font.GothamBlack, TextSize = 23, TextColor3 = _yH}, _Aj)
    _yY(_Ak, _yH, Color3.fromRGB(24, 218, 255), 2.2, 1.4)
    local _Al = _zl("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(64, 8), Size = UDim2.new(1, - 206, 0, 25), Text = "APEX  /  \\230\\157\\177\\230\\150\\185\\229\\185\\187\\229\\162\\131", Font = Enum.Font.GothamBlack, TextSize = 18, TextColor3 = _yN, TextXAlignment = Enum.TextXAlignment.Left}, _Ah)
    local _Am = _zl("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(66, 34), Size = UDim2.new(1, - 208, 0, 15), Text = "EASTERN DYNASTY  \\226\\128\\162  BLADE BALL", Font = Enum.Font.GothamMedium, TextSize = 9, TextColor3 = _yO, TextXAlignment = Enum.TextXAlignment.Left}, _Ah)
    _yY(_Al, _yN, Color3.fromRGB(24, 218, 255), 0.2, 2.0)
    _yY(_Am, _yO, Color3.fromRGB(24, 218, 255), 1.1, 1.2)
    local _An = _zl("Frame", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, - 12, 0, 14), Size = UDim2.fromOffset(116, 34), ZIndex = 5}, _Ah)
    local _Ao = _zl("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Right, Padding = UDim.new(0, 7)}, _An)
    local _Ap = _zl("Frame", {Name = "SkyFlock", BackgroundTransparency = 1, Position = UDim2.new(0.64, 0, 0, 1), Size = UDim2.new(0.18, 0, 1, - 2), ClipsDescendants = true, Active = false, ZIndex = 2,}, _Ah)
    local _Aq = {}
    for _Ar = 1, 4 do
        local _As = 0.72 + (_Ar % 3) * 0.14
        local _At = _zl("Frame", {Name = "Bird" .. _Ar, BackgroundTransparency = 1, Size = UDim2.fromOffset(17 * _As, 9 * _As), Position = UDim2.fromOffset(0, 0), Active = false, ZIndex = 2,}, _Ap)
        local _Au = _zl("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(4 * _As, 4 * _As), Size = UDim2.fromOffset(8 * _As, 1.5), Rotation = - 20, BackgroundColor3 = _Ar % 2 == 0 and _yJ or _yG, BackgroundTransparency = 0.22, BorderSizePixel = 0, Active = false, ZIndex = 2,}, _At)
        local _Av = _zl("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(12 * _As, 4 * _As), Size = UDim2.fromOffset(8 * _As, 1.5), Rotation = 20, BackgroundColor3 = _Ar % 2 == 0 and _yJ or _yG, BackgroundTransparency = 0.22, BorderSizePixel = 0, Active = false, ZIndex = 2,}, _At)
        table.insert(_Aq, {Frame = _At, Left = _Au, Right = _Av, Phase = _Ar * 1.37, Size = _As})
    end
    local _Aw = _zl("Frame", {Name = "ApexAmbientMotion", BackgroundTransparency = 1, Position = UDim2.new(0.40, 0, 0, 2), Size = UDim2.new(0.24, 0, 1, - 4), ClipsDescendants = true, Active = false, ZIndex = 2,}, _Ah)
    local _Ax = {}
    for _Ay = 1, 5 do
        local _Az = _zl("Frame", {Name = "OrbitParticle" .. _Ay, Size = UDim2.fromOffset(_Ay % 2 == 0 and 3 or 2, _Ay % 2 == 0 and 3 or 2), BackgroundColor3 = _Ay % 2 == 0 and _yJ or _yH, BackgroundTransparency = 0.08, BorderSizePixel = 0, Active = false, ZIndex = 2,}, _Aw)
        _zs(_Az, 999)
        table.insert(_Ax, {Object = _Az, Phase = _Ay * 1.23, Radius = 7 + (_Ay % 3) * 3})
    end
    local _AA = _zl("Frame", {Name = "AmbientScanBeam", BackgroundColor3 = _yJ, BackgroundTransparency = 0.78, BorderSizePixel = 0, Size = UDim2.new(0, 2, 0.72, 0), Position = UDim2.new(0, - 4, 0.14, 0), Active = false, ZIndex = 2,}, _Aw)
    _zl("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.12), NumberSequenceKeypoint.new(1, 1)})}, _AA)
    _Aj.ZIndex = 4 _Ak.ZIndex = 5 _Al.ZIndex = 4 _Am.ZIndex = 4
    local _AB = _zS(_An, "\\226\\140\\131", 32, nil, false)
    local _AC = _zS(_An, "\\226\\128\\148", 32, nil, false)
    local _AD = _zS(_An, "\\195\\151", 32, nil, true)
    local _AE = _zl("Frame", {Name = "WindowBody", Position = UDim2.fromOffset(0, 63), Size = UDim2.new(1, 0, 1, - 63), BackgroundTransparency = 1, BorderSizePixel = 0}, _Ad)
    local _AF = _zl("Frame", {Name = "EasternSidebar", Position = UDim2.fromOffset(0, 0), Size = UDim2.new(0, 142, 1, 0), BackgroundColor3 = Color3.fromRGB(5, 14, 24), BorderSizePixel = 0}, _AE)
    _zl("UIStroke", {Color = _yG, Thickness = 1, Transparency = 0.86}, _AF)
    local _AG = _zl("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(13, 12), Size = UDim2.new(1, - 24, 0, 20), Text = "SECTIONS  /  \\231\\155\\174\\233\\140\\132", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = _yG, TextXAlignment = Enum.TextXAlignment.Left}, _AF)
    _yY(_AG, _yG, Color3.fromRGB(24, 218, 255), 2.8, 0.8)
    local _AH = _zl("ScrollingFrame", {Name = "TabList", Position = UDim2.fromOffset(8, 42), Size = UDim2.new(1, - 16, 1, - 52), BackgroundTransparency = 1, BorderSizePixel = 0, Active = true, ScrollingEnabled = true, ScrollingDirection = Enum.ScrollingDirection.Y, ElasticBehavior = Enum.ElasticBehavior.WhenScrollable, ScrollBarThickness = 4, ScrollBarImageColor3 = _yG, ScrollBarImageTransparency = 0.12, CanvasSize = UDim2.new(),}, _AF)
    local _AI = _zl("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, _AH)
    _zh(_AI:GetPropertyChangedSignal("AbsoluteContentSize"), function()
        _AH.CanvasSize = UDim2.fromOffset(0, _AI.AbsoluteContentSize.Y + 8)
    end)
    local _AJ = _zl("Frame", {Name = "EasternContent", Position = UDim2.new(0, 150, 0, 0), Size = UDim2.new(1, - 158, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0}, _AE)
    local _AK = _zl("Frame", {Position = UDim2.fromOffset(8, 8), Size = UDim2.new(1, - 16, 0, 36), BackgroundColor3 = _yL, BorderSizePixel = 0}, _AJ)
    _zs(_AK, 9);
    _zw(_AK, _yG, 1, 0.76)
    local _AL = _zl("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 0), Size = UDim2.fromOffset(22, 36), Text = "\\226\\140\\149", Font = Enum.Font.GothamBold, TextSize = 22, TextColor3 = _yG}, _AK)
    local _AM = _zl("TextBox", {BackgroundTransparency = 1, Position = UDim2.fromOffset(34, 0), Size = UDim2.new(1, - 44, 1, 0), ClearTextOnFocus = false, Text = "", PlaceholderText = "Search every control...", Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = _yN, PlaceholderColor3 = _yO, TextXAlignment = Enum.TextXAlignment.Left}, _AK)
    local _AN = _zl("TextLabel", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, - 12, 1, - 5), Size = UDim2.fromOffset(180, 13), Text = "READY", Font = Enum.Font.GothamBold, TextSize = 8, TextColor3 = _yO, TextXAlignment = Enum.TextXAlignment.Right}, _AJ)
    local _AO = _zl("Frame", {BackgroundColor3 = _yI, BackgroundTransparency = 0.82, Position = UDim2.new(0, 8, 0, 48), Size = UDim2.new(1, - 16, 0, 2), BorderSizePixel = 0}, _AJ)
    _zh(_Ad:GetPropertyChangedSignal("AbsoluteSize"), function()
        local _AP = _Ad.AbsoluteSize.X < 520 and 108 or (_Ad.AbsoluteSize.X < 620 and 122 or 142)
        _AF.Size = UDim2.new(0, _AP, 1, 0)
        _AJ.Position = UDim2.new(0, _AP + 8, 0, 0)
        _AJ.Size = UDim2.new(1, - (_AP + 16), 1, 0)
    end)
    local _AQ = _zl("TextLabel", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.56), Size = UDim2.new(1, - 24, 0, 46), Text = "NO MATCHING CONTROLS", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = _yO, Visible = false}, _AJ)
    local _AR = setmetatable({}, {__mode = "k"})
    local function _AS(_AT)
        if not _AT or not _AT.Parent then
            return 0
        end
        local _AU = _AT:FindFirstChild("Scroll")
        local _AV = _AU and _AU:FindFirstChild("ColumnsHost")
        if not _AU or not _AV or not _AU.Parent then
            return 0
        end
        local _AW = _AV:FindFirstChild("LeftColumn")
        local _AX = _AV:FindFirstChild("RightColumn")
        if not _AW or not _AX then
            return 0
        end
        _AV.AutomaticSize = Enum.AutomaticSize.Y _AV.Size = UDim2.new(1, - 8, 0, 0)
        _AW.AutomaticSize = Enum.AutomaticSize.Y _AX.AutomaticSize = Enum.AutomaticSize.Y _AU.Active = true _AU.Selectable = true _AU.ScrollingEnabled = true _AU.ScrollingDirection = Enum.ScrollingDirection.Y _AU.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable _AU.AutomaticCanvasSize = Enum.AutomaticSize.Y
        return math.max(0, _AU.AbsoluteCanvasSize.Y - _AU.AbsoluteSize.Y)
    end
    local function _AY(_AZ)
        if not _AZ or not _AZ.Parent or _AR[_AZ] then
            return
        end
        _AR[_AZ] = true task.defer(function()
            if _AZ and _AZ.Parent then
                _bx.RenderStepped:Wait()
                _bx.RenderStepped:Wait()
                _bx.RenderStepped:Wait()
                if _AZ.Parent then
                    _AS(_AZ)
                end
            end
            _AR[_AZ] = nil
        end)
    end
    local function _Ba(_Bb, _Bc)
        if not _Bb or not _Bb.Frame then
            return
        end
        _yV = _Bb
        for _Bd, _Be in ipairs(_yQ) do
            local _Bf = _Be == _Bb _Be.Frame.Visible = _Bf _Be.Button.BackgroundColor3 = _Bf and Color3.fromRGB(8, 49, 72) or Color3.fromRGB(8, 21, 34)
            _Be.Button.TextColor3 = _Bf and _yH or _yO
            if _Be.Title then
                _Be.Title.TextColor3 = _Bf and _yH or _yO
            end
            local _Bg = _Be.Button:FindFirstChild("ActiveMark")
            if _Bg then
                _Bg.BackgroundTransparency = _Bf and 0 or 1
            end
            if _Bf and _Bc then
                _Be.Frame.GroupTransparency = 1 _Be.Frame.Position = UDim2.new(0, 8, 0, 56)
                _zB(_Be.Frame, 0.22, {GroupTransparency = 0, Position = UDim2.new(0, 0, 0, 56)}, Enum.EasingStyle.Quint)
            else
                _Be.Frame.GroupTransparency = _Bf and 0 or 1
            end
        end
        _AY(_Bb.Frame)
        task.defer(function()
            if _yV == _Bb and _Bb.Frame.Visible then
                _bx.RenderStepped:Wait()
                _bx.RenderStepped:Wait()
                _AS(_Bb.Frame)
            end
        end)
    end
    local function _Bh()
        local _Bi = string.lower(_AM.Text or "")
        local _Bj, _Bk, _Bl = {}, nil, 0
        for _Bm, _Bn in ipairs(_yR) do
            local _Bo = string.lower(_Bn.Name .. " " .. _Bn.SectionName .. " " .. _Bn.TabName)
            local _Bp = _Bi == "" or string.find(_Bo, _Bi, 1, true) ~= nil _Bn.Row.Visible = _Bp
            if _Bp then
                _Bj[_Bn.Tab] = true _Bl += 1 _Bk = _Bk or _Bn.Tab
            end
        end
        for _Bq, _Br in ipairs(_yQ) do
            local _Bs = _Bi == "" or _Bj[_Br] == true _Br.Button.Visible = _Bs
            for _Bt, _Bu in ipairs(_Br.Sections) do
                local _Bv = false
                for _Bw, _Bx in ipairs(_Bu.Rows) do
                    if _Bx.Visible then
                        _Bv = true;
                        break
                    end
                end
                _Bu.Frame.Visible = _Bi == "" or _Bv
            end
        end
        if _Bi ~= "" then
            local _By = 0
            for _Bz in pairs(_Bj) do
                _By += 1
            end
            _AN.Text = string.format("%d MATCHES  /  %d TABS", _Bl, _By)
            _AQ.Visible = _Bl == 0
            if _Bl == 0 then
                for _BA, _BB in ipairs(_yQ) do
                    _BB.Frame.Visible = false
                end
            elseif not _yV or not _Bj[_yV] then
                _Ba(_Bk, true)
            end
        else
            _AQ.Visible = false _AN.Text = "EASTERN DYNASTY  /  APEX"
            if _yV then
                _Ba(_yV, false)
            end
        end
        for _BC, _BD in ipairs(_yQ) do
            _AY(_BD.Frame)
        end
    end
    _zh(_AM:GetPropertyChangedSignal("Text"), _Bh)
    local _BE = 0
    local _BF = 0 _zh(_bx.RenderStepped, function(_BG)
        if _yW or not _Ad.Parent then
            return
        end
        _BE += _BG _Af.Rotation = (_Af.Rotation + _BG * 24) % 360 _Ag.Rotation = (_Ag.Rotation + _BG * 1.4) % 360 _BF += _BG
        if _BF >= (1 / 30) then
            _BF = 0
            for _BH = #_yS, 1, - 1 do
                local _BI = _yS[_BH]
                local _BJ = _BI.Object
                if not _BJ or not _BJ.Parent then
                    table.remove(_yS, _BH)
                else
                    local _BK = _BI.BaseColor
                    if type(_BK) == "function" then
                        local _BL, _BM = pcall(_BK)
                        _BK = _BL and typeof(_BM) == "Color3" and _BM or _yO
                    end
                    if typeof(_BK) ~= "Color3" then
                        _BK = _yO
                    end
                    local _BN = (math.sin(_BE * 2.4 + _BI.Phase) + 1) * 0.5
                    local _BO = (_BE * 0.42 + _BI.PaletteIndex - 1 + _BI.Phase * 0.12) % #_yU
                    local _BP = math.floor(_BO)
                    local _BQ = (_BP % #_yU) + 1
                    local _BR = (_BQ % #_yU) + 1
                    local _BS = _BO - _BP
                    local _BT = _yU[_BQ]:Lerp(_yU[_BR], _BS)
                    _BJ.TextColor3 = _BK:Lerp(_BT, 0.58 + _BN * 0.28)
                    pcall(function()
                        _BJ.TextStrokeColor3 = _BT _BJ.TextStrokeTransparency = 0.88 - _BN * 0.25
                    end)
                    if _BI.FloatAmount > 0 and _BI.BasePosition then
                        local _BU = math.sin(_BE * 1.9 + _BI.Phase) * _BI.FloatAmount
                        local _BV = math.cos(_BE * 1.35 + _BI.Phase) * _BI.FloatAmount * 0.28 _BJ.Position = _BI.BasePosition + UDim2.fromOffset(_BV, _BU)
                    end
                end
            end
        end
        for _BW = #_yT, 1, - 1 do
            local _BX = _yT[_BW]
            local _BY = _BX.Object
            if not _BY or not _BY.Parent then
                table.remove(_yT, _BW)
            else
                local _BZ = (_BE * 0.30 + _BX.PaletteIndex - 1 + _BX.Phase * 0.10) % #_yU
                local _Ca = math.floor(_BZ)
                local _Cb = (_Ca % #_yU) + 1
                local _Cc = (_Cb % #_yU) + 1 _BY.ImageColor3 = _yU[_Cb]:Lerp(_yU[_Cc], _BZ - _Ca)
            end
        end
        local _Cd = math.max(40, _Aw.AbsoluteSize.X)
        local _Ce = math.max(20, _Aw.AbsoluteSize.Y)
        for _Cf, _Cg in ipairs(_Ax) do
            local _Ch = _BE * 1.25 + _Cg.Phase
            local _Ci = _Cd * 0.5 + math.cos(_Ch) * _Cg.Radius
            local _Cj = _Ce * 0.5 + math.sin(_Ch * 1.35) * (_Cg.Radius * 0.42)
            _Cg.Object.Position = UDim2.fromOffset(_Ci, _Cj)
            _Cg.Object.BackgroundTransparency = 0.12 + (math.sin(_Ch * 2) + 1) * 0.20
        end
        _AA.Position = UDim2.new(0, (_BE * 42) % (_Cd + 8) - 4, 0.14, 0)
        local _Ck = math.max(32, _Ap.AbsoluteSize.X)
        for _Cl, _Cm in ipairs(_Aq) do
            local _Cn = (_BE * 34 + _Cm.Phase * 29) % (_Ck + 26)
            local _Co = _Cn - 22
            local _Cp = 7 + math.sin(_BE * 2.8 + _Cm.Phase) * 3
            local _Cq = math.sin(_BE * 5.2 + _Cm.Phase)
            _Cm.Frame.Position = UDim2.fromOffset(_Co, _Cp)
            _Cm.Left.Rotation = - 20 - _Cq * 13 _Cm.Right.Rotation = 20 + _Cq * 13
        end
    end)
    local _Cr _zh(_Ah.InputBegan, function(_Cs)
        if _Cs.UserInputType == Enum.UserInputType.MouseButton1 or _Cs.UserInputType == Enum.UserInputType.Touch then
            _Cr = {Input = _Cs, Pointer = _Cs.Position, Position = _Ad.Position}
        end
    end)
    _zh(_yD.InputChanged, function(_Ct)
        if _Cr and (_Ct.UserInputType == Enum.UserInputType.MouseMovement or _Ct.UserInputType == Enum.UserInputType.Touch) then
            local _Cu = _Ct.Position - _Cr.Pointer _Ad.Position = UDim2.new(_Cr.Position.X.Scale, _Cr.Position.X.Offset + _Cu.X, _Cr.Position.Y.Scale, _Cr.Position.Y.Offset + _Cu.Y)
        end
    end)
    _zh(_yD.InputEnded, function(_Cv)
        if _Cr and (_Cv == _Cr.Input or _Cv.UserInputType == Enum.UserInputType.MouseButton1) then
            _Cr = nil
        end
    end)
    _yC.EasternWindowResizeCallback = function(_Cw)
        if _Cw and _Cw.X and _Cw.Y then
            _yX = UDim2.fromOffset(_Cw.X, _Cw.Y)
        end
    end
    local _Cx = false
    local function _Cy(_Cz)
        _Cx = _Cz == true
        if _Cx then
            _yX = _Ad.Size;
            _AE.Visible = false;
            _Ad.Size = UDim2.fromOffset(_Ad.AbsoluteSize.X, 62);
            _AB.Text = "\\226\\140\\132"
        else
            _AE.Visible = true;
            _Ad.Size = _yX;
            _AB.Text = "\\226\\140\\131"
        end
        if _yC and _yC.Resizer and _yC.Resizer.SetVisible then
            _yC.Resizer.SetVisible(not _Cx)
        end
    end
    _zh(_AB.Activated, function()
        _Cy(not _Cx)
    end)
    _zh(_AC.Activated, function()
        _Ac.Enabled = false
        if _yC and _yC.Orb then
            _yC.Orb.Visible = true
        end
    end)
    _zh(_AD.Activated, function()
        _Ac.Enabled = false
        if _yC and _yC.Orb then
            _yC.Orb.Visible = true
        end
    end)
    local _CA = {}
    function _CA:AddLabel(_CB)
        return nil
    end
    function _CA:Destroy()
        _yW = true
        for _CC, _CD in ipairs(_yP) do
            pcall(function()
                _CD:Disconnect()
            end)
        end
        table.clear(_yP)
        if _Ac and _Ac.Parent then
            _Ac:Destroy()
        end
    end
    local function _CE(_CF, _CG)
        return _zl("Frame", {Size = UDim2.new(1, 0, 0, _CG), BackgroundColor3 = Color3.fromRGB(9, 23, 36), BorderSizePixel = 0}, _CF)
    end
    local function _CH(_CI, _CJ, _CK)
        return{Instance = _CI, GetValue = _CJ, SetValue = function(_CL, _CM)
            _CK(_CM, true)
        end, Visible = function(_CN, _CO)
            if _CI then
                _CI.Visible = _CO and true or false
            end
        end, SetColor = function(_CP, _CQ)
            if _CI and typeof(_CQ) == "Color3" then
                _CI.BackgroundColor3 = _CQ
            end
        end,}
    end
    local function _CR(_CS, _CT, _CU, _CV)
        table.insert(_yR, {Row = _CS, Name = tostring(_CT or ""), SectionName = _CU, TabName = _CV.Name, Tab = _CV, Section = _CS.Parent})
    end
    local function _CW(_CX, _CY)
        local _CZ = {Frame = _CX.Frame, Rows = _CX.Rows, Name = _CX.Name}
        function _CZ:AddToggle(_Da)
            _Da = _Da or {}
            local _Db = _CE(_CX.Controls, 38);
            table.insert(_CX.Rows, _Db)
            local _Dc = _zK(_Db, _Da.Name or "Toggle", 12, _yN, Enum.Font.GothamSemibold)
            _Dc.Position = UDim2.fromOffset(10, 0);
            _Dc.Size = UDim2.new(1, - 84, 1, 0)
            local _Dd = _zl("TextButton", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, - 9, 0.5, 0), Size = UDim2.fromOffset(48, 24), Text = "", AutoButtonColor = false, BackgroundColor3 = Color3.fromRGB(16, 39, 54), BorderSizePixel = 0}, _Db)
            _zs(_Dd, 12)
            local _De = _zl("Frame", {Position = UDim2.fromOffset(3, 3), Size = UDim2.fromOffset(18, 18), BackgroundColor3 = Color3.fromRGB(157, 203, 218), BorderSizePixel = 0}, _Dd);
            _zs(_De, 999)
            local _Df = _Da.Default == true
            local function _Dg()
                _zB(_Dd, 0.14, {BackgroundColor3 = _Df and Color3.fromRGB(0, 100, 145) or Color3.fromRGB(16, 39, 54)})
                _zB(_De, 0.14, {Position = _Df and UDim2.fromOffset(27, 3) or UDim2.fromOffset(3, 3), BackgroundColor3 = _Df and _yH or Color3.fromRGB(157, 203, 218)})
            end
            local function _Dh(_Di, _Dj)
                _Df = _Di == true;
                _Dg()
                if _Dj and _Da.Callback then
                    pcall(_Da.Callback, _Df)
                end
            end
            _Dg()
            _zh(_Dd.Activated, function()
                _Dh(not _Df, true)
            end)
            _CR(_Db, _Da.Name, _CX.Name, _CY)
            return _CH(_Dd, function()
                return _Df
            end, _Dh)
        end
        function _CZ:AddSlider(_Dk)
            _Dk = _Dk or {}
            local _Dl = _CE(_CX.Controls, 58);
            table.insert(_CX.Rows, _Dl)
            local _Dm, _Dn = tonumber(_Dk.Min) or 0, tonumber(_Dk.Max) or 100
            if _Dn < _Dm then
                _Dm, _Dn = _Dn, _Dm
            end
            local _Do = math.max(0, math.floor(tonumber(_Dk.Round) or 0))
            local _Dp = tonumber(_Dk.Step) or (_Do > 0 and 10^(- _Do) or 1)
            local _Dq = tonumber(_Dk.Default) or _Dm
            local _Dr = _zl("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 4), Size = UDim2.new(1, - 100, 0, 20), Text = tostring(_Dk.Name or "Slider"), Font = Enum.Font.GothamSemibold, TextSize = 12, TextColor3 = _yN, TextXAlignment = Enum.TextXAlignment.Left}, _Dl)
            _yY(_Dr, _yN, Color3.fromRGB(24, 218, 255), #_yS * 0.37, 0.35)
            local _Ds = _zl("TextLabel", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, - 10, 0, 4), Size = UDim2.fromOffset(90, 20), TextColor3 = _yG, TextSize = 11, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Right}, _Dl)
            _yY(_Ds, _yG, Color3.fromRGB(24, 218, 255), #_yS * 0.37, 0.55)
            local _Dt = _zl("TextButton", {Text = "", AutoButtonColor = false, Position = UDim2.new(0, 10, 0, 35), Size = UDim2.new(1, - 20, 0, 6), BackgroundColor3 = Color3.fromRGB(18, 50, 68), BorderSizePixel = 0}, _Dl);
            _zs(_Dt, 4)
            local _Du = _zl("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = _yI, BorderSizePixel = 0}, _Dt);
            _zs(_Du, 4)
            local _Dv = _zl("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = _yH, BorderSizePixel = 0}, _Dt);
            _zs(_Dv, 999);
            _zw(_Dv, _yG, 1, 0.25)
            local function _Dw(_Dx)
                _Dx = math.clamp(_Dx, _Dm, _Dn)
                if _Dp > 0 then
                    _Dx = _Dm + math.floor(((_Dx - _Dm) / _Dp) + 0.5) * _Dp
                end
                if _Do > 0 then
                    _Dx = tonumber(string.format("%0." .. _Do .. "f", _Dx))
                end
                return math.clamp(_Dx, _Dm, _Dn)
            end
            local function _Dy()
                local _Dz = _Dn > _Dm and (_Dq - _Dm) / (_Dn - _Dm) or 0 _Dz = math.clamp(_Dz, 0, 1)
                _Du.Size = UDim2.new(_Dz, 0, 1, 0);
                _Dv.Position = UDim2.new(_Dz, 0, 0.5, 0)
                _Ds.Text = tostring(_Dq) .. tostring(_Dk.Type or "")
            end
            local function _DA(_DB, _DC)
                _Dq = _Dw(tonumber(_DB) or _Dm);
                _Dy()
                if _DC and _Dk.Callback then
                    pcall(_Dk.Callback, _Dq)
                end
            end
            _Dy()
            local _DD
            local function _DE(_DF)
                local _DG = math.clamp(_DF.Position.X - _Dt.AbsolutePosition.X, 0, _Dt.AbsoluteSize.X)
                local _DH = _Dt.AbsoluteSize.X > 0 and _DG / _Dt.AbsoluteSize.X or 0 _DA(_Dm + (_Dn - _Dm) * _DH, true)
            end
            _zh(_Dt.InputBegan, function(_DI)
                if _DI.UserInputType == Enum.UserInputType.MouseButton1 or _DI.UserInputType == Enum.UserInputType.Touch then
                    _DD = _DI;
                    _DE(_DI)
                end
            end)
            _zh(_yD.InputChanged, function(_DJ)
                if _DD and (_DJ.UserInputType == Enum.UserInputType.MouseMovement or _DJ == _DD) then
                    _DE(_DJ)
                end
            end)
            _zh(_yD.InputEnded, function(_DK)
                if _DD and (_DK == _DD or _DK.UserInputType == Enum.UserInputType.MouseButton1) then
                    _DD = nil
                end
            end)
            _CR(_Dl, _Dk.Name, _CX.Name, _CY)
            return _CH(_Dl, function()
                return _Dq
            end, _DA)
        end
        function _CZ:AddDropdown(_DL)
            _DL = _DL or {}
            local _DM = _zl("Frame", {Size = UDim2.new(1, 0, 0, 40), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, _CX.Controls)
            _zl("UIListLayout", {FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder}, _DM)
            table.insert(_CX.Rows, _DM)
            local _DN = _CE(_DM, 40)
            local _DO = _zl("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, - 132, 1, 0), Text = tostring(_DL.Name or "Select"), Font = Enum.Font.GothamSemibold, TextSize = 12, TextColor3 = _yN, TextXAlignment = Enum.TextXAlignment.Left}, _DN)
            local _DP = _DL.Default
            local _DQ = _zl("TextButton", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, - 8, 0.5, 0), Size = UDim2.fromOffset(118, 28), Text = tostring(_DP or "Select") .. "  \\226\\150\\190", AutoButtonColor = false, BackgroundColor3 = Color3.fromRGB(8, 54, 78), TextColor3 = _yH, Font = Enum.Font.GothamSemibold, TextSize = 10, BorderSizePixel = 0}, _DN);
            _zs(_DQ, 7)
            local _DR = _zl("Frame", {Size = UDim2.new(1, 0, 0, 0), Visible = false, BackgroundColor3 = Color3.fromRGB(4, 13, 23), BorderSizePixel = 0, ClipsDescendants = true}, _DM);
            _zs(_DR, 8);
            _zw(_DR, _yG, 1, 0.75)
            local _DS = _zl("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, _DR)
            _yY(_DQ, _yN, Color3.fromRGB(24, 218, 255), #_yS * 0.37, 0.35)
            local function _DT(_DU, _DV)
                _DP = _DU;
                _DQ.Text = tostring(_DP or "Select") .. "  \\226\\150\\190"
                if _DV and _DL.Callback then
                    pcall(_DL.Callback, _DP)
                end
            end
            for _DW, _DX in ipairs(_DL.Values or {}) do
                local _DY = _zl("TextButton", {Size = UDim2.new(1, - 8, 0, 27), Position = UDim2.fromOffset(4, 0), Text = tostring(_DX), Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = _yN, BackgroundColor3 = _yM, BorderSizePixel = 0, AutoButtonColor = false}, _DR);
                _zs(_DY, 6)
                _zh(_DY.Activated, function()
                    _DT(_DX, true);
                    _DR.Visible = false;
                    _DR.Size = UDim2.new(1, 0, 0, 0)
                end)
            end
            _zh(_DS:GetPropertyChangedSignal("AbsoluteContentSize"), function()
                if _DR.Visible then
                    _DR.Size = UDim2.new(1, 0, 0, _DS.AbsoluteContentSize.Y + 8)
                end
            end)
            _zh(_DQ.Activated, function()
                _DR.Visible = not _DR.Visible _DR.Size = _DR.Visible and UDim2.new(1, 0, 0, _DS.AbsoluteContentSize.Y + 8) or UDim2.new(1, 0, 0, 0)
                task.defer(function()
                    _AY(_CY.Frame)
                end)
            end)
            _CR(_DM, _DL.Name, _CX.Name, _CY)
            return _CH(_DQ, function()
                return _DP
            end, _DT)
        end
        function _CZ:AddInput(_DZ)
            _DZ = _DZ or {}
            local _Ea = _CE(_CX.Controls, 42);
            table.insert(_CX.Rows, _Ea)
            local _Eb = _zl("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 0), Size = UDim2.new(0.42, - 10, 1, 0), Text = tostring(_DZ.Name or "Input"), Font = Enum.Font.GothamSemibold, TextSize = 12, TextColor3 = _yN, TextXAlignment = Enum.TextXAlignment.Left}, _Ea)
            _yY(_Eb, _yN, Color3.fromRGB(24, 218, 255), #_yS * 0.37, 0.35)
            local _Ec = _zl("TextBox", {Position = UDim2.new(0.43, 0, 0.5, - 14), Size = UDim2.new(0.55, - 8, 0, 28), BackgroundColor3 = Color3.fromRGB(5, 14, 24), BorderSizePixel = 0, Text = tostring(_DZ.Default or ""), PlaceholderText = tostring(_DZ.Placeholder or "Enter value"), TextColor3 = _yN, PlaceholderColor3 = _yO, Font = Enum.Font.Gotham, TextSize = 11, ClearTextOnFocus = false}, _Ea);
            _zs(_Ec, 6);
            _zw(_Ec, _yG, 1, 0.82)
            local function _Ed()
                if _DZ.Numeric then
                    return tonumber(_Ec.Text) or 0
                end
                return _Ec.Text
            end
            local function _Ee()
                if _DZ.Callback then
                    pcall(_DZ.Callback, _Ed())
                end
            end
            local _Ef = false _zh(_Ec:GetPropertyChangedSignal("Text"), function()
                if _Ef then
                    return
                end
                if _DZ.Numeric then
                    local _Eg = _Ec.Text
                    local _Eh = _Eg:gsub("[^%d%.%-]", "")
                    local _Ei = _Eh:find("%-", 1)
                    if _Ei and _Ei > 1 then
                        _Eh = _Eh:gsub("%-", "")
                    end
                    local _Ej = select(2, _Eh:gsub("%.", ""))
                    if _Ej > 1 then
                        local _Ek = _Eh:find("%.", 1)
                        _Eh = _Eh:sub(1, _Ek) .. _Eh:sub(_Ek + 1):gsub("%.", "")
                    end
                    if _Eh ~= _Eg then
                        _Ef = true _Ec.Text = _Eh _Ef = false
                    end
                end
                if not _DZ.FireOnLostFocus and not _DZ.FireOnEnter then
                    _Ee()
                end
            end)
            _zh(_Ec.FocusLost, function(_El)
                if _DZ.FireOnLostFocus or (_El and _DZ.FireOnEnter) then
                    _Ee()
                end
            end)
            _CR(_Ea, _DZ.Name, _CX.Name, _CY)
            return _CH(_Ec, _Ed, function(_Em, _En)
                _Ef = true _Ec.Text = tostring(_Em or "")
                _Ef = false
                if _En then
                    _Ee()
                end
            end)
        end
        function _CZ:AddKeybind(_Eo)
            _Eo = _Eo or {}
            local _Ep = _CE(_CX.Controls, 40);
            table.insert(_CX.Rows, _Ep)
            local _Eq = _zl("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, - 112, 1, 0), Text = tostring(_Eo.Name or "Keybind"), Font = Enum.Font.GothamSemibold, TextSize = 12, TextColor3 = _yN, TextXAlignment = Enum.TextXAlignment.Left}, _Ep)
            _yY(_Eq, _yN, Color3.fromRGB(24, 218, 255), #_yS * 0.37, 0.35)
            local _Er = typeof(_Eo.Default) == "EnumItem" and _Eo.Default or Enum.KeyCode.Unknown
            local _Es = _zS(_Ep, _Er.Name, 88, nil, false)
            _Es.AnchorPoint = Vector2.new(1, 0.5);
            _Es.Position = UDim2.new(1, - 8, 0.5, 0)
            local _Et = false _zh(_Es.Activated, function()
                _Et = true;
                _Es.Text = "Press key";
                _bs.KeybindCaptureActive = true
            end)
            _zh(_yD.InputBegan, function(_Eu, _Ev)
                if not _Et then
                    return
                end
                if _Eu.UserInputType == Enum.UserInputType.Keyboard then
                    _Er = _Eu.KeyCode;
                    _Et = false;
                    _Es.Text = _Er.Name;
                    _bs.KeybindCaptureActive = false
                    if _Eo.Callback then
                        pcall(_Eo.Callback, _Er)
                    end
                elseif _Eu.UserInputType == Enum.UserInputType.MouseButton2 then
                    _Er = Enum.KeyCode.Unknown;
                    _Et = false;
                    _Es.Text = "Unknown";
                    _bs.KeybindCaptureActive = false
                    if _Eo.Callback then
                        pcall(_Eo.Callback, _Er)
                    end
                end
            end)
            _CR(_Ep, _Eo.Name, _CX.Name, _CY)
            return _CH(_Es, function()
                return _Er
            end, function(_Ew, _Ex)
                _Er = typeof(_Ew) == "EnumItem" and _Ew or Enum.KeyCode.Unknown _Es.Text = _Er.Name
                if _Ex and _Eo.Callback then
                    pcall(_Eo.Callback, _Er)
                end
            end)
        end
        function _CZ:AddButton(_Ey)
            _Ey = _Ey or {}
            local _Ez = _CE(_CX.Controls, 42);
            table.insert(_CX.Rows, _Ez)
            local _EA = _zl("TextButton", {Position = UDim2.fromOffset(5, 4), Size = UDim2.new(1, - 10, 1, - 8), Text = tostring(_Ey.Name or "Action") .. "     \\226\\128\\186", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = _yH, BackgroundColor3 = Color3.fromRGB(7, 48, 70), AutoButtonColor = false, BorderSizePixel = 0}, _Ez)
            _zs(_EA, 8);
            _zw(_EA, _yI, 1, 0.56)
            _yY(_EA, _yH, Color3.fromRGB(24, 218, 255), #_yS * 0.37, 0.5)
            _zh(_EA.Activated, function()
                if _Ey.Callback then
                    task.spawn(function()
                        local _EB, _EC = pcall(_Ey.Callback);
                        if not _EB then
                            warn("[Apex UI] " .. tostring(_EC))
                        end
                    end)
                end
            end)
            _CR(_Ez, _Ey.Name, _CX.Name, _CY)
            return _EA
        end
        function _CZ:AddDivider()
            local _ED = _zl("Frame", {Size = UDim2.new(1, - 8, 0, 1), BackgroundColor3 = _yG, BackgroundTransparency = 0.78, BorderSizePixel = 0}, _CX.Controls)
            table.insert(_CX.Rows, _ED);
            _CR(_ED, "divider", _CX.Name, _CY)
            return _ED
        end
        function _CZ:AddLabel(_EE, _EF)
            local _EG = _zl("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Color3.fromRGB(8, 20, 32), BorderSizePixel = 0}, _CX.Controls)
            _zs(_EG, 7);
            table.insert(_CX.Rows, _EG)
            local _EH = _zl("UIPadding", {PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6)}, _EG)
            local _EI = _zl("UIListLayout", {Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder}, _EG)
            local _EJ
            if _EF then
                _EJ = _zl("TextLabel", {Size = UDim2.new(1, 0, 0, 15), BackgroundTransparency = 1, Text = tostring(_EF), Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = _yG, TextXAlignment = Enum.TextXAlignment.Left}, _EG)
                _yY(_EJ, _yG, Color3.fromRGB(24, 218, 255), #_yS * 0.37, 0)
            end
            local _EK = _zl("TextLabel", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = tostring(_EE or ""), Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = _yO, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top}, _EG)
            _yY(_EK, _yO, Color3.fromRGB(24, 218, 255), #_yS * 0.37, 0)
            _CR(_EG, _EF or tostring(_EE or ""), _CX.Name, _CY)
            return{Frame = _EG, SetValue = function(_EL, _EM)
                _EK.Text = tostring(_EM or "")
            end, Visible = function(_EN, _EO)
                _EG.Visible = _EO and true or false
            end,}
        end
        function _CZ:AddDividerLegacy()
            return self:AddDivider()
        end
        return _CZ
    end
    function _CA:AddTab(_EP)
        _EP = _EP or {}
        local _EQ = tostring(_EP.Name or _EP.Title or "Tab")
        local _ER = _zl("TextButton", {Name = "Tab_" .. _EQ:gsub("%W", ""), Size = UDim2.new(1, 0, 0, 36), Text = "", Font = Enum.Font.GothamSemibold, TextSize = 11, TextColor3 = _yO, TextXAlignment = Enum.TextXAlignment.Left, BackgroundColor3 = Color3.fromRGB(8, 21, 34), BorderSizePixel = 0, AutoButtonColor = false,}, _AH)
        _zs(_ER, 8)
        local _ES = tostring(_EP.Icon or "target")
        local _ET = {shield = "shield", box = "eye", wind = "wind", ["cloud-snow"] = "cloud-snow", music = "music", flame = "flame", layers = "layers", gift = "gift", newspaper = "newspaper", settings = "settings", languages = "languages", target = "target", code = "code", gauge = "gauge", ["arrow-up"] = "arrow-up", plane = "plane",}
        local _EU = _ET[_ES] or "target"
        local _EV = _bs.Lucide and _bs.Lucide["lucide-" .. _EU]
        local _EW = type(_EV) == "string" and _EV ~= ""
        local _EX = _zl("ImageLabel", {Name = "TabImageIcon", BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(18, 18), Image = _EW and _EV or "", ImageColor3 = Color3.fromRGB(150, 232, 255), ImageTransparency = 0, ScaleType = Enum.ScaleType.Fit, Visible = _EW, Active = false, ZIndex = 12,}, _ER)
        local _EY = _zl("Frame", {Name = "TabIconFallback", Position = UDim2.new(0, 9, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(20, 20), BackgroundColor3 = Color3.fromRGB(10, 40, 56), BackgroundTransparency = 0.06, BorderSizePixel = 0, Visible = not _EW, ZIndex = 11,}, _ER)
        _zs(_EY, 999)
        _zw(_EY, Color3.fromRGB(150, 232, 255), 1, 0.36)
        _zl("TextLabel", {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Text = string.upper(string.sub(_EQ, 1, 1)), Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Color3.fromRGB(205, 249, 255), TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, Active = false, ZIndex = 12,}, _EY)
        local _EZ = _zl("TextLabel", {Name = "TabTitle", BackgroundTransparency = 1, Position = UDim2.new(0, 36, 0, 0), Size = UDim2.new(1, - 42, 1, 0), Text = _EQ, Font = Enum.Font.GothamSemibold, TextSize = 11, TextColor3 = _yO, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, Active = false, ZIndex = 12,}, _ER)
        if _EW then
            _ze(_EX, #_yT * 0.43)
            task.spawn(function()
                local _Fa = false
                local _Fd = pcall(function()
                    game:GetService("ContentProvider"):PreloadAsync({_EX}, function(_Fb, _Fc)
                        if tostring(_Fc):find("Success", 1, true) then
                            _Fa = true
                        end
                    end)
                end)
                if not _EX.Parent then
                    return
                end
                if _Fd and _Fa then
                    _EX.Visible = true _EY.Visible = false
                else
                    _EX.Visible = false _EY.Visible = true warn(string.format("[Apex UI] Tab image unavailable: %s (%s)", _EQ, tostring(_EV)))
                end
            end)
        else
            warn(string.format("[Apex UI] Missing bundled Lucide image for tab '%s': lucide-%s", _EQ, _EU))
        end
        local _Fe = _zl("Frame", {Name = "ActiveMark", Position = UDim2.fromOffset(0, 6), Size = UDim2.new(0, 2, 1, - 12), BackgroundColor3 = _yG, BackgroundTransparency = 1, BorderSizePixel = 0}, _ER);
        _zs(_Fe, 2)
        local _Ff = _zl("CanvasGroup", {Name = "Page_" .. _EQ:gsub("%W", ""), Position = UDim2.new(0, 0, 0, 56), Size = UDim2.new(1, 0, 1, - 68), BackgroundTransparency = 1, GroupTransparency = 1, Visible = false}, _AJ)
        local _Fg = _zl("ScrollingFrame", {Name = "Scroll", Position = UDim2.fromOffset(0, 0), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Active = true, Selectable = true, ScrollingEnabled = true, ScrollingDirection = Enum.ScrollingDirection.Y, ClipsDescendants = true, ElasticBehavior = Enum.ElasticBehavior.WhenScrollable, ScrollBarThickness = 7, ScrollBarImageColor3 = _yG, ScrollBarImageTransparency = 0.06, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(0, 0, 0, 0),}, _Ff)
        local _Fh = _zl("Frame", {Name = "ColumnsHost", Position = UDim2.fromOffset(4, 4), Size = UDim2.new(1, - 8, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ClipsDescendants = false,}, _Fg)
        local _Fi = _zl("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder,}, _Fh)
        local _Fj = _zl("Frame", {Name = "LeftColumn", Size = UDim2.new(0.5, - 4, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1,}, _Fh)
        local _Fk = _zl("Frame", {Name = "RightColumn", Size = UDim2.new(0.5, - 4, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2,}, _Fh)
        local _Fl = _zl("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, _Fj)
        local _Fm = _zl("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, _Fk)
        local _Fn = {Name = _EQ, Frame = _Ff, Scroll = _Fg, Button = _ER, Title = _EZ, Icon = _EX, Sections = {}, Left = _Fj, Right = _Fk, LeftCount = 0, RightCount = 0}
        table.insert(_yQ, _Fn)
        _yY(_EZ, function()
            return _yV == _Fn and _yH or _yO
        end, Color3.fromRGB(24, 218, 255), #_yQ * 0.63, 0)
        _zh(_ER.Activated, function()
            _Ba(_Fn, true)
        end)
        _zh(_Fl:GetPropertyChangedSignal("AbsoluteContentSize"), function()
            _AY(_Ff)
        end)
        _zh(_Fm:GetPropertyChangedSignal("AbsoluteContentSize"), function()
            _AY(_Ff)
        end)
        _zh(_Fi:GetPropertyChangedSignal("AbsoluteContentSize"), function()
            _AY(_Ff)
        end)
        function _Fn:AddSection(_Fo)
            _Fo = _Fo or {}
            local _Fp = tostring(_Fo.Name or _Fo.Title or "Section")
            local _Fq = string.lower(tostring(_Fo.Position or ""))
            local _Fr
            if _Fn.LeftCount < _Fn.RightCount then
                _Fr = true
            elseif _Fn.RightCount < _Fn.LeftCount then
                _Fr = false
            else
                _Fr = _Fq ~= "right"
            end
            local _Fs = _Fr and _Fj or _Fk
            if _Fr then
                _Fn.LeftCount += 1
            else
                _Fn.RightCount += 1
            end
            local _Ft = _zl("Frame", {Name = "Section_" .. _Fp:gsub("%W", ""), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = _yL, BorderSizePixel = 0, ClipsDescendants = false}, _Fs)
            _zs(_Ft, 11);
            _zw(_Ft, _yG, 1, 0.78)
            local _Fu = _zl("UIScale", {Scale = 0.985}, _Ft)
            _zB(_Fu, 0.22, {Scale = 1}, Enum.EasingStyle.Quint)
            local _Fv = _zl("UIPadding", {PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9), PaddingTop = UDim.new(0, 9), PaddingBottom = UDim.new(0, 9)}, _Ft)
            local _Fw = _zl("UIListLayout", {Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder}, _Ft)
            local _Fx = _zl("Frame", {Size = UDim2.new(1, 0, 0, 25), BackgroundTransparency = 1}, _Ft)
            local _Fy = _zl("TextLabel", {BackgroundTransparency = 1, Size = UDim2.new(1, - 26, 1, 0), Text = _Fp, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = _yH, TextXAlignment = Enum.TextXAlignment.Left}, _Fx)
            local _Fz = _zl("TextLabel", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(24, 24), Text = "\\226\\156\\166", Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = _yI}, _Fx)
            local _FA = (_Fn.LeftCount + _Fn.RightCount) * 0.81 _yY(_Fy, _yH, Color3.fromRGB(24, 218, 255), _FA, 1.0)
            _yY(_Fz, _yI, Color3.fromRGB(24, 218, 255), _FA + 0.26, 2.0)
            local _FB = _zl("Frame", {Name = "Controls", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, _Ft)
            local _FC = _zl("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, _FB)
            local _FD = {Frame = _Ft, Controls = _FB, Rows = {}, Name = _Fp}
            table.insert(_Fn.Sections, _FD)
            _zh(_FC:GetPropertyChangedSignal("AbsoluteContentSize"), function()
                _AY(_Ff)
            end)
            _zh(_Fw:GetPropertyChangedSignal("AbsoluteContentSize"), function()
                _AY(_Ff)
            end)
            local _FE = _CW(_FD, _Fn)
            _yF:Wrap(_FE, tostring(_EQ) .. "/" .. _Fp)
            return _FE
        end
        _Ba(_Fn, #_yQ > 1)
        return _Fn
    end
    function _CA:Destroy()
        _yW = true
        for _FF, _FG in ipairs(_yP) do
            pcall(function()
                _FG:Disconnect()
            end)
        end
        table.clear(_yP)
        if _yC and _yC.MainGui == _Ac then
            _yC.MainGui = nil
        end
        if _Ac and _Ac.Parent then
            _Ac:Destroy()
        end
    end
    if _yC and type(_yC.AttachWindow) == "function" then
        task.defer(function()
            pcall(function()
                _yC.AttachWindow()
            end)
        end)
    end
    return _CA
end
local _FH = {Window = _yB(), AutoParryToggle = nil, AutoSpamParryToggle = nil, ManualSpamParryToggle = nil, ManualSpamStatusLabel = nil, ManualSpamAdaptiveLabel = nil, SpamLoopRPSLabel = nil, SpamAccumulatorLabel = nil, TriggerBotToggle = nil, BallStats = {ScreenGui = nil, Handler = nil, SpeedValue = nil, PeakSpeedValue = nil, PeakSpeed = 0,}, TriggerBotUI = {ScreenGui = nil, Handler = nil, ToggleButton = nil,}, SpamUI = {ScreenGui = nil, Handler = nil, SpamButton = nil,}, StatsUI = {ScreenGui = nil, Handler = nil, States = {FPS = nil, PING = nil, CPU = nil, MEMORY = nil}}}
local _Jn = (function()
    local _FI = game:GetService("HttpService")
    local _FJ = {Enabled = true, TargetName = "English (Original)", TargetCode = "en", SourceCode = "en", Cache = {}, SkipTexts = {}, Queue = {}, Pending = {}, Originals = setmetatable({}, {__mode = "k"}), ExpectedText = setmetatable({}, {__mode = "k"}), OriginalPlaceholders = setmetatable({}, {__mode = "k"}), ExpectedPlaceholders = setmetatable({}, {__mode = "k"}), Tracked = setmetatable({}, {__mode = "k"}), Connections = {}, Roots = setmetatable({}, {__mode = "k"}), ExcludedRoots = setmetatable({}, {__mode = "k"}), DebounceTokens = setmetatable({}, {__mode = "k"}), ChangeBursts = setmetatable({}, {__mode = "k"}), VolatileObjects = setmetatable({}, {__mode = "k"}), StableTextDelay = 0.35, RequestInterval = 0.22, WorkerRunning = false, Generation = 0, StatusLabel = nil, LastError = nil, SkippedLong = 0, RequestsSent = 0, QuotaBlocked = false, RequestBlocked = false, CacheFile = "Apex_MyMemoryCache.json", HealthStatusLabel = nil, HealthStatus = "UNKNOWN", LastHealthCheck = nil, HealthCheckInProgress = false, StatusMonitorRunning = false, HealthCheckInterval = 600,}
    _FJ.Languages = {["English (Original)"] = "en", ["\\224\\185\\132\\224\\184\\151\\224\\184\\162 (Thai)"] = "th", ["Portugu\\195\\170s (Brazil)"] = "pt-BR", ["Espa\\195\\177ol (Spanish)"] = "es", ["\\208\\160\\209\\131\\209\\129\\209\\129\\208\\186\\208\\184\\208\\185 (Russian)"] = "ru", ["Bahasa Indonesia"] = "id", ["Ti\\225\\186\\191ng Vi\\225\\187\\135t"] = "vi", ["Fran\\195\\167ais (French)"] = "fr", ["Deutsch (German)"] = "de", ["\\230\\151\\165\\230\\156\\172\\232\\170\\158 (Japanese)"] = "ja", ["\\237\\149\\156\\234\\181\\173\\236\\150\\180 (Korean)"] = "ko", ["\\231\\174\\128\\228\\189\\147\\228\\184\\173\\230\\150\\135 (Chinese)"] = "zh-CN", ["\\231\\185\\129\\233\\171\\148\\228\\184\\173\\230\\150\\135 (Traditional Chinese)"] = "zh-TW", ["T\\195\\188rk\\195\\167e (Turkish)"] = "tr", ["\\216\\167\\217\\132\\216\\185\\216\\177\\216\\168\\217\\138\\216\\169 (Arabic)"] = "ar",}
    local function _FK()
        if type(readfile) ~= "function" then
            return
        end
        local _FL, _FM = pcall(readfile, _FJ.CacheFile)
        if not _FL or type(_FM) ~= "string" or _FM == "" then
            return
        end
        local _FN, _FO = pcall(function()
            return _FI:JSONDecode(_FM)
        end)
        if _FN and type(_FO) == "table" then
            for _FP, _FQ in pairs(_FO) do
                if type(_FP) == "string" and type(_FQ) == "string" then
                    _FJ.Cache[_FP] = _FQ
                end
            end
        end
    end
    local function _FR()
        if type(writefile) ~= "function" then
            return
        end
        pcall(function()
            writefile(_FJ.CacheFile, _FI:JSONEncode(_FJ.Cache))
        end)
    end
    local function _FS(_FT)
        if _FJ.StatusLabel and type(_FJ.StatusLabel.SetValue) == "function" then
            local _FU = "Status: " .. tostring(_FT)
            _FJ.SkipTexts[_FU] = (_FJ.SkipTexts[_FU] or 0) + 1 pcall(_FJ.StatusLabel.SetValue, _FJ.StatusLabel, _FU)
        end
    end
    local function _FV(_FW)
        _FW = tostring(_FW or "")
        _FW = _FW:gsub("&#(%d+);", function(_FX)
            local _FY = tonumber(_FX)
            if _FY and _FY >= 0 and _FY <= 1114111 then
                local _FZ, _Ga = pcall(utf8.char, _FY)
                if _FZ then
                    return _Ga
                end
            end
            return "&#" .. _FX .. ";"
        end)
        _FW = _FW:gsub("&#x([%da-fA-F]+);", function(_Gb)
            local _Gc = tonumber(_Gb, 16)
            if _Gc and _Gc >= 0 and _Gc <= 1114111 then
                local _Gd, _Ge = pcall(utf8.char, _Gc)
                if _Gd then
                    return _Ge
                end
            end
            return "&#x" .. _Gb .. ";"
        end)
        _FW = _FW:gsub("&quot;", "\""):gsub("&apos;", "'"):gsub("&#39;", "'"):gsub("&lt;", "<"):gsub("&gt;", ">"):gsub("&amp;", "&")
        return _FW
    end
    local function _Gf()
        local _Gg, _Gh = pcall(function()
            return os.date("%H:%M:%S")
        end)
        return _Gg and tostring(_Gh) or "time unavailable"
    end
    local function _Gi(_Gj, _Gk)
        _FJ.HealthStatus = tostring(_Gj or "UNKNOWN")
        _FJ.LastHealthCheck = os.time()
        local _Gl = "Today's MyMemory: " .. _FJ.HealthStatus .. " | Checked: " .. _Gf()
        if _Gk and _Gk ~= "" then
            _Gl = _Gl .. " | " .. tostring(_Gk)
        end
        if _FJ.HealthStatusLabel and type(_FJ.HealthStatusLabel.SetValue) == "function" then
            _FJ.SkipTexts[_Gl] = (_FJ.SkipTexts[_Gl] or 0) + 1 pcall(_FJ.HealthStatusLabel.SetValue, _FJ.HealthStatusLabel, _Gl)
        end
    end
    local function _Gm(_Gn)
        local _Go = string.lower(tostring(_Gn or ""))
        return _Go:find("quota", 1, true) ~= nil or _Go:find("limit", 1, true) ~= nil or _Go:find("exceed", 1, true) ~= nil or _Go:find("daily", 1, true) ~= nil
    end
    local function _Gp()
        if _FJ.HealthCheckInProgress then
            return
        end
        _FJ.HealthCheckInProgress = true _Gi("CHECKING", "Live API probe in progress")
        task.spawn(function()
            local _Gq = _FJ.TargetCode ~= "en" and _FJ.TargetCode or "th"
            local _Gr = _FI:UrlEncode("I")
            local _Gs = _FI:UrlEncode("en|" .. _Gq)
            local _Gt = "https://api.mymemory.translated.net/get?q=" .. _Gr .. "&langpair=" .. _Gs .. "&mt=1"
            local _Gv, _Gw = pcall(function()
                local _Gu = game:HttpGet(_Gt)
                return _FI:JSONDecode(_Gu)
            end)
            _FJ.HealthCheckInProgress = false
            if not _Gv or type(_Gw) ~= "table" then
                local _Gx = tostring(_Gw or "No valid response from MyMemory")
                if _Gm(_Gx) then
                    _FJ.QuotaBlocked = true _FJ.RequestBlocked = true _FJ.LastError = _Gx _Gi("DAILY LIMIT REACHED", "Translation paused until quota resets")
                else
                    _Gi("CONNECTION ERROR", _Gx:sub(1, 90))
                end
                return
            end
            local _Gy = tonumber(_Gw.responseStatus)
            local _Gz = tostring(_Gw.responseDetails or "")
            if _Gw.quotaFinished == true or _Gm(_Gz) then
                _FJ.QuotaBlocked = true _FJ.RequestBlocked = true _FJ.LastError = _Gz ~= "" and _Gz or "MyMemory daily quota reached" _Gi("DAILY LIMIT REACHED", "Translation unavailable until quota resets")
            elseif _Gy == 200 then
                _FJ.QuotaBlocked = false _FJ.RequestBlocked = false _FJ.LastError = nil _Gi("AVAILABLE", "API responding; remaining quota is not exposed")
            else
                local _GA = _Gz ~= "" and _Gz or ("HTTP/API status " .. tostring(_Gy))
                _FJ.RequestBlocked = true _FJ.LastError = _GA _Gi("SERVICE ERROR", _GA:sub(1, 90))
            end
        end)
    end
    local function _GB(_GC, _GD)
        if type(_GC) ~= "string" or _GC == "" then
            return _GC
        end
        if#_GC > 500 then
            error("Text exceeds MyMemory's 500-byte request limit.")
        end
        if _GD == "en" then
            return _GC
        end
        local _GE = _FI:UrlEncode(_GC)
        local _GF = _FI:UrlEncode(_FJ.SourceCode .. "|" .. _GD)
        local _GG = "https://api.mymemory.translated.net/get?q=" .. _GE .. "&langpair=" .. _GF .. "&mt=1"
        local _GH = game:HttpGet(_GG)
        local _GI = _FI:JSONDecode(_GH)
        if type(_GI) ~= "table" then
            error("MyMemory returned an invalid response.")
        end
        if _GI.quotaFinished == true then
            _Gi("DAILY LIMIT REACHED", "Translation unavailable until quota resets")
            error("MyMemory daily free quota has been reached.")
        end
        if tonumber(_GI.responseStatus) ~= 200 then
            local _GJ = tostring(_GI.responseDetails or "MyMemory translation request failed.")
            if _Gm(_GJ) then
                _FJ.QuotaBlocked = true _Gi("DAILY LIMIT REACHED", "Translation unavailable until quota resets")
            else
                _Gi("SERVICE ERROR", _GJ:sub(1, 90))
            end
            error(_GJ)
        end
        _Gi("AVAILABLE", "Last translation request succeeded")
        local _GK = _GI.responseData and _GI.responseData.translatedText
        if type(_GK) ~= "string" or _GK == "" then
            error("MyMemory did not return translated text.")
        end
        return _FV(_GK)
    end
    local function _GL(_GM)
        if not _GM then
            return false
        end
        local _GN = _GM
        local _GO = 0
        while _GN and _GO < 64 do
            if _FJ.ExcludedRoots[_GN] then
                return true
            end
            _GN = _GN.Parent _GO += 1
        end
        return false
    end
    local function _GP(_GQ)
        if type(_GQ) ~= "string" or _GQ == "" then
            return false
        end
        local _GR = string.upper(_GQ)
        local _GS = _GQ:find("%d") ~= nil
        if not _GS then
            return false
        end
        if _GR:match("%f[%a]FPS%f[%A]") or _GR:match("%f[%a]PING%f[%A]") or _GR:match("%f[%a]LATENCY%f[%A]") or _GR:match("%f[%a]CPS%f[%A]") or _GR:match("%f[%a]STUDS%f[%A]") or _GR:find("KM/H", 1, true) or _GR:match("%f[%a]MS%f[%A]") or _GR:match("%f[%a]COOLDOWN%f[%A]") or _GR:match("%f[%a]DISTANCE%f[%A]") or _GR:match("%f[%a]VELOCITY%f[%A]") or _GR:find("SPEED:", 1, true) or _GR:find("TIME:", 1, true) or _GR:find("COUNT:", 1, true) then
            return true
        end
        if _GQ:match("^%s*[%+%-]?%d+%.?%d*%s*[%a%%]*%s*$") then
            return true
        end
        if _GQ:match("^%s*%d+:%d%d:?%d*%s*$") then
            return true
        end
        if _GQ:match("^%s*%d+%s*/%s*%d+%s*$") then
            return true
        end
        if _GQ:match("^%s*[%+%-]?%d+%.?%d*%%%s*$") then
            return true
        end
        return false
    end
    local function _GT(_GU, _GV)
        if not _GU then
            return false
        end
        local _GW = _FJ.ChangeBursts[_GU]
        if not _GW then
            _GW = {}
            _FJ.ChangeBursts[_GU] = _GW
        end
        local _GX = _GW[_GV]
        if not _GX then
            _GX = {}
            _GW[_GV] = _GX
        end
        local _GY = os.clock()
        for _GZ = #_GX, 1, - 1 do
            if _GY - _GX[_GZ] > 4 then
                table.remove(_GX, _GZ)
            end
        end
        table.insert(_GX, _GY)
        if#_GX >= 5 then
            _FJ.VolatileObjects[_GU] = true
            return true
        end
        return _FJ.VolatileObjects[_GU] == true
    end
    local function _Ha(_Hb, _Hc, _Hd)
        if _Hc and (_GL(_Hc) or _FJ.VolatileObjects[_Hc]) then
            return false
        end
        if type(_Hb) ~= "string" or _Hb == "" then
            return false
        end
        if _GP(_Hb) then
            return false
        end
        local _He = _FJ.SkipTexts[_Hb]
        if _He then
            if _He <= 1 then
                _FJ.SkipTexts[_Hb] = nil
            else
                _FJ.SkipTexts[_Hb] = _He - 1
            end
            return false
        end
        if _Hb == "APEX" or _Hb == "\\195\\151" or _Hb == "X" then
            return false
        end
        if#_Hb > 500 then
            _FJ.SkippedLong += 1
            return false
        end
        if not _Hb:find("%a") then
            return false
        end
        if _Hb:match("^rbxassetid://") then
            return false
        end
        return true
    end
    local function _Hf(_Hg, _Hh, _Hi, _Hj)
        if not _Hg or not _Hg.Parent then
            return
        end
        if _FJ.Originals[_Hg] ~= _Hh then
            return
        end
        if _FJ.TargetCode ~= _Hj or not _FJ.Enabled then
            return
        end
        if _Hg.Text == _Hi then
            return
        end
        _FJ.ExpectedText[_Hg] = _Hi pcall(function()
            _Hg.Text = _Hi
        end)
    end
    local function _Hk(_Hl, _Hm, _Hn, _Ho)
        if not _Hl or not _Hl.Parent then
            return
        end
        if _FJ.OriginalPlaceholders[_Hl] ~= _Hm then
            return
        end
        if _FJ.TargetCode ~= _Ho or not _FJ.Enabled then
            return
        end
        if _Hl.PlaceholderText == _Hn then
            return
        end
        _FJ.ExpectedPlaceholders[_Hl] = _Hn pcall(function()
            _Hl.PlaceholderText = _Hn
        end)
    end
    local function _Hp(_Hq, _Hr, _Hs, _Ht, _Hu)
        if _Hr then
            for _Hv, _Hw in ipairs(_Hq.Targets) do
                if _Hw.Object == _Hr and _Hw.Property == (_Hu or "Text") then
                    return
                end
            end
        end
        table.insert(_Hq.Targets, {Object = _Hr, Source = _Hs, Property = _Hu or "Text", Callback = _Ht,})
    end
    local function _Hx()
        if _FJ.WorkerRunning then
            return
        end
        _FJ.WorkerRunning = true task.spawn(function()
            while#_FJ.Queue > 0 do
                local _Hy = table.remove(_FJ.Queue, 1)
                if _Hy and _FJ.Pending[_Hy.Key] == _Hy then
                    _FJ.Pending[_Hy.Key] = nil
                end
                if _Hy and _Hy.Generation == _FJ.Generation and _Hy.Language == _FJ.TargetCode and (_FJ.Enabled or _Hy.AllowWhenDisabled) then
                    local _Hz
                    local _HA, _HB = pcall(_GB, _Hy.Source, _Hy.Language)
                    if _HA then
                        _Hz = _HB _FJ.Cache[_Hy.Key] = _Hz _FJ.LastError = nil
                        local _HC = _Hy.Generation == _FJ.Generation and _Hy.Language == _FJ.TargetCode and (_FJ.Enabled or _Hy.AllowWhenDisabled)
                        if _HC then
                            for _HD, _HE in ipairs(_Hy.Targets) do
                                if _HE.Object then
                                    if _HE.Property == "PlaceholderText" then
                                        _Hk(_HE.Object, _HE.Source, _Hz, _Hy.Language)
                                    else
                                        _Hf(_HE.Object, _HE.Source, _Hz, _Hy.Language)
                                    end
                                elseif type(_HE.Callback) == "function" then
                                    pcall(_HE.Callback, _Hz, nil)
                                end
                            end
                        end
                    else
                        _FJ.LastError = tostring(_HB)
                        _FJ.RequestBlocked = true
                        local _HF = string.lower(_FJ.LastError)
                        if _Gm(_FJ.LastError) then
                            _FJ.QuotaBlocked = true _Gi("DAILY LIMIT REACHED", "Translation unavailable until quota resets")
                        elseif not _FJ.LastError:find("Text exceeds MyMemory's 500-byte request limit.", 1, true) then
                            _Gi("CONNECTION / SERVICE ERROR", _FJ.LastError:sub(1, 90))
                        end
                        table.clear(_FJ.Queue)
                        _FJ.Pending = {}
                        local _HG = _Hy.Generation == _FJ.Generation and _Hy.Language == _FJ.TargetCode and (_FJ.Enabled or _Hy.AllowWhenDisabled)
                        if _HG then
                            for _HH, _HI in ipairs(_Hy.Targets) do
                                if type(_HI.Callback) == "function" then
                                    pcall(_HI.Callback, nil, _FJ.LastError)
                                end
                            end
                        end
                        warn("[Apex Translation] " .. _FJ.LastError)
                    end
                    _FJ.RequestsSent += 1
                    if _FJ.RequestsSent % 5 == 0 then
                        _FR()
                    end
                end
                _FS(string.format("%s | queued: %d | cached: %d", _FJ.TargetName, #_FJ.Queue, (function()
                    local _HJ = 0;
                    for _HK in pairs(_FJ.Cache) do
                        _HJ += 1
                    end;
                    return _HJ
                end)()))
                if#_FJ.Queue > 0 then
                    task.wait(_FJ.RequestInterval)
                end
            end
            _FJ.WorkerRunning = false _FR()
            if#_FJ.Queue > 0 then
                _Hx()
            elseif _FJ.LastError then
                _FS("Error: " .. _FJ.LastError)
            else
                _FS(_FJ.TargetName .. " | translation queue complete")
            end
        end)
    end
    local function _HL(_HM)
        if not _HM then
            return false
        end
        local _HN = _HM
        local _HO = 0
        while _HN and _HO < 64 do
            if _HN:IsA("GuiObject") and not _HN.Visible then
                return false
            end
            if _HN:IsA("ScreenGui") and not _HN.Enabled then
                return false
            end
            _HN = _HN.Parent _HO += 1
        end
        return true
    end
    local function _HP(_HQ, _HR, _HS, _HT, _HU)
        if _FJ.QuotaBlocked then
            local _HV = "MyMemory daily free quota has been reached. Try again after the quota resets."
            if type(_HT) == "function" then
                _HT(nil, _HV)
            end
            _FS("Daily free quota reached; try again after reset")
            return
        end
        if _FJ.RequestBlocked then
            local _HW = _FJ.LastError or "Translation paused after a request error. Press Refresh to retry."
            if type(_HT) == "function" then
                _HT(nil, _HW)
            end
            return
        end
        if _HR == "en" then
            if type(_HT) == "function" then
                _HT(_HQ, nil)
            end
            return
        end
        if not _Ha(_HQ, _HS, _HU) then
            if type(_HT) == "function" then
                _HT(nil, #tostring(_HQ or "") > 500 and "Text exceeds 500 bytes." or "Nothing to translate.")
            end
            return
        end
        local _HX = _HR .. "\\000" .. _HQ
        local _HY = _FJ.Cache[_HX]
        if _HY then
            if _HS then
                if _HU == "PlaceholderText" then
                    _Hk(_HS, _HQ, _HY, _HR)
                else
                    _Hf(_HS, _HQ, _HY, _HR)
                end
            end
            if type(_HT) == "function" then
                _HT(_HY, nil)
            end
            return
        end
        local _HZ = _FJ.Pending[_HX]
        if _HZ then
            _Hp(_HZ, _HS, _HQ, _HT, _HU)
            return
        end
        local _Ia = {Key = _HX, Source = _HQ, Language = _HR, Generation = _FJ.Generation, AllowWhenDisabled = _HS == nil and type(_HT) == "function", Targets = {},}
        _Hp(_Ia, _HS, _HQ, _HT, _HU)
        _FJ.Pending[_HX] = _Ia
        if _HS and _HL(_HS) then
            local _Ib = 1
            for _Ic, _Id in ipairs(_FJ.Queue) do
                local _Ie = _Id.Targets and _Id.Targets[1]
                if not _Ie or not _Ie.Object or not _HL(_Ie.Object) then
                    _Ib = _Ic
                    break
                end
                _Ib = _Ic + 1
            end
            table.insert(_FJ.Queue, _Ib, _Ia)
        else
            table.insert(_FJ.Queue, _Ia)
        end
        _FS("Translating " .. _FJ.TargetName .. " | queued: " .. #_FJ.Queue)
        _Hx()
    end
    local function _If(_Ig, _Ih, _Ii, _Ij)
        if not _Ig or not _Ig.Parent or _GL(_Ig) then
            return
        end
        if not _Ha(_Ih, _Ig, _Ij) then
            return
        end
        local _Ik = _Ij or "Text"
        local _Il = _Ii .. "\\000" .. _Ih
        local _Im = _FJ.Cache[_Il]
        if _Im then
            if _Ik == "PlaceholderText" then
                _Hk(_Ig, _Ih, _Im, _Ii)
            else
                _Hf(_Ig, _Ih, _Im, _Ii)
            end
            return
        end
        local _In = _FJ.DebounceTokens[_Ig]
        if not _In then
            _In = {}
            _FJ.DebounceTokens[_Ig] = _In
        end
        _In[_Ik] = (_In[_Ik] or 0) + 1
        local _Io = _In[_Ik]
        local _Ip = _FJ.Generation task.delay(_FJ.StableTextDelay, function()
            if not _Ig or not _Ig.Parent or _GL(_Ig) then
                return
            end
            local _Iq = _FJ.DebounceTokens[_Ig]
            if not _Iq or _Iq[_Ik] ~= _Io then
                return
            end
            if _Ip ~= _FJ.Generation or not _FJ.Enabled or _FJ.TargetCode ~= _Ii then
                return
            end
            local _Ir
            local _Is = pcall(function()
                _Ir = _Ig[_Ik]
            end)
            if not _Is or _Ir ~= _Ih then
                return
            end
            _HP(_Ir, _Ii, _Ig, nil, _Ik)
        end)
    end
    local function _It(_Iu)
        if not _Iu then
            return
        end
        local _Iv = _Iu:IsA("TextLabel")
        local _Iw = _Iu:IsA("TextButton")
        local _Ix = _Iu:IsA("TextBox")
        if not _Iv and not _Iw and not _Ix then
            return
        end
        if _FJ.Tracked[_Iu] then
            return
        end
        _FJ.Tracked[_Iu] = true
        if _Ix then
            _FJ.OriginalPlaceholders[_Iu] = _Iu.PlaceholderText table.insert(_FJ.Connections, _Iu:GetPropertyChangedSignal("PlaceholderText"):Connect(function()
                local _Iy = _Iu.PlaceholderText
                if _FJ.ExpectedPlaceholders[_Iu] ~= nil and _Iy == _FJ.ExpectedPlaceholders[_Iu] then
                    _FJ.ExpectedPlaceholders[_Iu] = nil
                    return
                end
                _FJ.OriginalPlaceholders[_Iu] = _Iy
                local _Iz = _GT(_Iu, "PlaceholderText")
                if not _Iz and _FJ.Enabled and _FJ.TargetCode ~= "en" then
                    _If(_Iu, _Iy, _FJ.TargetCode, "PlaceholderText")
                end
            end))
            if _FJ.Enabled and _FJ.TargetCode ~= "en" then
                _If(_Iu, _Iu.PlaceholderText, _FJ.TargetCode, "PlaceholderText")
            end
            return
        end
        _FJ.Originals[_Iu] = _Iu.Text table.insert(_FJ.Connections, _Iu:GetPropertyChangedSignal("Text"):Connect(function()
            local _IA = _Iu.Text
            if _FJ.ExpectedText[_Iu] ~= nil and _IA == _FJ.ExpectedText[_Iu] then
                _FJ.ExpectedText[_Iu] = nil
                return
            end
            _FJ.Originals[_Iu] = _IA
            local _IB = _GT(_Iu, "Text")
            if not _IB and _FJ.Enabled and _FJ.TargetCode ~= "en" then
                _If(_Iu, _IA, _FJ.TargetCode, "Text")
            end
        end))
        if _FJ.Enabled and _FJ.TargetCode ~= "en" then
            _If(_Iu, _Iu.Text, _FJ.TargetCode, "Text")
        end
    end
    local function _IC(_ID)
        if not _ID or typeof(_ID) ~= "Instance" or _FJ.Roots[_ID] then
            return
        end
        _FJ.Roots[_ID] = true
        for _IE, _IF in ipairs(_ID:GetDescendants()) do
            _It(_IF)
        end
        table.insert(_FJ.Connections, _ID.DescendantAdded:Connect(_It))
    end
    local function _IG()
        for _IH, _II in pairs(_FJ.Originals) do
            if _IH and _IH.Parent and type(_II) == "string" and _IH.Text ~= _II then
                _FJ.ExpectedText[_IH] = _II pcall(function()
                    _IH.Text = _II
                end)
            end
        end
        for _IJ, _IK in pairs(_FJ.OriginalPlaceholders) do
            if _IJ and _IJ.Parent and type(_IK) == "string" and _IJ.PlaceholderText ~= _IK then
                _FJ.ExpectedPlaceholders[_IJ] = _IK pcall(function()
                    _IJ.PlaceholderText = _IK
                end)
            end
        end
    end
    function _FJ:ExcludeTab(_IL)
        if type(_IL) ~= "table" then
            return false
        end
        local _IM = false
        if typeof(_IL.Frame) == "Instance" then
            self.ExcludedRoots[_IL.Frame] = true _IM = true
        end
        if typeof(_IL.Button) == "Instance" then
            self.ExcludedRoots[_IL.Button] = true _IM = true
        end
        return _IM
    end
    function _FJ:SetHealthStatusLabel(_IN)
        self.HealthStatusLabel = _IN _Gi("CHECKING", "Waiting for live API check")
    end
    function _FJ:CheckAvailability()
        if self.HealthCheckInProgress then
            _Gi("CHECKING", "A status check is already running")
            return
        end
        _Gp()
    end
    function _FJ:StartStatusMonitor()
        if self.StatusMonitorRunning then
            return
        end
        self.StatusMonitorRunning = true _Gp()
        task.spawn(function()
            while self.StatusMonitorRunning do
                task.wait(self.HealthCheckInterval)
                if self.StatusMonitorRunning then
                    _Gp()
                end
            end
        end)
    end
    function _FJ:SetStatusLabel(_IO)
        self.StatusLabel = _IO _FS("English (original). Select a target language.")
    end
    function _FJ:SetLanguage(_IP)
        local _IQ = self.Languages[tostring(_IP)]
        if not _IQ then
            for _IR, _IS in pairs(self.Languages) do
                if _IS == tostring(_IP) then
                    _IP, _IQ = _IR, _IS
                    break
                end
            end
        end
        if not _IQ then
            return false
        end
        self.TargetName = _IP self.TargetCode = _IQ
        if not self.QuotaBlocked then
            self.RequestBlocked = false self.LastError = nil
        end
        self.Generation += 1 table.clear(self.Queue)
        self.Pending = {}
        _IG()
        if self.Enabled and _IQ ~= "en" then
            self:Refresh()
        else
            _FS("English (original)")
        end
        return true
    end
    function _FJ:SetEnabled(_IT)
        self.Enabled = _IT == true self.Generation += 1 table.clear(self.Queue)
        self.Pending = {}
        if not self.Enabled then
            _IG()
            _FS("Auto Translate disabled")
        elseif self.TargetCode ~= "en" then
            self:Refresh()
        else
            _FS("Enabled | choose a target language")
        end
    end
    function _FJ:Refresh()
        if self.QuotaBlocked then
            _FS("Daily free quota reached; try again after reset")
            return
        end
        if not self.Enabled then
            _FS("Auto Translate is disabled")
            return
        end
        if self.TargetCode == "en" then
            _IG()
            _FS("English (original)")
            return
        end
        self.RequestBlocked = false self.LastError = nil self.Generation += 1 table.clear(self.Queue)
        self.Pending = {}
        local _IU = 0
        for _IV, _IW in pairs(self.Originals) do
            if _IV and _IV.Parent and not _GL(_IV) then
                _If(_IV, _IW, self.TargetCode, "Text")
                _IU += 1
            end
        end
        for _IX, _IY in pairs(self.OriginalPlaceholders) do
            if _IX and _IX.Parent and not _GL(_IX) then
                _If(_IX, _IY, self.TargetCode, "PlaceholderText")
                _IU += 1
            end
        end
        _FS(string.format("%s | scanning %d text items", self.TargetName, _IU))
    end
    function _FJ:TranslateTest(_IZ)
        _IZ = tostring(_IZ or "")
        if _IZ == "" then
            if _oa then
                _oa.new("MyMemory", "Enter some text to test first.", 4)
            end
            return
        end
        if self.TargetCode == "en" then
            if _oa then
                _oa.new("MyMemory", "Choose a target language first.", 4)
            end
            return
        end
        _HP(_IZ, self.TargetCode, nil, function(_Ja, _Jb)
            if _Jb then
                if _oa then
                    _oa.new("MyMemory", "Translation failed: " .. tostring(_Jb), 6)
                end
            else
                local _Jc = "Translation result: " .. tostring(_Ja)
                self.SkipTexts[_Jc] = (self.SkipTexts[_Jc] or 0) + 1
                if _oa then
                    _oa.new("MyMemory: " .. self.TargetName, _Jc, 8)
                end
            end
        end)
    end
    function _FJ:Start()
        local _Jd = 0
        local _Je = _bu.LocalPlayer and _bu.LocalPlayer:FindFirstChildOfClass("PlayerGui")
        if _Je then
            _IC(_Je:FindFirstChild("ApexEasternUI"))
        end
        _IC(_bA:FindFirstChild("ApexEasternUI"))
        for _Jf, _Jg in ipairs(_bs.Guis or {}) do
            if _Jg and _Jg.Parent then
                _IC(_Jg)
            end
        end
        local _Jh = {_FH.SpamUI and _FH.SpamUI.ScreenGui, _FH.TriggerBotUI and _FH.TriggerBotUI.ScreenGui, _FH.BallStats and _FH.BallStats.ScreenGui, _FH.StatsUI and _FH.StatsUI.ScreenGui,}
        for _Ji, _Jj in ipairs(_Jh) do
            if _Jj and _Jj.Parent then
                _IC(_Jj)
            end
        end
        for _Jk in pairs(self.Roots) do
            _Jd += 1
        end
        _FS(string.format("Ready | %d GUI layers | no API token required", _Jd))
        self:StartStatusMonitor()
    end
    function _FJ:ClearCache()
        table.clear(self.Cache)
        _FR()
        _FS("Translation cache cleared")
    end
    function _FJ:Stop()
        self.Generation += 1 self.StatusMonitorRunning = false _FR()
        table.clear(self.Queue)
        self.Pending = {}
        self.Enabled = false
        for _Jl, _Jm in ipairs(self.Connections) do
            pcall(function()
                _Jm:Disconnect()
            end)
        end
        table.clear(self.Connections)
    end
    _FK()
    return _FJ
end)()
local _Jo = {Spamming = {Speed = 0, LastRepeat = 0, RepeatedAmount = 0,}}
local _Jp = {}
local _Jq = {}
local _Jr = {}
local _Js = {}
local _Jt = {Rate = 180, FEMode = false, Cache = {}}
local _Ju = nil
local _Jv = nil
local _Jw = nil
local function _Jx()
    return _os.Player.LocalPlayer.Character
end
local function _Jy()
    local _Jz = _Jx()
    return _Jz and _Jz:FindFirstChildOfClass("Humanoid")
end
local function _JA(_JB, _JC)
    local _JD = _JC or _JB:GetAttribute("StopFadeTime")
    _JB:Stop(_JD)
end
local function _JE(_JF)
    local _JG = _JF:GetAttribute("PlayFadeTime")
    local _JH = _JF:GetAttribute("PlayWeight")
    local _JI = _JF:GetAttribute("PlaySpeed")
    _JF:Play(_JG, _JH, _JI)
end
local function _JJ(_JK)
    local _JL = _Jx()
    if not _JL then
        return nil
    end
    if not _JK then
        return _ob.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
    end
    if _Jt.Cache[_JK] then
        return _Jt.Cache[_JK]
    end
    local _JM, _JN = pcall(function()
        return _bt.Shared.ReplicatedInstances.Swords.GetSword:Invoke(_JK)
    end)
    if not _JM or not _JN or type(_JN) ~= "table" then
        _Jt.Cache[_JK] = _ob.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
        return _Jt.Cache[_JK]
    end
    if not _JN.AnimationType or type(_JN.AnimationType) ~= "string" then
        _Jt.Cache[_JK] = _ob.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
        return _Jt.Cache[_JK]
    end
    local _JO = _ob.SwordAPI.Collection
    for _JP, _JQ in pairs(_JO:GetChildren()) do
        if _JQ.Name == _JN.AnimationType then
            local _JR = _JQ:FindFirstChild("GrabParry") or _JQ:FindFirstChild("Grab")
            if _JR then
                _Jt.Cache[_JK] = _JR
                return _JR
            end
        end
    end
    _Jt.Cache[_JK] = _ob.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
    return _Jt.Cache[_JK]
end
local _JS = 0
local _JT = false
local function _JU()
    local _JV = true
    local _JW = _os.Player.LocalPlayer
    local _JX = _Jx()
    if not _JX then
        _JV = false
    end
    if _JX:GetAttribute("Stunned") then
        _JV = false
    end
    local _JY = _JW:GetAttribute("LobbyTraining") and (_JX.Parent == workspace.Dead and true or false)
    if _JX.Parent ~= _bB.Alive and not (_ob.DebugFlags.LobbyParry or (_JW:GetAttribute("LobbyParry") or _JY)) then
        _JV = false
    end
    if _JX:GetAttribute("DoNotParry") or _JX:GetAttribute("ChargingAdrenaline") and _JW.Upgrades["Qi-Charge"].Value < 2 then
        _JV = false
    end
    if _JW:GetAttribute("LobbyParry") and _JW:GetAttribute("InLobbyParryCooldown") then
        _JV = false
    end
    local _JZ = _os.Config.ParrySettings.SafeMode
    local _Ka = (_JV and _JZ) or not _JZ
    if not _Ka then
        return
    end
    local _Kb = _Jy()
    if not _Kb then
        return
    end
    local _Kc = nil
    if _ox.Enabled and _ox.Targets.SwordAnimation.Enabled and _ox.Targets.SwordAnimation.AnimationName ~= "" then
        _Kc = _ox.Targets.SwordAnimation.AnimationName
    else
        local _Kd = _Jx()
        if not _Kd then
            return
        end
        _Kc = _Kd:GetAttribute("CurrentlyEquippedSword")
    end
    local _Ke = _JJ(_Kc)
    if not _Ke then
        _Ke = _ob.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
        if not _Ke then
            return
        end
    end
    for _Kf, _Kg in pairs(_Kb.Animator:GetPlayingAnimationTracks()) do
        if _Kg.Name == "GrabParry" or _Kg.Name == "Grab" then
            if not _os.Config.Animation.AnimationSpammingMode and not _Jt.FEMode then
                _Kg.TimePosition = 0
            end
            _JA(_Kg)
        elseif _Kg.Name == "SuccessParry" or _Kg.Name == "Success" then
            if _os.Config.Animation.AnimationSpammingMode and not _Jt.FEMode then
                _Kg.TimePosition = 0
            end
            _JA(_Kg)
        end
    end
    _os.Config.Animation.GrabParry = _Kb.Animator:LoadAnimation(_Ke)
    _JE(_os.Config.Animation.GrabParry)
end
local _Kh = 0
local function _Ki()
    if os.clock() - _Kh >= (1 / _Jt.Rate) then
        _Kh = os.clock()
        if((os.clock() - _JS) >= 0.1) or _JT or _os.Config.Animation.AnimationSpammingMode then
            _JS = os.clock()
            _JT = false _JU()
        end
    end
end
_bs:Track(_bw.InputBegan:Connect(function(_Kj, _Kk)
    _os.Global.LastInput = _Kj.UserInputType
end)) do
    local function _Kl()
        local _Km = _ob and _ob.SwordController
        if type(_Km) == "table" then
            return _Km
        end
        local _Kn = _bt:FindFirstChild("Remotes") and _bt.Remotes:FindFirstChild("FireSwordInfo")
        if not _Kn or not _Kn:IsA("RemoteEvent") or type(getconnections) ~= "function" then
            return nil
        end
        local _Ko = getupvalues
        if type(_Ko) ~= "function" then
            return nil
        end
        local _Kp, _Kq = pcall(getconnections, _Kn.OnClientEvent)
        if not _Kp or type(_Kq) ~= "table" then
            return nil
        end
        for _Kr, _Ks in ipairs(_Kq) do
            local _Kt = _Ks and _Ks.Function
            local _Ku = true
            if type(islclosure) == "function" then
                local _Kv, _Kw = pcall(islclosure, _Kt)
                _Ku = _Kv and _Kw == true
            end
            if type(_Kt) == "function" and _Ku then
                local _Kx, _Ky = pcall(_Ko, _Kt)
                if _Kx and type(_Ky) == "table" and #_Ky == 1 and type(_Ky[1]) == "table" then
                    if _ob then
                        _ob.SwordController = _Ky[1]
                    end
                    return _Ky[1]
                end
            end
        end
        return nil
    end
    local function _Kz()
        return _ob and _ob.swordInstances
    end
    local function _KA()
        local _KB = _ox.Targets.SwordModel
        if _KB.Enabled and type(_KB.ModelName) == "string" and _KB.ModelName ~= "" then
            return _KB.ModelName
        end
        local _KC = _Jx()
        return _KC and tostring(_KC:GetAttribute("CurrentlyEquippedSword") or "") or ""
    end
    local function _KD(_KE)
        local _KF = _ox.Targets.SwordAnimation
        if _KF.Enabled and type(_KF.AnimationName) == "string" and _KF.AnimationName ~= "" then
            return _KF.AnimationName
        end
        return _KE or ""
    end
    local function _KG(_KH)
        local _KI = _ox.Targets.SwordFX
        if _KI.Enabled and type(_KI.FXName) == "string" and _KI.FXName ~= "" then
            return _KI.FXName
        end
        return _KH or ""
    end
    _ox.System.functions.getSelectedSwordModel = _KA _ox.System.functions.getSelectedSwordFX = _KG
    local function _KJ(_KK)
        local _KL = nil pcall(function()
            _KL = rawget(_KK, "EquipSwordTo") or _KK.EquipSwordTo
        end)
        if type(_KL) ~= "function" then
            return
        end
        local _KM = getupvalues or (debug and debug.getupvalues)
        local _KN = setupvalue or (debug and debug.setupvalue)
        if type(_KM) ~= "function" or type(_KN) ~= "function" then
            return
        end
        local _KO, _KP = pcall(_KM, _KL)
        if not _KO or type(_KP) ~= "table" then
            return
        end
        for _KQ, _KR in ipairs(_KP) do
            if type(_KR) == "boolean" then
                pcall(_KN, _KL, _KQ, false)
                break
            end
        end
    end
    _ox.System.functions.getSlashName = function(_KS)
        if type(_KS) ~= "string" or _KS == "" then
            return "SlashEffect"
        end
        local _KT = _Kz()
        if not _KT then
            return "SlashEffect"
        end
        local _KU, _KV = pcall(function()
            return _KT:GetSword(_KS)
        end)
        return(_KU and _KV and _KV.SlashName) or "SlashEffect"
    end
    _ox.System.functions.setSword = function()
        if not _ox.Enabled then
            return false
        end
        local _KW = _Jx()
        local _KX = _Kz()
        if not _KW or not _KX then
            return false
        end
        local _KY = _KA()
        local _KZ = _KD(_KY)
        local _La = _KG(_KY)
        if _ox.Targets.SwordModel.Enabled and type(_ox.Targets.SwordModel.ModelName) == "string" and _ox.Targets.SwordModel.ModelName ~= "" then
            _KJ(_KX)
            pcall(function()
                _KX:EquipSwordTo(_KW, _ox.Targets.SwordModel.ModelName)
            end)
        end
        local function _Lb(_Lc)
            if not _Lc then
                return false
            end
            if _KZ ~= "" then
                pcall(function()
                    if type(_Lc.SetSword) == "function" then
                        _Lc:SetSword(_KZ)
                    end
                end)
            end
            if _La ~= "" then
                pcall(function()
                    if _Lc.currentSword ~= nil then
                        _Lc.currentSword = _La
                    end
                    if _Lc.SwordFX ~= nil then
                        _Lc.SwordFX = _La
                    end
                end)
            end
            return true
        end
        local _Ld = _Kl()
        if not _Lb(_Ld) and (_KZ ~= "" or _La ~= "") then
            task.spawn(function()
                for _Le = 1, 20 do
                    task.wait(0.5)
                    if not _ox.Enabled then
                        return
                    end
                    local _Lf = _Kl()
                    if _Lb(_Lf) then
                        return
                    end
                end
            end)
        end
        if _La ~= "" then
            pcall(function()
                local _Lg = _bt:FindFirstChild("Remotes")
                local _Lh = _Lg and _Lg:FindFirstChild("FireSwordInfo")
                if _Lh and _Lh:IsA("RemoteEvent") then
                    _Lh:FireServer(_La)
                end
            end)
            _ox.System.SlashName = _ox.System.functions.getSlashName(_La)
        end
        return true
    end
    _ox.System.functions.updateSword = function()
        local _Li = _ox.System.functions.getSelectedSwordModel()
        local _Lj = _ox.System.functions.getSelectedSwordFX(_Li)
        _ox.System.SlashName = _ox.System.functions.getSlashName(_Lj)
        return _ox.System.functions.setSword()
    end
end
local function _Lk(_Ll, _Lm)
    local _Ln = {}
    local _Lo
    local _Lp = _bw.TouchEnabled and not _bw.MouseEnabled
    local _Lq = _os.Global.LastInput and (_os.Global.LastInput == Enum.UserInputType.MouseButton1 or _os.Global.LastInput == Enum.UserInputType.MouseButton2 or _os.Global.LastInput == Enum.UserInputType.Keyboard)
    if _Lq and not _Lp then
        local _Lr = _bw:GetMouseLocation()
        _Lo = {_Lr.X, _Lr.Y}
    else
        local _Ls = _ob.CurrentCamera.ViewportSize _Lo = {_Ls.X / 2, _Ls.Y / 2}
    end
    if _Lm then
        for _Lt, _Lu in workspace.Dead:GetChildren() do
            local _Lv = _bu:GetPlayerFromCharacter(_Lu)
            if _Lv and (_Lv:GetAttribute("LobbyTraining") and _Lu.PrimaryPart) then
                _Ln[_Lu.Name] = _ob.CurrentCamera:WorldToScreenPoint(_Lu.PrimaryPart.Position)
            end
        end
        for _Lw, _Lx in _bz:GetTagged("LobbyTrainingTarget") do
            _Ln[_Lx.Name] = _ob.CurrentCamera:WorldToScreenPoint(_Lx.Position)
        end
    else
        local _Ly = _bB:GetAttribute("CurrentlySelectedMode")
        if _Ly == "Hovergoal" or _Ly == "Soccer" then
            local _Lz
            if _ob.ThreadSafeTargetingHelper.GetPlayerTeam(_os.Player.LocalPlayer) == 1 then
                _Lz = 2
            else
                _Lz = 1
            end
            for _LA, _LB in _bz:GetTagged("HovergoalGoal") do
                if _LB.Name == ("Goal%*"):format((tostring(_Lz))) then
                    _Ln[_LB.Name] = _ob.CurrentCamera:WorldToScreenPoint(_LB.Target.Position)
                    break
                end
            end
            for _LC, _LD in _bB.Alive:GetChildren() do
                if _LD.PrimaryPart and _LD:GetAttribute("IsTheRisingZombie") then
                    _Ln[_LD.Name] = _ob.CurrentCamera:WorldToScreenPoint(_LD.PrimaryPart.Position)
                end
            end
        else
            for _LE, _LF in _bB.Alive:GetChildren() do
                if _LF.PrimaryPart then
                    _Ln[_LF.Name] = _ob.CurrentCamera:WorldToScreenPoint(_LF.PrimaryPart.Position)
                end
            end
        end
    end
    if _Ll == "Camera" then
        return{_ob.CurrentCamera.CFrame, _Ln, _Lo}
    elseif _Ll == "Straight" then
        local _LG = nil
        local _LH = math.huge
        local _LI = Vector2.new(_Lo[1], _Lo[2])
        if _Lm then
            for _LJ, _LK in workspace.Dead:GetChildren() do
                local _LL = _bu:GetPlayerFromCharacter(_LK)
                if _LL and (_LL:GetAttribute("LobbyTraining") and _LK:FindFirstChild("HumanoidRootPart")) then
                    local _LM, _LN = _ob.CurrentCamera:WorldToScreenPoint(_LK.PrimaryPart.Position)
                    if _LN then
                        local _LO = Vector2.new(_LM.X, _LM.Y)
                        local _LP = (_LI - _LO).Magnitude
                        if _LP < _LH then
                            _LH = _LP _LG = _LK
                        end
                    end
                end
            end
            for _LQ, _LR in _bz:GetTagged("LobbyTrainingTarget") do
                local _LS, _LT = _ob.CurrentCamera:WorldToScreenPoint(_LR.Position)
                if _LT then
                    local _LU = Vector2.new(_LS.X, _LS.Y)
                    local _LV = (_LI - _LU).Magnitude
                    if _LV < _LH then
                        _LH = _LV _LG = _LR
                    end
                end
            end
        else
            local _LW = _bB:GetAttribute("CurrentlySelectedMode")
            if _LW == "Hovergoal" or _LW == "Soccer" then
                local _LX
                if _ob.ThreadSafeTargetingHelper.GetPlayerTeam(_os.Player.LocalPlayer) == 1 then
                    _LX = 2
                else
                    _LX = 1
                end
                for _LY, _LZ in _bz:GetTagged("HovergoalGoal") do
                    if _LZ.Name == ("Goal%*"):format((tostring(_LX))) then
                        local _Ma, _Mb = _ob.CurrentCamera:WorldToScreenPoint(_LZ.Target.Position)
                        if _Mb then
                            local _Mc = Vector2.new(_Ma.X, _Ma.Y)
                            local _Md = (_LI - _Mc).Magnitude
                            if _Md < _LH then
                                _LH = _Md _LG = _LZ.Target
                            end
                        end
                        break
                    end
                end
                for _Me, _Mf in _bB.Alive:GetChildren() do
                    if _Mf.PrimaryPart and _Mf:GetAttribute("IsTheRisingZombie") then
                        local _Mg, _Mh = _ob.CurrentCamera:WorldToScreenPoint(_Mf.PrimaryPart.Position)
                        if _Mh then
                            local _Mi = Vector2.new(_Mg.X, _Mg.Y)
                            local _Mj = (_LI - _Mi).Magnitude
                            if _Mj < _LH then
                                _LH = _Mj _LG = _Mf
                            end
                        end
                    end
                end
            else
                for _Mk, _Ml in _bB.Alive:GetChildren() do
                    if _Ml.PrimaryPart then
                        local _Mm, _Mn = _ob.CurrentCamera:WorldToScreenPoint(_Ml.PrimaryPart.Position)
                        if _Mn then
                            local _Mo = Vector2.new(_Mm.X, _Mm.Y)
                            local _Mp = (_LI - _Mo).Magnitude
                            if _Mp < _LH then
                                _LH = _Mp _LG = _Ml
                            end
                        end
                    end
                end
            end
        end
        if _LG and _LG.PrimaryPart then
            return{CFrame.new(_Jx().PrimaryPart.Position, _LG.PrimaryPart.Position), _Ln, _Lo}
        else
            return{_ob.CurrentCamera.CFrame, _Ln, _Lo}
        end
    elseif _Ll == "Up" then
        local _Mq = _ob.CurrentCamera.CFrame.UpVector * 1e9
        return{CFrame.new(_ob.CurrentCamera.CFrame.Position, _ob.CurrentCamera.CFrame.Position + _Mq), _Ln, _Lo}
    elseif _Ll == "Down" then
        local _Mr = _ob.CurrentCamera.CFrame.UpVector * - 1e9
        return{CFrame.new(_ob.CurrentCamera.CFrame.Position, _ob.CurrentCamera.CFrame.Position + _Mr), _Ln, _Lo}
    elseif _Ll == "Left" then
        local _Ms = _ob.CurrentCamera.CFrame.RightVector * - 1e9
        return{CFrame.new(_ob.CurrentCamera.CFrame.Position, _ob.CurrentCamera.CFrame.Position + _Ms), _Ln, _Lo}
    elseif _Ll == "Right" then
        local _Mt = _ob.CurrentCamera.CFrame.RightVector * 1e9
        return{CFrame.new(_ob.CurrentCamera.CFrame.Position, _ob.CurrentCamera.CFrame.Position + _Mt), _Ln, _Lo}
    elseif _Ll == "Backward" then
        local _Mu = _ob.CurrentCamera.CFrame.LookVector * - 1e9
        return{CFrame.new(_ob.CurrentCamera.CFrame.Position, _ob.CurrentCamera.CFrame.Position + _Mu), _Ln, _Lo}
    elseif _Ll == "Back + Up" then
        local _Mv = _ob.CurrentCamera.CFrame
        local _Mw = Vector3.new(_Mv.LookVector.X, 0, _Mv.LookVector.Z)
        if _Mw.Magnitude < 0.001 then
            _Mw = Vector3.new(0, 0, - 1)
        else
            _Mw = _Mw.Unit
        end
        local _Mx = (_Mw * - 10.55) + Vector3.new(0, 5.6, 0)
        return{CFrame.new(_Mv.Position, _Mv.Position + _Mx), _Ln, _Lo}
    elseif _Ll == "Random" then
        local _My = Vector3.new(math.random(- 1e9, 1e9), math.random(- 1e9, 1e9), math.random(- 1e9, 1e9))
        return{CFrame.new(_ob.CurrentCamera.CFrame.Position, _ob.CurrentCamera.CFrame.Position + _My), _Ln, _Lo}
    elseif _Ll == "Accelerate" then
        local _Mz = _ob.CurrentCamera.CFrame.LookVector * 10 + Vector3.new(0, 7, 0)
        return{CFrame.new(_ob.CurrentCamera.CFrame.Position, _ob.CurrentCamera.CFrame.Position + _Mz), _Ln, _Lo}
    elseif _Ll == "Decelerate" then
        local _MA = Vector3.new(0, - 1, 0) * 1e9
        return{CFrame.new(_ob.CurrentCamera.CFrame.Position, _ob.CurrentCamera.CFrame.Position + _MA), _Ln, _Lo}
    else
        return{_ob.CurrentCamera.CFrame, _Ln, _Lo}
    end
end
local _MB = 0.01
local _MC = {Default = 0, AutoSpam = 0, ManualSpam = 0,}
local _MD = false
local _ME = nil
local _MF = false
local function _MG()
    local function _MH(_MI)
        if type(_MI) ~= "table" then
            return _MI, nil
        end
        local _MJ = rawget(_MI, 4)
        if _MJ ~= nil then
            return _MJ, 4
        end
        for _MK, _ML in pairs(_MI) do
            if _ML ~= nil then
                return _ML, _MK
            end
        end
        return nil, 4
    end
    local function _MM(_MN)
        if typeof(_MN) == "buffer" then
            return true
        end
        if buffer and buffer.len then
            local _MO, _MP = pcall(buffer.len, _MN)
            return _MO and type(_MP) == "number"
        end
        return false
    end
    local function _MQ(_MR)
        if type(_MR) ~= "function" then
            return{}
        end
        local _MS, _MT = pcall(debug.getupvalues, _MR)
        if _MS and type(_MT) == "table" then
            return _MT
        end
        return{}
    end
    local function _MU(_MV)
        if type(_MV) ~= "table" then
            return false
        end
        local _MW = _MH(rawget(_MV, 1))
        local _MX = _MH(rawget(_MV, 3))
        local _MY = _MH(rawget(_MV, 4))
        local _MZ = _MH(rawget(_MV, 13))
        return type(_MW) == "number" and type(rawget(_MV, 2)) == "function" and _MM(_MX) and _MM(_MY) and type(rawget(_MV, 5)) == "function" and type(rawget(_MV, 6)) == "function" and type(rawget(_MV, 7)) == "function" and type(rawget(_MV, 8)) == "function" and type(rawget(_MV, 9)) == "function" and typeof(_MZ) == "Instance" and _MZ:IsA("RemoteEvent")
    end
    local function _Na(_Nb)
        if type(_Nb) ~= "function" then
            return nil
        end
        local _Nc = _MQ(_Nb)
        if _MU(_Nc[31]) then
            return _Nc[31]
        end
        for _Nd, _Ne in pairs(_Nc) do
            if _MU(_Ne) then
                return _Ne
            end
        end
        return nil
    end
    local function _Nf(_Ng)
        local _Nh = _MQ(_Ng)
        local _Ni = _Nh[31]
        if type(_Ni) == "table" and type(rawget(_Ni, 5)) == "function" then
            local _Nj = _Na(rawget(_Ni, 5))
            if _Nj then
                return _Nj
            end
        end
        for _Nk, _Nl in pairs(_Nh) do
            if type(_Nl) == "table" and type(rawget(_Nl, 5)) == "function" then
                local _Nm = _Na(rawget(_Nl, 5))
                if _Nm then
                    return _Nm
                end
            end
        end
        return nil
    end
    local _Nn = _bt:WaitForChild("Controllers", 10)
    local _No = _Nn and _Nn:WaitForChild("SwordsController \\012", 10)
    local _Np = _No and _No:WaitForChild("PRY", 10)
    assert(_Np, "PRY ModuleScript was not found")
    local _Nq = require(_Np)
    local _Nr = _Nf(_Nq)
    assert(_Nr, "PRY protocol table not resolved (structure may have changed)")
    local _Ns, _Nt, _Nu, _Nv = rawget(_Nr, 1), rawget(_Nr, 2), rawget(_Nr, 3), rawget(_Nr, 4)
    local _Nw, _Nx, _Ny = rawget(_Nr, 5), rawget(_Nr, 6), rawget(_Nr, 7)
    local _Nz, _NA, _NB = rawget(_Nr, 8), rawget(_Nr, 9), rawget(_Nr, 10)
    local _NC = _MH(rawget(_Nr, 13))
    assert(typeof(_NC) == "Instance" and _NC:IsA("RemoteEvent"), "PRY remote not resolved")
    local _ND = require(_bt.Packages.Replion).Client:WaitReplion("Data")
    local _NE = require(_bt.ServerInfo)
    local _NF = require(_bt.Shared.UniverseIds)
    local _NG = {1.5, 1.25, 1, 0.75, 0.625}
    local _NH, _NI = 0, 1.5
    return function(_NJ, _NK, _NL)
        local _NM, _NN = _MH(_Ns);
        _NN = _NN or 4
        local _NO, _NP = _MH(_Nu);
        _NP = _NP or 4
        local _NQ, _NR = _MH(_Nv);
        _NR = _NR or 4
        local _NS = os.clock()
        if _NS - _NH > 0.1 then
            local _NT = _ND:Get("TotalStats.Kills") or 0
            local _NU = _NG[(_ND:Get("timesParried") or 0) + 1] or 0.5
            local _NV = not _NE.isDungeonsMatchServer() and game.PlaceId ~= _NF.RankedMatches.PlaceId and game.PlaceId ~= _NF.RankedMatchesNoAbility.PlaceId and not _NE.isMedalServer() and not _NE.isClanWarServer() and not _NE.isTournamentMatchServer() and require(_bt.Common.Utils).FFlag.GetInstantFFlag("NoobParryEnabled", true)
            if _NV then
                _NU = _NT < 20 and _NU * _NT / 20 or _NU
            end
            _NH, _NI = _NS, _NU
        end
        local _NW = _NI
        local _NX = {_NW, _NJ, _NK, _NL, false}
        local _NY = _Nt(_NO, _NQ)
        local _NZ = (tonumber(rawget(_Ns, _NN)) or 0) + 1
        local _Oa = math.floor(workspace:GetServerTimeNow() * 100)
        local _Ob = _Nw(table.unpack(_NX, 1, 5))
        local _Oc = _Nz(_NZ, _Oa, "OK", _Ob)
        local _Od = _Nx(_Ny(_NY, _Oc))
        local _Oe = _NA(32)
        local _Of = _Nt(_NY, _Oe)
        local _Og = table.pack(pcall(_NB, _NZ, _Oa, _Od, _Ob))
        local _Oh, _Oi
        if _Og[1] then
            local _Oj = _Og.n - 1 _Oi = 0
            for _Ok = _Oj, 1, - 1 do
                if _Og[_Ok + 1] ~= nil then
                    _Oi = _Ok
                    break
                end
            end
            _Oh = {}
            for _Ol = 1, _Oi do
                _Oh[_Ol] = _Og[_Ol + 1]
            end
        end
        if not _Oh or _Oi == 0 then
            _Oh, _Oi = {_NZ, _Od, _Ob, _Oa}, 4
        end
        local _Om = {}
        for _On = 1, _Oi do
            _Om[_On] = _Oh[_On]
        end
        for _Oo = 1, 5 do
            _Om[_Oi + _Oo] = _NX[_Oo]
        end
        _NC:FireServer(table.unpack(_Om, 1, _Oi + 5))
        rawset(_Ns, _NN, _NZ)
        rawset(_Nu, _NP, _Of)
        rawset(_Nv, _NR, _Oe)
        return true
    end
end
task.spawn(function()
    local _Op, _Oq = pcall(_MG)
    if _Op and type(_Oq) == "function" then
        _ME = _Oq _MF = true print("[Apex] PRY protocol resolved (seq/MAC/rotating keys)")
    else
        warn("[Apex] PRY protocol resolution failed: " .. tostring(_Oq))
    end
end)
local _Or
local function _Os(_Ot, _Ou, _Ov)
    if type(_Or) == "function" and _Or() then
        return false, "telekinesis"
    end
    local _Ow = _Ot
    if type(_Ow) ~= "table" or typeof(_Ow[1]) ~= "CFrame" or type(_Ow[2]) ~= "table" or type(_Ow[3]) ~= "table" then
        warn("[Apex] ParryData is invalid; send skipped")
        return false, "invalid-parry-data"
    end
    if not _ME then
        if not _MF then
            warn("[Apex] PRY sender is not ready yet")
        end
        return false, "sender-not-ready"
    end
    local _Ox = (_Ov == "AutoSpam" or _Ov == "ManualSpam") and _Ov or "Default"
    local _Oy = os.clock()
    local _Oz = _MC[_Ox] or 0
    if not _Ou and _Oy - _Oz < _MB then
        return false, "sender-cooldown"
    end
    if _MD then
        return false, "sender-busy"
    end
    _MD = true
    local _OA, _OB = pcall(_ME, _Ow[1], _Ow[2], _Ow[3])
    _MD = false
    if not _OA then
        warn("[Apex] PRY send failed: " .. tostring(_OB))
        return false, "send-error"
    end
    if _OB ~= true then
        return false, "send-not-confirmed"
    end
    _MC[_Ox] = _Oy
    return true, "sent"
end
local _OD = function(_OC)
    return _Os(_OC)
end
local function _OE()
    local _OF = true
    local _OG = _os.Player.LocalPlayer
    local _OH = _Jx()
    local _OI = false
    if _OH then
        if _OH:GetAttribute("Stunned") then
            _OF = false
        end
        _OI = _OG:GetAttribute("LobbyTraining") and (_OH.Parent == workspace.Dead and true or false)
        if _OH.Parent ~= _bB.Alive and not (_ob.DebugFlags.LobbyParry or (_OG:GetAttribute("LobbyParry") or _OI)) then
            _OF = false
        end
        if _OH:GetAttribute("DoNotParry") or _OH:GetAttribute("ChargingAdrenaline") and _OG.Upgrades["Qi-Charge"].Value < 2 then
            _OF = false
        end
    else
        _OF = false
    end
    if _OG:GetAttribute("LobbyParry") and _OG:GetAttribute("InLobbyParryCooldown") then
        _OF = false
    end
    local _OJ = _os.Config.ParrySettings.SafeMode
    local _OK = (_OF and _OJ) or not _OJ
    if not _OK then
        return nil
    end
    return _Lk(_os.Config.ParrySettings.ParryCurveDirection, _OI)
end
local function _OL()
    if _os.Global.Parries <= 7 then
        _os.Global.Parries += 1 task.delay(0.5, function()
            if _os.Global.Parries > 0 then
                _os.Global.Parries -= 1
            end
        end)
    end
end
local _OT = function()
    if _Or() then
        return false, "telekinesis"
    end
    local _OM = _os.Config.ParrySettings.ParryMethod
    local _ON, _OO = false, "unsupported-parry-method"
    if _OM == "Blatant" then
        local _OP = _OE()
        if not _OP then
            return false, "parry-data-blocked"
        end
        _ON, _OO = _OD(_OP)
    elseif _OM == "Legit" then
        local _OR, _OS = pcall(function()
            local _OQ = _os.Player.LocalPlayer.PlayerGui.Hotbar.Block firesignal(_OQ.Activated)
        end)
        _ON = _OR _OO = _OR and "legit-input-fired" or ("legit-input-error: " .. tostring(_OS))
    end
    if _ON then
        _OL()
        return true, _OO
    end
    return false, _OO
end
local _Pg = function(_OU, _OV)
    if _Or() then
        return 0
    end
    _OU = math.clamp(math.floor(tonumber(_OU) or 0), 0, 18)
    if _OU <= 0 then
        return 0
    end
    local _OW = _os.Config.ParrySettings.ParryMethod
    local _OX = 0
    if _OW == "Legit" then
        local _OY, _OZ = pcall(function()
            return _os.Player.LocalPlayer.PlayerGui.Hotbar.Block
        end)
        if not _OY or not _OZ then
            return 0
        end
        for _Pa = 1, math.min(_OU, 3) do
            local _Pb = pcall(firesignal, _OZ.Activated)
            if not _Pb then
                break
            end
            _OX += 1 _OL()
        end
        return _OX
    end
    for _Pc = 1, _OU do
        local _Pe, _Pf = pcall(function()
            local _Pd = _OE()
            if not _Pd then
                return false
            end
            return _Os(_Pd, true, _OV or "AutoSpam")
        end)
        if not _Pe or not _Pf then
            break
        end
        _OX += 1 _OL()
    end
    return _OX
end
local function _Ph()
    local _Pi = {}
    for _Pj, _Pk in pairs(_os.Balls:GetChildren()) do
        if _Pk:GetAttribute("realBall") then
            table.insert(_Pi, _Pk)
        end
    end
    return _Pi
end
local function _Pl()
    local _Pm = {}
    for _Pn, _Po in pairs(_bB:WaitForChild("TrainingBalls"):GetChildren()) do
        if _Po:GetAttribute("realBall") then
            table.insert(_Pm, _Po)
        end
    end
    return _Pm
end
local function _Pp(_Pq, _Pr, _Ps)
    return _Pq + (_Pr - _Pq) * _Ps
end
local _Pt = {Data = {}, LastParry = 0, TrackedBall = nil, RealPosition = nil,} do
    local _Pu = _bt:FindFirstChild("Packages")
    local _Pv = _Pu and _Pu:FindFirstChild("_Index")
    local _Pw = _Pv and _Pv:FindFirstChild("sleitnick_net@0.1.0")
    local _Px = _Pw and _Pw:FindFirstChild("net")
    if _Px then
        for _Py, _Pz in ipairs(_Px:GetChildren()) do
            if _Pz:IsA("UnreliableRemoteEvent") and _Pz.Name ~= "URE/ReplicateBallPosition" then
                _bs:Track(_Pz.OnClientEvent:Connect(function(_PA, _PB)
                    if not _PA or typeof(_PA) ~= "Instance" or not _PA.Parent then
                        if _PA == _Pt.TrackedBall then
                            _Pt.TrackedBall = nil _Pt.RealPosition = nil
                        end
                        return
                    end
                    if typeof(_PB) == "Vector3" then
                        _Pt.TrackedBall = _PA _Pt.RealPosition = _PB
                    end
                end))
            end
        end
    end
end
local function _PC(_PD)
    if _PD == _Pt.TrackedBall and _Pt.RealPosition then
        return _Pt.RealPosition
    end
    return _PD.Position
end
local function _PE()
    local _PF, _PG = pcall(function()
        return _bv.Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    return _PF and _PG or _os.Player.LocalPlayer:GetNetworkPing() * 1000
end
local function _PH()
    local _PI = _bB:FindFirstChild("Alive")
    if not _PI then
        return nil
    end
    for _PJ, _PK in ipairs(_PI:GetChildren()) do
        if _PK.Name:find("ENCRYPTED CLONE", 1, true) then
            return _PK
        end
    end
    return nil
end
local function _PL(_PM)
    local _PN = _Pt.Data[_PM]
    if _PN then
        return _PN
    end
    local _PO = _os.Player.LocalPlayer.Name
    local _PP = {Curving = 0, Lerp_Radians = 0, Last_Warping = 0, Dot = 0, Flips = 0, Flip_Time = 0, Backward_Dot = 0, Backward_Flips = 0, Backward_Flip_Time = 0, Returned = false, Target_Count = 0,}
    _Pt.Data[_PM] = _PP
    local function _PQ()
        local _PR = _PM:GetAttribute("from")
        local _PS = _PH()
        local _PT = _PS and _PS.Name
        if _PR == _PO and _PP.First_Hit then
            _PP.Returned = true
        elseif _PR and _PR ~= "" and _PR ~= _PO and _PR ~= _PT then
            _PP.First_Hit = _PP.First_Hit or _PR _PP.Returned = false
        end
    end
    _bs:Track(_PM:GetAttributeChangedSignal("from"):Connect(_PQ))
    _bs:Track(_PM:GetAttributeChangedSignal("target"):Connect(function()
        _PP.Target_Count += 1
    end))
    _bs:Track(_PM.AncestryChanged:Connect(function(_PU, _PV)
        if _PV == nil then
            _Pt.Data[_PM] = nil
        end
    end))
    _PQ()
    return _PP
end
local function _PW()
    local _PX = _os.Player.LocalPlayer.Name
    for _PY, _PZ in ipairs(_Ph()) do
        if _PZ:GetAttribute("target") == _PX then
            return _PZ
        end
    end
end
local function _Qa(_Qb)
    _Qb = _Qb or _PW()
    local _Qc = _os.Player.LocalPlayer
    local _Qd = _Qc.Character
    local _Qe = _Qd and _Qd.PrimaryPart
    if not _Qb or not _Qe or _Qb:GetAttribute("target") ~= _Qc.Name then
        return false
    end
    local _Qf = _Qb:FindFirstChild("zoomies")
    if not _Qf then
        return false
    end
    local _Qg = _Qf.VectorVelocity
    local _Qh = _PC(_Qb)
    local _Qi = _Qe.Position - _Qh
    local _Qj = _Qg.Magnitude
    local _Qk = _Qi.Magnitude
    if _Qj < 0.001 or _Qk < 0.001 then
        return false
    end
    local _Ql = _PL(_Qb)
    local _Qm = _Qg.Unit
    local _Qn = _Qi.Unit
    local _Qo = _Qn:Dot(_Qm)
    local _Qp = math.min(_Qj / 100, 40)
    local _Qq = _Qm - _Qg
    local _Qr = _Qq.Magnitude > 0.001 and math.clamp(_Qo - _Qn:Dot(_Qq.Unit), - 1, 1) or _Qo
    local _Qs = _PE()
    local _Qt = 0.5 - _Qs / 1000
    local _Qu = 20 * math.max(_Qo, 0)
    local _Qv = math.max(0, _Qk / _Qj - _Qs / 1000)
    local _Qw = 15 - math.min(_Qk / 1000, 15) + _Qu + _Qp
    local _Qx = _Qe:FindFirstChild("SingularityCape")
    local _Qy = math.rad(math.asin(math.clamp(_Qo, - 1, 1)))
    local _Qz = os.clock()
    if not _Qx and math.sign(_Qo) ~= math.sign(_Ql.Dot) then
        if _Qz - _Ql.Flip_Time < 0.2 then
            _Ql.Flips += 1
        else
            _Ql.Flips = 0
        end
        _Ql.Flip_Time = _Qz
    end
    _Ql.Dot = _Qo _Ql.Lerp_Radians = _Ql.Lerp_Radians + (_Qy - _Ql.Lerp_Radians) * 0.8
    if _Qj > 100 and _Qv > _Qs / 10 then
        _Qw = math.max(_Qw - 15, 15)
    end
    if _Ql.Flips >= 5 then
        return false
    end
    if _Qo < 0 then
        return true
    end
    if _Qk < _Qw then
        return false
    end
    if _Qr < _Qt then
        return true
    end
    if _Ql.Lerp_Radians < 0.018 then
        _Ql.Last_Warping = tick()
    end
    if tick() - _Ql.Last_Warping < _Qv / 1.5 then
        return true
    end
    if _Qk > _Qw and tick() - _Ql.Curving < _Qv / 1.5 then
        return true
    end
    return _Qo < _Qt
end
local function _QA(_QB)
    if game.PlaceId == 15264892126 then
        return false
    end
    local _QC = _bB:FindFirstChild("Alive")
    local _QD = _QC and #_QC:GetChildren() or 0
    if game.PlaceId == 13772394625 and _QD > 2 then
        return false
    end
    if not _bB:FindFirstChild("ShowdownActive") then
        return false
    end
    _QB = _QB or _PW()
    local _QE = _os.Player.LocalPlayer
    local _QF = _QE.Character
    local _QG = _QF and _QF.PrimaryPart
    if not _QB or not _QG or _QB:GetAttribute("target") ~= _QE.Name then
        return false
    end
    local _QH = _QB:FindFirstChild("zoomies")
    if not _QH then
        return false
    end
    local _QI = _PC(_QB)
    local _QJ = _QH.VectorVelocity
    local _QK = _QG.Position - _QI
    local _QL = _QK.Magnitude
    if _QL < 0.001 or _QJ.Magnitude < 0.001 then
        return false
    end
    local _QM = _PL(_QB)
    local _QN = _QK.Unit:Dot(_QJ.Unit)
    local _QO = os.clock()
    if math.sign(_QN) ~= math.sign(_QM.Backward_Dot) then
        if _QO - _QM.Backward_Flip_Time < 0.2 then
            _QM.Backward_Flips += 1
        else
            _QM.Backward_Flips = 0
        end
        _QM.Backward_Flip_Time = _QO
    end
    _QM.Backward_Dot = _QN
    local _QP = _QB:GetAttribute("from")
    local _QQ = _PH()
    local _QR = _QQ and _QQ.Name
    if _QR and _QM.First_Hit and _QM.First_Hit ~= _QR and _QP == _QR and not _QM.Returned and game.PlaceId == 15234596844 and _QD > 2 then
        return false
    end
    _Qa(_QB)
    local _QS = _bB.CurrentCamera
    local _QT = _QS and _QS.CFrame.LookVector or Vector3.zero
    local _QU = Vector3.new(_QT.X, 0, _QT.Z)
    if _QU.Magnitude > 0 and _QU.Unit:Dot((_QI - _QG.Position).Unit) >= 0 and _QN >= 0 then
        return false
    end
    local _QV = (_QK + _QJ * 0.15).Magnitude
    return(game.PlaceId == 15234596844 or _QD == 2) and _QO - _Pt.LastParry > 0.5 and _QV > _QL + 15.5 and _QM.Backward_Flips < 6
end
_bs:Track(_bt.Remotes.ParrySuccessAll.OnClientEvent:Connect(function(_QW, _QX)
    local _QY = _os.Player.LocalPlayer.Character
    local _QZ = _QY and _QY.PrimaryPart
    if not _QZ then
        return
    end
    for _Ra, _Rb in ipairs(_Ph()) do
        local _Rc = _Rb:FindFirstChild("zoomies")
        if not _Rc then
            continue
        end
        local _Rd = _Rc.VectorVelocity.Magnitude
        local _Re = (_QZ.Position - _PC(_Rb)).Magnitude
        if _Rd < 0.001 or _Re < 0.001 then
            continue
        end
        local _Rf = (_QZ.Position - _PC(_Rb)).Unit:Dot(_Rc.VectorVelocity.Unit)
        local _Rg = _PE()
        local _Rh = math.min(_Rd / 100, 40)
        local _Ri = _Re / _Rd - _Rg / 1000
        local _Rj = _Rd > 100
        local _Rk = 40 * math.max(_Rf, 0)
        local _Rl = 15 - math.min(_Re / 1000, 15) + _Rk + _Rh
        if _Rj and _Ri > _Rg / 10 then
            _Rl = math.max(_Rl - 15, 15)
        end
        if _QX ~= _QZ and _Re > _Rl then
            _PL(_Rb).Curving = tick()
        end
    end
end))
local _Rm = {Phantom = false, PhantomEvent = false, Dragon = false, DragonInstance = nil, Fury = false, FuryBursting = false, TornadoTime = 0, Staff = {Connection = nil, Detected = {}, RankCache = {}},}
local function _Rn()
    return _os.Config.ParrySettings.Detections
end
local function _Ro()
    _os.Global.AutoParryParried = false
end
local function _Rp()
    if _Rm.FuryBursting then
        return
    end
    _Rm.FuryBursting = true task.spawn(function()
        local _Rq = _os.Config.ParrySettings
        local _Rr, _Rs, _Rt = 0, 0, os.clock()
        while _Rm.Fury and _Rq.Detections.SlashesofFury.Enabled and _Rr < math.clamp(math.floor(_Rq.SlashesofFuryDetectionMaxParryCount), 1, 100) do
            local _Ru = os.clock()
            _Rs += _Ru - _Rt _Rt = _Ru
            local _Rv = math.clamp(_Rq.SlashesofFuryDetectionParryDelay, 0.001, 0.25)
            local _Rw = math.min(math.floor(_Rs / _Rv), 8, 100 - _Rr)
            if _Rw > 0 then
                _Rs -= _Rw * _Rv
                for _Rx = 1, _Rw do
                    pcall(_OT)
                    _Rr += 1
                end
            end
            _bx.Heartbeat:Wait()
        end
        _Rm.FuryBursting = false
    end)
end
local function _Ry(_Rz)
    if not _Rz then
        return
    end
    local _RA = _os.Player.LocalPlayer _bs:Track(_Rz:GetAttributeChangedSignal("AbilityActive"):Connect(function()
        _Rm.Fury = _RA:GetAttribute("CurrentlyEquippedAbility") == "Slashes of Fury" and _Rz:GetAttribute("AbilityActive") == true
    end))
    _bs:Track(_Rz:GetAttributeChangedSignal("FuryCatch"):Connect(function()
        if _Rz:GetAttribute("FuryCatch") == nil then
            return
        end
        if _Rn().SlashesofFury.Enabled and _Rm.Fury then
            _Rp()
        end
    end))
end do
    local _RB = _os.Player.LocalPlayer _Ry(_RB.Character)
    _bs:Track(_RB.CharacterAdded:Connect(function(_RC)
        _Rm.Fury = false _Rm.Phantom = false task.wait(0.1)
        _Ry(_RC)
    end))
    local _RD = _bt:FindFirstChild("Remotes")
    local _RE = _RD and _RD:FindFirstChild("Phantom")
    if _RE then
        _bs:Track(_RE.OnClientEvent:Connect(function(_RF, _RG)
            if typeof(_RG) == "Instance" and _RG.Name == _RB.Name then
                _Rm.PhantomEvent = true task.delay(0.35, function()
                    _Rm.PhantomEvent = false
                end)
            end
        end))
    end
    task.spawn(function()
        local _RH = _bB:FindFirstChild("Runtime") or _bB:WaitForChild("Runtime", 10)
        if not _RH then
            return
        end
        local function _RI(_RJ)
            if _RJ and _Rm.DragonInstance ~= _RJ then
                return
            end
            local _RK = _Rm.Dragon == true _Rm.Dragon = false _Rm.DragonInstance = nil
            if _RK and _Rn().GuardianDragon.Enabled then
                _Ro()
            end
            if _RK and getgenv().ApexParryDebug then
                print("[Apex dragon] Guardian Dragon ended; Auto Parry resumed")
            end
        end
        local function _RL(_RM)
            if not _RM or _RM.Name ~= "GUARDIAN_DRAGON" or _RM.Parent ~= _RH then
                return
            end
            if _Rm.DragonInstance == _RM then
                return
            end
            if _Rm.DragonInstance and _Rm.DragonInstance ~= _RM then
                _RI(_Rm.DragonInstance)
            end
            _Rm.DragonInstance = _RM _Rm.Dragon = true
            if getgenv().ApexParryDebug then
                print("[Apex dragon] Guardian Dragon detected; Auto Parry suppression active")
            end
            _bs:Track(_RM.AncestryChanged:Connect(function(_RN, _RO)
                if _RO == nil and _Rm.DragonInstance == _RM then
                    local _RP = _RH:FindFirstChild("GUARDIAN_DRAGON")
                    if _RP and _RP ~= _RM then
                        _RL(_RP)
                    else
                        _RI(_RM)
                    end
                end
            end))
        end
        _bs:Track(_bx.Heartbeat:Connect(function()
            local _RQ = _RH:FindFirstChild("GUARDIAN_DRAGON")
            if _RQ and _Rm.DragonInstance ~= _RQ then
                _RL(_RQ)
            elseif not _RQ and _Rm.DragonInstance then
                _RI(_Rm.DragonInstance)
            end
        end))
        local _RR = _RH:FindFirstChild("GUARDIAN_DRAGON")
        if _RR then
            _RL(_RR)
        end
        _bs:Track(_RH.ChildAdded:Connect(_RL))
        local function _RS(_RT)
            if not _RT or (_RT.Name ~= "maxTransmission" and _RT.Name ~= "transmissionpart") then
                return
            end
            local _RU = _RT:FindFirstChildWhichIsA("WeldConstraint")
            if not _RU then
                return
            end
            local _RV = _os.Player.LocalPlayer.Character
            local _RW = _RV and _RV.PrimaryPart
            if _RW and _RU.Part1 == _RW then
                _Rm.Phantom = true _bs:Track(_RT.AncestryChanged:Connect(function(_RX, _RY)
                    if _RY == nil then
                        _Rm.Phantom = false
                    end
                end))
            end
        end
        for _RZ, _Sa in ipairs(_RH:GetChildren()) do
            _RS(_Sa)
        end
        _bs:Track(_RH.ChildAdded:Connect(_RS))
    end)
end
local function _Sb(_Sc)
    if not _Sc or not _Sc.Parent then
        return false
    end
    if _Sc:FindFirstChild("AeroDynamicSlashVFX") then
        pcall(function()
            _Sc.AeroDynamicSlashVFX:Destroy()
        end)
        _Rm.TornadoTime = os.clock()
    end
    local _Sd = _bB:FindFirstChild("Runtime")
    local _Se = _Sd and _Sd:FindFirstChild("Tornado")
    if _Se then
        local _Sf = _Se:GetAttribute("TornadoTime") or 1
        if os.clock() - _Rm.TornadoTime < _Sf + 0.314159 then
            return true
        end
    end
    return false
end
local function _Sg(_Sh, _Si, _Sj, _Sk)
    return _Rn().GuardianDragon.Enabled == true and _Rm.Dragon == true
end
local function _Sl(_Sm, _Sn, _So, _Sp, _Sq)
    local _Sr = _Rn()
    if _Sr.Tornado.Enabled and _Sb(_Sm) then
        local _Ss = type(_Sq) == "number" and _Sq >= 0 and _Sq < 0.0085
        if not _Ss then
            return true
        end
    end
    if _Sr.Phantom.Enabled and (_Rm.Phantom or _Rm.PhantomEvent) then
        return true
    end
    if _Sr.SlashesofFury.Enabled and _Rm.Fury then
        return true
    end
    if _Sg(_Sm, _Sn, _So * 1.3, _Sp) then
        return true
    end
    return false
end
local function _St(_Su)
    local _Sv = _Rm.Staff.RankCache[_Su.UserId]
    if _Sv ~= nil then
        return _Sv
    end
    local _Sw = _Rn().Staff
    local _Sx, _Sy = pcall(function()
        return _Su:GetRankInGroup(_Sw.GroupId)
    end)
    if _Sx and type(_Sy) == "number" then
        _Rm.Staff.RankCache[_Su.UserId] = _Sy
        return _Sy
    end
    return 0
end
local function _Sz(_SA)
    local _SB = _os.Player.LocalPlayer
    if not _SA or _SA == _SB or _Rm.Staff.Detected[_SA.UserId] then
        return
    end
    task.spawn(function()
        local _SC = _Rn().Staff
        local _SD = _St(_SA)
        if _SD < _SC.MinRank or _Rm.Staff.Detected[_SA.UserId] then
            return
        end
        _Rm.Staff.Detected[_SA.UserId] = true
        if _SC.Kick then
            _oa.new("Apex", "Staff detected: " .. _SA.Name .. " (rank " .. _SD .. "). Leaving.", 8)
            task.wait(0.2)
            _SB:Kick("\\010[Apex]\\010Staff member in session: " .. _SA.Name)
        else
            _oa.new("Apex", "STAFF DETECTED: " .. _SA.Name .. " (rank " .. _SD .. ")", 8)
        end
    end)
end
local function _SE()
    local _SF = _Rn().Staff
    if _SF.Enabled then
        if not _Rm.Staff.Connection then
            _Rm.Staff.Connection = _bu.PlayerAdded:Connect(_Sz)
            _bs:Track(_Rm.Staff.Connection)
        end
        for _SG, _SH in ipairs(_bu:GetPlayers()) do
            _Sz(_SH)
        end
    else
        if _Rm.Staff.Connection then
            _Rm.Staff.Connection:Disconnect()
            _Rm.Staff.Connection = nil
        end
        table.clear(_Rm.Staff.Detected)
    end
end
local function _SI()
    local _SJ = nil
    local _SK = math.huge
    local _SL = _Jx()
    if not _SL or not _SL.PrimaryPart then
        return nil
    end
    for _SM, _SN in ipairs(_bB.Alive:GetChildren()) do
        if _SN ~= _SL and _SN.PrimaryPart then
            local _SO = (_SL.PrimaryPart.Position - _SN.PrimaryPart.Position).Magnitude
            if _SO < _SK then
                _SK = _SO _SJ = _SN
            end
        end
    end
    return _SJ, _SK
end
local _SP = nil
local _SQ = nil
local _SR = nil
local _SS = 0 getgenv().ApexParryDebug = getgenv().ApexParryDebug or getgenv().InvisParryDebug
local _ST = {Cfg = {RearmTimeout = 1.0, SignalParry = true, RiseY = 0.55, RiseHeight = 6, DiveMult = 1.21, FeetDepth = 30, TurnAwayStep = 0.02, ContactStuds = 6, StaleAfter = 0.25,}, FrameEma = 1 / 60, FrameLast = 1 / 60, AutoSendInProgress = false, PingEma = nil, Jitter = 0, States = setmetatable({}, {__mode = "k"}),}
local _SU = {ManualValue = tonumber(_os.Config.ParrySettings.AutoParryAccuracy) or 50, CurrentFPS = 0, CurrentRecommended = tonumber(_os.Config.ParrySettings.AutoParryAccuracy) or 50, LastStatusUpdate = 0, AppliedCalibration = false,}
local function _SV(_SW)
    _SW = math.max(tonumber(_SW) or 0, 0)
    return math.clamp(71 + (_SW * 0.1), 1, 100)
end
local function _SX(_SY)
    local _SZ = _os.Config.ParrySettings
    local _Ta = math.max(_ST.FrameEma, _ST.FrameLast, 1 / 240)
    local _Tb = math.floor((1 / _Ta) + 0.5)
    local _Tc = math.floor(_SV(_Tb) + 0.5)
    _SU.CurrentFPS = _Tb _SU.CurrentRecommended = _Tc
    if _SZ.AutoParryAutoAccuracy == true then
        _SZ.AutoParryAccuracy = _Tc _SU.AppliedCalibration = true
    elseif _SU.AppliedCalibration then
        _SZ.AutoParryAccuracy = _SU.ManualValue _SU.AppliedCalibration = false
    end
    if _SQ and _SY - _SU.LastStatusUpdate >= 0.5 then
        _SU.LastStatusUpdate = _SY
        local _Td
        if _SZ.AutoParryAutoAccuracy ~= true then
            _Td = string.format("UPD | FPS: %d | Auto Accuracy: OFF | Manual: %d%%", _Tb, math.floor(_SU.ManualValue + 0.5))
        else
            _Td = string.format("UPD | FPS: %d | Recommended Accuracy: %d%%", _Tb, _Tc)
        end
        pcall(function()
            _SQ:SetValue(_Td)
        end)
    end
end do
    local _Te = 0 _bs:Track(_bx.Heartbeat:Connect(function(_Tf)
        _Tf = math.clamp(_Tf, 1 / 240, 0.25)
        _ST.FrameLast = _Tf _ST.FrameEma += (_Tf - _ST.FrameEma) * 0.1
        local _Tg = os.clock()
        _SX(_Tg)
        if _Tg >= _Te then
            _Te = _Tg + 0.1
            local _Th = _PE()
            if type(_Th) == "number" and _Th > 0 and _Th < 5000 then
                if _ST.PingEma == nil then
                    _ST.PingEma = _Th
                else
                    _ST.Jitter += (math.abs(_Th - _ST.PingEma) - _ST.Jitter) * 0.2 _ST.PingEma += (_Th - _ST.PingEma) * 0.2
                end
            end
        end
    end))
end
function _ST.Latency()
    local _Ti = math.clamp(_ST.FrameEma, 1 / 240, 0.25)
    local _Tj = tonumber(_PE()) or 0
    if _Tj < 0 or _Tj > 5000 then
        _Tj = tonumber(_ST.PingEma) or 0
    end
    return _Tj / 1000 + _Ti, _Tj, _Ti
end
local _Tk = {Cfg = {MinSpeed = 35, MinDistance = 10, History = 10, HistoryWindow = 0.14, MinDt = 0.006, StaleAfter = 0.35, AlignEnter = 0.68, AlignExit = 0.82, HardAlign = 0.30, MinTurnAngle = 0.42, HardTurnAngle = 0.20, MinDotDrop = 0.18, MinTurnRate = 3.8, SmoothAngleAlpha = 0.85, EnterConfirm = 0.018, ExitConfirm = 0.05, MinHold = 0.07, MaxHold = 0.45, CoolDown = 0.12,}, States = setmetatable({}, {__mode = "k"}),}
function _Tk.Update(_Tl, _Tm, _Tn, _To, _Tp, _Tq)
    local _Tr = _Tk.Cfg
    local _Ts = _To.Magnitude
    local _Tt = _Tm - _Tn
    local _Tu = _Tt.Magnitude
    if _Ts < _Tr.MinSpeed or _Tu <= _Tr.MinDistance then
        local _Tv = _Tk.States[_Tl]
        if _Tv and _Tv.Held and _Tp - (_Tv.HeldAt or _Tp) < _Tr.MinHold then
            return true, _Tv.Reason, _Tv
        end
        _Tk.States[_Tl] = nil
        return false, "below-heavy-curve-threshold", nil
    end
    if _Tu < 0.001 then
        return false, "invalid-distance", nil
    end
    local _Tw = _Tt / _Tu
    local _Tx = _To / _Ts
    local _Ty = math.clamp(_Tx:Dot(_Tw), - 1, 1)
    local _Tz = math.asin(_Ty)
    local _TA = _Tk.States[_Tl]
    if not _TA or _Tp - (_TA.T or 0) > _Tr.StaleAfter then
        _TA = {T = _Tp, Dir = _Tx, LastDot = _Ty, SmoothAngle = _Tz, TurnRate = 0, DotHistory = {{Dot = _Ty, T = _Tp}}, VelocityHistory = {{Dir = _Tx, T = _Tp}}, HeavySamples = 0, Held = false, Reason = "", HeldAt = 0, EnterSince = nil, ExitSince = nil, CoolUntil = 0,}
        _Tk.States[_Tl] = _TA
        return false, "sampling", _TA
    end
    local _TB = _Tp - _TA.T
    if _TB < _Tr.MinDt then
        return _TA.Held, _TA.Reason, _TA
    end
    local _TC = math.acos(math.clamp(_TA.Dir:Dot(_Tx), - 1, 1))
    local _TD = _TC / math.max(_TB, 0.001)
    _TA.TurnRate = _TA.TurnRate + (_TD - _TA.TurnRate) * 0.55 _TA.SmoothAngle = _TA.SmoothAngle + (_Tz - _TA.SmoothAngle) * _Tr.SmoothAngleAlpha
    local _TE = math.sin(_TA.SmoothAngle)
    local _TF = _TA.DotHistory table.insert(_TF, {Dot = _Ty, T = _Tp})
    while#_TF > _Tr.History do
        table.remove(_TF, 1)
    end
    while#_TF > 1 and _Tp - _TF[1].T > _Tr.HistoryWindow do
        table.remove(_TF, 1)
    end
    local _TG = _TA.VelocityHistory table.insert(_TG, {Dir = _Tx, T = _Tp})
    while#_TG > _Tr.History do
        table.remove(_TG, 1)
    end
    local _TH = _Ty
    for _TI, _TJ in ipairs(_TF) do
        if _TJ.Dot > _TH then
            _TH = _TJ.Dot
        end
    end
    local _TK = _TH - _Ty
    local _TL = math.clamp((tonumber(_Tq) or 0) / 1000 * 0.08, 0, 0.025)
    local _TM = _Tr.AlignEnter + _TL
    local _TN = _TC >= _Tr.MinTurnAngle and _TB <= _Tr.HistoryWindow and _TA.TurnRate >= _Tr.MinTurnRate and _Ty < _TM
    local _TO = _TK >= _Tr.MinDotDrop and _Ty < _Tr.AlignExit
    local _TP = _Ty <= _Tr.HardAlign and (_TC >= _Tr.HardTurnAngle or _TK >= _Tr.MinDotDrop)
    local _TQ = _TE < 0.48 and _Ty < _Tr.AlignEnter and _TA.TurnRate >= _Tr.MinTurnRate
    local _TR = _Ts >= _Tr.MinSpeed and _Tu > _Tr.MinDistance and (_TP or (_TN and _TO) or _TQ)
    if _TR then
        _TA.HeavySamples = math.min((_TA.HeavySamples or 0) + 1, 6)
        _TA.EnterSince = _TA.EnterSince or _Tp
    else
        _TA.HeavySamples = math.max((_TA.HeavySamples or 0) - 1, 0)
        if not _TA.Held then
            _TA.EnterSince = nil
        end
    end
    local _TS = _TP and "Ayla heavy redirect" or (_TN and "Ayla sharp turn") or (_TO and "Ayla aim shift") or (_TQ and "Ayla sustained curve") or "" _TA.HeavyCurve = _TR _TA.HeavyCurveReason = _TS
    if not _TA.Held then
        local _TT = _TP or (_TA.HeavySamples >= 2 and _TA.EnterSince ~= nil and _Tp - _TA.EnterSince >= _Tr.EnterConfirm)
        if _TT and _Tp >= (_TA.CoolUntil or 0) then
            _TA.Held = true _TA.Reason = _TS ~= "" and _TS or "Ayla heavy curve" _TA.HeldAt = _Tp _TA.ExitSince = nil _TA.EnterSince = nil
        end
    else
        if _TR and _TS ~= "" then
            _TA.Reason = _TS
        end
        local _TU = _Ty >= _Tr.AlignExit and _TA.TurnRate < 2.0
        if _Tp - _TA.HeldAt >= _Tr.MaxHold then
            _TA.Held = false _TA.Reason = "" _TA.ExitSince = nil _TA.CoolUntil = _Tp + _Tr.CoolDown
        elseif _TU and _Tp - _TA.HeldAt >= _Tr.MinHold then
            _TA.ExitSince = _TA.ExitSince or _Tp
            if _Tp - _TA.ExitSince >= _Tr.ExitConfirm then
                _TA.Held = false _TA.Reason = "" _TA.ExitSince = nil
            end
        else
            _TA.ExitSince = nil
        end
    end
    _TA.Dir = _Tx _TA.LastDot = _Ty _TA.SmoothDot = _TE
    return _TA.Held, _TA.Reason, _TA
end
local _TV = os.clock()
local _TW = setmetatable({}, {__mode = "k"})
local function _TX(_TY, _TZ, _Ua, _Ub, _Uc, _Ud, _Ue, _Uf)
    if not _TY or _Uc < 0.001 or _Ud < 1 then
        return false, "below-virex-curve-threshold", nil
    end
    local _Ug = _TW[_TY]
    if not _Ug then
        _Ug = {LerpRadians = 0, LastWarping = _TV, Curving = _TV,}
        _TW[_TY] = _Ug
    end
    local _Uh = _TZ - _Ua
    local _Ui = _Uh / _Uc
    local _Uj = _Ub / _Ud
    local _Uk = _Ui:Dot(_Uj)
    local _Ul = math.max(0, (tonumber(_Ue) or 0) / 1000)
    local _Um = _Uc / _Ud - _Ul
    local _Un = math.clamp(0.55 - (_Ul * 0.75), - 1, 0.45)
    local _Uo = math.min(_Ud / 100, 45)
    local _Up = 15 - math.min(_Uc / 1000, 15) + _Uo
    local _Uq = math.asin(math.clamp(_Uk, - 1, 1))
    _Ug.LerpRadians = _Ug.LerpRadians + (_Uq - _Ug.LerpRadians) * 0.85
    if _Ug.LerpRadians < 0.016 then
        _Ug.LastWarping = _Uf
    end
    if _Uc < (_Up * 0.85) then
        return false, "virex-near-contact-bypass", _Ug
    end
    if(_Uf - _Ug.LastWarping) < (_Um / 1.4) then
        return true, "virex-last-warping", _Ug
    end
    if(_Uf - _Ug.Curving) < (_Um / 1.1) then
        return true, "virex-recent-curving-event", _Ug
    end
    return _Uk < _Un, _Uk < _Un and "virex-dot-threshold" or "virex-clear", _Ug
end
local function _Ur(_Us, _Ut, _Uu)
    local _Uv = math.max(0, tonumber(_Us) or 0)
    local _Uw = math.clamp(tonumber(_Uu) or 100, 1, 100)
    local _Ux = 0.7 + (_Uw - 1) * (0.9 / 99)
    local _Uy = math.min(math.max(_Uv - 9.5, 0), 650)
    local _Uz = (2.4 + _Uy * 0.002) * _Ux
    local _UA = math.clamp((tonumber(_Ut) or 0) / 100, 5, 17)
    return _UA + math.max(_Uv / _Uz, 9.5)
end
local function _UB(_UC, _UD, _UE, _UF, _UG, _UH, _UI)
    local _UJ = _Ur(_UD, _UF, _UH)
    local _UK = _UJ
    if _UI then
        _UK = _UK * math.max(1, tonumber(_UC.DiveMult) or 1.21)
    end
    return _UK
end
function _ST.Evaluate(_UL, _UM, _UN, _UO, _UP, _UQ, _UR, _US, _UT, _UU, _UV)
    local _UW = _ST.States
    if not _UM then
        _UW[_UL] = nil _Tk.States[_UL] = nil _TW[_UL] = nil
        return nil
    end
    local _UX = _ST.Cfg
    local _UY = _UW[_UL]
    if not _UY or _UQ - _UY.LastSeen > _UX.StaleAfter then
        _UY = {LastSeen = _UQ, Out = {}}
        _UW[_UL] = _UY
    end
    _UY.LastSeen = _UQ
    local _UZ = _UY.Out
    local _Va = _UU or (_UN - _UO)
    local _Vb = _US or _Va.Magnitude
    local _Vc = _UT or _UP.Magnitude
    if _Vb < 0.001 then
        return nil
    end
    local _Vd = _Va / _Vb
    local _Ve = _Vc > 0.001 and (_UP / _Vc) or Vector3.zero
    local _Vf = _UP:Dot(_Vd)
    local _Vg = _Vc > 0.001 and (_Vf / _Vc) or 0
    local _Vh = _UY.Velocity and (_UP - _UY.Velocity)
    if not _Vh or _Vh:Dot(_Vh) > 0.0001 then
        _UY.TurningAway = _UY.Align ~= nil and _Vg < _UY.Align - _UX.TurnAwayStep _UY.TurningToward = _UY.Align ~= nil and _Vg > _UY.Align + _UX.TurnAwayStep
        if _UY.TurningAway then
            _UY.TurnAwayAt = _UQ
        end
        if _UY.TurningToward then
            _UY.TurnTowardAt = _UQ
        end
        _UY.Velocity, _UY.Align = _UP, _Vg
    end
    local _Vi = _UO.Y - _UN.Y
    local _Vj = _Ve.Y > _UX.RiseY and _Vi > _UX.RiseHeight
    local _Vk = _Ve.Y < - _UX.RiseY and _Vi > _UX.RiseHeight
    if _Vj then
        _UY.Rose, _UY.Dived = true, false
    elseif _Vk then
        _UY.Rose, _UY.Dived = true, true
    elseif _UY.Rose and _Ve.Y < 0 then
        _UY.Dived = true
    end
    local _Vl = _UN.Y - _UO.Y
    local _Vm = _Va.X * _Va.X + _Va.Z * _Va.Z
    local _Vn = _Vl > 1 and _Vl <= _UX.FeetDepth
    local _Vo = _Vl > 15 and _Vl <= _UX.FeetDepth
    if _Vn then
        _UY.Rose, _UY.Dived = false, false
    end
    _UZ.Closing, _UZ.Align = math.max(_Vf, 0), _Vg _UZ.Dived = _UY.Dived == true and _Ve.Y < 0 _UZ.Rising = _Vj == true _UZ.TurnTowardAt = _UY.TurnTowardAt or 0 _UZ.TurnToward = _UZ.TurnTowardAt > 0 and (_UQ - _UZ.TurnTowardAt) <= 0.14 and _Vg > 0.05 _UZ.UnderFeet = _Vo and _Vm <= _UX.FeetRadius * _UX.FeetRadius
    if _UV == nil then
        _UV = _os.Config.AutoParry.AntiCurveEnabled == true
    end
    local _Vp, _Vq, _Vr = false, "virex-clear", nil
    if _UV then
        _Vp, _Vq, _Vr = _TX(_UL, _UN, _UO, _UP, _Vb, _Vc, _UR or 0, _UQ)
    end
    _UZ.RusoCurved = _Vp _UZ.HeavyCurve = false _UZ.CurveSuspect = _Vp _UZ.Hold = _Vp _UZ.Reason = _Vq or "virex-clear"
    return _UZ
end
_Or = (function()
    local _Vs = {LastPoll = 0, CachedActive = false, AbilityWasActive = false, ActiveOwner = nil, Owner = nil, OwnerName = nil, HoldUntilBallMoves = false, HeldBall = nil, AnchorPosition = nil, LastPosition = nil, LastNoticeState = false, LastNoticeOwner = nil,}
    local _Vt = 0.85
    local function _Vu(_Vv, _Vw)
        if not _Vv or _Vv.Parent ~= _bu then
            return false, nil, nil
        end
        local _Vx = _Vv.Character
        local _Vy = tostring(_Vv:GetAttribute("CurrentlyEquippedAbility") or (_Vx and _Vx:GetAttribute("CurrentlyEquippedAbility")) or "")
        local _Vz = tonumber(_Vv:GetAttribute("AbilityDuration")) or tonumber(_Vx and _Vx:GetAttribute("AbilityDuration"))
        local _VA = tonumber(_Vv:GetAttribute("AbilityDurationStart")) or tonumber(_Vx and _Vx:GetAttribute("AbilityDurationStart"))
        if _Vy == "Telekinesis" and _Vz and _Vz > 0 and _VA then
            local _VB = _VA + math.clamp(_Vz, 0.1, 12) + 0.30
            if _Vw >= _VA - 0.75 and _Vw <= _VB then
                return true, _VA, _VB
            end
        end
        local _VC = _Vx and _Vx:FindFirstChildOfClass("Humanoid")
        local _VD = _VC and _VC:FindFirstChildOfClass("Animator")
        if _VD then
            local _VE, _VF = pcall(function()
                return _VD:GetPlayingAnimationTracks()
            end)
            if _VE and type(_VF) == "table" then
                for _VG, _VH in ipairs(_VF) do
                    local _VI = tostring(_VH.Name or ""):lower()
                    local _VJ = "" pcall(function()
                        _VJ = tostring(_VH.Animation and _VH.Animation.Name or ""):lower()
                    end)
                    if _VH.IsPlaying and (_VI == "telekinesis" or _VJ == "telekinesis") then
                        return true, _Vw, _Vw + 0.35
                    end
                end
            end
        end
        for _VK, _VL in ipairs({_Vv, _Vx}) do
            if _VL then
                for _VM, _VN in ipairs({"TelekinesisActive", "IsTelekinesisActive", "UsingTelekinesis"}) do
                    local _VO, _VP = pcall(function()
                        return _VL:GetAttribute(_VN)
                    end)
                    if _VO and _VP == true then
                        return true, _Vw, _Vw + 0.35
                    end
                end
            end
        end
        return false, nil, nil
    end
    local function _VQ()
        local _VR, _VS = {}, {}
        local function _VT(_VU)
            if not _VU then
                return
            end
            local _VV, _VW = pcall(function()
                return _VU:GetChildren()
            end)
            if not _VV or type(_VW) ~= "table" then
                return
            end
            for _VX, _VY in ipairs(_VW) do
                if _VY and _VY.Parent and _VY:GetAttribute("realBall") and not _VS[_VY] then
                    _VS[_VY] = true table.insert(_VR, _VY)
                end
            end
        end
        _VT(_os.Balls)
        _VT(_bB:FindFirstChild("TrainingBalls"))
        return _VR
    end
    local function _VZ(_Wa)
        local _Wb = _Wa and _Wa.Character
        if not _Wb then
            return nil
        end
        return _Wb:FindFirstChild("HumanoidRootPart") or _Wb.PrimaryPart
    end
    local function _Wc(_Wd)
        local _We = _VZ(_Wd)
        if not _We then
            return nil
        end
        local _Wf, _Wg, _Wh = nil, nil, math.huge
        for _Wi, _Wj in ipairs(_VQ()) do
            local _Wk, _Wl = pcall(function()
                return _PC(_Wj)
            end)
            if _Wk and typeof(_Wl) == "Vector3" then
                local _Wm = (_Wl - _We.Position).Magnitude
                local _Wn = tostring(_Wj:GetAttribute("target") or "")
                local _Wo = _Wm
                if _Wn == _Wd.Name then
                    _Wo -= 10000
                end
                if _Wo < _Wh then
                    _Wf, _Wg, _Wh = _Wj, _Wl, _Wo
                end
            end
        end
        return _Wf, _Wg
    end
    local function _Wp(_Wq)
        local _Wr, _Ws = _Wc(_Wq)
        _Vs.HeldBall = _Wr _Vs.AnchorPosition = _Ws _Vs.LastPosition = _Ws
        if _Wr and getgenv().ApexParryDebug then
            local _Wt = 0
            local _Wu = _VZ(_Wq)
            if _Wu then
                _Wt = (_Ws - _Wu.Position).Magnitude
            end
            print(string.format("[Apex TK] tracking ball for %s (%.1f studs)", _Wq.Name, _Wt))
        end
        return _Wr ~= nil
    end
    local function _Wv(_Ww)
        _Vs.HoldUntilBallMoves = true _Vs.Owner = _Ww _Vs.OwnerName = _Ww and _Ww.Name or "Unknown" _Vs.HeldBall = nil _Vs.AnchorPosition = nil _Vs.LastPosition = nil _Wp(_Ww)
        if getgenv().ApexParryDebug then
            print("[Apex TK] detected use; Auto Parry paused until tracked ball moves")
        end
    end
    local function _Wx()
        if not _Vs.HoldUntilBallMoves then
            return
        end
        local _Wy = _Vs.HeldBall
        if not _Wy or not _Wy.Parent then
            _Wp(_Vs.Owner)
            return
        end
        local _Wz, _WA = pcall(function()
            return _PC(_Wy)
        end)
        if not _Wz or typeof(_WA) ~= "Vector3" then
            return
        end
        if not _Vs.AnchorPosition then
            _Vs.AnchorPosition = _WA _Vs.LastPosition = _WA
            return
        end
        local _WB = (_WA - _Vs.AnchorPosition).Magnitude _Vs.LastPosition = _WA
        if _WB >= _Vt then
            _Vs.HoldUntilBallMoves = false _Vs.HeldBall = nil _Vs.AnchorPosition = nil _Vs.LastPosition = nil
            if getgenv().ApexParryDebug then
                print(string.format("[Apex TK] ball moved %.2f studs; Auto Parry re-armed", _WB))
            end
        end
    end
    return function(_WC)
        local _WD = _os.Config.Tools
        if not _WD or _WD.TelekinesisDetection == false then
            _Vs.LastPoll = 0 _Vs.CachedActive = false _Vs.AbilityWasActive = false _Vs.ActiveOwner = nil _Vs.Owner = nil _Vs.OwnerName = nil _Vs.HoldUntilBallMoves = false _Vs.HeldBall = nil _Vs.AnchorPosition = nil _Vs.LastPosition = nil _Vs.LastNoticeState = false _Vs.LastNoticeOwner = nil _os.Global.TelekinesisActive = false _os.Global.TelekinesisOwner = nil _os.Global.TelekinesisWaitingForBallMovement = false
            return false
        end
        local _WE = os.clock()
        if not _WC and _WE - _Vs.LastPoll < 0.045 then
            return _Vs.CachedActive
        end
        _Vs.LastPoll = _WE
        local _WF = _bB:GetServerTimeNow()
        local _WG, _WH = nil, math.huge
        for _WI, _WJ in ipairs(_bu:GetPlayers()) do
            local _WK, _WL = _Vu(_WJ, _WF)
            if _WK then
                local _WM = _WL or _WF
                if _WM < _WH then
                    _WG = _WJ _WH = _WM
                end
            end
        end
        if _WG then
            local _WN = _WG ~= _Vs.ActiveOwner
            if not _Vs.AbilityWasActive or _WN then
                _Wv(_WG)
            end
            _Vs.ActiveOwner = _WG _Vs.AbilityWasActive = true
        else
            _Vs.AbilityWasActive = false _Vs.ActiveOwner = nil
        end
        _Wx()
        local _WO = _Vs.HoldUntilBallMoves == true _Vs.CachedActive = _WO _os.Global.TelekinesisActive = _WO _os.Global.TelekinesisOwner = _WO and _Vs.OwnerName or nil _os.Global.TelekinesisWaitingForBallMovement = _WO
        if _WO and (not _Vs.LastNoticeState or _Vs.LastNoticeOwner ~= _Vs.OwnerName) then
            pcall(function()
                _oa.new("Apex", "Telekinesis detected" .. (_Vs.OwnerName and (" from " .. _Vs.OwnerName) or "") .. ". Parry paused until the ball moves.", 3)
            end)
        elseif not _WO and _Vs.LastNoticeState then
            pcall(function()
                _oa.new("Apex", "Ball movement detected. Parry automation resumed.", 3)
            end)
        end
        _Vs.LastNoticeState = _WO _Vs.LastNoticeOwner = _WO and _Vs.OwnerName or nil
        return _WO
    end
end)()
local function _WP()
    local _WQ = _os.Global
    local _WR = _WQ.AutoAbilityParryBlock
    if not _WR then
        return false
    end
    local _WS = _WR.Ball
    local _WT = not _WS or not _WS.Parent or _WS:GetAttribute("target") ~= _WR.Target
    local _WU = os.clock() - (_WR.StartedAt or 0) > 1.5
    if _WT or _WU then
        _WQ.AutoAbilityParryBlock = nil
        return false
    end
    return true
end
function _ST.IsLobbyBall(_WV)
    local _WW = _bB:FindFirstChild("TrainingBalls")
    return _WV ~= nil and _WW ~= nil and (_WV == _WW or _WV:IsDescendantOf(_WW))
end
function _ST.MakeFrameContext(_WX, _WY, _WZ, _Xa, _Xb, _Xc, _Xd)
    local _Xe = _os.Config
    local _Xf = _ST.IsLobbyBall(_WX) and _Xe.LobbyAutoParry.Enabled == true
    return{Character = _WY, Root = _WZ, RootPos = _WZ.Position, Now = _Xa or os.clock(), PingMs = _Xb or 0, Frame = _Xc or _ST.FrameLast, Balls = _Xd, PlayerName = tostring(_os.Player.LocalPlayer), LobbyMode = _Xf, Accuracy = _Xf and _Xe.ParrySettings.LobbyAutoParryAccuracy or _Xe.ParrySettings.AutoParryAccuracy, AntiCurveEnabled = _Xf and _Xe.LobbyAutoParry.AntiCurveEnabled == true or (not _Xf and _Xe.AutoParry.AntiCurveEnabled == true), AnimationFix = _Xf and _Xe.LobbyAutoParry.AnimationFix == true or (not _Xf and _Xe.AutoParry.AnimationFix == true),}
end
function _ST.Active(_Xg)
    local _Xh = _os.Config
    local _Xi = _Xh.ParrySettings.Detections.GuardianDragon
    if _Xi and _Xi.Enabled == true and _Rm.Dragon == true then
        return false
    end
    local _Xj = _ST.IsLobbyBall(_Xg)
    local _Xk = _Xj and _Xh.LobbyAutoParry.Enabled == true or (not _Xj and _Xh.AutoParry.Enabled == true)
    if _Or() or _WP() then
        return false
    end
    if not _Xk or _Xh.TriggerBot.Enabled == true then
        return false
    end
    return not (_Xh.AutoSpamParry.Spamming or _Xh.ManualSpamParry.Spamming)
end
function _ST.TrackUnTargeted(_Xl, _Xm, _Xn, _Xo, _Xp, _Xq, _Xr)
    local _Xs = _ST.Cfg
    local _Xt = _ST.States[_Xl]
    if not _Xt or _Xp - (_Xt.LastSeen or 0) > _Xs.StaleAfter then
        _Xt = {LastSeen = _Xp, Out = {}, SampleCount = 0}
        _ST.States[_Xl] = _Xt
    end
    local _Xu = _Xm - _Xn
    local _Xv = _Xu.Magnitude
    if _Xv < 0.001 then
        _Xt.LastSeen = _Xp _Xt.SampleCount = (_Xt.SampleCount or 0) + 1
        return
    end
    local _Xw = _Xo.Magnitude
    local _Xx = _Xu / _Xv
    local _Xy = _Xo:Dot(_Xx)
    local _Xz = _Xw > 0.001 and (_Xy / _Xw) or 0
    local _XA = _Xt.Velocity and (_Xo - _Xt.Velocity)
    if not _XA or _XA:Dot(_XA) > 0.0001 then
        _Xt.TurningAway = _Xt.Align ~= nil and _Xz < _Xt.Align - _Xs.TurnAwayStep
        if _Xt.TurningAway then
            _Xt.TurnAwayAt = _Xp
        end
        _Xt.Velocity, _Xt.Align = _Xo, _Xz
    end
    local _XB = _Xw > 0.001 and (_Xo / _Xw) or Vector3.zero
    local _XC = _Xn.Y - _Xm.Y
    local _XD = _XB.Y > _Xs.RiseY and _XC > _Xs.RiseHeight
    local _XE = _XB.Y < - _Xs.RiseY and _XC > _Xs.RiseHeight
    if _XD then
        _Xt.Rose, _Xt.Dived = true, false
    elseif _XE then
        _Xt.Rose, _Xt.Dived = true, true
    elseif _Xt.Rose and _XB.Y < 0 then
        _Xt.Dived = true
    end
    local _XF = _Xm.Y - _Xn.Y
    if _XF > 1 and _XF <= _Xs.FeetDepth then
        _Xt.Rose, _Xt.Dived = false, false
    end
    if _Xw >= 1 and _Xr then
        _TX(_Xl, _Xm, _Xn, _Xo, _Xv, _Xw, _Xq or 0, _Xp)
    end
    _Xt.LastSeen = _Xp _Xt.SampleCount = (_Xt.SampleCount or 0) + 1
end
function _ST.Step(_XG, _XH, _XI)
    local _XJ = _os
    local _XK = _XJ.Global
    local _XL = _XJ.Config
    local _XM = _ST.Cfg
    local _XN = _XL.ParrySettings.Detections.GuardianDragon
    if _XN and _XN.Enabled == true and _Rm.Dragon == true then
        _XK.AutoParryCurrentAccuracy = 0 _XK.AutoParryParried = false
        return
    end
    if _Or() or _WP() then
        _XK.AutoParryCurrentAccuracy = 0
        return
    end
    local _XO = _XG:FindFirstChild("zoomies")
    if not _XO then
        return
    end
    local _XP = _XJ.Parry[_XG]
    if not _XP then
        return
    end
    if _XP.AutoParryLocked == nil then
        _XP.AutoParryLocked = false
    end
    if type(_XP.AutoParryLockAt) ~= "number" then
        _XP.AutoParryLockAt = 0
    end do
        local _XQ = _ST.States[_XG]
        if _XQ then
            _XQ.LastStepAt = os.clock()
        end
    end
    local _XR = _XI and _XI.Character or _Jx()
    local _XS = _XI and _XI.Root or (_XR and _XR.PrimaryPart)
    if not _XS then
        return
    end
    local _XT = _XI and _XI.Now or os.clock()
    local _XU = _XG:GetAttribute("target")
    local _XV = _XO.VectorVelocity
    local _XW = _XI and _XI.RootPos or _XS.Position
    local _XX = _XG.Position
    local _XY = _XW - _XX
    local _XZ = _XY.Magnitude
    local _Ya = _XV.Magnitude
    local _Yb = _XI and _XI.PlayerName or tostring(_XJ.Player.LocalPlayer)
    local _Yc = _XU == _Yb
    local _Yd = _XI and _XI.Accuracy
    if _Yd == nil then
        _Yd = _XL.ParrySettings.AutoParryAccuracy
    end
    local _Ye = _XI and _XI.AntiCurveEnabled
    if _Ye == nil then
        _Ye = _XL.AutoParry.AntiCurveEnabled == true
    end
    local _Yf = _XI and _XI.AnimationFix
    if _Yf == nil then
        _Yf = _XL.AutoParry.AnimationFix == true
    end
    local _Yg, _Yh
    if _XI then
        _Yg = _XI.PingMs or 0 _Yh = _XI.Frame or _ST.FrameLast
    else
        local _Yi, _Yj, _Yk = _ST.Latency()
        _Yg, _Yh = _Yj, _Yk
    end
    if not _Yc then
        _ST.TrackUnTargeted(_XG, _XW, _XX, _XV, _XT, _Yg, _Ye)
        return
    end
    if _XP.AutoParryLocked == true then
        local _Yl = tonumber(_XP.AutoParryLastSendAt) or tonumber(_XP.AutoParryLockAt) or 0
        local _Ym = _Yl > 0 and (_XT - _Yl) or math.huge
        if _Ym < math.max(0, tonumber(_XM.RearmTimeout) or 1) then
            return
        end
        _XP.AutoParryLocked = false _XP.AutoParryLockAt = 0
        if getgenv().ApexParryDebug then
            print(string.format("[Apex parry] per-ball anti-repeat timeout released (%.0f ms)", _Ym * 1000))
        end
    end
    local _Yn = _ST.Evaluate(_XG, true, _XW, _XX, _XV, _XT, _Yg, _XZ, _Ya, _XY, _Ye)
    local _Yo = _Yn and _Yn.Closing or _Ya
    local _Yp = _UB(_XM, _Ya, _Yo, _Yg, _Yh, _Yd, _Yn and _Yn.Dived)
    local _Yq = math.clamp(tonumber(_XL.ParrySettings.AutoParryRangeMultiplier) or 0, 0, 5)
    local _Yr = 1 + (_Yq * 0.1)
    _Yp *= _Yr _XK.AutoParryCurrentAccuracy = _Yp _XK.AutoParryCurrentRangeMultiplier = _Yr
    if _Yc and _SP then
        _SP:SetValue(string.format("Accuracy: %d%% | Range: x%.1f | Effective: %.1f studs", math.floor(math.clamp(tonumber(_Yd) or 1, 1, 100) + 0.5), _Yr, _Yp))
    end
    local _Ys = _XZ > 1e-3 and _XV:Dot(_XY / _XZ) or 0
    local _Yt = math.max(0, _Ys)
    if _XP.AutoParrySending then
        return
    end
    if _XG:FindFirstChild("ComboCounter") then
        return
    end
    if _XS:FindFirstChild("SingularityCape") then
        return
    end
    if _XL.ParrySettings.Detections.InfinityBall.Enabled and _XL.ParrySettings.Detections.InfinityBall.Flag then
        return
    end
    if _XL.ParrySettings.Detections.DeathSlashBall.Enabled and _XL.ParrySettings.Detections.DeathSlashBall.Flag then
        return
    end
    if _XL.ParrySettings.Detections.TimeHole.Enabled and _XL.ParrySettings.Detections.TimeHole.Flag then
        return
    end
    local _Yu = math.huge
    if _Yt > 1 then
        _Yu = math.max(0, (_XZ - (_XM.ContactStuds or 6)) / _Yt)
    end
    if _Sl(_XG, _XZ, _Yp, _XI and _XI.Balls, _Yu) then
        return
    end
    if not (_Yc and _Yn) then
        return
    end
    local _Yv = _Ye == true
    local _Yw = _XZ <= _Yp
    if _Yv and _Yn.Hold then
        _Yw = false
    end
    local _Yx = _Yc and _Yw
    if _Yx then
        local _Yy = _XT - _XP.LastParry
        if _Yy > 0.25 and _Yf and _XL.ParrySettings.ParryMethod ~= "Legit" then
            _JU()
        end
        if getgenv().ApexParryDebug then
            print(string.format("[Apex parry] dist=%.1f radius=%.1f speed=%.0f align=%.3f hold=%s ping=%.0f frame=%.1fms", _XZ, _Yp, _Ya, _Yn.Align, _Yn.Reason, _Yg, _Yh * 1000))
        end
        local _Yz, _YA = false, "send-not-attempted"
        if _XP.AutoParrySending or _ST.AutoSendInProgress then
            return
        end
        _XP.AutoParrySending = true _ST.AutoSendInProgress = true
        local _YB, _YC, _YD = pcall(function()
            return _OT()
        end)
        _ST.AutoSendInProgress = false _XP.AutoParrySending = false
        if _YB then
            _Yz, _YA = _YC, _YD or _YA
        else
            _YA = "sender-error: " .. tostring(_YC)
        end
        if not _Yz then
            if getgenv().ApexParryDebug then
                print(string.format("[Apex parry] send not completed (%s); retrying", tostring(_YA)))
            end
            return
        end
        local _YE = os.clock()
        _XP.AutoParryLastSendAt = _YE _XP.AutoParryNewTargetAt = 0 _XP.LastParry = _XT _XP.AutoParryLocked = true _XP.AutoParryLockAt = _YE _Pt.LastParry = _YE _XK.AutoParryParried = true _XK.AutoParryLastBall = _XG _XK.ParriedAt = _YE
        if getgenv().ApexParryDebug then
            print("[Apex parry] sender returned success (client-side)")
        end
    end
end
function _ST.OnVelocityChanged(_YF)
    if not _YF or not _YF.Parent then
        return
    end
    local _YG = tostring(_os.Player.LocalPlayer)
    if _YF:GetAttribute("target") ~= _YG or not _ST.Active(_YF) then
        return
    end
    local _YH = _os.Parry[_YF]
    if _YH and _YH.TargetEventStepBusy then
        return
    end
    if _YH then
        _YH.TargetEventStepBusy = true
    end
    local _YP, _YQ = pcall(function()
        local _YI = os.clock()
        local _YJ = _Jx()
        local _YK = _YJ and _YJ.PrimaryPart
        if not _YK then
            return
        end
        local _YL, _YM, _YN = _ST.Latency()
        local _YO = _ST.MakeFrameContext(_YF, _YJ, _YK, _YI, _YM, _YN)
        _ST.Step(_YF, true, _YO)
    end)
    if _YH then
        _YH.TargetEventStepBusy = false
    end
    if not _YP and getgenv().ApexParryDebug then
        warn("[Apex target] velocity-event evaluation failed: " .. tostring(_YQ))
    end
end
function _ST.HookVelocity(_YR)
    local _YS = _YR:FindFirstChild("zoomies")
    if not _YS then
        return nil
    end
    local _YT, _YU = pcall(function()
        return _YS:GetPropertyChangedSignal("VectorVelocity"):Connect(function()
            _ST.OnVelocityChanged(_YR)
        end)
    end)
    return _YT and _YU or nil
end
function _ST.OnTargetChanged(_YV, _YW)
    if not _YV or not _YV.Parent then
        return
    end
    local _YX = _os.Parry[_YV]
    local _YY = _YV:GetAttribute("target")
    local _YZ = true
    if _YX then
        _YZ = not _YX.TargetStateInitialized or _YX.LastHandledTarget ~= _YY
        if not _YW and _YX.TargetStateInitialized and not _YZ then
            return
        end
        _YX.PreviousHandledTarget = _YX.LastHandledTarget _YX.LastHandledTarget = _YY _YX.LastTargetChangeAt = os.clock()
        _YX.TargetStateInitialized = true
    end
    local _Za = _os.Global
    local _Zb = _os.Player.LocalPlayer
    local _Zc = tostring(_Zb)
    local _Zd = os.clock()
    if _YX then
        local _Ze = _YX.PreviousHandledTarget
        if _YY == _Zc and _Ze ~= _Zc then
            _YX.AutoParryNewTargetAt = _Zd
        end
        local _Zf = _YX.AutoParryLocked == true
        local _Zg = tonumber(_YX.AutoParryLastSendAt) or 0
        local _Zh = math.max(0, tonumber(_ST.Cfg.RearmTimeout) or 1)
        local _Zi = _Zg > 0 and (_Zd - _Zg) or math.huge
        local _Zj = _YY == _Zc and _Ze ~= _Zc
        if _Zf and (_Zj or _Zi >= _Zh) then
            _YX.AutoParryLocked = false _YX.AutoParryLockAt = 0
            if getgenv().ApexParryDebug then
                print(_Zj and "[Apex parry] per-ball anti-repeat released by fresh target-to-local transition" or "[Apex parry] per-ball anti-repeat released by timeout")
            end
        elseif _Zf then
            _YX.AutoParryLockAt = _Zg
        end
    end
    if _YZ and _Za.AutoParryLastBall == _YV then
        _Za.AutoParryParried = false
    end
    local _Zk = _Za.AutoSpamCandidateDetected == true and _os.Config.AutoSpamParry.Enabled ~= true and _os.Config.AutoParry.Enabled == true
    local _Zl = _ST.IsLobbyBall(_YV) and _os.Config.LobbyAutoParry.Enabled == true
    if(not _ST.Cfg.SignalParry and not _Zk and not _Zl) or _YV:GetAttribute("target") ~= _Zc or not _ST.Active(_YV) then
        return
    end
    local _Zm = _Jx()
    local _Zn = _Zm and _Zm.PrimaryPart
    if not _Zn then
        return
    end
    local _Zo, _Zp, _Zq = _ST.Latency()
    local _Zr = _ST.MakeFrameContext(_YV, _Zm, _Zn, _Zd, _Zp, _Zq)
    local _Zs = _Zr.AntiCurveEnabled
    local _Zt = _ST.States[_YV]
    if not _Zt or _Zd - (_Zt.LastSeen or 0) > _ST.Cfg.StaleAfter then
        local _Zu = _YV:FindFirstChild("zoomies")
        if not _Zu then
            return
        end
        _ST.TrackUnTargeted(_YV, _Zn.Position, _YV.Position, _Zu.VectorVelocity, _Zd, _Zp, _Zs)
    end
    _ST.Step(_YV, true, _Zr)
end
function _ST.RecheckCurrentTarget(_Zv, _Zw)
    if not _Zv or not _Zv.Parent or _Zw == nil then
        return false
    end
    local _Zx = tostring(_os.Player.LocalPlayer)
    if _Zw ~= _Zx or _Zv:GetAttribute("target") ~= _Zw or not _ST.Active(_Zv) then
        return false
    end
    local _Zy = _Jx()
    local _Zz = _Zy and _Zy.PrimaryPart
    local _ZA = _Zv:FindFirstChild("zoomies")
    if not _Zz or not _ZA then
        return false
    end
    local _ZB = os.clock()
    local _ZC, _ZD, _ZE = _ST.Latency()
    local _ZF = _ST.MakeFrameContext(_Zv, _Zy, _Zz, _ZB, _ZD, _ZE)
    local _ZG = _ZF.AntiCurveEnabled
    local _ZH = _ST.States[_Zv]
    if not _ZH or _ZB - (_ZH.LastSeen or 0) > _ST.Cfg.StaleAfter then
        _ST.TrackUnTargeted(_Zv, _Zz.Position, _Zv.Position, _ZA.VectorVelocity, _ZB, _ZD, _ZG)
    end
    if _Zv:GetAttribute("target") ~= _Zw then
        return false
    end
    return _ST.Step(_Zv, true, _ZF)
end
function _ST.EnsureBallHooks(_ZI)
    if not _ZI or not _ZI.Parent then
        return nil
    end
    local _ZJ = _os.Parry[_ZI]
    if not _ZJ then
        _ZJ = {lastVelUnit = nil, velHistory = {}, lerp_radians = 0, last_warping = 0, curving = tick(), LastParry = 0, AutoParryLocked = false, AutoParryLockAt = 0, AutoParryLastSendAt = 0, AutoParryNewTargetAt = 0, AutoParrySending = false, TargetEventStepBusy = false, LobbyParried = false, LobbyLastParry = 0, LobbyTargetConn = nil,}
        _os.Parry[_ZI] = _ZJ
    end
    if _ZJ.LobbyParried == nil then
        _ZJ.LobbyParried = false
    end
    if type(_ZJ.LobbyLastParry) ~= "number" then
        _ZJ.LobbyLastParry = 0
    end
    if _ZJ.AutoParryLocked == nil then
        _ZJ.AutoParryLocked = false
    end
    if type(_ZJ.AutoParryLockAt) ~= "number" then
        _ZJ.AutoParryLockAt = 0
    end
    if type(_ZJ.AutoParryLastSendAt) ~= "number" then
        _ZJ.AutoParryLastSendAt = 0
    end
    if type(_ZJ.AutoParryNewTargetAt) ~= "number" then
        _ZJ.AutoParryNewTargetAt = 0
    end
    if _ZJ.AutoParrySending == nil then
        _ZJ.AutoParrySending = false
    end
    if _ZJ.TargetEventStepBusy == nil then
        _ZJ.TargetEventStepBusy = false
    end
    if not _ZJ.TargetStateInitialized then
        _ZJ.LastHandledTarget = _ZI:GetAttribute("target")
        _ZJ.TargetStateInitialized = true
    end
    if not _ZJ.TargetConn then
        _ZJ.TargetConn = _ZI:GetAttributeChangedSignal("target"):Connect(function()
            _ST.OnTargetChanged(_ZI)
        end)
    end
    if not _ZJ.VelConn then
        _ZJ.VelConn = _ST.HookVelocity(_ZI)
    end
    if not _ZJ.InitialTargetChecked then
        _ZJ.InitialTargetChecked = true
        if _ZI:GetAttribute("target") == tostring(_os.Player.LocalPlayer) then
            task.defer(function()
                if _ZI and _ZI.Parent and _ST.Active(_ZI) then
                    _ST.OnTargetChanged(_ZI, true)
                end
            end)
        end
    end
    return _ZJ
end
local _ZK = setmetatable({}, {__mode = "k"})
local _ZL = 0.1
local function _ZM(_ZN)
    if not _ZN or not _ZN.Parent or not _ST.Active(_ZN) then
        return
    end
    _ST.EnsureBallHooks(_ZN)
    local _ZO = _ZK[_ZN]
    if not _ZO then
        _ZO = {Active = false, Generation = 0}
        _ZK[_ZN] = _ZO
    end
    if _ZO.Active then
        return
    end
    _ZO.Active = true _ZO.Generation += 1
    local _ZP = _ZO.Generation
    local _ZQ = _ZN:GetAttribute("target")
    local _ZR = os.clock()
    _ZO.InitialTarget = _ZQ _ZO.StartedAt = _ZR task.spawn(function()
        local _ZS = false
        local _ZT = _ZQ
        while _ZN and _ZN.Parent and (os.clock() - _ZR) < _ZL do
            _bx.Heartbeat:Wait()
            if not _ZN or not _ZN.Parent then
                break
            end
            local _ZU = _ZN:GetAttribute("target")
            if _ZU ~= _ZQ then
                _ZS = true _ZT = _ZU
                break
            end
        end
        if _ZO.Generation ~= _ZP then
            return
        end
        _ZO.Active = false
        if not _ZN or not _ZN.Parent then
            return
        end
        local _ZV = _ZN:GetAttribute("target")
        if _ZS and _ZV == _ZT then
            local _ZW = _os.Parry[_ZN]
            if not _ZW or not _ZW.TargetStateInitialized or _ZW.LastHandledTarget ~= _ZV then
                _ST.OnTargetChanged(_ZN)
            end
            if getgenv().ApexParryDebug then
                print("[Apex parry] ParrySuccessAll probe detected a new target")
            end
            return
        end
        if _ZV == _ZQ then
            _ZO.FallbackTarget = _ZQ _ST.RecheckCurrentTarget(_ZN, _ZQ)
            if getgenv().ApexParryDebug then
                print("[Apex parry] ParrySuccessAll probe stable for 100 ms; retaining current target")
            end
        elseif _ZV ~= nil then
            local _ZX = _os.Parry[_ZN]
            if not _ZX or not _ZX.TargetStateInitialized or _ZX.LastHandledTarget ~= _ZV then
                _ST.OnTargetChanged(_ZN)
            end
        end
    end)
end
_bs:Track(_bt.Remotes.ParrySuccessAll.OnClientEvent:Connect(function(_ZY, _ZZ)
    local _baa = _Jx()
    local _bab = _baa and _baa.PrimaryPart
    if not _bab or _ZZ == _bab then
        return
    end
    local _bac = tonumber(_PE()) or 0
    local _bad = os.clock()
    for _bae, _baf in ipairs(_Ph()) do
        if _baf and _baf.Parent then
            local _bag = _baf:FindFirstChild("zoomies")
            if _bag then
                local _bah = _bag.VectorVelocity
                local _bai = _bah.Magnitude
                local _baj = (_bab.Position - _baf.Position).Magnitude
                if _bai > 1 and _baj > 0.001 then
                    local _bak = _baj / _bai - (_bac / 1000)
                    local _bal = math.min(_bai / 100, 40)
                    local _bam = 15 - math.min(_baj / 1000, 15) + _bal
                    if _bak > (_bac / 10) and _baj > _bam then
                        local _ban = _TW[_baf]
                        if not _ban then
                            _ban = {LerpRadians = 0, LastWarping = _TV, Curving = _TV}
                            _TW[_baf] = _ban
                        end
                        _ban.Curving = _bad
                    end
                end
            end
        end
    end
end))
local function _bao()
    local _bap = _Or()
    local _baq = _Jx()
    local _bar = _baq and _baq.PrimaryPart
    if not _bar then
        return
    end
    local _bas = _os.Config.AutoSpamParry.Spamming or _os.Config.ManualSpamParry.Spamming do
        local _bat = _Ph()
        local _bau = _os.Config.AutoParry.Enabled and not _bas and not _os.Config.TriggerBot.Enabled and not _bap and not _WP()
        if _SR and os.clock() - _SS >= 0.25 then
            _SS = os.clock()
            local _bav = "AP: OFF"
            if _os.Config.AutoParry.Enabled then
                if _bap then
                    _bav = "AP: PAUSED \\226\\128\\162 TELEKINESIS DETECTED"
                elseif _WP() then
                    _bav = "AP: PAUSED \\226\\128\\162 ABILITY RESPONSE"
                elseif _os.Config.TriggerBot.Enabled then
                    _bav = "AP: PAUSED \\226\\128\\162 TRIGGER BOT HAS PRIORITY"
                elseif _bas then
                    _bav = "AP: PAUSED \\226\\128\\162 SPAM MODE ACTIVE"
                else
                    local _baw = 0
                    local _bax = tostring(_os.Player.LocalPlayer)
                    for _bay, _baz in ipairs(_bat) do
                        if _baz and _baz.Parent and _baz:GetAttribute("target") == _bax then
                            _baw += 1
                        end
                    end
                    _bav = _baw > 0 and string.format("AP: ACTIVE \\226\\128\\162 TRACKING %d BALL(S)", _baw) or "AP: READY \\226\\128\\162 WAITING FOR TARGET"
                end
            end
            pcall(function()
                _SR:SetValue(_bav)
            end)
        end
        if _bau then
            local _baA, _baB, _baC = _ST.Latency()
            local _baD = os.clock()
            for _baE, _baF in ipairs(_bat) do
                if _baF and _baF.Parent then
                    _ST.EnsureBallHooks(_baF)
                    if _ST.Active(_baF) then
                        local _baG = _ST.MakeFrameContext(_baF, _baq, _bar, _baD, _baB, _baC, _bat)
                        local _baH, _baI = pcall(_ST.Step, _baF, false, _baG)
                        if not _baH and getgenv().ApexParryDebug then
                            warn("[Apex parry] frame step failed: " .. tostring(_baI))
                        end
                    end
                end
            end
        else
            _os.Global.AutoParryCurrentAccuracy = 0
        end
        if _os.Config.LobbyAutoParry.Enabled and not _bap then
            local _baJ = _Pl()
            local _baK, _baL, _baM = _ST.Latency()
            local _baN = os.clock()
            for _baO, _baP in ipairs(_baJ) do
                if not _baP or not _baP.Parent then
                    continue
                end
                _ST.EnsureBallHooks(_baP)
                if not _ST.Active(_baP) then
                    continue
                end
                local _baQ = _ST.MakeFrameContext(_baP, _baq, _bar, _baN, _baL, _baM, _baJ)
                _ST.Step(_baP, false, _baQ)
            end
        end
        local _baR = _os.Config.AutoSpamParry
        local _baS = false
        local _baT = 0
        local _baU = 0
        local _baV = 0
        if not _bap and (_baR.Enabled or _os.Config.AutoParry.Enabled) then
            local _baW = _SI()
            local _baX = _Jx() and _Jx().PrimaryPart
            local _baY = tonumber(_ob.ServerStatsItem["Data Ping"]:GetValue()) or 0
            local _baZ = _baY / 500
            if _baX then
                local _bba = _baX.Position
                local _bbb = _baW and _baW.PrimaryPart and _baW.PrimaryPart.Position or nil
                local _bbc = _baR.DetectionMode == "Distance"
                for _bbd, _bbe in ipairs(_bat) do
                    local _bbf = _bbe and _bbe:FindFirstChild("zoomies")
                    if _bbf then
                        local _bbg = _bbf.VectorVelocity.Magnitude
                        local _bbh = 30.3
                        if _baY <= 0 or _baY >= 130 then
                            if _baY <= 131 or _baY >= 160 then
                                if _baY <= 161 or _baY >= 225 then
                                    if _baY > 226 and _baY < 500 then
                                        _bbh = math.clamp(math.floor(math.max(_bbg / 4 + _baZ, 32.5)), 32.5, 80)
                                    end
                                else
                                    _bbh = math.clamp(math.floor(math.max(_bbg / 4.25 + _baZ, 29.5)), 29.5, 70)
                                end
                            else
                                _bbh = math.clamp(math.floor(math.max(_bbg / 4.65 + _baZ, 27.25)), 27.25, 70)
                            end
                        else
                            _bbh = math.clamp(math.floor(math.max(_bbg / 5 + _baZ, 26)), 26, 70)
                        end
                        local _bbi = (_bba - _bbe.Position).Magnitude
                        local _bbj = _bbb and (_bba - _bbb).Magnitude or math.huge
                        local _bbk = _bbc or _os.Global.Parries > 1 _baU = math.max(_baU, _bbh * 1.5)
                        local _bbl = _bbi <= _bbh * 1.5 and _bbj <= _bbh and _bbk
                        if _bbl then
                            _baS = true _baV += 1 _baT = math.max(_baT, _bbg)
                        end
                    end
                end
            end
        end
        local _bbm = _baS and _os.Config.AutoParry.Enabled and not _os.Config.TriggerBot.Enabled and not _bap _os.Global.AutoSpamCandidateDetected = _bbm _os.Global.AutoSpamCandidateBallCount = _bbm and _baV or 0
        if _baR.Enabled and not _bap then
            _baR.Spamming = _baS _os.Global.AutoSpamParryCurrentAccuracy = _baU _os.Global.AutoSpamBallSpeed = _baT
        else
            _baR.Spamming = false _os.Global.AutoSpamParryCurrentAccuracy = 0 _os.Global.AutoSpamBallSpeed = 0
        end
        if _os.Config.TriggerBot.Enabled and not _bas and not _bap then
            for _bbn, _bbo in pairs(_bat) do
                if not _bbo then
                    continue
                end
                _bbo:GetAttributeChangedSignal("target"):Once(function()
                    _ot = false
                end)
                if _ot then
                    continue
                end
                local _bbp = _bbo:GetAttribute("target")
                local _bbq = _os.Player.LocalPlayer.Character.PrimaryPart:FindFirstChild("SingularityCape")
                if _bbq then
                    continue
                end
                if _os.Config.TriggerBot.InfinityDetection and _os.Config.ParrySettings.Detections.InfinityBall.Flag then
                    continue
                end
                if _bbp == tostring(_os.Player.LocalPlayer) then
                    if _os.Config.TriggerBot.AnimationFix then
                        _JU()
                    end
                    local _bbr = _OT()
                    if _bbr then
                        _ot = true
                    end
                end
                local _bbs = tick()
                repeat
                    _bx.PreSimulation:Wait()
                until(tick() - _bbs) >= 1 or not _ot _ot = false
            end
        end
        if#_bat <= 0 then
            _os.Global.AutoSpamParryCurrentAccuracy = 0
        end
    end
end
_bs:Track(_os.Balls.ChildAdded:Connect(function(_bbt)
    if not _os.Config.AutoParry.Enabled then
        return
    end
    task.defer(function()
        if _bbt and _bbt.Parent and _bbt:GetAttribute("realBall") then
            _ST.EnsureBallHooks(_bbt)
        end
    end)
end))
_bs:Track(_os.Balls.ChildRemoved:Connect(function(_bbu)
    _TW[_bbu] = nil
    if _os.Parry[_bbu] then
        local _bbv = _os.Parry[_bbu]
        if _bbv.TargetConn then
            pcall(function()
                _bbv.TargetConn:Disconnect()
            end)
        end
        if _bbv.VelConn then
            pcall(function()
                _bbv.VelConn:Disconnect()
            end)
        end
        if _bbv.LobbyTargetConn then
            pcall(function()
                _bbv.LobbyTargetConn:Disconnect()
            end)
        end
        _os.Parry[_bbu] = nil
    end
    if _ou.HitEffectService.BallEffects[_bbu] then
        local _bbw = _ou.HitEffectService.BallEffects[_bbu]
        if _bbw and _bbw.Parent then
            _bbw:Destroy()
        end
        _ou.HitEffectService.BallEffects[_bbu] = nil
    end
    _os.Global.Parries = 0 _os.Config.Animation.SpamAnimationParries = 0 _os.Config.AutoSpamParry.Spamming = false _FH.BallStats.PeakSpeed = 0
end))
_bs:Track(_bB:WaitForChild("TrainingBalls").ChildRemoved:Connect(function(_bbx)
    if _os.Parry[_bbx] then
        local _bby = _os.Parry[_bbx]
        if _bby.TargetConn then
            pcall(function()
                _bby.TargetConn:Disconnect()
            end)
        end
        if _bby.VelConn then
            pcall(function()
                _bby.VelConn:Disconnect()
            end)
        end
        if _bby.LobbyTargetConn then
            pcall(function()
                _bby.LobbyTargetConn:Disconnect()
            end)
        end
        _os.Parry[_bbx] = nil
    end
    if _ou.HitEffectService.BallEffects[_bbx] then
        local _bbz = _ou.HitEffectService.BallEffects[_bbx]
        if _bbz and _bbz.Parent then
            _bbz:Destroy()
        end
        _ou.HitEffectService.BallEffects[_bbx] = nil
    end
end))
local function _bbA(_bbB, _bbC, _bbD)
    local _bbE = nil
    local _bbF = nil
    local _bbG = nil
    local function _bbH(_bbI)
        local _bbJ = _bbI.Position - _bbF
        local _bbK = UDim2.new(_bbG.X.Scale, _bbG.X.Offset + _bbJ.X, _bbG.Y.Scale, _bbG.Y.Offset + _bbJ.Y)
        _by:Create(_bbC, TweenInfo.new(_bbD), {Position = _bbK}):Play()
    end
    _bbB.InputBegan:Connect(function(_bbL)
        if(_bbL.UserInputType == Enum.UserInputType.MouseButton1 or _bbL.UserInputType == Enum.UserInputType.Touch) then
            _bbE = true _bbF = _bbL.Position _bbG = _bbC.Position _bbL.Changed:Connect(function()
                if _bbL.UserInputState == Enum.UserInputState.End then
                    _bbE = false
                end
            end)
        end
    end)
    _bs:Track(_bw.InputChanged:Connect(function(_bbM)
        if _bbM.UserInputType == Enum.UserInputType.MouseMovement or _bbM.UserInputType == Enum.UserInputType.Touch then
            if _bbE then
                _bbH(_bbM)
            end
        end
    end))
end
function _ou.VisualiserService:Enabled(_bbN)
    if _bbN then
        for _bbO, _bbP in pairs(_ou.VisualParts) do
            _bbP.Transparency = 0
        end
    else
        for _bbQ, _bbR in pairs(_ou.VisualParts) do
            _bbR.Transparency = 1
        end
    end
end
function _ou.VisualiserService:SetColor(_bbS)
    for _bbT, _bbU in pairs(_ou.VisualParts) do
        _by:Create(_bbU, TweenInfo.new(0.2), {Color = _bbS}):Play()
    end
end
function _ou.VisualiserService:Update(_bbV, _bbW, _bbX)
    local _bbY = _ou.VisualParts[_bbV]
    if _bbY and not _bbY.Parent then
        _bbY = nil _ou.VisualParts[_bbV] = nil
    end
    if not _bbY then
        local _bbZ = Instance.new("Part")
        _bbZ.Name = "VisualPart" _bbZ.Anchored = true _bbZ.CanCollide = false _bbZ.CastShadow = false _bbZ.Shape = Enum.PartType.Ball _bbZ.Transparency = _ou.VisualisersEnabled and 0 or 1 _bbZ.Material = Enum.Material.ForceField _bbZ.Color = Color3.fromRGB(255, 255, 255)
        _bbZ.Size = Vector3.new(_bbX, _bbX, _bbX)
        _bbZ.Parent = _bB _ou.VisualParts[_bbV] = _bbZ _bbY = _bbZ
    end
    _bbY.Position = _bbW
    if _bbY.Parent ~= _bB then
        _bbY.Parent = _bB
    end
    _by:Create(_bbY, TweenInfo.new(0.2), {Size = Vector3.new(_bbX, _bbX, _bbX)}):Play()
end
function _ou.HitEffectService:Emit(_bca, _bcb)
    if not _ou.HitEffectService.BallEffects[_bca] then
        local _bcc = Instance.new("Attachment")
        local _bcd = Instance.new("ParticleEmitter")
        _bcc.Name = "HitEffect" _bcc.Parent = _bca _bcd.Enabled = false _bcd.RotSpeed = NumberRange.new(250)
        _bcd.VelocitySpread = - 360 _bcd.Texture = "rbxassetid://8084911316" _bcd.ZOffset = 1 _bcd.LightEmission = 1 _bcd.Rotation = NumberRange.new(- 360, 360)
        _bcd.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.25, 0, 0), NumberSequenceKeypoint.new(0.75, 0, 0), NumberSequenceKeypoint.new(1, 1, 0)})
        _bcd.Name = "Arcs" _bcd.Lifetime = NumberRange.new(1)
        _bcd.Speed = NumberRange.new(math.random(1, 3))
        _bcd.SpreadAngle = Vector2.new(- 360, 360)
        _bcd.Rate = 0 _bcd.Orientation = Enum.ParticleOrientation.VelocityPerpendicular _bcd.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 10, 0), NumberSequenceKeypoint.new(1, 10, 0)})
        _bcd.Parent = _bcc _ou.HitEffectService.BallEffects[_bca] = _bcc
    end
    local _bce = _ou.HitEffectService.BallEffects[_bca].Arcs _bce:Emit(1)
end
local _bcF = (function()
    local _bcf, _bcg, _bch = {}, {}, false
    local function _bci(_bcj, _bck, _bcl)
        if not _bcf[_bcj] then
            _bcf[_bcj] = {}
        end
        if _bcf[_bcj][_bck] == nil then
            _bcf[_bcj][_bck] = _bcj[_bck]
        end
        pcall(function()
            _bcj[_bck] = _bcl
        end)
    end
    local function _bcm()
        for _bcn, _bco in ipairs(_bcg) do
            pcall(function()
                _bco:Disconnect()
            end)
        end
        table.clear(_bcg)
        for _bcp, _bcq in pairs(_bcf) do
            pcall(function()
                for _bcr, _bcs in pairs(_bcq) do
                    _bcp[_bcr] = _bcs
                end
            end)
        end
        table.clear(_bcf)
        _bch = false
    end
    local _bct = {BloomEffect = true, BlurEffect = true, DepthOfFieldEffect = true, SunRaysEffect = true}
    local function _bcu(_bcv)
        if not _bch then
            return
        end
        local _bcw = _bcv.ClassName
        if _bcw == "Atmosphere" then
            _bci(_bcv, "Density", 0)
            _bci(_bcv, "Haze", 0)
            _bci(_bcv, "Glare", 0)
        elseif _bcw == "Clouds" then
            _bci(_bcv, "Enabled", false)
        elseif _bct[_bcw] then
            if not (_bcf[_bcv] and _bcf[_bcv].Enabled ~= nil) then
                _bci(_bcv, "Enabled", false)
                table.insert(_bcg, _bcv:GetPropertyChangedSignal("Enabled"):Connect(function()
                    if _bch and _bcv.Enabled then
                        pcall(function()
                            _bcv.Enabled = false
                        end)
                    end
                end))
            end
        end
    end
    local function _bcx(_bcy)
        if not _bcy then
            return
        end
        for _bcz, _bcA in ipairs(_bcy:GetDescendants()) do
            _bcu(_bcA)
        end
        table.insert(_bcg, _bcy.DescendantAdded:Connect(_bcu))
    end
    local function _bcB()
        if not _bch then
            return
        end
        local _bcC = game:GetService("Lighting")
        local _bcD = _bB.Terrain _bci(settings().Rendering, "QualityLevel", Enum.QualityLevel.Level01)
        _bci(_bcC, "GlobalShadows", false)
        _bci(_bcC, "EnvironmentDiffuseScale", 0)
        _bci(_bcC, "EnvironmentSpecularScale", 0)
        _bci(_bcD, "WaterWaveSize", 0)
        _bci(_bcD, "WaterWaveSpeed", 0)
        _bci(_bcD, "WaterReflectance", 0)
        _bcx(_bcC)
        _bcx(_bcD)
        _bcx(_bB.CurrentCamera)
    end
    local function _bcE()
        _bcm()
        _bch = true _bcB()
        table.insert(_bcg, _bB:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
            if _bch then
                _bcx(_bB.CurrentCamera)
            end
        end))
        table.insert(_bcg, _os.Player.LocalPlayer.CharacterAdded:Connect(function()
            if not _bch then
                return
            end
            task.delay(0.3, function()
                if _bch then
                    table.clear(_bcf)
                    _bcB()
                end
            end)
        end))
        task.spawn(function()
            while _bch do
                task.wait(10)
                if _bch then
                    _bcB()
                end
            end
        end)
    end
    return{Enable = _bcE, Restore = _bcm}
end)()
table.insert(_bs.Cleanups, function()
    _bcF.Restore()
end)
local _bfh = (function()
    local _bcG = {LastWalkAttempt = 0, LastClashAttempt = 0, LastBallAttempt = setmetatable({}, {__mode = "k"}), NextUseAt = {}, SharedAbilities = nil, Random = Random.new(),}
    local _bcH = {["Wind Clock"] = "Wind Cloak", ["Wind Cloak"] = "Wind Cloak", ["Doppelg\\195\\164nger"] = "Doppelganger", ["Titan Blade"] = "Titan",}
    local _bcI = {["Absolute Confidence"] = true, ["Aerodynamic Slash"] = true, ["Blade Trap"] = true, ["Blink"] = true, ["Bounty"] = true, ["Bunny Leap"] = true, ["Calming Deflection"] = true, ["Chieftain's Totem"] = true, ["Continuity Zero"] = true, ["Dash"] = true, ["Death Slash"] = true, ["Displace"] = true, ["Doppelganger"] = true, ["Dragon Spirit"] = true, ["Dribble"] = true, ["Encrypted Clone"] = true, ["Event Horizon"] = true, ["Flash Counter"] = true, ["Force"] = true, ["Forcefield"] = true, ["Fracture"] = true, ["Freeze"] = true, ["Freeze Trap"] = true, ["Gale's Edge"] = true, ["Golden Ball"] = true, ["Guardian Angel"] = true, ["Hell Hook"] = true, ["Infinity"] = true, ["Invisibility"] = true, ["Luck"] = true, ["Martyrdom"] = true, ["Misfortune"] = true, ["Necromancer"] = true, ["Ninja Dash"] = true, ["Phantom"] = true, ["Phase Bypass"] = true, ["Platform"] = true, ["Pull"] = true, ["Pulse"] = true, ["Qi-Charge"] = true, ["Quad Jump"] = true, ["Quantum Arena"] = true, ["Quasar"] = true, ["Raging Deflection"] = true, ["Rapture"] = true, ["Reaper"] = true, ["Scopophobia"] = true, ["Serpent Shadow Clone"] = true, ["Shadow Step"] = true, ["Singularity"] = true, ["Slash of Duality"] = true, ["Slashes of Fury"] = true, ["Super Jump"] = true, ["Swap"] = true, ["Tact"] = true, ["Telekinesis"] = true, ["Thunder Dash"] = true, ["Time Hole"] = true, ["Titan"] = true, ["Tsunami"] = true, ["Virus"] = true, ["Waypoint"] = true, ["Wind Cloak"] = true, ["Zeus' Storm"] = true,}
    local _bcJ = {["Quad Jump"] = true, ["Reaper"] = true, ["Tact"] = true, ["Martyrdom"] = true, ["Luck"] = true, ["Guardian Angel"] = true, ["Misfortune"] = true, ["Golden Ball"] = true,}
    local _bcK = {["Qi-Charge"] = true, ["Waypoint"] = true, ["Bounty"] = true,}
    local _bcL = {["Dash"] = "Move", ["Thunder Dash"] = "Move", ["Blink"] = "Move", ["Shadow Step"] = "Move", ["Wind Cloak"] = "Move", ["Phase Bypass"] = "Move", ["Super Jump"] = "Move", ["Bunny Leap"] = "Enemy45", ["Raging Deflection"] = "Reactive", ["Rapture"] = "Reactive", ["Calming Deflection"] = "Reactive", ["Aerodynamic Slash"] = "Reactive", ["Fracture"] = "Reactive", ["Death Slash"] = "Reactive", ["Flash Counter"] = "Reactive", ["Forcefield"] = "Reactive", ["Invisibility"] = "Reactive", ["Freeze"] = "Reactive", ["Slash of Duality"] = "Reactive", ["Infinity"] = "Reactive", ["Gale's Edge"] = "Reactive", ["Telekinesis"] = "BallNear", ["Singularity"] = "BallNear", ["Continuity Zero"] = "BallNear", ["Blade Trap"] = "BallNear", ["Displace"] = "BallOther", ["Pull"] = "BallOther", ["Tsunami"] = "BallOther", ["Dragon Spirit"] = "BallOther", ["Dribble"] = "BallOther", ["Slashes of Fury"] = "BallControl", ["Swap"] = "Enemy120", ["Force"] = "Enemy45", ["Encrypted Clone"] = "EncryptedClone", ["Quasar"] = "Enemy120", ["Doppelganger"] = "EnemyAny", ["Serpent Shadow Clone"] = "EnemyAny", ["Necromancer"] = "EnemyAny", ["Hell Hook"] = "Enemy80", ["Phantom"] = "Enemy80", ["Virus"] = "Enemy70", ["Time Hole"] = "Enemy70", ["Pulse"] = "Enemy70", ["Freeze Trap"] = "Enemy32", ["Chieftain's Totem"] = "Enemy70", ["Zeus' Storm"] = "Enemy70", ["Event Horizon"] = "Enemy70", ["Quantum Arena"] = "Enemy60", ["Scopophobia"] = "Enemy45", ["Ninja Dash"] = "NinjaDash", ["Titan"] = "Titan", ["Platform"] = "Air", ["Absolute Confidence"] = "BallOther",}
    local function _bcM(_bcN)
        _bcN = tostring(_bcN or "")
        return _bcH[_bcN] or _bcN
    end
    local function _bcO()
        if type(_bcG.SharedAbilities) == "table" then
            return _bcG.SharedAbilities
        end
        local _bcP = _bt:FindFirstChild("Shared")
        local _bcQ = _bcP and _bcP:FindFirstChild("Abilities")
        if _bcQ and _bcQ:IsA("ModuleScript") then
            local _bcR, _bcS = pcall(require, _bcQ)
            if _bcR and type(_bcS) == "table" then
                _bcG.SharedAbilities = _bcS
                return _bcS
            end
        end
        return nil
    end
    local function _bcT(_bcU)
        if _bcU == "Blink" then
            return 0.8
        end
        local _bcV = _bcO()
        if _bcV and type(_bcV.getAbilityCooldown) == "function" then
            local _bcW, _bcX = pcall(_bcV.getAbilityCooldown, _os.Player.LocalPlayer, _bcU)
            if _bcW and type(_bcX) == "number" and _bcX >= 0 then
                return math.clamp(_bcX, 0, 180)
            end
        end
        return 0.8
    end
    local function _bcY(_bcZ, _bda)
        local _bdb = {"Clashing", "IsClashing", "InClash", "ClashActive", "InStandoff", "IsInClash"}
        for _bdc, _bdd in ipairs({_bcZ, _bda, _bB}) do
            if _bdd then
                for _bde, _bdf in ipairs(_bdb) do
                    local _bdg, _bdh = pcall(function()
                        return _bdd:GetAttribute(_bdf)
                    end)
                    if _bdg and _bdh == true then
                        return true
                    end
                end
            end
        end
        local _bdi = _bcZ:FindFirstChildOfClass("PlayerGui")
        if _bdi then
            local _bdj = _bdi:FindFirstChild("Clash", true) or _bdi:FindFirstChild("Clashing", true) or _bdi:FindFirstChild("Standoff", true)
            if _bdj and _bdj:IsA("GuiObject") and _bdj.Visible then
                return true
            end
        end
        return false
    end
    local function _bdk(_bdl, _bdm)
        local _bdn = {HasEnemy = false, HasVisibleEnemy = false, NearEnemy = false, ClosestDistance = math.huge, VisibleClosestDistance = math.huge, VisibleEnemyCount = 0,}
        local _bdo = _bB:FindFirstChild("Alive")
        if not _bdo then
            return _bdn
        end
        local _bdp = _bB.CurrentCamera
        local _bdq = _ob.ThreadSafeTargetingHelper
        for _bdr, _bds in ipairs(_bdo:GetChildren()) do
            if _bds ~= _bdl and not _bds:GetAttribute("Dead") and not _bds:GetAttribute("Invisible") and not _bds:GetAttribute("DoNotTarget") and not _bds:GetAttribute("IsEncryptedClone") and not _bds:GetAttribute("IsDoppelganger") and not _bds:GetAttribute("IsBoss") then
                local _bdt = _bds:FindFirstChild("HumanoidRootPart")
                local _bdu = _bds:FindFirstChildOfClass("Humanoid")
                if _bdt and (not _bdu or _bdu.Health > 0) then
                    local _bdv = true
                    if _bdq and type(_bdq.AreCharactersEnemies) == "function" then
                        local _bdw, _bdx = pcall(_bdq.AreCharactersEnemies, _bdl, _bds)
                        if _bdw then
                            _bdv = _bdx == true
                        end
                    end
                    if _bdv then
                        _bdn.HasEnemy = true
                        local _bdy = _bdm and (_bdm.Position - _bdt.Position).Magnitude or math.huge _bdn.ClosestDistance = math.min(_bdn.ClosestDistance, _bdy)
                        if _bdy <= 45 then
                            _bdn.NearEnemy = true
                        end
                        if _bdp then
                            local _bdz, _bdA = _bdp:WorldToViewportPoint(_bdt.Position)
                            if _bdA and _bdz.Z > 0 then
                                _bdn.HasVisibleEnemy = true _bdn.VisibleEnemyCount += 1 _bdn.VisibleClosestDistance = math.min(_bdn.VisibleClosestDistance, _bdy)
                            end
                        end
                    end
                end
            end
        end
        return _bdn
    end
    local function _bdB(_bdC)
        local _bdD = _bB:FindFirstChild("Alive")
        if not _bdD then
            return false
        end
        for _bdE, _bdF in ipairs(_bdD:GetChildren()) do
            if _bdF:GetAttribute("IsEncryptedClone") and _bdF:GetAttribute("EncryptedCloneOwner") == _bdC.Name then
                return true
            end
        end
        return false
    end
    local function _bdG(_bdH)
        if not _bdH or not _bdB(_bdH) then
            return false
        end
        local _bdI = _bdH:FindFirstChild("Upgrades")
        local _bdJ = _bdI and _bdI:FindFirstChild("Encrypted Clone")
        return _bdJ ~= nil and (tonumber(_bdJ.Value) or 0) >= 1
    end
    local function _bdK(_bdL, _bdM)
        local _bdN = {AnyBall = false, TargetingPlayer = false, IncomingTime = nil, IncomingBall = nil, IncomingBallDistance = math.huge, IncomingCurveSafe = false, IncomingCurveHeld = false, IncomingCurveReason = "no-incoming-ball", IncomingEligible = false, NearBall = false, VeryNearBall = false, TargetingOther = false, ClosestDistance = math.huge, ClosestOtherDistance = math.huge, ControlBallDistance = math.huge, OtherBall = nil, ControlBall = nil,}
        if not _bdM then
            return _bdN
        end
        local _bdO = os.clock()
        local _bdP = _ST.PingEma or 0
        for _bdQ, _bdR in ipairs(_Ph()) do
            if _bdR and _bdR.Parent then
                _bdN.AnyBall = true
                local _bdS = _bdR.Position pcall(function()
                    _bdS = _PC(_bdR)
                end)
                local _bdT = _bdM.Position - _bdS
                local _bdU = _bdT.Magnitude _bdN.ClosestDistance = math.min(_bdN.ClosestDistance, _bdU)
                if _bdU <= 70 then
                    _bdN.NearBall = true
                end
                if _bdU <= 38 then
                    _bdN.VeryNearBall = true
                end
                if _bdU < _bdN.ControlBallDistance then
                    _bdN.ControlBallDistance = _bdU _bdN.ControlBall = _bdR
                end
                local _bdV = _bdR:GetAttribute("target")
                if _bdV == _bdL.Name then
                    _bdN.TargetingPlayer = true
                    local _bdW = _bdR:FindFirstChild("zoomies")
                    local _bdX = _bdW and _bdW.VectorVelocity or _bdR.AssemblyLinearVelocity
                    if typeof(_bdX) == "Vector3" and _bdX.Magnitude > 1 and _bdU > 0.01 then
                        local _bdY, _bdZ, _bea = _Tk.Update(_bdR, _bdM.Position, _bdS, _bdX, _bdO, _bdP)
                        local _beb = _bea and _bea.DotHistory and #_bea.DotHistory or 0
                        local _bec = _bea == nil or _beb >= 2
                        local _bed = _bea and _bea.HeavyCurve == true
                        local _bee = _bec and not _bdY and not _bed
                        local _bef = _bdX:Dot(_bdT.Unit)
                        if _bef > 1 then
                            local _beg = math.max(0, (_bdU - 3) / _bef)
                            local _beh = _beg >= 0.5 and _beg <= 1.0
                            local _bei = _beh and _bee
                            local _bej = not _bdN.IncomingTime or (_bei and not _bdN.IncomingEligible) or (_bei == _bdN.IncomingEligible and _beg < _bdN.IncomingTime)
                            if _bej then
                                _bdN.IncomingTime = _beg _bdN.IncomingBall = _bdR _bdN.IncomingBallDistance = _bdU _bdN.IncomingCurveSafe = _bee _bdN.IncomingCurveHeld = _bdY == true _bdN.IncomingCurveReason = _bdZ or (_bee and "stable" or "sampling")
                                _bdN.IncomingEligible = _bei
                            end
                        end
                    end
                elseif _bdV ~= nil and _bdV ~= "" then
                    _bdN.TargetingOther = true
                    if _bdU < _bdN.ClosestOtherDistance then
                        _bdN.ClosestOtherDistance = _bdU _bdN.OtherBall = _bdR
                    end
                end
            end
        end
        return _bdN
    end
    local function _bek(_bel)
        local _bem = _bel and _bel:FindFirstChild("ready")
        local _ben = _bem and _bem:FindFirstChild("counts")
        if _ben and _ben:IsA("TextLabel") then
            local _beo = tonumber(_ben.Text)
            if _beo then
                return _beo > 0
            end
        end
        return true
    end
    local function _bep(_beq)
        local _ber = _beq and _beq:FindFirstChild("ready")
        local _bes = _ber and _ber:FindFirstChild("counts")
        if _bes and _bes:IsA("TextLabel") then
            local _bet = tonumber(_bes.Text)
            if _bet then
                return _bet > 0
            end
        end
        return true
    end
    local function _beu(_bev)
        if not _bev then
            return false
        end
        local _bew = _bev.IncomingTime
        return _bew ~= nil and _bew >= 0.5 and _bew <= 1.0 and _bev.IncomingCurveSafe == true and _bev.IncomingCurveHeld ~= true
    end
    local function _bex(_bey, _bez, _beA)
        if _bcJ[_bey] or _bcK[_bey] then
            return false
        end
        if not _bcI[_bey] then
            return false
        end
        if _bey == "Blink" and not _bep(_beA) then
            return false
        end
        local _beB = _bcL[_bey]
        if not _beB then
            return false
        end
        if _beB == "Move" then
            return _bez.Moving
        elseif _beB == "Reactive" then
            return _beu(_bez.Balls)
        elseif _beB == "BallNear" then
            if _bez.Balls.TargetingPlayer then
                return _bez.Balls.NearBall and _beu(_bez.Balls)
            end
            return _bez.Balls.AnyBall and _bez.Balls.NearBall
        elseif _beB == "BallOther" then
            if _bey == "Tsunami" then
                return _bek(_beA) and _bez.Balls.TargetingOther and _bez.Balls.ClosestOtherDistance <= 70
            end
            if _bey == "Absolute Confidence" then
                return _bez.Balls.AnyBall and _bez.Balls.TargetingOther
            end
            return _bez.Balls.TargetingOther and _bez.Balls.ClosestOtherDistance <= 90
        elseif _beB == "BallControl" then
            local _beC = _beu(_bez.Balls)
            return _bez.Balls.AnyBall and (_bez.Balls.TargetingOther or _beC) and _bez.Balls.ClosestDistance <= 90
        elseif _beB == "EnemyAny" then
            return _bez.Enemies.HasVisibleEnemy
        elseif _beB == "Enemy120" then
            return _bez.Enemies.HasVisibleEnemy and _bez.Enemies.VisibleClosestDistance <= 120
        elseif _beB == "Enemy80" then
            return _bez.Enemies.HasVisibleEnemy and _bez.Enemies.VisibleClosestDistance <= 80
        elseif _beB == "Enemy70" then
            return _bez.Enemies.HasVisibleEnemy and _bez.Enemies.VisibleClosestDistance <= 70
        elseif _beB == "Enemy60" then
            return _bez.Enemies.HasVisibleEnemy and _bez.Enemies.VisibleClosestDistance <= 60
        elseif _beB == "Enemy45" then
            return _bez.Enemies.HasVisibleEnemy and _bez.Enemies.VisibleClosestDistance <= 45
        elseif _beB == "Enemy32" then
            return _bez.Enemies.HasVisibleEnemy and _bez.Enemies.VisibleClosestDistance <= 32
        elseif _beB == "EncryptedClone" then
            if _bdG(_bez.Player) then
                return _beu(_bez.Balls)
            end
            return _bez.Enemies.HasVisibleEnemy and _bez.Enemies.VisibleClosestDistance <= 120 and not _bdB(_bez.Player)
        elseif _beB == "NinjaDash" then
            return _bez.Balls.IncomingBall ~= nil and _bez.Balls.IncomingBallDistance <= 38 and _beu(_bez.Balls)
        elseif _beB == "Titan" then
            return _bez.Clashing or _beu(_bez.Balls)
        elseif _beB == "Air" then
            return _bez.InAir
        end
        return false
    end
    local function _beD(_beE, _beF, _beG, _beH)
        local _beI = _bt:FindFirstChild("Remotes")
        local _beJ = _beI and _beI:FindFirstChild("AbilityButtonPress")
        if not _beJ or not _beJ:IsA("BindableEvent") then
            return false
        end
        local _beK = pcall(function()
            _beJ:Fire()
        end)
        if not _beK then
            return false
        end
        if _bcL[_beE] == "Reactive" and _beH and _beH.Parent then
            local _beL = _os.Global
            local _beM = {Ball = _beH, Target = _beH:GetAttribute("target"), StartedAt = _beF, Ability = _beE,}
            _beL.AutoAbilityParryBlock = _beM _beH:GetAttributeChangedSignal("target"):Once(function()
                if _beL.AutoAbilityParryBlock == _beM then
                    _beL.AutoAbilityParryBlock = nil
                end
            end)
        end
        local _beN = _bcT(_beE)
        if _beE == "Encrypted Clone" and _beG then
            _beN = 1.0
        end
        _bcG.NextUseAt[_beE] = _beF + math.max(0.65, _beN)
        if _beE == "Death Slash" then
            task.delay(2.432, function()
                pcall(function()
                    _bt.Remotes:WaitForChild("DeathSlashShootActivation"):FireServer(true)
                end)
            end)
        end
        return true
    end
    local function _beO()
        if _Or() then
            return false
        end
        local _beP = _os.Player.LocalPlayer
        local _beQ = _beP and _beP.Character
        local _beR = _bB:FindFirstChild("Alive")
        if not _beP or not _beQ or _beQ.Parent ~= _beR then
            return false
        end
        local _beS = _beP:FindFirstChildOfClass("PlayerGui")
        local _beT = _beS and _beS:FindFirstChild("Hotbar")
        local _beU = _beT and _beT:FindFirstChild("Ability")
        if not _beU then
            return false
        end
        local _beV = _beU:FindFirstChild("Red")
        if _beV and _beV:IsA("GuiObject") and _beV.Visible then
            return false
        end
        local _beW = _bcM(_beP:GetAttribute("CurrentlyEquippedAbility"))
        if _beW == "" or not _bcI[_beW] then
            return false
        end
        if _bcJ[_beW] or _bcK[_beW] then
            return false
        end
        local _beX = _beW == "Encrypted Clone" and _bdG(_beP)
        local _beY = os.clock()
        if not _beX and _beY < (_bcG.NextUseAt[_beW] or 0) then
            return false
        end
        local _beZ = _beQ:FindFirstChildOfClass("Humanoid")
        local _bfa = _beQ:FindFirstChild("HumanoidRootPart")
        if not _beZ or not _bfa then
            return false
        end
        local _bfb = {Player = _beP, Moving = _beZ.MoveDirection.Magnitude > 0.08, InAir = _beZ.FloorMaterial == Enum.Material.Air, Enemies = _bdk(_beQ, _bfa), Balls = _bdK(_beP, _bfa), Clashing = _bcY(_beP, _beQ),}
        if not _bex(_beW, _bfb, _beU) then
            return false
        end
        local _bfc = _bcL[_beW]
        local _bfd = false
        if _bfc == "Titan" then
            if _beY - _bcG.LastClashAttempt >= 1.25 then
                _bcG.LastClashAttempt = _beY _bfd = _bcG.Random:NextInteger(1, 100) <= 40
            end
        elseif _bfc == "Reactive" or _bfc == "NinjaDash" or (_bfc == "EncryptedClone" and _beX) then
            local _bfe = _bfb.Balls.IncomingBall
            if _bfe and not _bcG.LastBallAttempt[_bfe] then
                _bcG.LastBallAttempt[_bfe] = true _bfd = _bcG.Random:NextInteger(1, 100) <= 40
            end
        elseif _bfc == "BallNear" or _bfc == "BallOther" or _bfc == "BallControl" then
            local _bff = (_bfc == "BallOther" and _bfb.Balls.OtherBall) or _bfb.Balls.ControlBall or _bfb.Balls.IncomingBall
            if _bff and not _bcG.LastBallAttempt[_bff] then
                _bcG.LastBallAttempt[_bff] = true _bfd = _bcG.Random:NextInteger(1, 100) <= 40
            end
        elseif _bfc == "Move" or _bfc == "Air" or (_bfc and _bfc:sub(1, 5) == "Enemy") or (_bfc == "EncryptedClone" and not _beX) then
            if _beY - _bcG.LastWalkAttempt >= 0.85 then
                _bcG.LastWalkAttempt = _beY _bfd = _bcG.Random:NextInteger(1, 100) <= 40
            end
        end
        if not _bfd then
            return false
        end
        local _bfg = _bfc == "Reactive" and _bfb.Balls.IncomingBall or nil
        return _beD(_beW, _beY, _beX, _bfg)
    end
    return{Try = _beO, Reset = function()
        _bcG.LastWalkAttempt = 0 _bcG.LastClashAttempt = 0 table.clear(_bcG.NextUseAt)
        table.clear(_bcG.LastBallAttempt)
    end,}
end)() do
    local _bfi = nil
    local _bfj = 0 _bs:Track(_bx.RenderStepped:Connect(function()
        local _bfk = _os.Config.Tools
        local _bfl = _bB.CurrentCamera
        if _bfk.FOV and _bfl then
            _bfi = _bfi or _bfl.FieldOfView _bfl.FieldOfView = _bfk.FOVValue
        elseif _bfi and _bfl then
            _bfl.FieldOfView = _bfi _bfi = nil
        end
        if _bfk.AutoAbility then
            local _bfm = os.clock()
            if _bfm >= _bfj then
                _bfj = _bfm + 0.1 _bfh.Try()
            end
        end
    end))
end
local _bfn = {OpenSelectMode = false, FakeAdminAP = false, GradientOriginals = setmetatable({}, {__mode = "k"}), PlayerGuiConnections = {},}
local function _bfo()
    local _bfp = _os.Player.LocalPlayer
    return _bfp and (_bfp:FindFirstChildOfClass("PlayerGui") or _bfp:FindFirstChild("PlayerGui"))
end
local function _bfq()
    local _bfr = _bfo()
    if not _bfr then
        return false
    end
    local _bfs = _bfr:FindFirstChild("ServerSelection")
    if not _bfs then
        return false
    end
    local _bft = pcall(function()
        _bfs.Enabled = _bfn.OpenSelectMode
    end)
    if not _bft then
        pcall(function()
            _bfs.Visible = _bfn.OpenSelectMode
        end)
    end
    return true
end
local function _bfu()
    local _bfv = _bfo()
    local _bfw = _bfv and _bfv:FindFirstChild("Hotbar")
    local _bfx = _bfw and _bfw:FindFirstChild("Block")
    return _bfx and _bfx:FindFirstChild("UIGradient")
end
local function _bfy()
    local _bfz = _bfu()
    if not _bfz then
        return false
    end
    if _bfn.FakeAdminAP then
        if not _bfn.GradientOriginals[_bfz] then
            local _bfA, _bfB = pcall(function()
                return _bfz.Visible
            end)
            if _bfA then
                _bfn.GradientOriginals[_bfz] = {Property = "Visible", Value = _bfB}
            else
                local _bfC, _bfD = pcall(function()
                    return _bfz.Enabled
                end)
                if _bfC then
                    _bfn.GradientOriginals[_bfz] = {Property = "Enabled", Value = _bfD}
                end
            end
        end
        local _bfE = _bfn.GradientOriginals[_bfz]
        if _bfE then
            pcall(function()
                _bfz[_bfE.Property] = false
            end)
        else
            pcall(function()
                _bfz.Visible = false
            end)
        end
    else
        local _bfF = _bfn.GradientOriginals[_bfz]
        if _bfF then
            pcall(function()
                _bfz[_bfF.Property] = _bfF.Value
            end)
            _bfn.GradientOriginals[_bfz] = nil
        end
    end
    return true
end
local function _bfG(_bfH)
    _bfn.OpenSelectMode = _bfH == true _os.Config.Tools.OpenSelectMode = _bfn.OpenSelectMode
    local _bfI = _bfq()
    if not _bfI then
        task.spawn(function()
            local _bfJ = _bfo()
            if _bfJ then
                _bfJ:WaitForChild("ServerSelection", 5)
                _bfq()
            end
        end)
    end
end
local function _bfK(_bfL)
    _bfn.FakeAdminAP = _bfL == true _os.Config.Tools.FakeAdminAP = _bfn.FakeAdminAP
    local _bfM = _bfy()
    if not _bfM and _bfn.FakeAdminAP then
        task.spawn(function()
            local _bfN = _bfo()
            local _bfO = _bfN and _bfN:WaitForChild("Hotbar", 5)
            local _bfP = _bfO and _bfO:WaitForChild("Block", 5)
            if _bfP then
                _bfP:WaitForChild("UIGradient", 5)
                _bfy()
            end
        end)
    end
end
local function _bfQ()
    local _bfR = _bfo()
    if not _bfR or _bfn.WatchersBound then
        return
    end
    _bfn.WatchersBound = true
    local _bfT = _bfR.ChildAdded:Connect(function(_bfS)
        if _bfS.Name == "ServerSelection" then
            task.defer(_bfq)
        elseif _bfS.Name == "Hotbar" then
            task.defer(_bfy)
        end
    end)
    local _bfV = _bfR.DescendantAdded:Connect(function(_bfU)
        if _bfU.Name == "UIGradient" and _bfU.Parent and _bfU.Parent.Name == "Block" then
            task.defer(_bfy)
        end
    end)
    table.insert(_bfn.PlayerGuiConnections, _bfT)
    table.insert(_bfn.PlayerGuiConnections, _bfV)
    _bs:Track(_bfT)
    _bs:Track(_bfV)
end
_bs:Track(_bu.LocalPlayer.CharacterAdded:Connect(function()
    task.delay(0.5, function()
        _bfq()
        _bfy()
    end)
end))
task.defer(_bfQ)
table.insert(_bs.Cleanups, function()
    _bfn.OpenSelectMode = false _bfn.FakeAdminAP = false _bfq()
    _bfy()
    for _bfW, _bfX in ipairs(_bfn.PlayerGuiConnections) do
        pcall(function()
            _bfX:Disconnect()
        end)
    end
    table.clear(_bfn.PlayerGuiConnections)
end)
local function _bfY()
    _oa.new("Apex", "Rejoining current server...", 3)
    task.wait(0.5)
    local _bfZ = game:GetService("TeleportService")
    local _bga, _bgb = pcall(function()
        _bfZ:TeleportToPlaceInstance(game.PlaceId, game.JobId, _os.Player.LocalPlayer)
    end)
    if not _bga then
        _oa.new("Apex", "Rejoin failed: " .. tostring(_bgb), 4)
    end
end
local function _bgc()
    _oa.new("Apex", "Searching for a public server...", 4)
    local _bgd = game:GetService("TeleportService")
    local _bge = game:GetService("HttpService")
    local _bgm = pcall(function()
        local _bgf = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
        local _bgg = _bge:JSONDecode(game:HttpGet(_bgf))
        local _bgh = {}
        for _bgi, _bgj in ipairs(_bgg and _bgg.data or {}) do
            if _bgj.id ~= game.JobId and _bgj.playing < _bgj.maxPlayers and _bgj.playing > 0 then
                table.insert(_bgh, _bgj.id)
            end
        end
        if#_bgh == 0 then
            for _bgk, _bgl in ipairs(_bgg and _bgg.data or {}) do
                if _bgl.id ~= game.JobId and _bgl.playing < _bgl.maxPlayers then
                    table.insert(_bgh, _bgl.id)
                end
            end
        end
        if#_bgh == 0 then
            _oa.new("Apex", "Server hop failed: no free server found.", 4)
            return
        end
        _bgd:TeleportToPlaceInstance(game.PlaceId, _bgh[math.random(1, #_bgh)], _os.Player.LocalPlayer)
    end)
    if not _bgm then
        _oa.new("Apex", "Server hop error.", 4)
    end
end
function _Jp:Visible(_bgn)
    local _bgo = _FH and _FH.SpamUI and _FH.SpamUI.ScreenGui
    if _bgo then
        _bgo.Enabled = _bgn == true
    end
end
function _Jp:SetColor(_bgp)
    local _bgq = _FH and _FH.SpamUI and _FH.SpamUI.SpamButton
    if not _bgq or not _bgq.Parent then
        return
    end
    local _bgr = _bgq:FindFirstChild("UIStroke")
    local _bgs = _bgp and (_bs.Theme.Hightlight or Color3.fromRGB(30, 205, 255)) or Color3.fromRGB(152, 152, 152)
    pcall(function()
        _by:Create(_bgq, TweenInfo.new(0.2), {BackgroundColor3 = _bgs}):Play()
        if _bgr then
            _by:Create(_bgr, TweenInfo.new(0.2), {Color = _bgs}):Play()
        end
        _bgq.Text = _bgp and "SPAMMING" or "SPAM"
    end)
end
local function _bgt()
    local _bgu = {}
    local _bgv = _os.Balls or _bB:FindFirstChild("Balls")
    local _bgw = _bB:FindFirstChild("TrainingBalls")
    if _bgv then
        table.insert(_bgu, _bgv)
    end
    if _bgw and _bgw ~= _bgv then
        table.insert(_bgu, _bgw)
    end
    for _bgx, _bgy in ipairs(_bgu) do
        local _bgz, _bgA = pcall(function()
            return _bgy:GetChildren()
        end)
        if _bgz and type(_bgA) == "table" then
            for _bgB, _bgC in ipairs(_bgA) do
                if _bgC and _bgC.Parent then
                    local _bgD, _bgE = pcall(function()
                        return _bgC:GetAttribute("realBall")
                    end)
                    if _bgD and _bgE then
                        return _bgC
                    end
                end
            end
        end
    end
    return nil
end
local function _bgF(_bgG, _bgH)
    local _bgI = tonumber(_ST.FrameEma) or (1 / 60)
    local _bgJ = tonumber(_ST.FrameLast) or _bgI
    local _bgK = math.clamp(math.max(_bgI, _bgJ), 1 / 360, 0.25)
    local _bgL = math.clamp(math.floor((1 / _bgK) + 0.5), 4, 360)
    local _bgM = math.max(tonumber(_bgH) or 0, 0)
    local _bgN = 1.00
    if _bgL < 25 then
        _bgN = 0.78
    elseif _bgL < 35 then
        _bgN = 0.84
    elseif _bgL < 50 then
        _bgN = 0.90
    elseif _bgL < 60 then
        _bgN = 0.95
    end
    local _bgO = 1.00
    if _bgM >= 350 then
        _bgO = 0.78
    elseif _bgM >= 250 then
        _bgO = 0.84
    elseif _bgM >= 160 then
        _bgO = 0.90
    elseif _bgM >= 100 then
        _bgO = 0.95
    end
    local _bgP = math.clamp(tonumber(_bgG) or 705, 100, 5000)
    local _bgQ = math.clamp(_bgP * math.min(_bgN, _bgO), _bgP * 0.75, _bgP)
    return _bgL, _bgQ, _bgK, _bgN, _bgO
end
local _bgR = nil
local _bgS = 0
local _bgT
local _bgU = {NextNetworkCheck = 0, NetworkBackoff = 0, AdaptiveInterval = nil, PingEma = nil, PingJitter = 0, CurrentFPS = 0, CurrentPing = 0, CurrentSendKbps = 0, DynamicSendLimitKbps = 705, LastLabelAt = 0, LastStatusAt = 0, LastStatusText = "IDLE",}
local function _bgV(_bgW, _bgX)
    _bgW = tostring(_bgW or "IDLE")
    local _bgY = os.clock()
    if not _bgX and (_bgW == _bgU.LastStatusText or _bgY - _bgU.LastStatusAt < 0.35) then
        return
    end
    _bgU.LastStatusText = _bgW _bgU.LastStatusAt = _bgY
    if _FH.ManualSpamStatusLabel and type(_FH.ManualSpamStatusLabel.SetValue) == "function" then
        pcall(_FH.ManualSpamStatusLabel.SetValue, _FH.ManualSpamStatusLabel, _bgW)
    end
end
local _bgZ = {0.016, 0.014, 0.012, 0.010, 0.008, 0.007, 0.0065, 0.006, 0.0055, 0.0050, 0.0048, 0.0046, 0.0044, 0.0042, 0.0040,}
local function _bha()
    local _bhb = _os.Config.ManualSpamParry
    local _bhc = math.clamp(math.floor((tonumber(_bhb.SpeedLevel) or 4) + 0.5), 1, 15)
    local _bhd = _bgZ[_bhc]
    local _bhe = os.clock()
    if _bhe >= _bgU.NextNetworkCheck then
        _bgU.NextNetworkCheck = _bhe + 0.25
        local _bhf = nil
        local _bhg = nil
        local _bhh, _bhi = pcall(function()
            return _bv.Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        if _bhh and type(_bhi) == "number" and _bhi >= 0 and _bhi < 5000 then
            _bhf = _bhi
            if _bgU.PingEma == nil then
                _bgU.PingEma = _bhf
            else
                local _bhj = math.abs(_bhf - _bgU.PingEma)
                _bgU.PingJitter += (_bhj - _bgU.PingJitter) * 0.25 _bgU.PingEma += (_bhf - _bgU.PingEma) * 0.25
            end
        end
        local _bhk, _bhl = pcall(function()
            return _bv.Network.ServerStatsItem["Data Send Kbps"]:GetValue()
        end)
        if _bhk and type(_bhl) == "number" and _bhl >= 0 then
            _bhg = _bhl
        end
        local _bhm = (_bgU.PingEma or _bhf or 0) + (_bgU.PingJitter * 0.75)
        local _bhn, _bho = _bgF(_os.Config.AutoSpamParry.SendLimitKbps or 705, _bhm)
        _bgU.CurrentFPS = _bhn _bgU.CurrentPing = _bhm _bgU.CurrentSendKbps = _bhg or _bgU.CurrentSendKbps or 0 _bgU.DynamicSendLimitKbps = _bho
        local _bhp = 0
        if _bhn < 25 then
            _bhp = 1.00
        elseif _bhn < 35 then
            _bhp = 0.65
        elseif _bhn < 50 then
            _bhp = 0.35
        elseif _bhn < 60 then
            _bhp = 0.15
        end
        local _bhq = 0
        if _bhm >= 350 then
            _bhq = 1.00
        elseif _bhm >= 250 then
            _bhq = 0.65
        elseif _bhm >= 160 then
            _bhq = 0.35
        elseif _bhm >= 100 then
            _bhq = 0.15
        end
        if _bgU.PingJitter >= 45 then
            _bhq += 0.15
        end
        local _bhr = 0
        local _bhs = (_bhg and _bho > 0) and (_bhg / _bho) or 0
        if _bhs >= 1.50 then
            _bhr = 0.90
        elseif _bhs >= 1.20 then
            _bhr = 0.60
        elseif _bhs >= 1.00 then
            _bhr = 0.35
        elseif _bhs >= 0.85 then
            _bhr = 0.15
        end
        local _bht = math.clamp(_bhd * (1 + _bhp + _bhq + _bhr), _bhd, 0.030)
        local _bhu = _bgU.AdaptiveInterval or _bhd
        local _bhv = _bht > _bhu and 0.55 or 0.18 _bgU.AdaptiveInterval = math.clamp(_bhu + (_bht - _bhu) * _bhv, _bhd, 0.030)
        _bgU.NetworkBackoff = math.max(0, _bgU.AdaptiveInterval - _bhd)
        if _FH.ManualSpamAdaptiveLabel and _bhe - _bgU.LastLabelAt >= 0.5 then
            _bgU.LastLabelAt = _bhe pcall(function()
                _FH.ManualSpamAdaptiveLabel:SetValue(string.format("Adaptive: %d FPS | %.0fms ping | %.0f / %.0f kbps | %.1fms", _bhn, _bhm, _bgU.CurrentSendKbps, _bho, _bgU.AdaptiveInterval * 1000))
            end)
        end
    end
    local _bhw = _bgU.AdaptiveInterval or _bhd
    return math.clamp(math.max(_bhd, _bhw), _bhd, 0.030)
end
local function _bhx(_bhy)
    local _bhz = _os.Config.ManualSpamParry
    if _bhy ~= _bgS or _bhz.Spamming ~= true then
        return false, "inactive"
    end
    local _bhA, _bhB = pcall(_Or)
    if not _bhA then
        return false, "detection-error"
    end
    if _bhB then
        return false, "telekinesis"
    end
    local _bhC = _bgt()
    if not _bhC or not _bhC.Parent then
        return false, "no-ball"
    end
    local _bhD = _os.Config.ParrySettings.ParryMethod
    if _bhD == "Legit" then
        local _bhE, _bhF, _bhG = pcall(_OT)
        if not _bhE then
            return false, "legit-input-error"
        end
        return _bhF == true, _bhF == true and "sent" or tostring(_bhG or "legit-send-skipped")
    elseif _bhD == "Blatant" then
        local _bhH, _bhI = pcall(_OE)
        if not _bhH then
            return false, "parry-data-error"
        end
        if not _bhI then
            return false, "parry-data-blocked"
        end
        local _bhJ, _bhK, _bhL = pcall(_Os, _bhI, true, "ManualSpam")
        if not _bhJ then
            return false, "sender-error"
        end
        if _bhK == true then
            _OL()
            return true, "sent"
        end
        return false, tostring(_bhL or "send-skipped")
    end
    return false, "unsupported-parry-method"
end
local function _bhM()
    if not _bgR then
        return false
    end
    local _bhN, _bhO = pcall(coroutine.status, _bgR)
    return _bhN and _bhO ~= "dead"
end
local function _bhP()
    if _bhM() then
        return
    end
    local _bhQ = _os.Config.ManualSpamParry
    local _bhR = _bgS _bgR = task.spawn(function()
        local _bhS = 0
        while _bhR == _bgS and _bhQ.Spamming do
            local _bhT, _bhU, _bhV = pcall(_bhx, _bhR)
            if not _bhT then
                local _bhW = _bhU _bhU, _bhV = false, "worker-error" warn("[Apex Manual Spam] attempt failed: " .. tostring(_bhW))
            end
            if _bhU then
                _bgV("ACTIVE \\226\\128\\162 SENDING", false)
            elseif _bhV == "no-ball" then
                _bgV("WAITING \\226\\128\\162 NO LIVE BALL", false)
            elseif _bhV == "telekinesis" then
                _bgV("PAUSED \\226\\128\\162 TELEKINESIS", false)
            elseif _bhV == "sender-not-ready" then
                _bgV("WAITING \\226\\128\\162 PARRY SENDER INITIALIZING", false)
            elseif _bhV == "sender-cooldown" or _bhV == "sender-busy" then
                _bgV("WAITING \\226\\128\\162 SENDER COOLDOWN", false)
            elseif _bhV == "parry-data-blocked" then
                _bgV("BLOCKED \\226\\128\\162 CHARACTER STATE", false)
            elseif _bhV == "legit-input-error" then
                _bgV("BLOCKED \\226\\128\\162 BLOCK BUTTON NOT READY", false)
            elseif _bhV == "detection-error" then
                _bgV("PAUSED \\226\\128\\162 DETECTION ERROR", false)
            elseif _bhV == "inactive" then
                break
            else
                _bgV("ACTIVE \\226\\128\\162 RETRYING (" .. tostring(_bhV) .. ")", false)
            end
            local _bhX = os.clock()
            if _bhU and _bhQ.AnimationFix and _os.Config.ParrySettings.ParryMethod ~= "Legit" and _bhX - _bhS >= 0.12 then
                _bhS = _bhX pcall(_Ki)
            end
            local _bhY, _bhZ = pcall(_bha)
            if not _bhY then
                _bhZ = 0.016
            end
            _bhZ = tonumber(_bhZ) or 0.016
            if _bhV == "no-ball" or _bhV == "telekinesis" then
                _bhZ = math.max(_bhZ, 0.050)
            elseif not _bhU and _bhV ~= "sender-busy" then
                _bhZ = math.max(_bhZ, 0.020)
            end
            task.wait(math.clamp(_bhZ, 0.004, 0.050))
        end
        if _bhR == _bgS then
            _bgR = nil
            if _bhQ.Spamming then
                _bhQ.Spamming = false _bgV("STOPPED \\226\\128\\162 WORKER EXITED", true)
                pcall(function()
                    _Jp:SetColor(false)
                end)
                if _FH.ManualSpamParryToggle and type(_FH.ManualSpamParryToggle.SetValue) == "function" then
                    pcall(_FH.ManualSpamParryToggle.SetValue, _FH.ManualSpamParryToggle, false)
                end
            end
        end
    end)
end
local function _bia(_bib, _bic)
    local _bid = _os.Config.ManualSpamParry _bib = _bib == true
    local _bie = _bid.Spamming ~= _bib
    if _bie then
        _bgS += 1 _bid.Spamming = _bib
    end
    if not _bib then
        if not _bie then
            _bgS += 1
        end
        local _bif = _bgR _bgR = nil
        if _bif then
            pcall(task.cancel, _bif)
        end
        _bgU.AdaptiveInterval = nil _bgU.NetworkBackoff = 0 pcall(function()
            _Jp:SetColor(false)
        end)
        _bgV("IDLE \\226\\128\\162 MANUAL SPAM OFF", true)
    else
        pcall(function()
            _Jp:SetColor(true)
        end)
        _bgV("ACTIVE \\226\\128\\162 WAITING FOR LIVE BALL", true)
        if not _bhM() then
            if not _bie then
                _bgS += 1
            end
            _bhP()
        end
    end
    if _bic and _FH.ManualSpamParryToggle and type(_FH.ManualSpamParryToggle.SetValue) == "function" then
        task.defer(function()
            if _FH.ManualSpamParryToggle and type(_FH.ManualSpamParryToggle.SetValue) == "function" then
                pcall(_FH.ManualSpamParryToggle.SetValue, _FH.ManualSpamParryToggle, _bib)
            end
        end)
    end
end
_bgT = function(_big, _bih)
    _big = _big == true
    local _bii = _os.Config.AutoSpamParry _bii.Enabled = _big
    if not _big then
        _bii.Spamming = false _os.Global.AutoSpamParryCurrentAccuracy = 0 _os.Global.AutoSpamBallSpeed = 0
    end
    if _bih and _FH.AutoSpamParryToggle and type(_FH.AutoSpamParryToggle.SetValue) == "function" then
        pcall(_FH.AutoSpamParryToggle.SetValue, _FH.AutoSpamParryToggle, _big)
    end
end
_bs:Track(_bx.Heartbeat:Connect(function()
    local _bij = _os.Config.ManualSpamParry
    if _bij and _bij.Spamming == true and not _bhM() then
        _bgS += 1 _bhP()
    end
end))
function _Jq:Visible(_bik)
    _FH.TriggerBotUI.ScreenGui.Enabled = _bik
end
function _Jq:SetColor(_bil)
    if _bil then
        local _bim = _bs.Theme.Hightlight
        local _bin = _by:Create(_FH.TriggerBotUI.TriggerButton, TweenInfo.new(0.2), {BackgroundColor3 = _bim})
        local _bio = _by:Create(_FH.TriggerBotUI.TriggerButton.UIStroke, TweenInfo.new(0.2), {Color = _bim})
        _bin:Play()
        _bio:Play()
        _FH.TriggerBotUI.TriggerButton.Text = "TB ACTIVE"
    else
        local _bip = Color3.new(152 / 255, 152 / 255, 152 / 255)
        local _biq = _by:Create(_FH.TriggerBotUI.TriggerButton, TweenInfo.new(0.2), {BackgroundColor3 = _bip})
        local _bir = _by:Create(_FH.TriggerBotUI.TriggerButton.UIStroke, TweenInfo.new(0.2), {Color = _bip})
        _biq:Play()
        _bir:Play()
        _FH.TriggerBotUI.TriggerButton.Text = "TRIGGER BOT"
    end
end
function _Jr:Visible(_bis)
    if _FH.BallStats.ScreenGui then
        _FH.BallStats.ScreenGui.Enabled = _bis
    end
end
function _Js:Visible(_bit)
    if _FH.StatsUI.ScreenGui then
        _FH.StatsUI.ScreenGui.Enabled = _bit
    end
end
local _biu = getthreadidentity and getthreadidentity() or nil
local _bJf, _bJg = pcall(function()
    local _biv = function()
        return 0
    end
    local _biw = 6620
    local _bix, _biy = nil, nil
    local _biz = _bu.LocalPlayer
    local _biA = _bu
    local _biB = _bx
    local _biC = _bt
    local _biD = cloneref(game:GetService("ContentProvider"))
    local _biE = cloneref(game:GetService("GuiService"))
    local _biF = debug.getupvalues or getupvalues
    local _biG = debug.setupvalue or setupvalue
    local _biH = debug.getinfo or getinfo
    local _biI = getgenv()
    local _biJ = _biz:WaitForChild("PlayerGui")
    local _biK = cloneref(game:GetService("CoreGui"))
    local _biL = cloneref(game:GetService("TweenService"))
    local _biM = workspace:FindFirstChild("Alive") or workspace:WaitForChild("Alive", 10)
    local _biN = workspace.CurrentCamera
    local _biO = true
    local _biP
    local _biQ = {}
    local _biR, _biS = "Apex", "Apex/unlockall.json" pcall(function()
        if isfile and isfile(_biS) then
            local _biT = game:GetService("HttpService"):JSONDecode(readfile(_biS))
            if type(_biT) == "table" then
                _biQ = _biT
            end
        end
    end)
    local _biU = function()
        pcall(function()
            if writefile then
                if makefolder and not isfolder(_biR) then
                    makefolder(_biR)
                end
                writefile(_biS, game:GetService("HttpService"):JSONEncode(_biQ))
            end
        end)
    end
    local _biV = {LowImpactExtras = true}
    local _biW = {Loaded = true, Connections = {}, ESPLabels = {}, ESPConnections = {}, AbilityActive = {}, AbilityCooldowns = {}, AbilityUses = {}}
    local _biX = {}
    local _biY = {toggles = {}, textboxes = {}}
    local _bjb = {Notify = function(_biZ, _bja)
        _oa.new("Apex", tostring(_bja.Title), _bja.Duration or 3)
    end,}
    local _bjc
    local _bjg = setmetatable({}, {__index = function(_bjd, _bje)
        return function(_bjf, ...)
            _bjc = _bjc or require(_biC.Packages.Replion).Client:WaitReplion("Data")
            return _bjc[_bje](_bjc, ...)
        end
    end,})
    local _bjh _bjh = function(_bji, _bjj)
        if typeof(_bji) == "RBXScriptConnection" then
            _bji:Disconnect()
        elseif type(_bji) == "thread" and coroutine.status(_bji) ~= "dead" then
            task.cancel(_bji)
        else
            if type(_bji) == "table" then
                _bjj = _bjj or {}
                if _bjj[_bji] then
                    return
                end
                _bjj[_bji] = true
                for _bjk, _bjl in pairs(_bji) do
                    _bjh(_bjl, _bjj)
                end
            end
        end
    end
    local _bjm _bjm = function(_bjn, ...)
        if type(_bjn) == "function" then
            local _bjo = getthreadidentity()
            local _bjp = table.pack(...)
            pcall(_bjn, table.unpack(_bjp, 1, _bjp.n))
            setthreadidentity(_bjo)
        end
    end
    local function _bjq(_bjr)
        for _bjs, _bjt in pairs(_bjr) do
            if _biV[_bjs] == nil then
                _biV[_bjs] = _bjt
            end
        end
    end
    local function _bju(_bjv)
        local _bjw = _biW.Connections[_bjv]
        if _bjw then
            _bjh(_bjw)
            _biW.Connections[_bjv] = nil
        end
    end
    _biX.Animation = {SwordAPI = require(_biC.Shared.SwordAPI)} do
        local _bjx = require(_biC.Controllers.AnimationController)
        local _bjy = {}
        local function _bjz(_bjA)
            local _bjB = _bjy[_bjA]
            if not _bjB then
                local _bjC = _biX.UnlockAll and _biX.UnlockAll.SwordData _bjB = _bjC and _bjC[_bjA] or _biC.Shared.ReplicatedInstances.Swords.GetSword:Invoke(_bjA)
                _bjy[_bjA] = _bjB
            end
            return _bjB
        end
        local function _bjD(_bjE, _bjF)
            _bjE = _bjE or _biz.Character
            local _bjG = _bjE and (_bjE:FindFirstChildOfClass("Humanoid") or _bjE:WaitForChild("Humanoid", 5))
            local _bjH = _bjG and (_bjG:FindFirstChildOfClass("Animator") or _bjG:WaitForChild("Animator", 5))
            if not _bjH or _bjE ~= _biz.Character then
                return
            end
            _bjF = _bjF or _biz:GetAttribute("CurrentlyEquippedSword")
            local _bjI = _bjF and _bjz(_bjF)
            if not _bjI or _bjE ~= _biz.Character then
                return
            end
            local _bjJ = _biX.Animation.SwordAPI:GetAnimations(_bjE, {"Parry", "GrabParry"}, _bjI.AnimationType, _bjI.SwordType)
            pcall(_biD.PreloadAsync, _biD, _bjJ)
            if _bjE ~= _biz.Character then
                return
            end
            for _bjK, _bjL in pairs(_bjJ) do
                _bjx:LoadAnimation(_bjH, _bjL, true)
            end
        end
        _biX.Animation.PreloadSword = function(_bjM)
            task.spawn(_bjD, _biz.Character, _bjM)
        end
        _biX.Animation.Reset = function()
        end
    end
    _bjq({UnlockAllEnabled = false})
    if type(_biQ.UnlockAll) == "table" then
        _biV.UnlockAllSword = type(_biQ.UnlockAll.Sword) == "string" and _biQ.UnlockAll.Sword or "" _biV.UnlockAllExplosion = type(_biQ.UnlockAll.Explosion) == "string" and _biQ.UnlockAll.Explosion or "" _biV.UnlockAllEmotes = type(_biQ.UnlockAll.Emotes) == "table" and _biQ.UnlockAll.Emotes or {}
        _biV.UnlockAllAccessory = _biQ.UnlockAll.Accessory == true _biV.UnlockAllFinishers = type(_biQ.UnlockAll.Finishers) == "table" and _biQ.UnlockAll.Finishers or {}
        _biV.UnlockAllFavorites = type(_biQ.UnlockAll.Favorites) == "table" and _biQ.UnlockAll.Favorites or {Sword = {}, Explosion = {}, Emote = {}}
    end do
        local _bjN = {Run = 0, Types = {"Sword", "Explosion"}, Connections = {}, Originals = {}, SavedEquipped = {}, Defaults = {}, SwordData = {}, Clones = {}, Favorites = {Sword = {}, Explosion = {}, Emote = {}}, Deleted = {Sword = {}, Explosion = {}, Emote = {}}, ShopState = {}, ShopChanges = {}, ShopLoadAttemptAt = {}, ShopNextLoadRequestAt = 0, ShopItems = {Sword = {}, Explosion = {}}, ShopFields = {{"ItemsMatching", "ItemsMatching"}, {"InDeleteMulti", "InDeleteMulti"}, {"Owns", "OwnsItem"}, {"Section", "Section"}, {"ForceHide", "ForceHide"},}, ShopActive = false, FavoriteStates = {}, DefaultFavorites = {}, EmoteItems = {}, EmoteItemsList = {}, EmoteDisplays = {}, EmoteItemKeys = {}, EmoteBuildIndex = 1, EmoteBuildToken = 0, EmoteBuilding = false, EmotesReady = false, EmoteCatalogLoaded = false, ButtonConnections = {}, CardConnections = {}, EquippedEmotes = {}, Finishers = {}, DefaultFinishers = {}, Overlays = {}, MultiDelete = {Sword = {}, Explosion = {}}, MultiDeleteCards = {},}
        _biX.UnlockAll = _bjN _bjN.Add = function(_bjO)
            if _bjO then
                table.insert(_bjN.Connections, _bjO)
            end
            return _bjO
        end
        local function _bjP(_bjQ, _bjR, _bjS)
            local _bjT = _bjN.Originals[_bjQ]
            if _bjT then
                _bjR[_bjS or _bjQ] = _bjT _bjN.Originals[_bjQ] = nil
            end
        end
        _bjN.GetCharacter = function()
            local _bjU = _biz.Character
            local _bjV = _bjU and _bjU:FindFirstChildOfClass("Humanoid")
            if _bjU and _bjU.Parent and (not _bjV or _bjV.Health > 0) then
                return _bjU
            end
        end
        _bjN.Load = function()
            if _bjN.EmotesFolder then
                return true
            end
            local _bjW = _biC.Controllers
            local _bjX = _biC.Shared
            local _bjY = require(_biC.Packages.Replion)
            _bjN.InventoryClient = require(_bjX.Inventory).Client _bjN.InventoryShared = require(_bjX.Inventory.Shared)
            _bjN.InventoryController = require(_bjW.Trading.InventoryController)
            _bjN.InventoryReplion = _bjY.Client:GetReplion("Inventory")
            _bjN.DataReplion = _bjY.Client:GetReplion("Data")
            _bjN.Shop = require(_bjW.UI.ShopController)
            _bjN.ShopAPI = require(_bjW.UI.ShopControllerAPI)
            _bjN.TradeInfo = require(_bjX.Trading.TradeInfo)
            _bjN.Swords = require(_bjX.ReplicatedInstances.Swords)
            _bjN.SwordFX = require(_bjX.ReplicatedInstances.SwordFX)
            _bjN.EmoteWheel = require(_bjW.EmoteWheelController)
            _bjN.EmoteController = require(_bjW.EmoteController)
            _bjN.DeletePrompt = require(_bjW.DeleteItemPromptController)
            _bjN.FinishersController = require(_bjW.FinishersController)
            _bjN.VFX = require(_bjW.VFXController)
            _bjN.EmotesShared = require(_bjX.EmotesShared)
            _bjN.ItemInfo = require(_bjX.ItemInfo)
            _bjN.AwakenData = require(_bjX.SecretAwakenData)
            _bjN.AwakenBase = {}
            for _bjZ, _bka in pairs(_bjN.AwakenData) do
                if type(_bka) == "table" and _bka.Awakened then
                    _bjN.AwakenBase[_bka.Awakened.Value] = _bjZ
                end
            end
            _bjN.Trove = require(_biC.Packages.Trove)
            _bjN.EmotesFolder = _biC.Misc.Emotes
            return true
        end
        _bjN.ShopReady = function()
            local _bkb = _bjN.Shop._virtualItems
            if not _bkb then
                return false
            end
            local _bkc = os.clock()
            local _bkd = _biV.LowImpactExtras ~= false
            local _bke = _bjN.Shop._loadInventoryPage
            local _bkf = _bkd and 0.25 or 0.08
            local _bkg = _bkd and 1.0 or 0.35
            if _bke and _bkc >= (_bjN.ShopNextLoadRequestAt or 0) then
                _bjN.ShopNextLoadRequestAt = _bkc + _bkf
                local _bkh = _bjN.Shop._inventoryPages
                for _bki, _bkj in pairs(_bjN.Types) do
                    local _bkk = _bkh and _bkh[_bkj]
                    local _bkl = _bkk and tonumber(_bkk.BatchDepth) or 0
                    local _bkm = _bjN.ShopLoadAttemptAt[_bkj] or 0
                    if _bkb[_bkj] and not next(_bkb[_bkj]) and _bkl <= 0 and _bkc - _bkm >= _bkg then
                        _bjN.ShopLoadAttemptAt[_bkj] = _bkc pcall(_bke, _bkj)
                    end
                end
            end
            local _bkn = _bjN.Shop._inventoryPages
            local _bko = _bkn and _bkn.Sword _bkn = _bkn and _bkn.Explosion
            return _bkb.Sword and next(_bkb.Sword) ~= nil and _bkb.Explosion and next(_bkb.Explosion) ~= nil and _bko and _bko.BatchDepth == 0 and _bkn and _bkn.BatchDepth == 0
        end
        _bjN.Save = function()
            _biQ.UnlockAll = _biQ.UnlockAll or {}
            _biQ.UnlockAll.Sword = _bjN.AwakenBase[_bjN.Sword] or _bjN.Sword _biQ.UnlockAll.Explosion = _bjN.Explosion
            local _bkp = {}
            for _bkq, _bkr in pairs(_bjN.EquippedEmotes) do
                _bkp[tostring(_bkq)] = _bkr
            end
            _biQ.UnlockAll.Emotes = _bkp _biQ.UnlockAll.Accessory = _bjN.Accessory == true _biQ.UnlockAll.Finishers = table.clone(_bjN.Finishers)
            _biQ.UnlockAll.Favorites = {Sword = table.clone(_bjN.Favorites.Sword), Explosion = table.clone(_bjN.Favorites.Explosion), Emote = table.clone(_bjN.Favorites.Emote),}
            _biV.UnlockAllSword = _biQ.UnlockAll.Sword or "" _biV.UnlockAllExplosion = _bjN.Explosion or "" _biV.UnlockAllEmotes = _biQ.UnlockAll.Emotes _biV.UnlockAllAccessory = _biQ.UnlockAll.Accessory _biV.UnlockAllFinishers = _biQ.UnlockAll.Finishers _biV.UnlockAllFavorites = _biQ.UnlockAll.Favorites _biU()
        end
        _bjN.LoadFavorites = function()
            for _bks, _bkt in pairs({"Sword", "Explosion", "Emote"}) do
                table.clear(_bjN.Favorites[_bkt])
                local _bku = type(_biV.UnlockAllFavorites) == "table" and _biV.UnlockAllFavorites[_bkt]
                if type(_bku) == "table" then
                    for _bkv, _bkw in pairs(_bku) do
                        if _bkw == true then
                            _bjN.Favorites[_bkt][_bkv] = true
                        end
                    end
                end
            end
        end
        _bjN.ApplyFavorites = function()
            for _bkx, _bky in pairs(_bjN.Favorites) do
                for _bkz in pairs(_bky) do
                    _bjN.SetFavorite(_bkx, _bkz, true, false)
                end
            end
        end
        _bjN.GetFavoriteState = function(_bkA, _bkB)
            local _bkC = _bkA .. "\\000" .. tostring(_bkB)
            local _bkD = _bjN.FavoriteStates[_bkC]
            if _bkD then
                return _bkD
            end
            local _bkE = _bjN.InventoryController:GetFavoriteState(_bkA, _bkB)
            if _bkE then
                _bjN.FavoriteStates[_bkC] = _bkE _bjN.DefaultFavorites[_bkC] = _bkE:Get() == true
            end
            return _bkE
        end
        _bjN.GetShopFavorites = function()
            if _bjN.ShopFavorites then
                return _bjN.ShopFavorites
            end
            local _bkF = _bjN.Shop._inventoryPages and _bjN.Shop._inventoryPages.Sword
            local _bkG = _bkF and _biF and _biF(_bkF.MarkDirty)
            _bkG = _bkG and _bkG[2]
            local _bkH = _bkG and _biF(_bkG)
            _bkH = _bkH and _bkH[4] _bkH = _bkH and _biF(_bkH) or {}
            for _bkI, _bkJ in pairs(_bkH) do
                if type(_bkJ) == "table" and type(_bkJ.Sword) == "table" and type(_bkJ.Explosion) == "table" then
                    _bjN.ShopFavorites = _bkJ
                    return _bkJ
                end
            end
        end
        _bjN.SetFavorite = function(_bkK, _bkL, _bkM, _bkN)
            if not _bjN.Favorites[_bkK] then
                return
            end
            _bjN.Favorites[_bkK][_bkL] = _bkM and true or nil
            local _bkO = _bjN.GetFavoriteState(_bkK, _bkL)
            local _bkP = _bkK ~= "Emote" and _bjN.GetShopFavorites()
            if _bkP and _bkP[_bkK] then
                _bkP[_bkK][_bkL] = _bkM and true or nil
                local _bkQ = _bjN.Shop._inventoryPages and _bjN.Shop._inventoryPages[_bkK]
                if _bkQ and _bkQ.MarkDirty then
                    _bkQ.MarkDirty(nil, true, true)
                end
            end
            if _bkO then
                _bkO:Set(_bkM == true)
            end
            local _bkR = _bjN.ConsoleItems and _bjN.ConsoleItems[_bkK] and _bjN.ConsoleItems[_bkK][_bkL]
            if _bkR then
                _bkR.Data.IsFavorited:Set(_bkM == true)
            end
            if _bkN ~= false then
                _bjN.Save()
            end
        end
        _bjN.ToggleFavorite = function(_bkS, _bkT)
            _bjN.SetFavorite(_bkS, _bkT, not _bjN.Favorites[_bkS][_bkT])
        end
        _bjN.RestoreFavorites = function()
            local _bkU = _bjN.GetShopFavorites()
            for _bkV, _bkW in pairs(_bjN.FavoriteStates) do
                local _bkX = _bjN.DefaultFavorites[_bkV] == true
                local _bkY = string.find(_bkV, "\\000", 1, true)
                local _bkZ = _bkY and string.sub(_bkV, 1, _bkY - 1)
                _bkY = _bkY and string.sub(_bkV, _bkY + 1)
                if _bkU and _bkU[_bkZ] and _bkY then
                    _bkU[_bkZ][_bkY] = _bkX and true or nil
                end
                _bkW:Set(_bkX)
            end
            for _bla, _blb in pairs(_bjN.Types) do
                local _blc = _bjN.Shop._inventoryPages and _bjN.Shop._inventoryPages[_blb]
                if _blc then
                    _blc.MarkDirty(nil, true, true)
                end
            end
            table.clear(_bjN.FavoriteStates)
            table.clear(_bjN.DefaultFavorites)
        end
        _bjN.GetShopState = function(_bld, _ble)
            local _blf = _bld and _bld[_ble];
            if type(_blf) == "table" and type(_blf.Get) == "function" then
                return _blf:Get();
            end;
            return _blf;
        end
        _bjN.ApplyShopState = function(_blg, _blh, _bli)
            local _blj = _blg and _blg[_blh];
            if type(_blj) == "table" and type(_blj.Set) == "function" then
                _blj:Set(_bli);
            elseif _blg then
                _blg[_blh] = _bli;
            end;
        end
        _bjN.SetShopState = function(_blk, _bll)
            if not _blk then
                return
            end
            local _blm = _bjN.ShopState[_blk]
            if not _blm then
                return
            end
            local _bln = _bjN.ShopChanges[_blk]
            local _blo = false
            for _blp, _blq in pairs(_bjN.ShopFields) do
                local _blr = _blq[1]
                local _bls = _blq[2]
                local _blt = _bll[_blr]
                if _blt ~= nil then
                    local _blu = _bjN.GetShopState(_blk, _bls)
                    if _blu ~= _blt then
                        _bjN.ApplyShopState(_blk, _bls, _blt)
                        _bln = _bln or {}
                        if _bln[_blr] == nil then
                            _bln[_blr] = _blu
                        elseif _bln[_blr] == _blt then
                            _bln[_blr] = nil
                        end
                        _blo = true
                    end
                    _blm[_blr] = _blt
                end
            end
            if _bln then
                _bjN.ShopChanges[_blk] = next(_bln) and _bln or nil
            end
            local _blv = _bjN.Shop._inventoryPages and _bjN.Shop._inventoryPages[_blk.Type]
            if _blo and _blv and _blv.MarkDirty and _blv.BatchDepth == 0 then
                _blv.MarkDirty(_blk, false, true)
            end
            if _blo and _bjN.ConsoleItems then
                _bjN.SyncConsoleItem(_blk)
            end
        end
        _bjN.IsUnlockItem = function(_blw)
            local _blx = "table"
            local _bly = type(_blw) == _blx
            if _bly then
                _bly = tostring(_blw.Id or ""):match("^UnlockAll:") ~= nil
            end
            return _bly
        end
        _bjN.GetOwnedItem = function(_blz, _blA)
            local _blB = _bjN.InventoryClient:FindItems(_blz, _blA)
            local _blC = type(_blB) == "table" and _blB[1]
            local _blD = _blC and _bjN.InventoryClient:GetItem(_blz, _blC)
            if _blD and not _bjN.IsUnlockItem(_blD) then
                local _blE = table.clone(_blD)
                _blE.Id = _blE.Id or _blC
                return _blE
            end
            local _blF = _bjN.InventoryClient:GetInventory()[_blz] or {}
            for _blG, _blH in pairs(_blF) do
                if _blH.Name == _blA and not _bjN.IsUnlockItem(_blH) then
                    return _blH
                end
            end
        end
        _bjN.GetRealEquipped = function(_blI)
            local _blJ = _bjN.InventoryClient:GetEquipped(_blI)
            if not _bjN.IsUnlockItem(_blJ) then
                return _blJ
            end
            return _bjN.GetOwnedItem(_blI, _blJ.Name)
        end
        _bjN.ActivateShop = function()
            if _bjN.ShopActive then
                return true
            end
            _bjN.ShopActive = true table.clear(_bjN.ShopState)
            table.clear(_bjN.ShopChanges)
            local _blK = _bjN.Run
            local _blL = _biV.LowImpactExtras ~= false and 0.00022 or 0.00055
            local _blM = os.clock() + _blL
            local _blN = _bjN.Shop
            local _blO = _blN._inventoryPages
            local _blP = _bjN.ShopState
            local _blQ = _bjN.ShopItems
            local _blR = _bjN.Deleted
            local function _blS(_blT)
                if os.clock() < _blM then
                    return true
                end
                _biB.Heartbeat:Wait()
                if _bjN.Run ~= _blK or _bjN.Status ~= "active" then
                    if _blT and _blT.EndBatch then
                        _blT.EndBatch()
                    end
                    return false
                end
                _blM = os.clock() + _blL
                return true
            end
            for _blU, _blV in pairs(_bjN.Types) do
                local _blW = _blO and _blO[_blV]
                if _blW and _blW.BeginBatch then
                    _blW.BeginBatch()
                end
                local _blX = _blN._virtualItems[_blV] or {}
                local _blY = _blQ[_blV]
                local _blZ = {}
                table.clear(_blY)
                for _bma, _bmb in pairs(_blX) do
                    local _bmc = _bmb.Name
                    if _bmc and _bmc ~= "Random" then
                        local _bmd = _bjN.GetShopState(_bmb, "OwnsItem")
                        local _bme = {Owns = _bmd, Section = _bjN.GetShopState(_bmb, "Section"), ForceHide = _bjN.GetShopState(_bmb, "ForceHide"), ItemsMatching = _bjN.GetShopState(_bmb, "ItemsMatching"), InDeleteMulti = _bjN.GetShopState(_bmb, "InDeleteMulti"), Virtual = _bmd ~= true,}
                        _blP[_bmb] = _bme
                        local _bmf = _blY[_bmc]
                        if not _bmf then
                            _blY[_bmc] = _bmb _bmd = _bmd and not _bme.ForceHide or nil _blZ[_bmc] = _bmd
                        elseif not _blZ[_bmc] then
                            local _bmg = _blP[_bmf]
                            if _bmd and not _bme.ForceHide then
                                _blY[_bmc] = _bmb _blZ[_bmc] = true
                            elseif _bmd and not _bmg.Owns then
                                _blY[_bmc] = _bmb
                            elseif _bmg.ForceHide and not _bme.ForceHide then
                                _blY[_bmc] = _bmb
                            end
                        end
                    end
                    if not _blS(_blW) then
                        return false
                    end
                end
                for _bmh, _bmi in pairs(_blX) do
                    local _bmj = _bmi.Name
                    if _bmj and _bmj ~= "Random" then
                        local _bmk = _blP[_bmi]
                        local _bml = table.clone(_bmk)
                        if _bmi == _blY[_bmj] then
                            local _bmm = _blR[_blV][_bmj]
                            local _bmn = _blV == "Sword" and _bjN.AwakenBase[_bmj] ~= nil
                            local _bmo = _bmk.ItemsMatching or {}
                            if _bmm or _bmn then
                                _bmo = {}
                            elseif#_bmo == 0 then
                                _bmo = {"UnlockAll:" .. _bmj}
                            end
                            _bmk.ItemsMatching = _bmo _bmk.InDeleteMulti = 0 _bmk.Owns = #_bmo > 0 _bmk.Section = _bmk.Owns and "Owned" or "Unowned" _bmk.ForceHide = _bmn
                        else
                            _bmk.ForceHide = true
                        end
                        local _bmp = {}
                        for _bmq, _bmr in pairs(_bjN.ShopFields) do
                            if _bmk[_bmr[1]] ~= _bml[_bmr[1]] then
                                _bmp[_bmr[1]] = _bml[_bmr[1]]
                            end
                        end
                        _bjN.ShopChanges[_bmi] = next(_bmp) and _bmp or nil
                    end
                    if not _blS(_blW) then
                        return false
                    end
                end
                for _bms, _bmt in pairs(_blX) do
                    local _bmu = _bjN.ShopChanges[_bmt]
                    if _bmu then
                        for _bmv, _bmw in pairs(_bjN.ShopFields) do
                            if _bmu[_bmw[1]] ~= nil then
                                _bjN.ApplyShopState(_bmt, _bmw[2], _blP[_bmt][_bmw[1]])
                            end
                        end
                    end
                end
                if _blW and _blW.MarkDirty then
                    _blW.MarkDirty(nil, false, true)
                end
                if _blW and _blW.EndBatch then
                    _blW.EndBatch()
                end
            end
            return true
        end
        _bjN.RestoreShop = function()
            if not _bjN.ShopActive then
                return
            end
            _bjN.ShopActive = false
            local _bmx = _bjN.Shop._inventoryPages
            for _bmy, _bmz in pairs(_bjN.Types) do
                local _bmA = _bmx and _bmx[_bmz]
                if _bmA and _bmA.BeginBatch then
                    _bmA.BeginBatch()
                end
            end
            for _bmB, _bmC in pairs(_bjN.ShopChanges) do
                for _bmD, _bmE in pairs(_bjN.ShopFields) do
                    if _bmC[_bmE[1]] ~= nil then
                        _bjN.ApplyShopState(_bmB, _bmE[2], _bmC[_bmE[1]])
                    end
                end
            end
            for _bmF, _bmG in pairs(_bjN.Types) do
                local _bmH = _bmx and _bmx[_bmG]
                if _bmH and _bmH.MarkDirty then
                    _bmH.MarkDirty(nil, false, true)
                end
                if _bmH and _bmH.EndBatch then
                    _bmH.EndBatch()
                end
            end
            table.clear(_bjN.ShopState)
            table.clear(_bjN.ShopChanges)
            table.clear(_bjN.ShopItems.Sword)
            table.clear(_bjN.ShopItems.Explosion)
        end
        _bjN.GetSelected = function()
            local _bmI = _bjN.Console
            if _bmI then
                local _bmJ = _bmI:GetCurrentPage()
                local _bmK = _bmI.PageInfo[_bmJ] _bmK = _bmK and _bmK.ItemState:Get()
                _bmK = _bmK and _bmK.ItemInfo.Name
                if _bjN.ShopItems[_bmJ] and _bmK then
                    return _bmJ, _bmK, _bjN.ShopItems[_bmJ][_bmK]
                end
                return
            end
            local _bmL = _bjN.Shop and _bjN.Shop._selectedItem
            local _bmM = _bmL and _bmL.type _bmL = _bmL and _bmL.name
            if(_bmM == "Sword" or _bmM == "Explosion") and _bmL then
                return _bmM, _bmL, _bjN.ShopItems[_bmM][_bmL]
            end
        end
        _bjN.MakeOverlay = function(_bmN, _bmO, _bmP)
            if not _bmO then
                return
            end
            local _bmQ = Instance.new("TextButton")
            _bmQ.Name = "UnlockAll" .. _bmN _bmQ.Text = "" _bmQ.AutoButtonColor = false _bmQ.BackgroundTransparency = 1 _bmQ.BorderSizePixel = 0 _bmQ.Size = UDim2.new(1, 0, 1, 0)
            _bmQ.ZIndex = 100 _bmQ.Visible = false _bmQ.Parent = _bmO _bjN.Add(_bmQ.Activated:Connect(_bmP))
            _bjN.Overlays[_bmN] = _bmQ
        end
        _bjN.RefreshShop = function()
            if _bjN.Console then
                return
            end
            local _bmR, _bmS, _bmT = _bjN.GetSelected()
            local _bmU = _bjN.Status == "active" and _bmT ~= nil and not _bjN.Shop._multiDelete and _bjN.Deleted[_bmR][_bmS] ~= true
            local _bmV = _bjN.Overlays.Favorite
            local _bmW = _bjN.Overlays.Delete
            local _bmX = _bjN.Overlays.Accessory
            local _bmY = _bjN.Overlays.Finisher
            if _bmV then
                _bmV.Visible = _bmU
            end
            if _bmX then
                _bmX.Visible = false
            end
            if _bmY then
                _bmY.Visible = false
            end
            _bmT = _bmT and _bjN.ShopState[_bmT]
            local _bmZ = _bmU and _bmT ~= nil and _bmT.Owns
            if _bmW then
                _bmW.Visible = _bmZ and _bmT ~= nil
            end
            local _bna = _biJ:FindFirstChild("Shop")
            _bna = _bna and _bna:FindFirstChild("Holder")
            if(_bmR == "Sword" or _bmR == "Explosion") and _bna and _bna:FindFirstChild("Favorite") then
                _bna.Favorite.Visible = _bmZ
                if _bmZ then
                    local _bnb = _bjN.Favorites[_bmR][_bmS] == true _bna.Favorite.Image = _bnb and "rbxassetid://15697987058" or "rbxassetid://15697981750" _bna.Favorite.HoverImage = _bnb and "rbxassetid://15697983062" or "rbxassetid://15697987058"
                end
            end
            _bna = _bna and _bna:FindFirstChild("InfoBG")
            if _bna and _bna:FindFirstChild("SecretUpgrade") then
                _bna.SecretUpgrade.Visible = _bmZ and _bmR == "Sword" and _bjN.AwakenData[_bmS] ~= nil
            end
            local _bnc = _bmR and _bmS and _bjN.Deleted[_bmR][_bmS] == true
            if _bna and _bna:FindFirstChild("Delete") then
                _bna.Delete.Visible = _bmW and _bmW.Visible or false
            end
            local _bnd = _bna and _bna:FindFirstChild("BuyButton")
            if _bna and _bnc then
                for _bne, _bnf in pairs({"BuyButton", "GiftButton", "UpgradeButton", "Finisher", "ChangeStyle", "EquipAccessory", "SecretUpgrade", "CharacterUpgradeButton", "UpgradesInfoButton", "Equips",}) do
                    local _bng = _bna:FindFirstChild(_bnf)
                    if _bng and _bng:IsA("GuiObject") then
                        _bng.Visible = false
                    end
                end
            end
            if _bnd and _bmZ and _bmT and _bmT.Virtual then
                local _bnh = _bmR == "Sword" and _bjN.Sword == _bmS or _bmR == "Explosion" and _bjN.Explosion == _bmS _bnd.Visible = true _bnd.Active = true
                if _bnd:FindFirstChild("PriceTag") then
                    local _bni = _bnd.PriceTag:FindFirstChild("Price")
                    local _bnj = _bnd.PriceTag:FindFirstChild("TextLabel")
                    if _bni then
                        _bni.Visible = false
                    end
                    if _bnj then
                        _bnj.Text = _bnh and "Equipped" or "Equip"
                    end
                end
            end
            if _bmR == "Sword" and _bmZ and _bmT and _bmT.Virtual and _bna and _bna:FindFirstChild("Equips") then
                local _bnk = _bjN.Shop._selectedItem and _bjN.Shop._selectedItem.data
                local _bnl = _bna.Equips:FindFirstChild("Finisher")
                local _bnm = _bna.Equips:FindFirstChild("EquipAccessory")
                if _bnl and _bnk and _bnk.HasFinisher then
                    _bnl.Visible = true
                    if _bmY then
                        _bmY.Visible = true
                    end
                    _bnl.ImageColor3 = Color3.new(1, 1, 1)
                    _bnl.Label.Text = _bjN.Finishers[_bmS] and "UNEQUIP" or "EQUIP"
                end
                if _bnm and _bnk and _bnk.AccessoryToggleable and _bjN.Sword == _bmS then
                    _bnm.Visible = true
                    if _bmX then
                        _bmX.Visible = true
                    end
                    _bnm.Label.Text = _bjN.Accessory and "UNEQUIP ACCESSORY" or "EQUIP ACCESSORY"
                end
            end
            if _bjN.Shop._multiDelete then
                _bjN.Shop:_updateMultiDeleteVisbility()
            end
        end
        _bjN.SetAccessory = function(_bnn)
            _bjN.Accessory = _bnn == true _biz:SetAttribute("ShowSwordAccessory", _bjN.Accessory)
            if _bjN.Accessory and _bjN.Sword then
                _bjN.ApplySword(_bjN.Sword)
            elseif not _bjN.Accessory then
                local _bno = _bjN.GetCharacter()
                local _bnp = _bno and _bno:FindFirstChild("SwordAccessories")
                if _bnp then
                    _bnp:Destroy()
                end
            end
            _bjN.Save()
            _bjN.RefreshShop()
            for _bnq in pairs(_bjN.Clones) do
                _bjN.UpdateClone(_bnq)
            end
        end
        _bjN.SetFinisher = function(_bnr, _bns)
            if not _bnr then
                return
            end
            local _bnt = {"Finishers", "Equipped", _bnr}
            if _bjN.DefaultFinishers[_bnr] == nil and _bjN.DataReplion then
                _bjN.DefaultFinishers[_bnr] = _bjN.DataReplion:Get(_bnt) == true
            end
            _bjN.Finishers[_bnr] = _bns and true or nil
            if _bjN.DataReplion then
                _bjN.DataReplion:_set(_bnt, _bns == true)
            end
            _bjN.Save()
            _bjN.RefreshShop()
        end
        _bjN.GetCardType = function(_bnu)
            local _bnv = _biJ:FindFirstChild("Shop")
            local _bnw = _bnv and _bnv:FindFirstChild("Holder") and _bnv.Holder:FindFirstChild("Pages")
            if _bnw and _bnw:FindFirstChild("Sword") and _bnu:IsDescendantOf(_bnw.Sword) then
                return "Sword"
            end
            if _bnw and _bnw:FindFirstChild("Explosion") and _bnu:IsDescendantOf(_bnw.Explosion) then
                return "Explosion"
            end
        end
        _bjN.UpdateMultiDelete = function()
            local _bnx = 0
            for _bny, _bnz in pairs(_bjN.Types) do
                for _bnA, _bnB in pairs(_bjN.MultiDelete[_bnz]) do
                    _bnx += _bnB
                end
            end
            local _bnC = _bjN.Overlays.MultiDelete
            if _bnC then
                _bnC.Visible = _bjN.Status == "active"
            end
            local _bnD = _biJ:FindFirstChild("Shop")
            local _bnE = _bnD and _bnD:FindFirstChild("Holder") and _bnD.Holder:FindFirstChild("DeleteItems")
            _bnE = _bnE and _bnE:FindFirstChild("Title")
            if _bnE then
                _bnE.Text = _bnx > 0 and "Delete Items (" .. _bnx .. ")" or "Delete Items"
            end
        end
        _bjN.GetDeleteList = function()
            local _bnF = _biJ:FindFirstChild("Shop")
            _bnF = _bnF and _bnF:FindFirstChild("Holder")
            _bnF = _bnF and _bnF:FindFirstChild("DeleteItems")
            local _bnG = _bnF and _bnF:FindFirstChild("List") and _bnF.List:FindFirstChild("ContentsCanvas")
            return _bnG and _bnG:FindFirstChild("ScrollingFrame")
        end
        _bjN.SetDeleteCount = function(_bnH, _bnI, _bnJ)
            local _bnK = _bjN.ShopItems[_bnH][_bnI]
            local _bnL = _bnK and _bjN.ShopState[_bnK]
            if not _bnL then
                return
            end
            local _bnM = math.clamp(_bnJ, 0, #_bnL.ItemsMatching)
            _bjN.MultiDelete[_bnH][_bnI] = _bnM > 0 and _bnM or nil _bjN.SetShopState(_bnK, {InDeleteMulti = _bnM, ForceHide = _bnM > 0 and _bnM == #_bnL.ItemsMatching})
            local _bnN = _bnH .. "\\000" .. _bnI
            local _bnO = _bjN.MultiDeleteCards[_bnN]
            if _bnM == 0 then
                if _bnO then
                    _bnO:Destroy()
                end
                _bjN.MultiDeleteCards[_bnN] = nil
            else
                local _bnP = _bjN.GetDeleteList()
                if _bnP then
                    if not _bnO or _bnO.Parent ~= _bnP then
                        local _bnQ = _bnP:FindFirstChildWhichIsA("UIListLayout")
                        _bnQ = _bnQ and _bnQ:FindFirstChild("Template")
                        local _bnR = _bjN.ItemInfo[_bnH][_bnI]
                        if not _bnQ or not _bnR then
                            return
                        end
                        _bnO = _bnQ:Clone()
                        _bnO.Name = _bnH .. "_" .. _bnI _bnO.Visible = true _bnO.Button.Label.Text = _bnR.DisplayName or _bnR.Name or _bnI _bnO.Button.Item.Vector.Image = _bnR.Icon or ""
                        local _bnS = _bjN.TradeInfo.SmallerSlotColors
                        local _bnT = _bnS[_bnR.Rarity] or _bnS.Default _bnO.Button.Item.Image = _bnT.Image _bnO.Button.Item.HoverImage = _bnT.HoverImage _bnO.Parent = _bnP _bjN.MultiDeleteCards[_bnN] = _bnO
                        local function _bnU()
                            _bjN.SetDeleteCount(_bnH, _bnI, (_bjN.MultiDelete[_bnH][_bnI] or 0) - 1)
                        end
                        _bnO.Button.Activated:Connect(_bnU)
                        _bnO.Button.Item.Activated:Connect(_bnU)
                    end
                    _bnO.Button.Item.Label.Text = "x" .. _bnM
                end
            end
            _bjN.UpdateMultiDelete()
        end
        _bjN.ClearMultiDelete = function()
            for _bnV, _bnW in pairs(_bjN.Types) do
                for _bnX in pairs(_bjN.MultiDelete[_bnW]) do
                    local _bnY = _bjN.ShopItems[_bnW][_bnX]
                    if _bnY and not _bjN.Deleted[_bnW][_bnX] then
                        _bjN.SetShopState(_bnY, {InDeleteMulti = 0, ForceHide = false})
                    end
                end
            end
            table.clear(_bjN.MultiDelete.Sword)
            table.clear(_bjN.MultiDelete.Explosion)
            for _bnZ, _boa in pairs(_bjN.MultiDeleteCards) do
                if _boa then
                    _boa:Destroy()
                end
                _bjN.MultiDeleteCards[_bnZ] = nil
            end
            _bjN.UpdateMultiDelete()
            if _bjN.Status == "active" then
                _bjN.RefreshShop()
            end
        end
        _bjN.ToggleMultiItem = function(_bob)
            if not _bjN.Shop._multiDelete then
                return
            end
            local _boc = _bjN.GetCardType(_bob)
            local _bod = _bob:GetAttribute("Name")
            local _boe = _boc and _bod and _bjN.ShopItems[_boc][_bod]
            if not (_boe and _bjN.ShopState[_boe]) or _bjN.Deleted[_boc][_bod] then
                return
            end
            _bjN.SetDeleteCount(_boc, _bod, (_bjN.MultiDelete[_boc][_bod] or 0) + 1)
        end
        _bjN.HookMultiCard = function(_bof)
            if _bjN.Status ~= "active" or not _bof:IsA("GuiButton") or not _bjN.GetCardType(_bof) or _bjN.CardConnections[_bof] then
                return
            end
            _bjN.CardConnections[_bof] = _bof.Activated:Connect(function()
                _bjN.ToggleMultiItem(_bof)
            end)
        end
        _bjN.CloseMultiDelete = function()
            _bjN.Shop._multiDelete = nil _bjN.Shop:_updateMultiDeleteVisbility()
            _bjN.Shop:_updateMultiDelete()
            _bjN.ClearMultiDelete()
        end
        _bjN.ConfirmMultiDelete = function()
            if not _bjN.Shop._multiDelete then
                return
            end
            local _bog = {}
            local _boh = 0
            for _boi, _boj in pairs(_bjN.Types) do
                for _bok, _bol in pairs(_bjN.MultiDelete[_boj]) do
                    _boh += _bol table.insert(_bog, {Type = _boj, Name = _bok, Quantity = _bol})
                end
            end
            _bjN.ConfirmDelete(_bog, "x" .. _boh .. " items", _bjN.CloseMultiDelete)
        end
        _bjN.HookMultiDelete = function(_bom)
            local _bon = _bom:FindFirstChild("Pages")
            local _boo = _bom:FindFirstChild("DeleteItems")
            local _bop = _boo and _boo:FindFirstChild("List") and _boo.List:FindFirstChild("Buttons")
            local _boq = _bjN.Shop _bjN.Originals.CanDelete = _boq._canDelete _boq._canDelete = function()
                return false
            end
            _bjN.CloseMultiDelete()
            local _bor = _boq._updateMultiDelete _boq._updateMultiDelete = function(_bos)
                if _bjN.Status ~= "active" then
                    return _bor(_bos)
                end
                if not _bos._multiDelete then
                    _bjN.ClearMultiDelete()
                    return
                end
                _bjN.UpdateMultiDelete()
            end
            _bjN.Originals.UpdateMultiDelete = _bor _bjN.MakeOverlay("MultiDelete", _bop and _bop:FindFirstChild("Delete"), _bjN.ConfirmMultiDelete)
            if _bon then
                for _bot, _bou in _bon:GetDescendants() do
                    _bjN.HookMultiCard(_bou)
                end
                _bjN.Add(_bon.DescendantAdded:Connect(function(_bov)
                    task.defer(_bjN.HookMultiCard, _bov)
                end))
            end
            _bjN.UpdateMultiDelete()
        end
        _bjN.HookShop = function()
            local _bow = _biJ:FindFirstChild("Shop")
            _bow = _bow and _bow:FindFirstChild("Holder")
            local _box = _bow and _bow:FindFirstChild("InfoBG")
            if not _bow or not _box then
                return
            end
            for _boy, _boz in pairs(_bjN.Types) do
                local _boA = _bjN.Shop._inventoryPages[_boz]
                local _boB = _boA.MarkDirty
                local function _boC(_boD)
                    local _boE = _bjN.ShopState[_boD]
                    if not _boE or not _bjN.ShopChanges[_boD] then
                        return
                    end
                    for _boF, _boG in pairs(_bjN.ShopFields) do
                        local _boH = _boE[_boG[1]]
                        if _bjN.GetShopState(_boD, _boG[2]) ~= _boH then
                            _bjN.ApplyShopState(_boD, _boG[2], _boH)
                        end
                    end
                    if _bjN.ConsoleItems then
                        _bjN.SyncConsoleItem(_boD)
                    end
                end
                _boA.MarkDirty = function(_boI, _boJ, _boK)
                    if _bjN.Status == "active" then
                        if _boI then
                            _boC(_boI)
                        else
                            for _boL, _boM in pairs(_bjN.Shop._virtualItems[_boz]) do
                                _boC(_boM)
                            end
                        end
                    end
                    return _boB(_boI, _boJ, _boK)
                end
                _bjN.Originals["MarkDirty" .. _boz] = _boB
            end
            _bjN.Add(_box.BuyButton.Activated:Connect(function()
                local _boN, _boO = _bjN.GetSelected()
                if _boN == "Sword" then
                    _bjN.SelectSword(_boO)
                elseif _boN == "Explosion" then
                    _bjN.SelectExplosion(_boO)
                end
                task.defer(_bjN.RefreshShop)
            end))
            _bjN.MakeOverlay("Favorite", _bow:FindFirstChild("Favorite"), function()
                local _boP, _boQ = _bjN.GetSelected()
                if _boP and _boQ then
                    _bjN.ToggleFavorite(_boP, _boQ)
                    _bjN.RefreshShop()
                end
            end)
            _bjN.MakeOverlay("Delete", _box:FindFirstChild("Delete"), function()
                if _biv(1143) < 5866 then
                    local _boR, _boS, _boT = _bjN.GetSelected()
                    if _boR and _boS and _boT and _bjN.ShopState[_boT] then
                        _bjN.PromptDelete(_boR, _boS)
                    end
                    return
                end
                while true do
                end
            end)
            local _boU = _biJ:FindFirstChild("SecretUpgrade")
            if _boU then
                _bjN.MakeOverlay("AwakenOpen", _box:FindFirstChild("SecretUpgrade"), function()
                    local _boV, _boW = _bjN.GetSelected()
                    if _boV == "Sword" then
                        _bjN.OpenAwaken(_boW)
                    end
                end)
                _bjN.MakeOverlay("Awaken", _boU.Main.Upgrade, function()
                    _bjN.AwakenSword(_bjN.AwakenName)
                end)
                _bjN.Overlays.AwakenOpen.Visible = true _bjN.Overlays.Awaken.Visible = true
            end
            local _boX = _box:FindFirstChild("Equips")
            _bjN.MakeOverlay("Accessory", _boX and _boX:FindFirstChild("EquipAccessory"), function()
                if _biv(2212) < 7940 then
                    local _boY, _boZ = _bjN.GetSelected()
                    if _boY == "Sword" and _bjN.Sword == _boZ then
                        _bjN.SetAccessory(not _bjN.Accessory)
                    end
                    return
                end
                while true do
                end
            end)
            _bjN.MakeOverlay("Finisher", _boX and _boX:FindFirstChild("Finisher"), function()
                local _bpa, _bpb = _bjN.GetSelected()
                if _bpa == "Sword" then
                    _bjN.SetFinisher(_bpb, not _bjN.Finishers[_bpb])
                end
            end)
            if _bjN.Shop.itemSelected and _bjN.Shop.itemSelected.Connect then
                _bjN.Add(_bjN.Shop.itemSelected:Connect(function()
                    task.defer(_bjN.RefreshShop)
                end))
            end
            _bjN.HookMultiDelete(_bow)
        end
        _bjN.SyncConsoleItem = function(_bpc)
            local _bpd = _bjN.ConsoleItems[_bpc.Type][_bpc.Name]
            if not _bpd or _bjN.ShopItems[_bpc.Type][_bpc.Name] ~= _bpc then
                return
            end
            local _bpe = _bjN.ShopState[_bpc]
            local _bpf = _bpe.ForceHide and 0 or #_bpe.ItemsMatching _bpd.Data.OwnedCopies:Set(_bpf)
            _bjN.ShopAPI:GetItemBaseOwnedState(_bpc.Type, _bpc.Name):SetTag("UnlockAll", _bpf > 0)
            _bjN.Console:UpdateItem(_bpd.Data)
        end
        _bjN.BindConsole = function(_bpg, _bph)
            for _bpi, _bpj in getconnections(_bpg.Activated) do
                if _bpj.Enabled then
                    _bpj:Disable()
                    table.insert(_bjN.ConsoleConnections, _bpj)
                end
            end
            _bjN.Add(_bpg.Activated:Connect(_bph))
        end
        _bjN.HookConsole = function()
            local _bpk = _bjN.ShopAPI
            local _bpl = _bpk.ActiveVariant
            if not _bpl then
                return
            end
            _bjN.Console = _bpl _bjN.ConsoleItems = {Sword = {}, Explosion = {}}
            _bjN.ConsoleConnections = {}
            local _bpm = _biJ.ControllerShop.Main
            for _bpy, _bpz in pairs({SetEquipped = function(_bpn, _bpo, _bpp)
                if not _bjN.ShopItems[_bpo] then
                    return _bjN.Originals.APISetEquipped(_bpn, _bpo, _bpp)
                end
                local _bpq = _bjN.InventoryClient:GetItem(_bpo, _bpp)
                _bpq = _bpq and _bpq.Name or _bpp
                if not _bjN.ShopItems[_bpo][_bpq] or _bjN.Deleted[_bpo][_bpq] then
                    return false
                end
                if _bpo == "Sword" then
                    _bjN.SelectSword(_bpq)
                else
                    _bjN.SelectExplosion(_bpq)
                end
                return true
            end, ToggleFavorited = function(_bpr, _bps)
                local _bpt = _bps.ItemInfo.ItemType
                local _bpu = _bps.ItemInfo.Name
                if not _bjN.ShopItems[_bpt] then
                    return _bjN.Originals.APIToggleFavorited(_bpr, _bps)
                end
                _bjN.ToggleFavorite(_bpt, _bpu)
                return true
            end, ToggleSwordAccessory = function()
                _bjN.SetAccessory(not _bjN.Accessory)
            end, RequestFinisherEquip = function(_bpv, _bpw)
                _bjN.SetFinisher(_bpw.Name, not _bjN.Finishers[_bpw.Name])
                return true
            end, ToggleSwordStyle = function()
                local _bpx = _bjN.ItemInfo.Sword[_bjN.Sword]
                if _bpx then
                    _bpx = _bpx.AnimationStyles[_bjN.Accessory and "Accessory" or "Base"]
                end
                if _bpx and #_bpx > 0 then
                    _biz:SetAttribute("AnimationStyle", _bpx[(table.find(_bpx, _biz:GetAttribute("AnimationStyle")) or 0) % #_bpx + 1])
                end
            end,}) do
                _bjN.Originals["API" .. _bpy] = _bpk[_bpy] _bpk[_bpy] = _bpz
            end
            local _bpA = _bpm.DeleteItems.List.Buttons
            local _bpB = nil
            for _bpC, _bpD in getconnections(_bpA.Cancel.Activated) do
                local _bpE = _bpD.Enabled and _bpD.Function
                if _bpE then
                    local _bpF = _biC.Controllers.UI.ShopControllerAPI.Variants.Console _bpE = getfenv(_bpD.Function).script == _bpF
                end
                if _bpE then
                    _bpB = _bpD
                    break
                end
            end
            _bjN.ConsoleCancel = _bpB _bjN.BindConsole(_bpA.Delete, function()
                local _bpG = {}
                local _bpH = 0
                for _bpI, _bpJ in debug.getupvalue(_bpl.GetDeletingItemState, 1) do
                    local _bpK = _bpJ:Get()
                    local _bpL = _bpI.ItemInfo.ItemType
                    local _bpM = _bpI.ItemInfo.Name
                    if _bpK > 0 and _bjN.ShopItems[_bpL] then
                        _bpH += _bpK table.insert(_bpG, {Type = _bpL, Name = _bpM, Quantity = _bpK})
                    end
                end
                _bjN.ConfirmDelete(_bpG, "x" .. _bpH .. " items", function()
                    if _bpB then
                        _bpB:Fire()
                    end
                end)
            end)
            _bjN.BindConsole(_bpm.Pages.Sword.Right.UpgradeButton, function()
                local _bpN, _bpO = _bjN.GetSelected()
                if _bpN == "Sword" then
                    _bjN.OpenAwaken(_bpO)
                end
            end)
            _bjN.BindConsole(_biJ.SecretUpgrade.Main.Upgrade, function()
                _bjN.AwakenSword(_bjN.AwakenName)
            end)
            local _bpP = _bjN.Run
            local _bpQ = _biV.LowImpactExtras ~= false and 0.00022 or 0.00055
            local _bpR = os.clock() + _bpQ
            for _bpS, _bpT in pairs(_bjN.Types) do
                for _bpU, _bpV in pairs(_bjN.ShopItems[_bpT]) do
                    local _bpW = table.clone(_bpV.Item)
                    if _bjN.ShopState[_bpV].Virtual and _bpT == "Sword" then
                        local _bpX = _bjN.ItemInfo.Sword[_bpU] _bpW.Finisher = _bpX.HasFinisher or nil _bpW.Accessory = _bpX.AccessoryUnlockable or nil
                    end
                    local _bpY = _bpk:GetItemData(_bpT, _bpk:ParseItemKey(_bpT, _bpW))
                    _bpW.Id = "UnlockAll:" .. _bpT .. ":" .. _bpU _bjN.ConsoleItems[_bpT][_bpU] = {Data = _bpY, Item = _bpW, Favorite = _bpY.IsFavorited:Get()}
                    _bpY.IsFavorited:Set(_bjN.Favorites[_bpT][_bpU] == true)
                    _bjN.SyncConsoleItem(_bpV)
                    if os.clock() >= _bpR then
                        _biB.Heartbeat:Wait()
                        if _bjN.Run ~= _bpP or _bjN.Status ~= "active" then
                            return
                        end
                        _bpR = os.clock() + _bpQ
                    end
                end
                _bjN.Add(_bjN.InventoryClient:OnInventoryChange(_bpT, function()
                    task.defer(function()
                        if _bjN.Run ~= _bpP or _bjN.Status ~= "active" then
                            return
                        end
                        for _bpZ, _bqa in pairs(_bjN.ShopItems[_bpT]) do
                            _bjN.SyncConsoleItem(_bqa)
                        end
                    end)
                end))
                local _bqb = _bjN[_bpT]
                if _bqb then
                    _bjN.SetEquipped(_bpT, _bqb)
                end
            end
        end
        _bjN.RestoreConsole = function()
            local _bqc = _bjN.Console
            if not _bqc then
                return
            end
            if _bjN.ConsoleCancel then
                _bjN.ConsoleCancel:Fire()
            end
            for _bqd, _bqe in pairs({"SetEquipped", "ToggleFavorited", "ToggleSwordAccessory", "RequestFinisherEquip", "ToggleSwordStyle",}) do
                _bjP("API" .. _bqe, _bjN.ShopAPI, _bqe)
            end
            for _bqf, _bqg in pairs(_bjN.ConsoleConnections) do
                _bqg:Enable()
            end
            for _bqh, _bqi in pairs(_bjN.ConsoleItems) do
                for _bqj, _bqk in pairs(_bqi) do
                    _bqk.Data.OwnedCopies:Set(#_bjN.InventoryClient:FindItemsWithKey(_bqh, _bqk.Data.ParsedItemKey))
                    _bqk.Data.IsFavorited:Set(_bqk.Favorite)
                    _bjN.ShopAPI:GetItemBaseOwnedState(_bqh, _bqj):SetTag("UnlockAll", nil)
                    _bqc:UpdateItem(_bqk.Data)
                end
            end
            _bjN.Console = nil _bjN.ConsoleItems = nil _bjN.ConsoleConnections = nil _bjN.ConsoleCancel = nil
        end
        _bjN.OpenAwaken = function(_bql)
            local _bqm = _bjN.AwakenData[_bql]
            if not _bqm then
                return
            end
            _bjN.AwakenName = _bql
            local _bqn = _biJ.SecretUpgrade _bqn:SetAttribute("ToAwaken", nil)
            local _bqo = _bqn.Main _bqo.template1.vector.Image = _bqm.Regular.Icon _bqo.template2.vector.Image = _bqm.Awakened.Icon _bqo.template2.customs.c3.Visible = _bqm.CustomSlash == true _bqo.Progress.Fill.Size = UDim2.fromScale(1, 1)
            local _bqp = _bjN.AwakenData.Requirement _bqo.Progress.Progress.Text = _bqp .. "/" .. _bqp require(_biC.ClientGameModules.GuiHandler):Open("SecretUpgrade")
        end
        _bjN.DestroyOverlays = function()
            for _bqq, _bqr in pairs(_bjN.Overlays) do
                if _bqr and _bqr.Parent then
                    _bqr:Destroy()
                end
            end
            table.clear(_bjN.Overlays)
        end
        _bjN.ConfirmDelete = function(_bqs, _bqt, _bqu)
            local _bqv = _bjN.Run _bjN.DeletePrompt:PromptConfirmation({PromptType = "Single", Description = "Are you sure you want to delete " .. _bqt .. "? This cannot be undone.",}, function(_bqw)
                if not _bqw or _bjN.Status ~= "active" or _bjN.Run ~= _bqv then
                    return
                end
                for _bqx, _bqy in pairs(_bqs) do
                    _bjN.DeleteItem(_bqy.Type, _bqy.Name, _bqy.Quantity)
                end
                if _bqu then
                    _bqu()
                end
            end)
        end
        _bjN.PromptDelete = function(_bqz, _bqA)
            if not _bjN.DeletePrompt then
                return _bjN.DeleteItem(_bqz, _bqA)
            end
            local _bqB = _bjN.ItemInfo[_bqz] and _bjN.ItemInfo[_bqz][_bqA] _bjN.ConfirmDelete({{Type = _bqz, Name = _bqA}}, "x1 " .. tostring(_bqB and (_bqB.DisplayName or _bqB.Name) or _bqA))
        end
        _bjN.AwakenSword = function(_bqC)
            local _bqD = _bqC and _bjN.AwakenData[_bqC]
            local _bqE = _bqC and _bjN.ShopItems.Sword[_bqC]
            local _bqF = _bqD and _bjN.ShopItems.Sword[_bqD.Awakened.Value]
            local _bqG = _bqE and _bjN.ShopState[_bqE]
            if _bjN.Status ~= "active" or not _bqF or not _bqG or #_bqG.ItemsMatching == 0 then
                return
            end
            _bjN.AwakenName = nil
            local _bqH = table.clone(_bqG.ItemsMatching)
            table.remove(_bqH)
            _bjN.SetShopState(_bqE, {ItemsMatching = _bqH, Owns = #_bqH > 0, Section = #_bqH > 0 and "Owned" or "Unowned", ForceHide = #_bqH == 0,})
            local _bqI = _bqD.Awakened.Value
            local _bqJ = table.clone(_bjN.ShopState[_bqF].ItemsMatching)
            table.insert(_bqJ, "UnlockAll:" .. _bqI)
            _bjN.Deleted.Sword[_bqI] = nil _bjN.SetShopState(_bqF, {ItemsMatching = _bqJ, Owns = true, Section = "Owned", ForceHide = false})
            if _bjN.Sword == _bqC then
                _bjN.SelectSword(_bqI, false)
            end
            if _bjN.Console then
                _bjN.Console.PageInfo.Sword.ItemState:Set(_bjN.ConsoleItems.Sword[_bqI].Data)
            else
                _bjN.Shop:Select({type = "Sword", name = _bqI, data = _bjN.GetSwordData(_bqI)})
            end
            require(_biC.ClientGameModules.GuiHandler):Open(_bjN.Console and "ControllerShop" or "Shop")
            _bjN.RefreshShop()
        end
        _bjN.DeleteItem = function(_bqK, _bqL, _bqM)
            if _bjN.Status ~= "active" then
                return
            end
            if _bqK == "Emote" then
                local _bqN = _bjN.EmoteItems[_bqL]
                if not _bqN then
                    return
                end
                _bjN.Deleted.Emote[_bqL] = true _bjN.SetFavorite("Emote", _bqL, false, false)
                local _bqO = _bjN.EmoteCaller and _bjN.EmoteCaller.Replion.Data.Inventory.Emote
                if _bqO and _bqO[_bqN.Id] then
                    _bqO[_bqN.Id] = nil
                    if _bjN.EmoteView then
                        _bjN.EmoteView.TriggerUpdate(_bqN, "Remove")
                    end
                end
                for _bqP, _bqQ in pairs(_bjN.EquippedEmotes) do
                    if _bqQ == _bqL then
                        _bjN.EquippedEmotes[_bqP] = nil
                    end
                end
                _bjN.UpdateEmoteWheel()
                _bjN.Save()
                return
            end
            local _bqR = _bjN.ShopItems[_bqK] and _bjN.ShopItems[_bqK][_bqL]
            local _bqS = _bqR and _bjN.ShopState[_bqR]
            if not _bqS then
                return
            end
            local _bqT = table.clone(_bqS.ItemsMatching)
            local _bqU = 1
            local _bqV = math.min
            local _bqW = _bqM or 1
            for _bqX = _bqU, _bqV(_bqW, #_bqT) do
                table.remove(_bqT)
            end
            _bjN.SetShopState(_bqR, {ItemsMatching = _bqT, InDeleteMulti = 0})
            if#_bqT > 0 then
                _bjN.SetShopState(_bqR, {ForceHide = false})
                _bjN.RefreshShop()
                return
            end
            _bjN.Deleted[_bqK][_bqL] = true _bjN.SetFavorite(_bqK, _bqL, false, false)
            _bjN.SetShopState(_bqR, {Owns = false, Section = "Unowned", ForceHide = false})
            if _bqK == "Sword" and _bjN.Sword == _bqL then
                _bjN.RestoreSword(true)
            elseif _bqK == "Explosion" and _bjN.Explosion == _bqL then
                _bjN.RestoreExplosion(true)
            else
                _bjN.Save()
            end
            _bjN.RefreshShop()
        end
        _bjN.PatchSwords = function()
            if _bjN.SwordsPatched then
                return
            end
            local _bqY = rawget(_bjN.Swords, "EquipSwordTo")
            local _bqZ = _bqY and _biF and _biF(_bqY)
            if not _bqZ or not _biG then
                return
            end
            local _bra = nil
            for _brb, _brc in pairs(_bqZ) do
                if typeof(_brc) == "Instance" and _brc.ClassName == "Players" then
                    _bra = _brb
                elseif type(_brc) == "table" and type(rawget(_brc, "cancel")) == "function" and type(rawget(_brc, "begin")) == "function" then
                    _bjN.SwordState = _brc
                end
            end
            if not _bra and _bqZ[3] == false and _bqZ[4] == true then
                _biG(_bqY, 3, _biA)
                _bra = 3
            end
            if _bra and type(_bqZ[_bra + 1]) == "boolean" then
                _biG(_bqY, _bra + 1, false)
            end
            _bjN.SwordsPatched = _bra ~= nil
        end
        _bjN.GetSwordData = function(_brd)
            local _bre = _bjN.SwordData[_brd]
            if _bre then
                return _bre
            end
            local _brf = _bjN.Swords _brf = _brf and _brf:GetSword(_brd)
            if not _brf then
                _brf = _biC.Shared.ReplicatedInstances:FindFirstChild("Swords")
                _brf = _brf and _brf:FindFirstChild("GetSword")
                _brf = _brf and _brf:Invoke(_brd)
            end
            if _brf then
                _bjN.SwordData[_brd] = _brf
            end
            return _brf
        end
        _bjN.GetSlash = function(_brg)
            local _brh = _bjN.GetSwordData(_brg)
            if not _brh then
                return
            end
            local _bri = _brh.SlashName or "SlashEffect" _bjN.SwordFX:GetInstance(_bri)
            return _bri
        end
        _bjN.RemoveSwords = function(_brj, _brk)
            if not _brj then
                return
            end
            for _brl, _brm in _brj:GetChildren() do
                if _brm:IsA("Model") and _brm.Name ~= _brk and _bjN.GetSwordData(_brm.Name) then
                    _brm:Destroy()
                end
            end
        end
        _bjN.GetBlade = function()
            if _bjN.BladeController then
                return _bjN.BladeController
            end
            if not getconnections or not _biF then
                return
            end
            local _brn = _biC:FindFirstChild("Remotes") and _biC.Remotes:FindFirstChild("FireSwordInfo")
            if not _brn then
                return
            end
            for _bro, _brp in getconnections(_brn.OnClientEvent) do
                local _brq = _brp.Function and _biF(_brp.Function)
                if type(_brq) == "table" then
                    for _brr, _brs in pairs(_brq) do
                        if type(_brs) == "table" and type(_brs.SetSword) == "function" then
                            _bjN.BladeController = _brs
                            return _brs
                        end
                    end
                end
            end
        end
        _bjN.PatchBlade = function(_brt)
            if not _brt or _bjN.Originals.SetSword then
                return
            end
            _bjN.Originals.SetSword = _brt.SetSword _brt.SetSword = function(_bru, _brv)
                if _bjN.Status == "active" and _bjN.Sword then
                    _brv = _bjN.Sword
                end
                return _bjN.Originals.SetSword(_bru, _brv)
            end
        end
        _bjN.ApplySword = function(_brw)
            local _brx = _bjN.GetCharacter()
            if not _brx or not _brw then
                return
            end
            local _bry = _brx:FindFirstChildOfClass("Humanoid") or _brx:WaitForChild("Humanoid", 2)
            if not _bry or _bry.Health <= 0 or not _brx:FindFirstChild("HumanoidRootPart") then
                return
            end
            if _bjN.Sword and not _bjN.SavedEquipped.Sword then
                _bjN.Originals.EquippedSword = _bjN.GetRealEquipped("Sword")
                _bjN.SavedEquipped.Sword = true
            end
            _bjN.PatchSwords()
            local _brz = _bjN.SwordState
            if _brz then
                _brz.cancel(_brx)
            end
            if _bjN.Swords:EquipSwordTo(_brx, _brw) == false then
                return
            end
            _bjN.Slash = _bjN.GetSlash(_brw) or _bjN.Slash
            if not _bjN.Accessory then
                local _brA = _brx:FindFirstChild("SwordAccessories")
                if _brA then
                    _brA:Destroy()
                end
            end
            local _brB = _bjN.GetBlade()
            if _brB then
                _bjN.PatchBlade(_brB)
                _brB:SetSword(_brw)
            end
            if not _bjN.Accessory then
                task.defer(function()
                    local _brC = _brx:FindFirstChild("SwordAccessories")
                    if _brC then
                        _brC:Destroy()
                    end
                end)
            end
            task.defer(_bjN.RemoveSwords, _brx, _brw)
        end
        _bjN.SetEquipped = function(_brD, _brE)
            if not _bjN.SavedEquipped[_brD] then
                _bjN.Originals["Equipped" .. _brD] = _bjN.GetRealEquipped(_brD)
                _bjN.SavedEquipped[_brD] = true
            end
            local _brF = _bjN.ConsoleItems and _bjN.ConsoleItems[_brD][_brE] _bjN.InventoryReplion:_set({"Equipped", _brD}, _brF and _brF.Item or _bjN.GetOwnedItem(_brD, _brE) or {Name = _brE, Id = "UnlockAll:" .. _brD .. ":" .. _brE})
            if _bjN.Shop and _bjN.Shop._selectedItem then
                _bjN.Shop:Select(_bjN.Shop._selectedItem, true)
            end
        end
        _bjN.WatchSword = function(_brG)
            if not _brG then
                return
            end
            _bjN.Add(_brG.DescendantAdded:Connect(function(_brH)
                local _brI = _bjN.Sword
                if _bjN.Status ~= "active" or not _brI then
                    return
                end
                local _brJ = _brH:FindFirstAncestorOfClass("Model")
                while _brJ and _brJ.Parent ~= _brG do
                    _brJ = _brJ:FindFirstAncestorOfClass("Model")
                end
                if not _brJ or not _brJ:GetAttribute("_equippedSword") or _brJ.Name == _brI then
                    return
                end
                if _brH:IsA("BasePart") or _brH:IsA("Decal") then
                    _brH.Transparency = 1
                elseif _brH:IsA("ParticleEmitter") or _brH:IsA("Trail") then
                    _brH.Enabled = false _brH:Clear()
                elseif _brH:IsA("Beam") or _brH:IsA("Fire") or _brH:IsA("Smoke") or _brH:IsA("Sparkles") or _brH:IsA("Light") then
                    _brH.Enabled = false
                end
            end))
            _bjN.Add(_brG:GetAttributeChangedSignal("CurrentlyEquippedSword"):Connect(function()
                local _brK = _bjN.Sword
                if _bjN.Status == "active" and _brK and _brG:GetAttribute("CurrentlyEquippedSword") ~= _brK then
                    task.defer(_bjN.ApplySword, _brK)
                end
            end))
            local _brL = _brG:FindFirstChildOfClass("Humanoid") or _brG:WaitForChild("Humanoid", 2)
            if _brL then
                _bjN.Add(_brL.HealthChanged:Connect(function(_brM)
                    local _brN = _bjN.Sword
                    if _bjN.Status == "active" and _brM > 0 and _brN then
                        task.defer(_bjN.ApplySword, _brN)
                    end
                end))
            end
        end
        _bjN.ClearCloneTracks = function(_brO)
            if not (_biw > 6642) then
                _brO.Data = nil
                for _brP, _brQ in pairs(_brO.OriginalTracks) do
                    if _brO.Animator and _brO.Animator.Parent then
                        _brP:Play(0, _brQ.Weight, _brQ.Speed)
                    end
                end
                table.clear(_brO.OriginalTracks)
                for _brR, _brS in pairs(_brO.Tracks) do
                    _brS:Stop(0)
                    _brS:Destroy()
                end
                table.clear(_brO.Tracks)
                return
            end
            while true do
            end
        end
        _bjN.PlayCloneTrack = function(_brT, _brU)
            local _brV = _bjN.Clones[_brT]
            if not _brV or not _brV.Data or not _brU.IsPlaying then
                return
            end
            for _brW, _brX in pairs(_brV.Tracks) do
                if _brU == _brX then
                    return
                end
            end
            local _brY = _brU.Animation and _bjN.CloneAnimationTypes[_brU.Animation.AnimationId]
            if not _brY then
                return
            end
            local _brZ = _biX.Animation.SwordAPI:GetAnimations(_brT, _brY, _brV.Data.AnimationType, _brV.Data.SwordType)[1]
            if not _brZ or _brZ.AnimationId == _brU.Animation.AnimationId then
                return
            end
            local _bsa = _brV.Tracks[_brZ]
            if not _bsa then
                _bsa = _brV.Animator:LoadAnimation(_brZ)
                _brV.Tracks[_brZ] = _bsa
            end
            local _bsb = _brU.WeightTarget
            if _brU.Looped then
                _brV.OriginalTracks[_brU] = {Weight = _bsb, Speed = _brU.Speed}
            end
            _bsa.Priority = _brU.Priority _bsa.Looped = _brU.Looped _bsa:Play(0, _bsb, _brU.Speed)
            if _bsa.Length > 0 then
                _bsa.TimePosition = math.min(_brU.TimePosition, _bsa.Length)
            end
            _brU:Stop(0)
        end
        _bjN.UpdateClone = function(_bsc)
            local _bsd = _bjN.Clones[_bsc]
            if not _bsd or _bsd.Thread or _bjN.Status ~= "active" or not _bjN.Sword then
                return
            end
            local _bse = _bsc:FindFirstChildOfClass("Humanoid")
            local _bsf = _bse and _bse:FindFirstChildOfClass("Animator")
            if not _bsf or not _bsc:FindFirstChild("Torso") or not _bsc:FindFirstChild("Left Arm") or not _bsc:FindFirstChild("Right Arm") then
                return
            end
            if _bsd.Model and _bsd.Model.Parent == _bsc and _bsd.Name == _bjN.Sword and _bsd.Accessory == _bjN.Accessory then
                for _bsg, _bsh in _bsc:GetChildren() do
                    if _bsh ~= _bsd.Model and _bsh:GetAttribute("_equippedSword") then
                        _bsh:Destroy()
                    end
                end
                return
            end
            _bsd.Thread = task.defer(function()
                local _bsi = _bjN.Sword
                local _bsj = _bjN.Accessory _bjN.ClearCloneTracks(_bsd)
                local _bsk = _bjN.GetSwordData(_bsi)
                local _bsl, _bsm = pcall(_bjN.Swords.ForceEquipSwordTo, _bjN.Swords, _bsc, _bsi, nil, _bsj)
                if _bjN.Clones[_bsc] ~= _bsd then
                    return
                end
                if not _bsl or not _bsm or not _bsk then
                    _bsd.Thread = nil
                    return
                end
                local _bsn = _bsd
                local _bso = _bsd _bsd.Model = _bsm _bsn.Name = _bsi _bso.Accessory = _bsj
                local _bsp = _bsd
                local _bsq = _bsf _bsd.Data = _bsk _bsp.Animator = _bsq
                if not _bsd.Connections.Animation then
                    _bsd.Connections.Animation = _bsf.AnimationPlayed:Connect(function(_bsr)
                        _bjN.PlayCloneTrack(_bsc, _bsr)
                    end)
                end
                for _bss, _bst in _bsf:GetPlayingAnimationTracks() do
                    _bjN.PlayCloneTrack(_bsc, _bst)
                end
                _bsd.Thread = nil _bjN.UpdateClone(_bsc)
            end)
        end
        _bjN.ClearClone = function(_bsu, _bsv)
            local _bsw = _bjN.Clones[_bsu]
            if not _bsw then
                return
            end
            _bjN.Clones[_bsu] = nil _bjh(_bsw.Connections)
            _bjh(_bsw.Thread)
            _bjN.ClearCloneTracks(_bsw)
            if _bsv and _bsw.Model and _bsu.Parent then
                local _bsx = _bsu:GetAttribute("EquippedSword") or _bsw.OriginalSword
                if _bsx then
                    task.defer(function()
                        if _bsu.Parent and not _bjN.Clones[_bsu] then
                            _bjN.Swords:ForceEquipSwordTo(_bsu, _bsx, nil, _bsw.OriginalAccessory)
                        end
                    end)
                end
            end
        end
        _bjN.WatchClone = function(_bsy)
            local _bsz = _bjN.Status ~= "active"
            local _bsA
            if _bsz then
                _bsA = _bsz
            else
                local _bsB = _biz.Name _bsA = _bsy:GetAttribute("EncryptedCloneOwner") ~= _bsB
            end
            if _bsA or _bjN.Clones[_bsy] then
                return
            end
            if not _bjN.CloneAnimationTypes then
                local _bsC = {}
                for _bsD, _bsE in _biC.Shared.SwordAPI.Collection:GetDescendants() do
                    if _bsE:IsA("Animation") then
                        for _bsF, _bsG in pairs({"Idle", "Parry", "GrabParry", "SuccessParry"}) do
                            if _bsE:GetAttribute(_bsG) then
                                local _bsH = _bsC[_bsE.AnimationId]
                                local _bsI = _bsE.AnimationId
                                local _bsJ = _bsH == nil and _bsG
                                local _bsK
                                if _bsJ then
                                    _bsK = _bsJ
                                else
                                    _bsK = _bsH == _bsG and _bsG
                                end
                                _bsK = _bsK or false _bsC[_bsI] = _bsK
                                break
                            end
                        end
                    end
                end
                _bjN.CloneAnimationTypes = _bsC
            end
            local _bsL = {Connections = {}, Tracks = {}, OriginalTracks = {}, OriginalSword = _bsy:GetAttribute("EquippedSword"), OriginalAccessory = _bsy:GetAttribute("HasAccessoryEquipped") == true,}
            _bjN.Clones[_bsy] = _bsL _bsL.Connections.Loaded = _bsy.DescendantAdded:Connect(function(_bsM)
                local _bsN = _bsM:IsA("Animator")
                local _bsO
                if _bsN then
                    _bsO = _bsN
                else
                    local _bsP = _bsM.Parent == _bsy
                    if _bsP then
                        _bsO = not _bsL.Model or _bsM:GetAttribute("_equippedSword")
                    else
                        _bsO = _bsP
                    end
                end
                if _bsO then
                    task.defer(_bjN.UpdateClone, _bsy)
                end
            end)
            _bjN.UpdateClone(_bsy)
        end
        _bjN.WatchEmotes = function(_bsQ)
            local _bsR
            if _bsQ then
                _bsR = _bsQ:FindFirstChildOfClass("Humanoid") or _bsQ:WaitForChild("Humanoid", 2)
            else
                _bsR = _bsQ
            end
            if not _bsR then
                return
            end
            _bjN.Add(_bsR:GetPropertyChangedSignal("MoveDirection"):Connect(function()
                if _bsR.MoveDirection ~= Vector3.zero and _bjN.EmoteTrove then
                    _bjN.StopEmote()
                end
            end))
        end
        _bjN.SelectSword = function(_bsS, _bsT)
            if not _bsS or _bjN.Deleted.Sword[_bsS] then
                return
            end
            _bjN.Sword = _bsS _bjN.Slash = _bjN.GetSlash(_bsS)
            _biX.Animation.PreloadSword(_bsS)
            _bjN.SetEquipped("Sword", _bsS)
            _bjN.PatchParrySuccess()
            for _bsU, _bsV in game:GetService("CollectionService"):GetTagged("EncryptedClone") do
                _bjN.WatchClone(_bsV)
                _bjN.UpdateClone(_bsV)
            end
            task.defer(function()
                if _bjN.Status == "active" and _bjN.Sword == _bsS then
                    _bjN.ApplySword(_bsS)
                end
            end)
            if _bsT ~= false then
                _bjN.Save()
            end
        end
        _bjN.RestoreSword = function(_bsW)
            local _bsX = _bjN.Defaults.Sword or "Base Sword" _bjN.Sword = nil _bjN.Slash = nil
            if _bjN.SavedEquipped.Sword then
                _bjN.InventoryReplion:_set({"Equipped", "Sword"}, _bjN.Originals.EquippedSword)
                _bjN.Originals.EquippedSword = nil _bjN.SavedEquipped.Sword = nil
            end
            _bjN.ApplySword(_bsX)
            if _bsW then
                _bjN.Save()
            end
            for _bsY in pairs(_bjN.Clones) do
                _bjm(_bjN.ClearClone, _bsY, true)
            end
        end
        _bjN.SelectExplosion = function(_bsZ, _bta)
            if not _bsZ or _bjN.Deleted.Explosion[_bsZ] then
                return
            end
            _bjN.Explosion = _bsZ _bjN.SetEquipped("Explosion", _bsZ)
            _biz:SetAttribute("CurrentlyEquippedExplosion", _bsZ)
            local _btb = _bjN.GetCharacter()
            if _btb then
                _btb:SetAttribute("CurrentlyEquippedExplosion", _bsZ)
            end
            if _bta ~= false then
                _bjN.Save()
            end
        end
        _bjN.RestoreExplosion = function(_btc)
            local _btd = _bjN.Defaults.Explosion or "Explosion Normal" _bjN.Explosion = nil
            if _bjN.SavedEquipped.Explosion then
                _bjN.InventoryReplion:_set({"Equipped", "Explosion"}, _bjN.Originals.EquippedExplosion)
                _bjN.Originals.EquippedExplosion = nil _bjN.SavedEquipped.Explosion = nil
            end
            _biz:SetAttribute("CurrentlyEquippedExplosion", _btd)
            local _bte = _bjN.GetCharacter()
            if _bte then
                _bte:SetAttribute("CurrentlyEquippedExplosion", _btd)
            end
            if _btc then
                _bjN.Save()
            end
        end
        _bjN.PatchExplosion = function()
            if not _bjN.VFX or _bjN.Originals.PlayExplosion then
                return
            end
            _bjN.Originals.PlayExplosion = _bjN.VFX.PlayExplosion _bjN.VFX.PlayExplosion = function(_btf, _btg, _bth, _bti, _btj, _btk, _btl)
                if _bjN.Status == "active" and _bjN.Explosion and _btl and _btk == _biz.Character then
                    _btg = _bjN.Explosion
                end
                if _bjN.Status == "active" and _btl and _btk == _biz.Character and _bjN.Sword and _bjN.Finishers[_bjN.Sword] and _bjN.FinishersController then
                    local _btm = _btj and _btj:FindFirstChild("HumanoidRootPart")
                    local _btn = workspace:FindFirstChild("Alive")
                    local _bto = _btn and _btn:GetChildren() or {}
                    local _btp = 0
                    for _btq, _btr in pairs(_bto) do
                        if _btr ~= _btj then
                            _btp += 1
                        end
                    end
                    if _btm and _btn and _btp <= 1 then
                        _bjN.FinishersController:PlayFinisher(_bjN.Sword, _btk, _btj, _btm.CFrame, workspace:GetServerTimeNow())
                    end
                end
                return _bjN.Originals.PlayExplosion(_btf, _btg, _bth, _bti, _btj, _btk, _btl)
            end
        end
        _bjN.PatchParrySuccess = function()
            if not hookfunction or not getconnections or not _biH then
                return
            end
            local _bts = _biC:FindFirstChild("Remotes")
            local _btt = _biI.FlyteSwordEffects or {}
            _biI.FlyteSwordEffects = _btt
            local function _btu(_btv, _btw)
                if _bjN.Originals[_btv] or not _btw then
                    return false
                end
                for _btx, _bty in getconnections(_btw) do
                    if _bty.Function and (_biH(_bty.Function).name == "parrySuccessAll" or _btt[_btv] == _bty.Function) then
                        _btt[_btv] = _bty.Function _bjN.Originals[_btv .. "Target"] = _bty.Function _bjN.Originals[_btv] = hookfunction(_bty.Function, function(...)
                            local _btz = {...};
                            if _bjN.Status == "active" and _bjN.Sword and (tostring(_btz[4]) == _biz.Name or type(_btz[4]) == "table" and _bjN.Clones[_btz[4].Character]) then
                                local _btA = _bjN.Slash;
                                if _btA then
                                    _btz[1] = _btA;
                                    _btz[3] = _bjN.Sword;
                                end;
                            end;
                            return _bjN.Originals[_btv](unpack(_btz));
                        end)
                        return true
                    end
                end
                return false
            end
            local _btB = _bts and _bts:FindFirstChild("ParrySuccessAll")
            _btu("Parry_All_Func", _btB and _btB.OnClientEvent)
            _bts = _bts and _bts:FindFirstChild("ParrySuccessClient")
            if _bts then
                _bts = _bts:IsA("BindableEvent") and _bts.Event or _bts.OnClientEvent
            end
            _btu("Parry_Client_Func", _bts)
        end
        _bjN.StopEmote = function()
            if _bjN.EmoteTrove then
                _bjN.EmoteTrove:Destroy()
                _bjN.EmoteTrove = nil
            end
            local _btC = _biz.Character
            if _btC then
                _btC:SetAttribute("Emoting", nil)
            end
        end
        _bjN.PlayEmote = function(_btD)
            local _btE = _bjN.EmotesFolder:FindFirstChild(_btD)
            local _btF = _bjN.GetCharacter()
            local _btG = _btF and _btF:FindFirstChildOfClass("Humanoid")
            if not _btE or not _btF or not _btG or _btG.MoveDirection.Magnitude > 0 then
                return
            end
            _bjN.StopEmote()
            _bjN.EmoteTrove = _bjN.Trove.new()
            _btF:SetAttribute("Emoting", _btE:GetAttribute("EmoteName") or _btE.Name)
            _bjN.EmotesShared:Play(_btF, _bjN.EmoteTrove, _btE.Name, true, workspace:GetServerTimeNow(), 1, nil, false)
        end
        _bjN.PatchEmotes = function()
            if _bjN.Originals.EmotePlay then
                return
            end
            _bjN.Originals.EmotePlay = _bjN.EmoteController.Play _bjN.EmoteController.Play = function(_btH, _btI, _btJ)
                local _btK = _bjN.Status == "active" and _btI and _bjN.EmotesFolder:FindFirstChild(_btI)
                if _btK and _btK.AnimationId ~= "" and _btK.AnimationId ~= "rbxassetid://0" then
                    return _bjN.PlayEmote(_btI)
                end
                return _bjN.Originals.EmotePlay(_btH, _btI, _btJ)
            end
            for _btL, _btM in pairs({"UpdateHolderEmotes", "UpdateMenuContentEmotes"}) do
                local _btN = _btM _bjN.Originals[_btN] = _bjN.EmoteWheel[_btN] _bjN.EmoteWheel[_btN] = function(_btO, ...)
                    local _btP = _bjN.Originals[_btN]
                    local _btQ = table.pack(...)
                    _btQ.n = 2 + _btQ.n - 1 table.move(_btQ, 1, _btQ.n, 2, _btQ)
                    _btQ[1] = _btO
                    local _btR = _btP(table.unpack(_btQ, 1, _btQ.n))
                    if _bjN.Status == "active" then
                        _bjN.RefreshEmotes()
                    end
                    return _btR
                end
            end
        end
        _bjN.GetEmoteSlot = function()
            if _bjN.EmoteWheel.type == "Menu" then
                return math.clamp(tonumber(_bjN.EmoteWheel.selected) or 1, 1, 24)
            end
            return math.clamp(tonumber(_bjN.EmoteWheel.selected) or _bjN.SelectedSlot or 1, 1, 8) + ((tonumber(_bjN.EmoteWheel.page) or 1) - 1) * 8
        end
        _bjN.SetEmoteButton = function(_btS, _btT)
            local _btU = _bjN.EmotesFolder:FindFirstChild(_btT)
            if not _btU then
                return
            end
            local _btV = _btU:GetAttribute("EmoteName") or _btU.Name
            local _btW = _btU:GetAttribute("Icon") or ""
            local _btX = _biJ:FindFirstChild("EmoteWheel")
            local _btY = _btX and _btX:FindFirstChild("Wheel")
            _btX = _btX and _btX:FindFirstChild("Menu")
            local _btZ = 1
            local _bua = math.floor((_btS - 1) / 8) + _btZ _btY = _btY and _btY:FindFirstChild("Holder")
            _btX = _btX and _btX:FindFirstChild("Content")
            local _bub = {}
            local _buc = _bua == (tonumber(_bjN.EmoteWheel.page) or 1) and _btY and _btY:FindFirstChild(tostring((_btS - 1) % 8 + 1))
            _btX = _btX and _btX:FindFirstChild(tostring(_btS))
            _bub[1] = _buc _bub[2] = _btX
            for _bud, _bue in pairs(_bub) do
                if _bue then
                    _bue:SetAttribute("EmoteId", _btT)
                    _bue:SetAttribute("EmoteName", _btV)
                    local _buf = _bue:FindFirstChild("Vector")
                    if _buf then
                        _buf.Image = _btW
                    elseif _bue:IsA("ImageButton") then
                        _bue.Image = _btW
                    end
                    local _bug = _bue:FindFirstChild("Title") or _bue:FindFirstChild("ItemName") or _bue:FindFirstChild("Text")
                    if _bug and _bug:IsA("TextLabel") then
                        _bug.Text = _btV
                    end
                end
            end
        end
        _bjN.RefreshEmotes = function()
            for _buh, _bui in pairs(_bjN.EquippedEmotes) do
                _bjN.SetEmoteButton(tonumber(_buh) or _buh, _bui)
            end
        end
        _bjN.UpdateEmoteWheel = function()
            local _buj = _bjN.Originals.UpdateHolderEmotes
            local _buk = _bjN.Originals.UpdateMenuContentEmotes
            if _buj then
                _buj(_bjN.EmoteWheel)
            else
                _bjN.EmoteWheel:UpdateHolderEmotes()
            end
            if _buk then
                _buk(_bjN.EmoteWheel)
            else
                _bjN.EmoteWheel:UpdateMenuContentEmotes()
            end
            _bjN.EmoteWheel:updateCenterText()
            _bjN.RefreshEmotes()
        end
        _bjN.ApplyEmote = function(_bul, _bum)
            local _bun = tonumber(_bul) or _bjN.GetEmoteSlot()
            if not _bum or _bjN.Deleted.Emote[_bum] or not _bjN.EmotesFolder:FindFirstChild(_bum) then
                return
            end
            _bjN.SelectedSlot = _bun _bjN.EquippedEmotes[_bun] = _bum _bjN.UpdateEmoteWheel()
            _bjN.Save()
        end
        _bjN.GetEmoteScroller = function()
            if _bjN.EmoteContainer then
                return _bjN.EmoteContainer
            end
            local _buo = _biJ:FindFirstChild("EmoteWheel")
            _buo = _buo and _buo:FindFirstChild("List")
            return _buo and _buo:FindFirstChild("Content")
        end
        _bjN.LoadEmotes = function()
            local _bup = _bjN.InventoryClient:GetInventory().Emote or {}
            if _bjN.EmoteCatalogLoaded then
                return _bup
            end
            table.clear(_bjN.EmoteItems)
            table.clear(_bjN.EmoteItemsList)
            table.clear(_bjN.EmoteDisplays)
            table.clear(_bjN.EmoteItemKeys)
            local _buq = {}
            local _bur = _biV.LowImpactExtras ~= false
            local _bus = _bur and 0.00020 or 0.0005
            local _but = os.clock() + _bus
            for _buu, _buv in pairs(_bup) do
                if not _bjN.IsUnlockItem(_buv) then
                    _buq[_buv.Name] = true
                end
                if os.clock() >= _but then
                    _biB.Heartbeat:Wait()
                    _but = os.clock() + _bus
                end
            end
            _but = os.clock() + _bus
            for _buw, _bux in _bjN.EmotesFolder:GetChildren() do
                local _buy = _bjN.ItemInfo.Emote[_bux.Name]
                if _bux:IsA("Animation") and _buy then
                    _bjN.EmoteDisplays[_buy.DisplayName or _buy.Name] = _bux.Name
                end
                if _bux:IsA("Animation") and not _buq[_bux.Name] and _buy and type(_buy.Icon) == "string" and _buy.Icon ~= "" and _buy.Icon ~= "rbxassetid://0" and _buy.Icon ~= _bux.AnimationId then
                    local _buz = {Name = _bux.Name, Id = "UnlockAll:Emote:" .. _bux.Name, CreatedAt = 0}
                    _bjN.EmoteItems[_bux.Name] = _buz table.insert(_bjN.EmoteItemsList, _buz)
                    local _buA = {"Id"}
                    local _buB = _buz.Id _bjN.EmoteItemKeys[_bjN.InventoryShared:ItemToKey("Emote", _buz, _buA)] = _buB
                end
                if _but <= os.clock() then
                    _biB.Heartbeat:Wait()
                    _but = os.clock() + _bus
                end
            end
            _bjN.EmoteCatalogLoaded = true
            return _bup
        end
        _bjN.FillEmoteInventory = function()
            if _bjN.EmotesReady or _bjN.EmoteBuilding or not _bjN.EmoteView then
                return
            end
            _bjN.EmoteBuilding = true _bjN.EmoteBuildToken = _bjN.EmoteBuildToken + 1
            local _buC = _bjN.EmoteBuildToken task.spawn(function()
                local _buD = _bjN.EmoteItemsList
                local _buE = _bjN.EmoteInventory
                local _buF = _bjN.EmoteBuildIndex
                while _buF <= #_buD and _bjN.EmoteBuildToken == _buC do
                    local _buG = _biV.LowImpactExtras ~= false and 0.00020 or 0.0005
                    local _buH = os.clock() + _buG
                    while true do
                        local _buI = _buD[_buF]
                        if not _buE[_buI.Id] and not _bjN.Deleted.Emote[_buI.Name] then
                            _buE[_buI.Id] = _buI _bjN.EmoteView.TriggerUpdate(_buI, "Insert")
                        end
                        _buF += 1
                        if not (_buF > #_buD or os.clock() >= _buH) then
                            continue
                        end
                        break
                    end
                    _bjN.EmoteBuildIndex = _buF
                    if _buF <= #_buD then
                        _biB.Heartbeat:Wait()
                    end
                end
                if _bjN.EmoteBuildToken == _buC then
                    _bjN.EmoteBuilding = false _bjN.EmotesReady = _buF > #_buD
                end
            end)
        end
        _bjN.PatchInventory = function(_buJ)
            if _bjN.Originals.CreateInventory then
                return
            end
            local _buK = _bjN.EmoteSource
            if not _buK or not _buK.Parent then
                _buK = _biJ:FindFirstChild("EmoteWheel")
                _buK = _buK and _buK:FindFirstChild("List")
                _buK = _buK and _buK:FindFirstChild("Content")
                _bjN.EmoteSource = _buK
            end
            if not _buK then
                return
            end
            if not _bjN.EmoteContainer then
                local _buL = {}
                for _buM, _buN in _buK:GetDescendants() do
                    if _buN:IsA("GuiButton") then
                        _buL[_buN] = _buN.Archivable _buN.Archivable = false
                    end
                end
                _bjN.EmoteContainer = _buK:Clone()
                for _buO, _buP in pairs(_buL) do
                    _buO.Archivable = _buP
                end
                _bjN.EmoteContainer.Name = "UnlockAllContent" _bjN.EmoteContainer.Visible = false _bjN.EmoteInventory = table.clone(_buJ)
                local _buQ = _bjN.InventoryShared.CreateFakeReplion()
                _buQ.Data = {Inventory = {Emote = _bjN.EmoteInventory}}
                _bjN.EmoteCaller = {Replion = _buQ}
            end
            _bjN.Originals.EmoteFindItemsWithKey = _bjN.InventoryClient.FindItemsWithKey _bjN.Originals.EmoteGetItem = _bjN.InventoryClient.GetItem _bjN.InventoryClient.FindItemsWithKey = function(_buR, _buS, _buT, ...)
                local _buU = _buS == "Emote" and _bjN.EmoteItemKeys[_buT]
                if _bjN.Status == "active" and _buU then
                    return{_buU}
                end
                local _buV = _bjN.Originals.EmoteFindItemsWithKey
                local _buW = table.pack(...)
                _buW.n = 4 + _buW.n - 1 table.move(_buW, 1, _buW.n, 4, _buW)
                _buW[1] = _buR _buW[2] = _buS _buW[3] = _buT
                return _buV(table.unpack(_buW, 1, _buW.n))
            end
            _bjN.InventoryClient.GetItem = function(_buX, _buY, _buZ, ...)
                local _bva = _buY == "Emote" and tostring(_buZ):match("^UnlockAll:Emote:(.+)$")
                if _bjN.Status == "active" and _bva and _bjN.EmoteItems[_bva] then
                    return _bjN.EmoteItems[_bva]
                end
                local _bvb = _bjN.ConsoleItems and _bjN.ConsoleItems[_buY]
                local _bvc = _bvb and tostring(_buZ):match("^UnlockAll:" .. _buY .. ":(.+)$")
                if _bjN.Status == "active" and _bvc and _bvb[_bvc] then
                    return _bvb[_bvc].Item
                end
                local _bvd = _bjN.Originals.EmoteGetItem
                local _bve = table.pack(...)
                _bve.n = 4 + _bve.n - 1 table.move(_bve, 1, _bve.n, 4, _bve)
                _bve[1] = _buX _bve[2] = _buY _bve[3] = _buZ
                return _bvd(table.unpack(_bve, 1, _bve.n))
            end
            local _bvf = _bjN.EmoteContainer _bvf.Position = _buK.Position _bvf.Size = _buK.Size _bvf.Active = _buK.Active _bvf.Visible = false _bjN.EmoteContainer.Parent = _buK.Parent _bjN.EmoteOriginal = _buK _bjN.OriginalPosition = _buK.Position _bjN.OriginalSize = _buK.Size _bjN.OriginalActive = _buK.Active _bjN.OriginalVisible = _buK.Visible _buK.Visible = false _buK.Position = UDim2.fromOffset(- 100000, - 15)
            _buK.Active = false _bjN.Originals.CreateInventory = _bjN.InventoryController.CreateInventory _bjN.InventoryController.CreateInventory = function(_bvg, _bvh)
                if _bjN.Status == "active" and _bvh.InventoryType == "Emote" then
                    local _bvi = table.clone(_bvh)
                    _bvi.Caller = _bjN.EmoteCaller _bvi.Container = _bjN.EmoteContainer _bvi.WatchOnChange = false _bvi.FindItemsWithKey = function(_bvj, _bvk)
                        local _bvl = _bvj == "Emote" and _bjN.EmoteItemKeys[_bvk]
                        if _bvl then
                            return _bjN.EmoteInventory[_bvl] and {_bvl} or {}
                        end
                        return _bjN.InventoryShared:FindItemsWithKey(_bjN.EmoteCaller, _bvj, _bvk)
                    end
                    local _bvm = _bvi.OnSlotCreated _bvi.OnSlotCreated = function(_bvn, _bvo, _bvp, _bvq, _bvr)
                        if _bvm then
                            _bvm(_bvn, _bvo, _bvp, _bvq, _bvr)
                        end
                        if _bvo and _bvo.Name and _bvq and _bvr then
                            if _bjN.EmoteItems[_bvo.Name] and getconnections then
                                for _bvs, _bvt in getconnections(_bvq.Activated) do
                                    _bvt:Disconnect()
                                end
                            end
                            _bvr:Add(_bvq.Activated:Connect(function()
                                local _bvu = _bvo.Name task.defer(_bjN.ApplyEmote, _bjN.GetEmoteSlot(), _bvu)
                            end))
                        end
                    end
                    _bjN.EmoteView = _bjN.Originals.CreateInventory(_bvg, _bvi)
                    return _bjN.EmoteView
                end
                return _bjN.Originals.CreateInventory(_bvg, _bvh)
            end
            if not _bjN.EmoteView then
                local _bvv = {}
                local _bvw = _buK.Parent:FindFirstChild("SearchFrame")
                if _bvw and getconnections then
                    _bvv[_bvw.Search.MouseButton1Click] = {}
                    _bvv[_bvw.SearchBG.SearchInput.FocusLost] = {}
                    for _bvx, _bvy in pairs(_bvv) do
                        for _bvz, _bvA in getconnections(_bvx) do
                            if _bvA.Function then
                                _bvy[_bvA.Function] = true
                            end
                        end
                    end
                end
                local _bvB = _bjN.InventoryController.CreateSortOptions _bjN.InventoryController.CreateSortOptions = function()
                end
                _bjN.EmoteWheel:populateEmoteList()
                _bjN.InventoryController.CreateSortOptions = _bvB
                for _bvC, _bvD in pairs(_bvv) do
                    for _bvE, _bvF in getconnections(_bvC) do
                        if next(_bvD) and _bvF.Function and not _bvD[_bvF.Function] then
                            _bvF:Disconnect()
                        end
                    end
                end
            end
            _bvf.Visible = true _bjN.FillEmoteInventory()
        end
        _bjN.RestoreInventory = function(_bvG)
            _bjN.EmoteBuildToken = _bjN.EmoteBuildToken + 1 _bjN.EmoteBuilding = false _bjN.EmoteBuildIndex = 1 _bjN.EmotesReady = false _bjP("CreateInventory", _bjN.InventoryController)
            _bjP("EmoteFindItemsWithKey", _bjN.InventoryClient, "FindItemsWithKey")
            _bjP("EmoteGetItem", _bjN.InventoryClient, "GetItem")
            if _bjN.EmoteContainer then
                _bjN.EmoteContainer.Visible = false _bjN.EmoteContainer.Parent = nil
            end
            if _bjN.EmoteOriginal then
                _bjN.EmoteOriginal.Position = _bjN.OriginalPosition _bjN.EmoteOriginal.Size = _bjN.OriginalSize _bjN.EmoteOriginal.Active = _bjN.OriginalActive _bjN.EmoteOriginal.Visible = _bjN.OriginalVisible _bjN.EmoteOriginal = nil _bjN.OriginalPosition = nil _bjN.OriginalSize = nil _bjN.OriginalActive = nil _bjN.OriginalVisible = nil
            end
            if not _bvG then
                return
            end
            _bjh(_bjN.ButtonConnections)
            table.clear(_bjN.ButtonConnections)
            if _bjN.EmoteView then
                _bjN.EmoteView.Destroy()
                _bjN.EmoteView = nil
            end
            if _bjN.EmoteCaller then
                _bjN.EmoteCaller.Replion:Destroy()
                _bjN.EmoteCaller = nil
            end
            if _bjN.EmoteContainer then
                _bjN.EmoteContainer:Destroy()
                _bjN.EmoteContainer = nil
            end
            _bjN.EmoteSource = nil _bjN.EmoteInventory = nil _bjN.EmoteCatalogLoaded = false
        end
        _bjN.BindEmoteCard = function(_bvH)
            local _bvI = _bjN.ButtonConnections[_bvH]
            if _bvI then
                _bjh(_bvI)
                _bjN.ButtonConnections[_bvH] = nil
            end
            if _bjN.Status ~= "active" or not _bvH.Parent then
                return
            end
            local _bvJ = _bvH:FindFirstChild("ItemName")
            local _bvK = _bvJ and _bjN.EmoteDisplays[_bvJ.Text]
            if not _bvK then
                return
            end
            if not _bjN.EmoteItems[_bvK] then
                return
            end
            local _bvL = _bvH:FindFirstChild("Favorite")
            local _bvM = _bvH:FindFirstChild("Delete")
            if getconnections and _bvL then
                for _bvN, _bvO in getconnections(_bvL.Activated) do
                    _bvO:Disconnect()
                end
            end
            if getconnections and _bvM then
                for _bvP, _bvQ in getconnections(_bvM.Activated) do
                    _bvQ:Disconnect()
                end
            end
            local _bvR = {}
            if _bvL then
                table.insert(_bvR, _bvL.Activated:Connect(function()
                    _bjN.ToggleFavorite("Emote", _bvK)
                end))
            end
            if _bvM then
                table.insert(_bvR, _bvM.Activated:Connect(function()
                    _bjN.PromptDelete("Emote", _bvK)
                end))
            end
            _bjN.ButtonConnections[_bvH] = _bvR
        end
        _bjN.HookEmoteCard = function(_bvS)
            if _bjN.Status ~= "active" or not _bvS:IsA("GuiButton") or not _bvS:FindFirstChild("ItemName") or _bjN.CardConnections[_bvS] then
                return
            end
            _bjN.CardConnections[_bvS] = _bvS.ItemName:GetPropertyChangedSignal("Text"):Connect(function()
                task.defer(_bjN.BindEmoteCard, _bvS)
            end)
            task.defer(_bjN.BindEmoteCard, _bvS)
        end
        _bjN.HookEmotes = function()
            local _bvT = _bjN.GetEmoteScroller()
            if not _bvT then
                return
            end
            for _bvU, _bvV in _bvT:GetDescendants() do
                _bjN.HookEmoteCard(_bvV)
            end
            _bjN.Add(_bvT.DescendantAdded:Connect(function(_bvW)
                task.defer(_bjN.HookEmoteCard, _bvW)
            end))
        end
        _bjN.SaveDefaults = function()
            local _bvX = _biz.Character _bjN.Defaults.Sword = _bvX and _bvX:GetAttribute("CurrentlyEquippedSword") or _biz:GetAttribute("CurrentlyEquippedSword") or "Base Sword" _bjN.Defaults.Explosion = _biz:GetAttribute("CurrentlyEquippedExplosion") or _bvX and _bvX:GetAttribute("CurrentlyEquippedExplosion") or "Explosion Normal" _bjN.Defaults.Accessory = _biz:GetAttribute("ShowSwordAccessory") == true
        end
        _bjN.ApplySaved = function()
            local _bvY = tostring(_biV.UnlockAllSword or "")
            local _bvZ = _bjN.AwakenBase[_bvY] or _bvY
            local _bwa = tostring(_biV.UnlockAllExplosion or "")
            local _bwb = _biV.UnlockAllEmotes or {}
            local _bwc = _biV.UnlockAllAccessory == true _bjN.Accessory = _bwc _biz:SetAttribute("ShowSwordAccessory", _bwc)
            local _bwd = _bvZ ~= ""
            local _bwe
            if _bwd then
                _bwe = not _bjN.ShopActive or _bjN.ShopItems.Sword[_bvZ]
            else
                _bwe = _bwd
            end
            if _bwe then
                _bjN.SelectSword(_bvZ, false)
            end
            if _bwa ~= "" and (not _bjN.ShopActive or _bjN.ShopItems.Explosion[_bwa]) then
                _bjN.SelectExplosion(_bwa, false)
            end
            table.clear(_bjN.EquippedEmotes)
            local _bwf = {}
            for _bwg in pairs(_bwb) do
                local _bwh = tonumber(_bwg)
                if _bwh then
                    table.insert(_bwf, _bwh)
                end
            end
            table.sort(_bwf)
            local _bwi = {}
            local _bwj = _bjN.InventoryClient:GetInventory().Emote or {}
            for _bwk, _bwl in pairs(_bwj) do
                _bwi[_bwl.Name] = true
            end
            for _bwm, _bwn in pairs(_bwf) do
                local _bwo = _bwb[tostring(_bwn)] or _bwb[_bwn]
                if _bwo and (_bwi[_bwo] or _bjN.EmoteItems[_bwo]) then
                    _bjN.EquippedEmotes[_bwn] = _bwo
                end
            end
            table.clear(_bjN.Finishers)
            local _bwp = _biV.UnlockAllFinishers or {}
            for _bwq, _bwr in pairs(_bwp) do
                if _bwr == true then
                    _bjN.Finishers[_bwq] = true
                    if _bjN.DataReplion then
                        local _bws = {"Finishers", "Equipped", _bwq}
                        _bjN.DefaultFinishers[_bwq] = _bjN.DataReplion:Get(_bws) == true _bjN.DataReplion:_set(_bws, true)
                    end
                end
            end
            _bjN.UpdateEmoteWheel()
        end
        _bjN.RestoreEmotes = function()
            table.clear(_bjN.EquippedEmotes)
            _bjN.StopEmote()
            _bjN.EmoteWheel:UpdateHolderEmotes()
            _bjN.EmoteWheel:UpdateMenuContentEmotes()
        end
        _bjN.Start = function()
            if _bjN.Status then
                return
            end
            _bjN.Status = "starting" table.clear(_bjN.ShopLoadAttemptAt)
            _bjN.ShopNextLoadRequestAt = 0
            local _bwt = _bjN.Run + 1 _bjN.Run = _bwt _bjN.Load()
            while _biV.UnlockAllEnabled and _bjN.Run == _bwt and not _bjN.ShopReady() do
                if _biV.LowImpactExtras ~= false then
                    task.wait(0.10)
                else
                    _biB.Heartbeat:Wait()
                end
            end
            if not _biV.UnlockAllEnabled or _bjN.Run ~= _bwt then
                if _bjN.Run == _bwt then
                    _bjN.Status = nil
                end
                return
            end
            _bjN.Status = "active"
            for _bwu, _bwv in pairs(_bjN.Deleted) do
                table.clear(_bwv)
            end
            table.clear(_bjN.EquippedEmotes)
            table.clear(_bjN.SavedEquipped)
            table.clear(_bjN.Finishers)
            table.clear(_bjN.DefaultFinishers)
            _bjN.Accessory = false _bjN.Originals.EquippedSword = nil _bjN.Originals.EquippedExplosion = nil _bjN.LoadFavorites()
            _bjN.SaveDefaults()
            local _bww = _bjN.LoadEmotes()
            if _bjN.Run ~= _bwt or _bjN.Status ~= "active" then
                return
            end
            _bjN.PatchInventory(_bww)
            _bjN.HookEmotes()
            _bjN.PatchExplosion()
            _bjN.PatchEmotes()
            _bjN.PatchParrySuccess()
            _bjN.ApplySaved()
            _bjN.WatchSword(_biz.Character)
            local _bwx = game:GetService("CollectionService")
            _bjN.Add(_bwx:GetInstanceAddedSignal("EncryptedClone"):Connect(_bjN.WatchClone))
            _bjN.Add(_bwx:GetInstanceRemovedSignal("EncryptedClone"):Connect(function(_bwy)
                _bjN.ClearClone(_bwy, true)
            end))
            for _bwz, _bwA in _bwx:GetTagged("EncryptedClone") do
                _bjN.WatchClone(_bwA)
            end
            _bjN.WatchEmotes(_biz.Character)
            _bjN.Add(_biz:GetAttributeChangedSignal("CurrentlyEquippedSword"):Connect(function()
                local _bwB = _bjN.Sword
                if _bwB and _biz:GetAttribute("CurrentlyEquippedSword") ~= _bwB then
                    task.defer(_bjN.ApplySword, _bwB)
                end
            end))
            _bjN.Add(_biz.CharacterAdded:Connect(function(_bwC)
                local _bwD = _bjN.Run _biX.Animation.Reset()
                _bjN.WatchSword(_bwC)
                _bjN.WatchEmotes(_bwC)
                task.delay(1, function()
                    if _bjN.Status == "active" and _bjN.Run == _bwD and _biz.Character == _bwC and _bjN.Sword then
                        _bjN.ApplySword(_bjN.Sword)
                        if _bjN.Explosion then
                            _biz:SetAttribute("CurrentlyEquippedExplosion", _bjN.Explosion)
                            _bwC:SetAttribute("CurrentlyEquippedExplosion", _bjN.Explosion)
                        end
                    end
                end)
            end))
            if not _bjN.ActivateShop() then
                return
            end
            _bjN.ApplyFavorites()
            _bjN.HookShop()
            _bjN.HookConsole()
        end
        _bjN.Stop = function(_bwE)
            if _bwE then
                for _bwF, _bwG in pairs({"Parry_All_Func", "Parry_Client_Func"}) do
                    local _bwH = _bjN.Originals[_bwG .. "Target"]
                    if _bwH then
                        hookfunction(_bwH, _bjN.Originals[_bwG])
                        _bjN.Originals[_bwG .. "Target"] = nil _bjN.Originals[_bwG] = nil
                    end
                end
            end
            local _bwI = _bjN.Status _bjN.Status = nil _bjN.Run = _bjN.Run + 1
            if _bwI ~= "active" then
                if _bwE then
                    _bjN.RestoreInventory(true)
                end
                return
            end
            _bjP("UpdateMultiDelete", _bjN.Shop, "_updateMultiDelete")
            _bjP("CanDelete", _bjN.Shop, "_canDelete")
            for _bwJ, _bwK in pairs(_bjN.Types) do
                _bjP("MarkDirty" .. _bwK, _bjN.Shop._inventoryPages[_bwK], "MarkDirty")
            end
            _bjN.CloseMultiDelete()
            _bjh(_bjN.Connections)
            table.clear(_bjN.Connections)
            _bjh(_bjN.CardConnections)
            table.clear(_bjN.CardConnections)
            _bjN.RestoreConsole()
            _bjN.DestroyOverlays()
            _bjN.RestoreInventory(_bwE)
            _bjN.RestoreShop()
            _bjN.RestoreFavorites()
            _biz:SetAttribute("ShowSwordAccessory", _bjN.Defaults.Accessory == true)
            for _bwL, _bwM in pairs(_bjN.DefaultFinishers) do
                if _bjN.DataReplion then
                    _bjN.DataReplion:_set({"Finishers", "Equipped", _bwL}, _bwM == true)
                end
            end
            table.clear(_bjN.Finishers)
            table.clear(_bjN.DefaultFinishers)
            _bjP("PlayExplosion", _bjN.VFX)
            _bjP("EmotePlay", _bjN.EmoteController, "Play")
            _bjP("UpdateHolderEmotes", _bjN.EmoteWheel)
            _bjP("UpdateMenuContentEmotes", _bjN.EmoteWheel)
            _bjN.RestoreSword()
            if _bjN.Originals.SetSword and _bjN.BladeController then
                _bjP("SetSword", _bjN.BladeController)
            end
            _bjN.RestoreExplosion()
            _bjN.RestoreEmotes()
            _bjN.Sword = nil _bjN.Explosion = nil
        end
        _bjN.Toggle = function(_bwN)
            _biV.UnlockAllEnabled = _bwN
            if _bwN then
                task.defer(_bjN.Start)
            else
                _bjN.Stop()
            end
        end
    end
    _bjq({CustomStreakEnabled = false, CustomStreak = ""})
    _biX.Streak = {Originals = {}}
    _biX.Streak.Get = function()
        local _bwO = tonumber(tostring(_biV.CustomStreak or ""):match("^%s*(.-)%s*$"))
        return _bwO and math.max(0, math.floor(_bwO))
    end
    _biX.Streak.Format = function(_bwP)
        return(tostring(_bwP):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
    end
    _biX.Streak.Set = function(_bwQ, _bwR, _bwS)
        if not _biX.Streak.Originals[_bwQ] then
            _biX.Streak.Originals[_bwQ] = {_bwR, _bwQ[_bwR]}
        end
        if _bwQ[_bwR] ~= _bwS then
            _bwQ[_bwR] = _bwS
        end
    end
    _biX.Streak.RestoreObject = function(_bwT)
        local _bwU = _biX.Streak.Originals[_bwT]
        if not _bwU then
            return
        end
        if _bwT.Parent then
            _bwT[_bwU[1]] = _bwU[2]
        end
        _biX.Streak.Originals[_bwT] = nil
    end
    _biX.Streak.Restore = function()
        for _bwV, _bwW in pairs(_biX.Streak.Originals) do
            if _bwV.Parent then
                _bwV[_bwW[1]] = _bwW[2]
            end
        end
        table.clear(_biX.Streak.Originals)
    end
    _biW.StreakRestore = _biX.Streak.Restore _biX.Streak.Refresh = function(_bwX)
        local _bwY = _biX.Streak.Originals[_bwX]
        if _bwY then
            _bwY[2] = _bwX[_bwY[1]]
        end
        _bju("Streak Display")
        _bju("Streak Value")
        _bju("Streak Flame")
        _biX.Streak.Value = nil task.defer(_biX.Streak.ApplyDisplay)
    end
    _biX.Streak.Profile = function()
        local _bwZ = _biJ:FindFirstChild("ProfileCard")
        local _bxa = _bwZ and _bwZ:FindFirstChild("Customize") and _bwZ.Customize:FindFirstChild("Profile")
        local _bxb = _bxa and _bxa:FindFirstChild("PlayerProfile")
        _bxb = _bxb and _bxb:FindFirstChild("Details")
        _bxa = _bxa and _bxa:FindFirstChild("Achievements")
        return _bxb and _bxb:FindFirstChild("Username"), _bxa and _bxa:FindFirstChild("Scrollingframe")
    end
    _biX.Streak.ApplyDisplay = function()
        if not _biV.CustomStreakEnabled then
            return
        end
        local _bxc = _biz.Character
        local _bxd = _bxc and _bxc:FindFirstChild("WinStreakDisplay", true)
        if not _bxd and _bxc then
            local _bxe = _bxc:FindFirstChild("Head")
            local _bxf = _biC:FindFirstChild("Assets")
            local _bxg = _bxf and _bxf:FindFirstChild("UI")
            _bxg = _bxg and _bxg:FindFirstChild("WinStreakDisplay")
            if _bxe and _bxg then
                _bxd = _bxg:Clone()
                _bxd.Adornee = _bxe _biX.Streak.Display = _bxd _bxd.Parent = _bxc
            end
        end
        local _bxh = _bxd and _bxd:FindFirstChild("Main")
        local _bxi = _bxh and _bxh:FindFirstChild("Value")
        local _bxj = _bxh and _bxh:FindFirstChild("Icon")
        if not _bxi or not _bxj then
            return
        end
        local _bxk = _biX.Streak.Get()
        if not _bxk then
            return
        end
        local _bxl = "<b><stroke color='rgb(0, 0, 0)' thickness='2'>" .. _biX.Streak.Format(_bxk) .. "</stroke></b>"
        local _bxm = _bxk >= 10 and "rbxassetid://75598166115655" or "rbxassetid://89658127170771" _biX.Streak.Set(_bxd, "Enabled", true)
        _biX.Streak.Set(_bxi, "Text", _bxl)
        _biX.Streak.Set(_bxj, "Image", _bxm)
        if _biX.Streak.Value ~= _bxi then
            _bju("Streak Display")
            _bju("Streak Value")
            _bju("Streak Flame")
            _biX.Streak.Value = _bxi _biW.Connections["Streak Display"] = _bxd:GetPropertyChangedSignal("Enabled"):Connect(function()
                _biX.Streak.Refresh(_bxd)
            end)
            _biW.Connections["Streak Value"] = _bxi:GetPropertyChangedSignal("Text"):Connect(function()
                _biX.Streak.Refresh(_bxi)
            end)
            _biW.Connections["Streak Flame"] = _bxj:GetPropertyChangedSignal("Image"):Connect(function()
                _biX.Streak.Refresh(_bxj)
            end)
        end
    end
    _biX.Streak.ApplyProfile = function()
        if not _biV.CustomStreakEnabled then
            return
        end
        local _bxn = _biX.Streak.Get()
        if not _bxn then
            return
        end
        local _bxo = _bxn > (tonumber(_bjg:Get("TotalStats.BestWinStreak")) or 0)
        local _bxp = _biX.Streak.Format(_bxn)
        local _bxq = _biJ:FindFirstChild("Profile")
        _bxq = _bxq and _bxq:FindFirstChild("BestWinStreak", true)
        _bxq = _bxq and _bxq:FindFirstChild("Value")
        if _bxq then
            if _bxo then
                _biX.Streak.Set(_bxq, "Text", _bxp .. " Wins")
            else
                _biX.Streak.RestoreObject(_bxq)
            end
        end
        local _bxr, _bxs = _biX.Streak.Profile()
        if not _bxr or _bxr.Text ~= "@" .. _biz.Name or not _bxs then
            return
        end
        for _bxt, _bxu in _bxs:GetChildren() do
            local _bxv = _bxu:FindFirstChild("Title")
            local _bxw = _bxu:FindFirstChild("Description")
            if _bxv and _bxw and _bxv.Text == "Best Win Streak" then
                if _bxo then
                    _biX.Streak.Set(_bxw, "Text", _bxp)
                else
                    _biX.Streak.RestoreObject(_bxw)
                end
                break
            end
        end
    end
    _biX.Streak.BindCharacter = function(_bxx)
        _bju("Streak Character UI")
        _biW.Connections["Streak Character UI"] = _bxx.DescendantAdded:Connect(function(_bxy)
            if _bxy.Name == "WinStreakDisplay" or _bxy.Name == "Value" or _bxy.Name == "Icon" then
                if _bxy.Name == "WinStreakDisplay" and _biX.Streak.Display and _bxy ~= _biX.Streak.Display then
                    _biX.Streak.Display:Destroy()
                    _biX.Streak.Display = nil
                end
                task.defer(_biX.Streak.ApplyDisplay)
            end
        end)
        _biX.Streak.ApplyDisplay()
    end
    _biX.Streak.Stop = function()
        for _bxz, _bxA in pairs({"Streak Character", "Streak Character UI", "Streak Display", "Streak Value", "Streak Flame", "Streak Profile", "Streak Profile Items", "Streak Best",}) do
            _bju(_bxA)
        end
        _biX.Streak.Restore()
        local _bxB = _biz.Character
        local _bxC = _biX.Streak.Display and _bxB
        if _bxC then
            _bxC = (tonumber(_bxB:GetAttribute("Killstreak")) or 0) > 0
        end
        if _biX.Streak.Display then
            _biX.Streak.Display:Destroy()
            _biX.Streak.Display = nil
        end
        if _bxC then
            firesignal(_bxB:GetAttributeChangedSignal("Killstreak"))
        end
        _biX.Streak.Value = nil
    end
    _biX.Streak.Toggle = function(_bxD)
        _biV.CustomStreakEnabled = _bxD _biX.Streak.Stop()
        if not _bxD or not _biX.Streak.Get() then
            return
        end
        _biW.Connections["Streak Character"] = _biz.CharacterAdded:Connect(_biX.Streak.BindCharacter)
        _biW.Connections["Streak Best"] = _bjg:OnChange("TotalStats.BestWinStreak", function()
            task.defer(_biX.Streak.ApplyProfile)
        end)
        local _bxE, _bxF = _biX.Streak.Profile()
        if _bxE then
            _biW.Connections["Streak Profile"] = _bxE:GetPropertyChangedSignal("Text"):Connect(_biX.Streak.ApplyProfile)
        end
        if _bxF then
            _biW.Connections["Streak Profile Items"] = _bxF.ChildAdded:Connect(function()
                task.defer(_biX.Streak.ApplyProfile)
            end)
        end
        if _biz.Character then
            _biX.Streak.BindCharacter(_biz.Character)
        end
        _biX.Streak.ApplyProfile()
    end
    _biX.AFK = {}
    _biX.AFK.Toggle = function(_bxG)
        _biW.AFKConnections = _biW.AFKConnections or {}
        for _bxH, _bxI in pairs(_biW.AFKConnections) do
            if not _bxI.Enabled then
                _bxI:Enable()
            end
        end
        table.clear(_biW.AFKConnections)
        if not _bxG then
            return
        end
        for _bxJ, _bxK in getconnections(_biz.Idled) do
            if _bxK.Enabled then
                _bxK:Disable()
                table.insert(_biW.AFKConnections, _bxK)
            end
        end
    end
    _biX.LoadRewards = function()
        local _bxL = {Items = {}}
        _biX.Rewards = _bxL
        local _bxM = _biC.Controllers
        local _bxN = require(_biC.Shared.InfiniteBattlepass.InfiniteBattlepassData)
        local _bxO = nil
        local _bxP = nil
        local _bxQ = nil
        local _bxR = {}
        local _bxS = {}
        local function _bxT(...)
            local _bxU = _biz.PlayerGui
            for _bxV, _bxW in pairs({...}) do
                _bxU = _bxU:FindFirstChild(_bxW)
                if not _bxU then
                    return
                end
            end
            return _bxU
        end
        _bxL.Notify = function(_bxX, _bxY)
            local _bxZ = _biY and _biY.toggles[_bxX]
            if _biW.Loaded and _biV[_bxX] and _bxZ and _bxZ.notify and type(_bxY) == "string" and _bxY ~= "" then
                _bjb:Notify({Title = "Got " .. _bxY})
            end
        end
        local function _bya(_byb, _byc, _byd, _bye, _byf)
            _bjq({[_byb] = false})
            _bxL.Items[#_bxL.Items + 1] = {ID = _byb, Name = _byc, Run = _byd, Interval = _bye or 5, Next = 0, Notify = _byf}
        end
        local function _byg(_byh, _byi, _byj, _byk, _byl, _bym)
            if not _byi or not _byi.Visible or _bxR[_byi] then
                return false
            end
            local _byn = getconnections
            local _byo = _bym or "Activated"
            for _byp, _byq in _byn(_byi[_byo]) do
                if _byq.Enabled and _byq.Function and getfenv(_byq.Function).script == _byj then
                    _bxR[_byi] = {ID = _byh, Check = _byk, Names = _byl}
                    _byq:Fire()
                    return true
                end
            end
            return false
        end
        _bya("Claim_Daily_Rewards", "Auto Claim Daily", function()
            local _byr = _bjg:Get("CurrentDailyLoginType")
            local _bys = _bjg:Get({"DailyLoginData", _byr})
            local _byt = (_byr == "D30" or _byr == "Longterm") and _bys and type(_bys.NextClaim) == "number"
            if _byt then
                local _byu = _bys.NextClaim _byt = workspace:GetServerTimeNow() >= _byu
            end
            if _byt then
                local _byv = _bxT("DailyLogin_" .. _byr .. "_Rewards")
                if _byv then
                    local _byw = _byr == "D30" and _byv.Page.Rewards:FindFirstChild("Day" .. _bys.DaysClaimedStreak + 1, true)
                    if _byw then
                        _byv = _byw
                    else
                        _byv = _byr == "Longterm" and _byv.Frame.Claim
                    end
                end
                local _byx = _bys.NextClaim _byg("Claim_Daily_Rewards", _byv, _bxM.UI.DailyLoginController, function()
                    return _bjg:Get({"DailyLoginData", _byr, "NextClaim"}) ~= _byx
                end)
            end
            local _byy = _bxN.isEnabled() and _bxT("BattlepassDailyLogin", "Background", "Frame", "ScrollingFrame")
            if _byy then
                for _byz, _byA in _byy:GetChildren() do
                    if _byA:GetAttribute("State") == "Claimable" then
                        local _byB = tonumber(_byA.Day.Text:match("%d+"))
                        if _byB then
                            _byg("Claim_Daily_Rewards", _byA.Claim, _biz.PlayerScripts.Client.UIBinders.BattlepassDailyLogin, function()
                                return table.find(_bjg:Get("NewDailyLoginAwardList") or {}, _byB) ~= nil
                            end)
                        end
                        break
                    end
                end
            end
        end)
        _bya("Claim_Playtime_Rewards", "Auto Claim Playtime", function()
            _bxO = _bxO or require(_biC.Common.PlaytimeRewardsInfo).Rewards _bxP = _bxP or require(_biC.Shared.Battlepass.BattlepassPlaytimeRewardsData)
            _bxQ = _bxQ or require(_biC.Shared.Quests)
            local _byC = _bjg:Get("PlaytimeRewardsData")
            if _byC then
                for _byD, _byE in pairs(_bxO) do
                    local _byF = not _byC.ClaimedRewards[tostring(_byD)]
                    if _byF then
                        local _byG = _byC.TimerStart + _byE.Duration _byF = workspace:GetServerTimeNow() >= _byG
                    end
                    if _byF then
                        local _byH = _bxM.UI.PlaytimeRewardsController _byg("Claim_Playtime_Rewards", _bxT("PlaytimeRewards", "PlaytimeRewards", "Page", "List", "RewardsList", tostring(_byD), "ClaimButton"), _byH, function()
                            return _bjg:Get({"PlaytimeRewardsData", "ClaimedRewards", tostring(_byD)}) == true
                        end)
                        break
                    end
                end
            end
            if _bxN.isEnabled() then
                local _byI = _bjg:Get("ClaimedPlaytimeRewards") or {}
                for _byJ, _byK in pairs(_bxP) do
                    if _byK.Seconds <= (_bjg:Get("SecondsPlayedToday") or 0) and not table.find(_byI, _byJ) then
                        local _byL = _bxT("BattlepassPlaytimeRewards", "PlaytimeRewards", "MainFrame", "Grid", tostring(_byJ))
                        _byg("Claim_Playtime_Rewards", _byL and _byL.Claim.Claim, _bxM.Battlepass.BattlepassPlaytimeRewardsController, function()
                            return table.find(_bjg:Get("ClaimedPlaytimeRewards") or {}, _byJ) ~= nil
                        end)
                        break
                    end
                end
            end
            local _byM = _bjg:Get("CurrentQuests") or {}
            for _byN, _byO in pairs(_byM) do
                local _byP = _bxQ[_byO]
                if _byP then
                    _byP = (_bjg:Get({"QuestStats", _byP.stat}) or 0) >= _byP.goal
                end
                if _byP then
                    _byP = not table.find(_bjg:Get("QuestsAwarded") or {}, _byO)
                end
                if _byP then
                    local _byQ = _bxM.UI.QuestsController _byg("Claim_Playtime_Rewards", _bxT("NewDailyQuests", "Holder", "Quests", _byO, "Intermediate"), _byQ, function()
                        return table.find(_bjg:Get("QuestsAwarded") or {}, _byO) ~= nil
                    end)
                end
            end
        end)
        if _bxN.isEnabled() then
            _bya("Claim_Battlepass_Rewards", "Auto Claim Battlepass", function()
                if not _bxN.isEnabled() then
                    return
                end
                local _byR = _bxT("Battlepass", "Main", "Background", "Left", "ClaimAll")
                if not _byR or not _byR.Visible or _bxR[_byR] then
                    return
                end
                local _byS = _bjg:Get("InfiniteBattlepass")
                local _byT = {}
                local _byU = _bxN.SeasonData.Rewards.getTierFromXP
                local _byV = _byS.Quests.XP or 0
                for _byW = 1, _byU(_byV) do
                    local _byX = _bxN.SeasonData.Rewards.getReward(_byW, _biz)
                    for _byY, _byZ in pairs({"Free", "Premium"}) do
                        if _byX and _byX[_byZ:lower()] and (_byZ == "Free" or _byS.Premium == true) and not _byS.Claimed[_byZ][tostring(_byW)] then
                            _byT[#_byT + 1] = {_byZ, tostring(_byW)}
                        end
                    end
                end
                if#_byT == 0 then
                    return
                end
                _byg("Claim_Battlepass_Rewards", _byR, _bxM.Battlepass.BattlepassTierController, function()
                    local _bza = _bjg:Get("InfiniteBattlepass.Claimed")
                    for _bzb, _bzc in pairs(_byT) do
                        if not _bza[_bzc[1]][_bzc[2]] then
                            return false
                        end
                    end
                    return true
                end)
            end)
        end
        _bya("Auto_Wheel_Spins", "Auto Spin Wheel", function()
            local _bzd = _bjg:Get("rolls") or 0
            if _bzd <= 0 then
                return
            end
            local _bze = _bxT("Wheel", "Default")
            if not _bze or _bze:GetAttribute("Spinning") then
                return
            end
            local _bzf = _bze.WheelMenu _byg("Auto_Wheel_Spins", _bzf.Button.SpinButton, _bze.SpinWheelClient, function()
                return(_bjg:Get("rolls") or 0) < _bzd and not _bze:GetAttribute("Spinning")
            end, function()
                return _bzf.Win.Text:match("^You won (.-)!$")
            end)
        end, 12, true)
        if _bxN.isEnabled() then
            local _bzg = require(_biC.Shared.BattlepassUIType) == "Window"
            local function _bzh(_bzi, _bzj)
                if not _bxN.isEnabled() or _bjg:Get("InfiniteBattlepass.UseSteps") then
                    return
                end
                if os.clock() < (_bxL.SpinUntil or 0) then
                    return
                end
                local _bzk = _bjg:Get("InfGachaRounds" .. _bxN.Season) or 0
                if _bzj then
                    local _bzl = _bzk > 0 or _bxN.SeasonData.Currency.Name ~= "Gold"
                    if not _bzl then
                        _bzl = _bjg:Get("CanPurchaseInfGachaRounds" .. _bxN.Season .. "DailyExtra") ~= true
                    end
                    if not _bzl then
                        _bzl = (_bjg:Get("InfiniteBattlepass.Currency") or 0) < 400
                    end
                    if _bzl then
                        return
                    end
                elseif _bzk <= 0 then
                    return
                end
                local _bzm = _bzg and _bxT("BattlepassSpinGacha", "Main") or _bxT("Battlepass", "Main", "Background", "Views", "SpinGacha")
                local _bzn = _bxL
                local _bzo = _bxL
                local _bzp = 15
                local _bzq = os.clock() + _bzp _bzn.SpinID = _bzi _bzo.SpinUntil = _bzq
                if not _byg(_bzi, _bzm and _bzm.Background.Spin.Spin, _bxM.Battlepass.BattlepassSpinGachaController, function()
                    local _bzr = _bzj and _bjg:Get("CanPurchaseInfGachaRounds" .. _bxN.Season .. "DailyExtra") ~= true
                    if not _bzr then
                        _bzr = not _bzj
                        if _bzr then
                            _bzr = (_bjg:Get("InfGachaRounds" .. _bxN.Season) or 0) < _bzk
                        end
                    end
                    return _bzr
                end) then
                    local _bzs = _bxL _bxL.SpinID = nil _bzs.SpinUntil = nil
                end
            end
            _bya("Auto_Battlepass_Spins", "Auto Battlepass", function()
                _bzh("Auto_Battlepass_Spins", false)
            end, 12, true)
        end
        _bxL.Step = function()
            for _bzt, _bzu in pairs(_bxR) do
                if _bzu.Check() then
                    _bxR[_bzt] = nil _bxL.Notify(_bzu.ID, type(_bzu.Names) == "function" and _bzu.Names() or _bzu.Names)
                elseif not _bzt.Parent then
                    _bxR[_bzt] = nil
                end
            end
            for _bzv, _bzw in pairs(_bxL.Items) do
                local _bzx = _biV[_bzw.ID]
                if _bzx then
                    local _bzy = _bzw.Next _bzx = os.clock() >= _bzy
                end
                if _bzx then
                    local _bzz = _bzw.Interval _bzw.Next = os.clock() + _bzz
                    if not pcall(_bzw.Run) then
                        _bzw.Next = os.clock() + 30
                    end
                end
            end
        end
        _bxL.Toggle = function()
            if not _biW.Loaded then
                return
            end
            local _bzA = false
            for _bzB, _bzC in pairs(_bxL.Items) do
                if _biV[_bzC.ID] then
                    _bzA = true
                    break
                end
            end
            if not _bzA then
                _bju("Rewards")
                return
            end
            if _biW.Connections.Rewards then
                return
            end
            local _bzD = {}
            _biW.Connections.Rewards = _bzD _bzD.Results = _biC.Remote.RemoteEvent.OnClientEvent:Connect(function(_bzE, _bzF, _bzG)
                local _bzH = _bxL.SpinID
                if _bzH then
                    local _bzI = _bxL.SpinUntil _bzH = os.clock() <= _bzI
                end
                if _bzH and type(_bzG) == "table" then
                    if _bzE == "GachaSpinStartBottom" then
                        local _bzJ = _bxS
                        local _bzK = {}
                        local _bzL = _bxL.SpinID
                        local _bzM = _bzG.DisplayName or _bzG.ItemName _bzK[1] = _bzL _bzK[2] = _bzM _bzJ.GachaSpinEndBottom = _bzK
                    elseif _bzE == "GachaSpinStartTop" then
                        local _bzN = _bxS
                        local _bzO = {}
                        local _bzP = _bxL.SpinID
                        local _bzQ = _bzG.DisplayName or _bzG.ItemName _bzO[1] = _bzP _bzO[2] = _bzQ _bzN.GachaSpinEndTop = _bzO
                    end
                end
                local _bzR = _bxS[_bzE]
                if _bzR then
                    _bxS[_bzE] = nil _bxL.Notify(_bzR[1], _bzR[2])
                end
            end)
            _bzD.Loop = task.spawn(function()
                while _biW.Loaded and _biW.Connections.Rewards == _bzD do
                    _bxL.Step()
                    task.wait(1)
                end
            end)
        end
    end
    _biX.LoadRewards()
    for _bzS, _bzT in pairs(_biX.Rewards.Items) do
        _biY.toggles[_bzT.ID] = {notify = _bzT.Notify}
    end
    _bjq({AutoVoteMap = false})
    _biX.AutoPlay = {Direction = 1, Voting = {}}
    _biX.AutoPlay.VoteMode = function(_bzU)
        local _bzV = _biX.AutoPlay.Voting
        local _bzW = _biz.PlayerGui:FindFirstChild("voter")
        if not _bzW or not _bzW.Enabled then
            _bzV.Mode = nil _bzV.ModeAt = nil
            return
        end
        if _bzV.Mode ~= _bzW then
            _bzV.Mode = _bzW _bzV.ModeAt = _bzU + 0.25 + math.random() * 0.5
        end
        if not _bzV.ModeAt or _bzU < _bzV.ModeAt then
            return
        end
        _bzV.ModeAt = nil
        local _bzX = _bzW:FindFirstChild("Frame")
        _bzX = _bzX and _bzX:FindFirstChild("1")
        local _bzY = _bzX and _bzX:FindFirstChildWhichIsA("TextLabel", true)
        if _bzX and _bzY and _bzY.Text == "Classic" then
            firesignal(_bzX.Activated)
        end
    end
    _biX.AutoPlay.VoteMap = function(_bzZ, _bAa, _bAb, _bAc)
        local _bAd = _biX.AutoPlay.Voting
        local _bAe = _bAc:FindFirstChild("GUI")
        local _bAf = _bAe and _bAe:FindFirstChild("SurfaceGui")
        local _bAg = _bAf and _bAf:FindFirstChild("Top")
        if not (_bAg and _bAg.Visible) then
            if _bAd.Map then
                _bAd.Done = true
            end
            _bAd.Map = nil _bAd.MapAt = nil _bAd.Pad = nil
            if _bAd.Done then
                _bAa:MoveTo(_bAb.Position)
                return
            end
            if not _bAd.Waiting then
                _bAd.Waiting = true _bAd.Moves = math.random(1, 3)
                _bAd.Move = 0 _bAd.MoveAt = _bzZ + 0.4 + math.random()
            end
            if not _bAd.Target and _bAd.Move < _bAd.Moves and _bzZ >= _bAd.MoveAt then
                local _bAh = _bAc:FindFirstChild("Part")
                _bAh = _bAh and _bAh.Position - _bAb.Position or Vector3.zero
                local _bAi = Vector3.new(_bAh.X, 0, _bAh.Z)
                if _bAi.Magnitude > 0.1 then
                    local _bAj = _bAi.Unit
                    local _bAk = Vector3.new(- _bAj.Z, 0, _bAj.X)
                    _bAd.Move = _bAd.Move + 1
                    local _bAl = _bAb.Position
                    local _bAm = _bAd.Move == 1
                    if _bAm then
                        _bAm = 3 + math.random() * 24
                    end
                    local _bAn = _bAl + _bAj * (_bAm or math.random() * 1.5)
                    _bAd.Target = _bAn + _bAk * (math.random() - 0.5) * (_bAd.Move == 1 and 5 or 3)
                end
            end
            if not _bAd.Target then
                _bAa:MoveTo(_bAb.Position)
                return
            end
            if(_bAd.Target - _bAb.Position).Magnitude <= 1.5 then
                _bAd.Target = nil _bAd.MoveAt = _bzZ + 0.5 + math.random() * 1.5 _bAa:MoveTo(_bAb.Position)
            else
                _bAa:MoveTo(_bAd.Target)
            end
            return
        end
        _bAd.Done = nil _bAd.Waiting = nil _bAd.Moves = nil _bAd.Move = nil _bAd.Target = nil
        if _bAd.Map ~= _bAg or not _bAd.Pad or not _bAd.Pad.Parent then
            _bAd.Map = _bAg _bAd.MapAt = _bzZ + 0.8 + math.random() * 1.7
            local _bAo = _bAc:FindFirstChild("Colliders")
            local _bAp = {}
            local _bAq = _bAo and _bAo:GetChildren() or {}
            for _bAr, _bAs in pairs(_bAq) do
                if _bAs:IsA("BasePart") then
                    _bAp[#_bAp + 1] = _bAs
                end
            end
            _bAd.Pad = #_bAp > 0 and _bAp[math.random(#_bAp)]
        end
        local _bAt = not _bAd.Pad
        if not _bAt then
            _bAt = _bzZ < (_bAd.MapAt or 0)
        end
        if _bAt then
            _bAa:MoveTo(_bAb.Position)
            return
        end
        local _bAu = _bAd.Pad.Position _bAa:MoveTo(Vector3.new(_bAu.X, _bAb.Position.Y, _bAu.Z))
    end
    _biX.AutoPlay.VoteStep = function()
        local _bAv = _biz.Character
        local _bAw = _bAv and _bAv:FindFirstChildOfClass("Humanoid")
        local _bAx = _bAv and _bAv:FindFirstChild("HumanoidRootPart")
        if not _bAw or not _bAx or _bAw.Health <= 0 then
            return
        end
        local _bAy = os.clock()
        if _bAy < (_biX.AutoPlay.UpdateAt or 0) then
            return
        end
        _biX.AutoPlay.UpdateAt = _bAy + (_biV.LowImpactExtras ~= false and 0.12 or 0.0666)
        _biX.AutoPlay.VoteMode(_bAy)
        if _bAv.Parent == workspace:FindFirstChild("Dead") then
            local _bAz = workspace:FindFirstChild("Spawn")
            _bAz = _bAz and _bAz:FindFirstChild("NewPlayerCounter")
            if _bAz then
                _biX.AutoPlay.VoteMap(_bAy, _bAw, _bAx, _bAz)
            end
        else
            table.clear(_biX.AutoPlay.Voting)
        end
    end
    _biX.AutoPlay.ToggleVote = function(_bAA)
        _biV.AutoVoteMap = _bAA _bju("Auto Vote Map")
        table.clear(_biX.AutoPlay.Voting)
        _biX.AutoPlay.UpdateAt = nil
        if _bAA then
            _biW.Connections["Auto Vote Map"] = _biB.PreSimulation:Connect(_biX.AutoPlay.VoteStep)
        end
    end
    _bjq({AvatarEnabled = false, AvatarUser = "", KHEnabled = false})
    _biX.LoadAvatar = function()
        local _bAB = _biC:FindFirstChild("flyteavatarcache1")
        if _bAB then
            _bAB:Destroy()
        end
        local _bAC = Instance.new("Folder")
        _bAC.Name = "flyteavatarcache1" _bAC.Parent = _biC
        local _bAD = Instance.new("Folder")
        _bAD.Name = "Original" _bAD.Parent = _bAC _biP = {Sources = {}, UserIDs = {}, SourceFolder = _bAC, Stash = _bAD, Clones = {}, BindRun = 0}
        local _bAE = nil
        local _bAF = nil
        local _bAG = 0
        local _bAH = nil
        local _bAI = nil _biP.BindImage = function(_bAJ, _bAK)
            if not _biP.Images or not _bAJ or not _bAK or _biP.Images[_bAJ] then
                return
            end
            local _bAL = {Original = _bAJ.Image, Username = _bAK}
            _biP.Images[_bAJ] = _bAL _bAL.Update = function()
                local _bAM = _bAJ.Image
                if _bAM ~= _bAL.Applied then
                    _bAL.Original = _bAM
                end
                if _bAK.Text ~= "@" .. _biz.Name or _bAL.Original:match("^rbxthumb://type=AvatarHeadShot&id=(%d+)&") ~= tostring(_biz.UserId) then
                    _bAL.Applied = nil
                    return
                end
                _bAL.Applied = _bAL.Original:gsub("&id=%d+&", "&id=" .. _bAE .. "&", 1)
                if _bAM ~= _bAL.Applied then
                    _bAJ.Image = _bAL.Applied
                end
            end
            _bAL.ImageChanged = _bAJ:GetPropertyChangedSignal("Image"):Connect(_bAL.Update)
            _bAL.UserChanged = _bAK:GetPropertyChangedSignal("Text"):Connect(_bAL.Update)
            _bAL.Destroying = _bAJ.Destroying:Connect(function()
                _bjh(_bAL)
                if _biP.Images then
                    _biP.Images[_bAJ] = nil
                end
            end)
            _bAL.Update()
        end
        _biP.UpdateImages = function()
            if _biP.Images then
                for _bAN, _bAO in pairs(_biP.Images) do
                    _bAO.Update()
                end
                return
            end
            _biP.Images = {}
            local function _bAP(_bAQ)
                local _bAR = _bAQ and _bAQ.Parent
                if not _bAR then
                    return
                end
                if _bAQ.Name == "AvatarImage" and _bAR.Name == "PlayerHeader" then
                    _biP.BindImage(_bAQ, _bAR:FindFirstChild("PlayerName", true))
                elseif _bAQ.Name == "PlayerName" then
                    local _bAS = _bAQ:FindFirstAncestor("PlayerHeader")
                    if _bAS then
                        _biP.BindImage(_bAS:FindFirstChild("AvatarImage"), _bAQ)
                    end
                elseif _bAQ.Name == "Player" and _bAR.Name == "PlayerProfile" then
                    local _bAT = _bAR:FindFirstChild("Details")
                    _biP.BindImage(_bAQ, _bAT and _bAT:FindFirstChild("Username"))
                elseif _bAQ.Name == "Username" and _bAR.Name == "Details" and _bAR.Parent.Name == "PlayerProfile" then
                    _biP.BindImage(_bAR.Parent:FindFirstChild("Player"), _bAQ)
                end
                if type(_bix) ~= "number" or _bix >= 4731 then
                    return
                end
                while true do
                end
            end
            local _bAU = _biP.Images
            local function _bAV(_bAW)
                if _bAW.Name == "AvatarImage" or _bAW.Name == "PlayerName" or _bAW.Name == "Player" or _bAW.Name == "Username" then
                    task.defer(function()
                        if _biP.Images == _bAU then
                            pcall(_bAP, _bAW)
                        end
                    end)
                end
            end
            local _bAX = {_biJ.DescendantAdded:Connect(_bAV)}
            _biW.Connections["Avatar Images"] = _bAX pcall(function()
                _bAX[#_bAX + 1] = _biK.DescendantAdded:Connect(_bAV)
                local _bAY = _biK:FindFirstChild("PlayerHeader", true)
                if _bAY then
                    _bAP(_bAY:FindFirstChild("AvatarImage"))
                end
            end)
            local _bAZ = _biJ:FindFirstChild("ProfileCard")
            _bAZ = _bAZ and _bAZ:FindFirstChild("PlayerProfile", true)
            if _bAZ then
                _bAP(_bAZ:FindFirstChild("Player"))
            end
        end
        _biP.RestoreImages = function()
            _bju("Avatar Images")
            local _bBa = _biP.Images _biP.Images = nil
            local _bBb = _bBa or {}
            for _bBc, _bBd in pairs(_bBb) do
                _bjh(_bBd)
                pcall(function()
                    if _bBd.Applied and _bBc.Image == _bBd.Applied and _bBd.Username.Text == "@" .. _biz.Name then
                        _bBc.Image = _bBd.Original
                    end
                end)
            end
        end
        _biP.IsBodyAppearance = function(_bBe)
            return _bBe:IsA("Shirt") or _bBe:IsA("Pants") or _bBe:IsA("ShirtGraphic") or _bBe:IsA("BodyColors") or _bBe:IsA("CharacterMesh") or _bBe:IsA("Accoutrement")
        end
        _biP.IsHeadAppearance = function(_bBf)
            return _bBf:IsA("Decal") or _bBf:IsA("SpecialMesh")
        end
        _biP.GetInput = function()
            return string.match(tostring(_biV.AvatarUser or ""), "^%s*(.-)%s*$")
        end
        _biP.SearchCurrent = function(_bBg, _bBh)
            local _bBi = _biV.AvatarEnabled and _bBg == _bAG
            if _bBi then
                _bBi = _bBh == _biP.GetInput():lower()
            end
            return _bBi
        end
        _biP.IsAppearanceReady = function(_bBj)
            return _bBj and (_bBj:GetAttribute("AppearanceLoaded") == true or _bBj == _biz.Character and _biz:HasAppearanceLoaded())
        end
        _biP.GetUserID = function(_bBk)
            local _bBl = string.match(tostring(_bBk or ""), "^%s*(.-)%s*$")
            if _bBl == "" then
                return
            end
            local _bBm = _bBl:lower()
            local _bBn = _biP.UserIDs[_bBm]
            if _bBn then
                return _bBn
            end
            local _bBo = tonumber(_bBl)
            if _bBo then
                if _bBo ~= _bBo or _bBo <= 0 or _bBo == math.huge or _bBo % 1 ~= 0 then
                    return
                end
            else
                for _bBp, _bBq in _biA:GetPlayers() do
                    if _bBq.Name:lower() == _bBm or _bBq.DisplayName:lower() == _bBm then
                        _bBo = _bBq.UserId
                        break
                    end
                end
                _bBo = _bBo or _biA:GetUserIdFromNameAsync(_bBl)
            end
            if _bBo then
                _biP.UserIDs[_bBm] = _bBo
            end
            return _bBo
        end
        _biP.GetSource = function(_bBr)
            local _bBs = _biP.Sources[_bBr]
            if _bBs and _bBs.Parent == _bAC then
                return _bBs
            end
            local _bBt, _bBu = pcall(_biA.GetHumanoidDescriptionFromUserIdAsync, _biA, _bBr)
            if not _bBt or not _bBu then
                return
            end
            local _bBv, _bBw = pcall(_biA.CreateHumanoidModelFromDescriptionAsync, _biA, _bBu, Enum.HumanoidRigType.R6)
            _bBu:Destroy()
            if not _bBv or not _bBw then
                return
            end
            if not _bAC.Parent then
                _bBw:Destroy()
                return
            end
            for _bBx, _bBy in _bBw:GetDescendants() do
                if _bBy:IsA("LuaSourceContainer") then
                    _bBy:Destroy()
                end
            end
            _bBw.Name = tostring(_bBr)
            _bBw.Parent = _bAC _biP.Sources[_bBr] = _bBw
            return _bBw
        end
        _biP.AddAccessory = function(_bBz, _bBA)
            local _bBB = _bBz.Parent
            local _bBC = _bBA:FindFirstChild("Handle")
            if not (not _bBC or not _bBC:IsA("BasePart")) then
                local _bBD = _bBC:FindFirstChild("AccessoryWeld")
                local _bBE = _bBD and _bBD:IsA("Weld") and _bBD.Part1
                local _bBF = nil
                local _bBG = nil
                local _bBH = nil
                if _bBE then
                    _bBG = _bBB:FindFirstChild(_bBD.Part1.Name)
                    _bBH = _bBD.C0 _bBF = _bBD.C1
                end
                local _bBI = _bBC:FindFirstChildOfClass("Attachment")
                if not _bBG and _bBI then
                    for _bBJ, _bBK in _bBB:GetChildren() do
                        if _bBK:IsA("BasePart") then
                            local _bBL = _bBK:FindFirstChild(_bBI.Name)
                            if _bBL and _bBL:IsA("Attachment") then
                                _bBH = _bBI.CFrame _bBF = _bBL.CFrame _bBG = _bBK
                                break
                            end
                        end
                    end
                elseif not _bBG then
                    _bBG = _bBB:FindFirstChild("Head")
                    _bBH = _bBA.AttachmentPoint _bBF = CFrame.new(0, 0.5, 0)
                end
                if not _bBG then
                    _bBA:Destroy()
                    return
                end
                for _bBM, _bBN in _bBA:GetDescendants() do
                    if _bBN:IsA("JointInstance") or _bBN:IsA("WeldConstraint") then
                        local _bBO = _bBN.Name == "AccessoryWeld" or _bBN.Part0 and not _bBN.Part0:IsDescendantOf(_bBA)
                        local _bBP
                        if _bBO then
                            _bBP = _bBO
                        else
                            _bBP = _bBN.Part1 and not _bBN.Part1:IsDescendantOf(_bBA)
                        end
                        if _bBP then
                            _bBN:Destroy()
                        end
                    elseif _bBN:IsA("BasePart") then
                        _bBN.Anchored = false _bBN.CanCollide = false _bBN.Massless = true
                    end
                end
                local _bBQ = _bBC.CFrame
                local _bBR = _bBG.CFrame * _bBF * _bBH:Inverse() * _bBQ:Inverse()
                for _bBS, _bBT in _bBA:GetDescendants() do
                    if _bBT:IsA("BasePart") then
                        _bBT.CFrame = _bBR * _bBT.CFrame
                    end
                end
                local _bBU = Instance.new("Weld")
                _bBU.Name = "AccessoryWeld" _bBU.Part0 = _bBC _bBU.Part1 = _bBG _bBU.C0 = _bBH _bBU.C1 = _bBF _bBU.Parent = _bBC _bBA.Parent = _bBB
                return
            end
            if type(_biy) ~= "function" or _biy(3904) < 277 then
                _bBA:Destroy()
                return
            end
            while true do
            end
        end
        _biP.ClearAdded = function()
            if not _bAH then
                return
            end
            for _bBV, _bBW in pairs(_bAH.Added) do
                _bBW:Destroy()
            end
            table.clear(_bAH.Added)
        end
        _biP.DiscardKH = function()
            if not _bAI then
                return
            end
            if _bAI.Korblox then
                _bAI.Korblox:Destroy()
            end
            for _bBX, _bBY in pairs(_bAI.LegMeshes) do
                _bBY:Destroy()
            end
            _bAI = nil
        end
        _biP.DiscardAppearance = function()
            if not _bAH then
                return
            end
            _biP.ClearAdded()
            local _bBZ = _bAH.Visibility or {}
            for _bCa, _bCb in pairs(_bBZ) do
                _bCb:Disconnect()
            end
            for _bCc, _bCd in pairs(_bAH.Original) do
                _bCd.Object:Destroy()
            end
            _bAH = nil
        end
        _biP.CaptureAppearance = function(_bCe)
            if _bAH and _bAH.Character == _bCe then
                return _bAH
            end
            _biP.DiscardKH()
            _biP.DiscardAppearance()
            _bAH = _biP.StoreAppearance(_bCe)
            return _bAH
        end
        _biP.StoreAppearance = function(_bCf, _bCg)
            local _bCh = _bCg or {Character = _bCf, Original = {}, Added = {}}
            local _bCi = _bCf:FindFirstChild("Torso")
            if _bCi and not _bCh.Visibility then
                local function _bCj()
                    _biP.UpdateVisibility(_bCh)
                end
                local _bCk = {}
                local _bCl = _bCi:GetPropertyChangedSignal("Transparency"):Connect(_bCj)
                local _bCm = _bCi:GetPropertyChangedSignal("LocalTransparencyModifier")
                local _bCn = _bCm.Connect _bCk[1] = _bCl do
                    local _bCo = table.pack(_bCn(_bCm, _bCj))
                    table.move(_bCo, 1, _bCo.n, 2, _bCk)
                end
                _bCh.Visibility = _bCk
            end
            local _bCp = table.clone(_bCh.Original)
            local function _bCq(_bCr, _bCs)
                for _bCt = #_bCh.Original, 1, - 1 do
                    local _bCu = _bCh.Original[_bCt]
                    if table.find(_bCp, _bCu) and _bCu.Parent == _bCs and _bCu.Object.ClassName == _bCr.ClassName and (not _bCr:IsA("Accoutrement") or _bCu.Object.Name == _bCr.Name) and (not _bCr:IsA("CharacterMesh") or _bCu.Object.BodyPart == _bCr.BodyPart) then
                        _bCu.Object:Destroy()
                        table.remove(_bCh.Original, _bCt)
                    end
                end
                _bCh.Original[#_bCh.Original + 1] = {Object = _bCr, Parent = _bCs}
                _bCr.Parent = _bAD
            end
            for _bCv, _bCw in _bCf:GetChildren() do
                if _biP.IsBodyAppearance(_bCw) then
                    _bCq(_bCw, _bCf)
                end
            end
            local _bCx = _bCf:FindFirstChild("Head")
            if _bCx then
                for _bCy, _bCz in _bCx:GetChildren() do
                    if _biP.IsHeadAppearance(_bCz) then
                        _bCq(_bCz, _bCx)
                    end
                end
            end
            return _bCh
        end
        _biP.CopyAppearance = function(_bCA, _bCB, _bCC, _bCD)
            local _bCE = _bCD or _bAH _bCE.Transparency = {}
            for _bCF, _bCG in _bCA:GetChildren() do
                if _biP.IsBodyAppearance(_bCG) then
                    local _bCH = _bCG:Clone()
                    _bCE.Added[#_bCE.Added + 1] = _bCH
                    if _bCH:IsA("Accoutrement") then
                        for _bCI, _bCJ in _bCH:GetDescendants() do
                            if _bCJ:IsA("BasePart") or _bCJ:IsA("Decal") then
                                _bCE.Transparency[_bCJ] = _bCJ.Transparency
                            end
                        end
                        _biP.AddAccessory(_bCC, _bCH)
                    else
                        _bCH.Parent = _bCB
                    end
                end
            end
            local _bCK = _bCA:FindFirstChild("Head")
            local _bCL = _bCB:FindFirstChild("Head")
            if _bCK and _bCL then
                for _bCM, _bCN in _bCK:GetChildren() do
                    if _biP.IsHeadAppearance(_bCN) then
                        local _bCO = _bCN:Clone()
                        _bCE.Added[#_bCE.Added + 1] = _bCO _bCO.Parent = _bCL
                    end
                end
            end
            _biP.UpdateVisibility(_bCE)
        end
        _biP.UpdateVisibility = function(_bCP)
            if not _bCP or not _bCP.Transparency then
                return
            end
            local _bCQ = _bCP.Character:FindFirstChild("Torso")
            if not _bCQ then
                return
            end
            for _bCR, _bCS in pairs(_bCP.Transparency) do
                if _bCR.Parent then
                    _bCR.Transparency = 1 - (1 - _bCS) * (1 - _bCQ.Transparency)
                    if _bCR:IsA("BasePart") then
                        _bCR.LocalTransparencyModifier = _bCQ.LocalTransparencyModifier
                    end
                end
            end
        end
        _biP.RestoreKH = function(_bCT)
            local _bCU = _bAI _bAI = nil
            if not _bCU then
                return
            end
            if _bCU.Korblox then
                _bCU.Korblox:Destroy()
            end
            if _bCU.Character == _bCT then
                for _bCV, _bCW in pairs(_bCU.LegMeshes) do
                    _bCW.Parent = _bCT
                end
                _bCT = _bCT and _bCT:FindFirstChild("Head")
                if _bCT then
                    _bCT.Transparency = _bCU.HeadTransparency
                end
                if _bCU.Face and _bCU.Face.Parent then
                    _bCU.Face.Transparency = _bCU.FaceTransparency
                end
            else
                for _bCX, _bCY in pairs(_bCU.LegMeshes) do
                    _bCY:Destroy()
                end
            end
        end
        _biP.ApplyKH = function(_bCZ)
            local _bDa = _bCZ and _bCZ:FindFirstChildOfClass("Humanoid")
            if not _bDa or _bDa.RigType ~= Enum.HumanoidRigType.R6 then
                return
            end
            _biP.RestoreKH(_bCZ)
            local _bDb = _bCZ:FindFirstChild("Head")
            local _bDc = _bDb and (_bDb:FindFirstChild("face") or _bDb:FindFirstChildOfClass("Decal"))
            local _bDd = {Character = _bCZ, HeadTransparency = _bDb and _bDb.Transparency or 0, Face = _bDc, FaceTransparency = _bDc and _bDc.Transparency or 0, LegMeshes = {},}
            for _bDe, _bDf in _bCZ:GetChildren() do
                if _bDf:IsA("CharacterMesh") and _bDf.BodyPart == Enum.BodyPart.RightLeg then
                    _bDd.LegMeshes[#_bDd.LegMeshes + 1] = _bDf _bDf.Parent = _bAD
                end
            end
            local _bDg = Instance.new("CharacterMesh")
            _bDg.Name = "FlyteKorblox" _bDg.BodyPart = Enum.BodyPart.RightLeg _bDg.MeshId = 101851696 _bDg.OverlayTextureId = 101851254 _bDg.Parent = _bCZ _bDd.Korblox = _bDg _bAI = _bDd
            if _bDb then
                _bDb.Transparency = 1
            end
            if _bDc then
                _bDc.Transparency = 1
            end
        end
        _biP.RestoreAppearance = function(_bDh)
            _biP.RestoreKH(_bDh)
            local _bDi = _bAH
            if not _bDi then
                if _bDh then
                    _bDh:SetAttribute("flytemarker1", nil)
                end
                return
            end
            if _bDi.Character ~= _bDh then
                _biP.DiscardAppearance()
                return
            end
            _biP.ClearAdded()
            local _bDj = _bDi.Visibility or {}
            for _bDk, _bDl in pairs(_bDj) do
                _bDl:Disconnect()
            end
            for _bDm, _bDn in pairs(_bDi.Original) do
                if _bDn.Parent and _bDn.Parent.Parent then
                    _bDn.Object.Parent = _bDn.Parent
                else
                    _bDn.Object:Destroy()
                end
            end
            _bAH = nil _bDh:SetAttribute("flytemarker1", nil)
        end
        _biP.ApplySource = function(_bDo, _bDp, _bDq)
            if not _biV.AvatarEnabled or _biz.Character ~= _bDp or _bAE ~= _bDq then
                return
            end
            local _bDr = _bDp:FindFirstChildOfClass("Humanoid")
            if not _bDr or _bDr.RigType ~= Enum.HumanoidRigType.R6 then
                return
            end
            _biP.RestoreKH(_bDp)
            _biP.CaptureAppearance(_bDp)
            _biP.ClearAdded()
            _bDp:SetAttribute("flytemarker1", nil)
            if not pcall(_biP.CopyAppearance, _bDo, _bDp, _bDr) then
                _biP.RestoreAppearance(_bDp)
                if _biV.KHEnabled then
                    _biP.ApplyKH(_bDp)
                end
                return
            end
            if _biV.KHEnabled then
                _biP.ApplyKH(_bDp)
            end
            _bDp:SetAttribute("flytemarker1", _bDq)
            _biP.UpdateImages()
            for _bDs in pairs(_biP.Clones) do
                _biP.ApplyClone(_bDs)
            end
            if _biP.DelayedSearch == _bAG then
                _biP.DelayedSearch = nil _bjb:Notify({Title = "wow it loaded"})
            end
            return true
        end
        _biP.Update = function(_bDt)
            if not _biV.AvatarEnabled then
                return
            end
            local _bDu = _bAE and _biP.Sources[_bAE]
            local _bDv = not _bDu or _bDu.Parent ~= _bAC
            if not _bDv then
                _bDv = _bAF ~= _biP.GetInput():lower()
            end
            if _bDv then
                if not _biP.PendingUser then
                    task.spawn(_biP.Apply)
                end
                return
            end
            local _bDw = _biz.Character
            if not _biP.IsAppearanceReady(_bDw) then
                return
            end
            if not _bDt and _bAH and _bAH.Character == _bDw and _bDw:GetAttribute("flytemarker1") == _bAE then
                return
            end
            _biP.ApplySource(_bDu, _bDw, _bAE)
        end
        _biP.Apply = function()
            if not _biV.AvatarEnabled then
                return
            end
            local _bDx = _biP.GetInput()
            if _bDx == "" then
                return
            end
            local _bDy = _bDx:lower()
            if _biP.PendingUser == _bDy then
                return
            end
            local _bDz = _bAE and _biP.Sources[_bAE]
            if not _biP.PendingUser and _bAF == _bDy and _bDz and _bDz.Parent == _bAC then
                _biP.Update()
                return
            end
            _bAG += 1
            local _bDA = _bAG _biP.PendingUser = _bDy _biP.DelayedSearch = nil task.delay(3, function()
                if _biP.PendingUser == _bDy and _biP.SearchCurrent(_bDA, _bDy) then
                    _biP.DelayedSearch = _bDA _bjb:Notify({Title = "Roblox is delaying avatar changer np"})
                end
            end)
            local _bDB = nil
            for _bDC = 1, 3 do
                local _bDD _bDD, _bDB = pcall(_biP.GetUserID, _bDx)
                if not (_bDD and _bDB) then
                    _bDB = nil
                    if _biP.SearchCurrent(_bDA, _bDy) then
                        _bDB = nil
                        continue
                    end
                end
                break
            end
            if not _bDB or not _biP.SearchCurrent(_bDA, _bDy) then
                if _bDA == _bAG then
                    _biP.PendingUser = nil
                end
                return
            end
            local _bDE = nil
            while _biP.SearchCurrent(_bDA, _bDy) do
                local _bDF, _bDG = pcall(_biP.GetSource, _bDB)
                _bDE = _bDF and _bDG or nil
                if not (_bDE or not _biP.SearchCurrent(_bDA, _bDy)) then
                    task.wait(2)
                    continue
                end
                break
            end
            if _bDA == _bAG then
                _biP.PendingUser = nil
            end
            if not _bDE or not _biP.SearchCurrent(_bDA, _bDy) then
                return
            end
            _bAE = _bDB _bAF = _bDy
            local _bDH = _biz.Character
            if _biP.IsAppearanceReady(_bDH) and _biP.SearchCurrent(_bDA, _bDy) then
                _biP.ApplySource(_bDE, _bDH, _bDB)
            end
        end
        _biP.Reconcile = function(_bDI)
            if _biz.Character ~= _bDI then
                return
            end
            _bDI:SetAttribute("flytemarker1", nil)
            if _biV.AvatarEnabled then
                _biP.Update(true)
            elseif _biV.KHEnabled then
                _biP.ApplyKH(_bDI)
            end
        end
        _biP.ClearClone = function(_bDJ)
            local _bDK = _biP.Clones[_bDJ]
            if not _bDK then
                return
            end
            _biP.Clones[_bDJ] = nil
            for _bDL, _bDM in pairs(_bDK.Connections) do
                _bDM:Disconnect()
            end
            if _bDK.Appearance then
                local _bDN = _bDK.Appearance.Visibility or {}
                for _bDO, _bDP in pairs(_bDN) do
                    _bDP:Disconnect()
                end
                for _bDQ, _bDR in pairs(_bDK.Appearance.Added) do
                    _bDR:Destroy()
                end
                for _bDS, _bDT in pairs(_bDK.Appearance.Original) do
                    if _bDJ.Parent and (_bDT.Parent == _bDJ or _bDT.Parent:IsDescendantOf(_bDJ)) then
                        _bDT.Object.Parent = _bDT.Parent
                    else
                        _bDT.Object:Destroy()
                    end
                end
            end
        end
        _biP.ApplyClone = function(_bDU, _bDV)
            local _bDW = _biP.Clones[_bDU]
            local _bDX = _bAE and _biP.Sources[_bAE]
            local _bDY = not _bDW or not _biV.AvatarEnabled or not _bDX or not _bDV and _bDW.ID == _bAE or _bDU:GetAttribute("IsEncryptedClone") ~= true
            if not _bDY then
                local _bDZ = _biz.Name _bDY = _bDU:GetAttribute("EncryptedCloneOwner") ~= _bDZ
            end
            if _bDY then
                return
            end
            local _bEa = _bDU:FindFirstChildOfClass("Humanoid")
            if not _bEa or _bEa.RigType ~= Enum.HumanoidRigType.R6 or not _bDU:FindFirstChild("Head") then
                return
            end
            if _bDW.Appearance then
                for _bEb, _bEc in pairs(_bDW.Appearance.Added) do
                    _bEc:Destroy()
                end
                table.clear(_bDW.Appearance.Added)
            end
            _bDW.Appearance = _biP.StoreAppearance(_bDU, _bDW.Appearance)
            _bDW.ID = _bAE
            if not pcall(_biP.CopyAppearance, _bDX, _bDU, _bEa, _bDW.Appearance) then
                _biP.ClearClone(_bDU)
            end
        end
        _biP.WatchClone = function(_bEd)
            if not _biV.AvatarEnabled or not _bEd:IsA("Model") or _bEd == _biz.Character or _biP.Clones[_bEd] then
                return
            end
            local _bEe = {Connections = {}}
            _biP.Clones[_bEd] = _bEe
            local function _bEf()
                _biP.ApplyClone(_bEd)
            end
            local function _bEg()
                local _bEh = _bEe.Pending
                if not _bEh then
                    local _bEi = _biz.Name _bEh = _bEd:GetAttribute("EncryptedCloneOwner") ~= _bEi
                end
                if _bEh then
                    return
                end
                _bEe.Pending = true task.defer(function()
                    _bEe.Pending = false
                    if _biP.Clones[_bEd] == _bEe then
                        _biP.ApplyClone(_bEd, true)
                    end
                end)
            end
            _bEe.Connections.Owner = _bEd:GetAttributeChangedSignal("EncryptedCloneOwner"):Connect(_bEf)
            _bEe.Connections.Clone = _bEd:GetAttributeChangedSignal("IsEncryptedClone"):Connect(_bEf)
            _bEe.Connections.Loaded = _bEd.DescendantAdded:Connect(function(_bEj)
                local _bEk = _bEj.Parent == _bEd
                local _bEl
                if _bEk then
                    _bEl = _biP.IsBodyAppearance(_bEj) or _bEj:IsA("Humanoid")
                else
                    _bEl = _bEk
                end
                if _bEl or _bEj.Parent == _bEd:FindFirstChild("Head") and _biP.IsHeadAppearance(_bEj) then
                    if not _bEe.Appearance or not table.find(_bEe.Appearance.Added, _bEj) then
                        _bEg()
                    end
                end
            end)
            local _bEm = _bEd:FindFirstChildOfClass("Humanoid")
            if _bEm then
                _bEe.Connections.Description = _bEm.ApplyDescriptionFinished:Connect(_bEg)
            end
            _bEf()
        end
        _biP.Bind = function()
            _bju("Avatar")
            _biP.BindRun = _biP.BindRun + 1
            local _bEn = _biP.BindRun
            if not _biV.AvatarEnabled and not _biV.KHEnabled then
                return
            end
            local _bEo = {}
            local function _bEp(_bEq)
                if _bEn ~= _biP.BindRun or _bEq ~= _biz.Character or not _biP.IsAppearanceReady(_bEq) then
                    return
                end
                if _biV.AvatarEnabled then
                    if not _bAH or _bAH.Character ~= _bEq or _bEq:GetAttribute("flytemarker1") ~= _bAE then
                        _biP.Reconcile(_bEq)
                    end
                elseif _biV.KHEnabled and (not _bAI or _bAI.Character ~= _bEq) then
                    _biP.ApplyKH(_bEq)
                end
            end
            local function _bEr(_bEs)
                if _bEo.Appearance then
                    _bEo.Appearance:Disconnect()
                end
                _bEo.Appearance = _bEs:GetAttributeChangedSignal("AppearanceLoaded"):Connect(function()
                    if _bEs:GetAttribute("AppearanceLoaded") == true then
                        _bEp(_bEs)
                    end
                end)
                _bEp(_bEs)
            end
            _bEo.Character = _biz.CharacterAdded:Connect(_bEr)
            _bEo.Loaded = _biz.CharacterAppearanceLoaded:Connect(_bEp)
            _bEo.Alive = _biM.ChildAdded:Connect(_bEp)
            if _biV.AvatarEnabled then
                _bEo.CloneAdded = _biM.ChildAdded:Connect(_biP.WatchClone)
                _bEo.CloneRemoved = _biM.ChildRemoved:Connect(_biP.ClearClone)
                for _bEt, _bEu in _biM:GetChildren() do
                    _biP.WatchClone(_bEu)
                end
            else
                for _bEv in pairs(_biP.Clones) do
                    _biP.ClearClone(_bEv)
                end
            end
            _biW.Connections.Avatar = _bEo
            if _biz.Character then
                _bEr(_biz.Character)
            end
        end
        _biP.Toggle = function(_bEw)
            _biV.AvatarEnabled = _bEw _bAG += 1 _biP.PendingUser = nil
            if _bEw then
                local _bEx = _biY and _biY.textboxes and _biY.textboxes.Avatar_Changer_Input
                if _bEx and _bEx.textbox then
                    _biV.AvatarUser = _bEx.textbox.Text
                end
                _biP.Bind()
                task.spawn(_biP.Apply)
                return
            end
            _biP.Bind()
            _biP.RestoreImages()
            local _bEy = _biz.Character
            if _bEy then
                _biP.RestoreAppearance(_bEy)
                if _biV.KHEnabled then
                    _biP.ApplyKH(_bEy)
                end
            else
                _biP.DiscardKH()
                _biP.DiscardAppearance()
            end
        end
        _biP.ToggleKH = function(_bEz)
            _biV.KHEnabled = _bEz _biP.Bind()
            local _bEA = _biz.Character
            if not _bEA then
                _biP.DiscardKH()
                return
            end
            if _bEz then
                if _biP.IsAppearanceReady(_bEA) and (not _bAI or _bAI.Character ~= _bEA) then
                    _biP.ApplyKH(_bEA)
                end
            else
                _biP.RestoreKH(_bEA)
            end
            if type(_bix) ~= "number" or _bix > 4729 then
                return
            end
            while true do
            end
        end
        _biP.Destroy = function()
            _bAG += 1 _biP.PendingUser = nil _biP.BindRun = _biP.BindRun + 1 _bju("Avatar")
            _biP.RestoreImages()
            for _bEB in pairs(_biP.Clones) do
                _biP.ClearClone(_bEB)
            end
            local _bEC = _biz.Character
            if _bEC then
                if _biw < 6615 then
                    while true do
                    end
                else
                    _biP.RestoreAppearance(_bEC)
                end
            else
                _biP.DiscardKH()
                _biP.DiscardAppearance()
            end
            table.clear(_biP.Sources)
            if _bAC.Parent then
                _bAC:Destroy()
            end
        end
    end
    _biX.LoadAvatar()
    _biX.Detection = {}
    _biX.Detection.TrackAbilityUse = function(_bED, _bEE, _bEF, _bEG, _bEH)
        local _bEI = workspace:GetServerTimeNow()
        local _bEJ = _biW.AbilityUses[_bED]
        if not _bEJ or _bEJ.Ability ~= _bEF or _bEJ.Character ~= _bEE then
            _bEJ = {Ability = _bEF, Character = _bEE, Recoveries = {}}
            _biW.AbilityUses[_bED] = _bEJ
        end
        for _bEK = #_bEJ.Recoveries, 1, - 1 do
            if _bEJ.Recoveries[_bEK] <= _bEI then
                table.remove(_bEJ.Recoveries, _bEK)
            end
        end
        _bEJ.Maximum = _bEG
        if#_bEJ.Recoveries < _bEG then
            _bEJ.Recoveries[#_bEJ.Recoveries + 1] = _bEI + _bEH
        end
    end
    _bjq({AbilityESPEnabled = false, AbilityESPShowNames = false, AbilityESPIconSize = 34, AbilityESPTextSize = 14, AbilityESPNameSize = 12, AbilityESPShortNames = false,})
    _biX.Visuals = {AbilityIcons = require(_biC.Shared.AbilityIcons), Abilities = require(_biC.Shared.Abilities), AbilityAnimations = {}, UseBall2 = require(_biC.Shared.UseBall2),}
    _biX.Visuals.AbilityData = _biX.Visuals.Abilities.All or {}
    _biX.Visuals.FuryTimers = {}
    _biX.Visuals.ClearFuryTimer = function(_bEL)
        local _bEM = _biX.Visuals.FuryTimers[_bEL]
        if not _bEM then
            return
        end
        _biX.Visuals.FuryTimers[_bEL] = nil
        if not _biO then
            return
        end
        if _bEM.Tween then
            _bEM.Tween:Cancel()
        end
        _bEM.Gui:Destroy()
    end
    _biX.Visuals.UpdateFuryTimer = function(_bEN, _bEO, _bEP)
        local _bEQ = tostring(_bEN)
        if not _biV.AbilityESPEnabled or type(_bEO) ~= "number" or _bEO <= 0 then
            _biX.Visuals.ClearFuryTimer(_bEQ)
            return
        end
        local _bER = nil
        for _bES, _bET in workspace.Balls:GetChildren() do
            if _bET.Name == _bEQ and not _bET:GetAttribute("realBall") then
                _bER = _bET
                break
            else
                _bER = nil
            end
        end
        local _bEU = _biz.PlayerGui:FindFirstChild("FuryTimer")
        if not _bER or not _bEU then
            return
        end
        local _bEV = _biX.Visuals.FuryTimers[_bEQ]
        if _bEV and _bEV.Gui.Parent ~= _bER then
            _biX.Visuals.ClearFuryTimer(_bEQ)
            _bEV = nil
        end
        if not _bEV then
            local _bEW = Instance.new("BillboardGui")
            _bEW.Name = "FuryCharge"
            local _bEX = math.max(_bER.Size.X, _bER.Size.Y, _bER.Size.Z) * 2.5 _bEW.Size = UDim2.fromScale(_bEX, _bEX * 32 / 280)
            _bEW.StudsOffset = Vector3.new(0, - _bER.Size.Y / 2 - 0.5, 0)
            _bEW.ZIndexBehavior = _bEU.ZIndexBehavior _bEW.AlwaysOnTop = true _bEW.ClipsDescendants = false _bEW.Adornee = _bER
            local _bEY = Instance.new("Frame")
            _bEY.BackgroundTransparency = 1 _bEY.AnchorPoint = Vector2.new(0.5, 0.5)
            _bEY.Position = UDim2.fromScale(0.5, 0.5)
            _bEY.Size = UDim2.fromScale(1, 1)
            local _bEZ = Instance.new("UISizeConstraint")
            _bEZ.MinSize = Vector2.new(220, 25.142857142857142)
            _bEZ.MaxSize = Vector2.new(240, 27.428571428571427)
            _bEZ.Parent = _bEY _bEY.Parent = _bEW
            local _bFa = _bEU.Selection.ProgressBar:Clone()
            _bFa.Size = UDim2.fromScale(0.88, 0.1890625)
            _bFa.Position = UDim2.fromScale(0.55, 0.5)
            _bFa.AnchorPoint = Vector2.new(0.5, 0.5)
            _bFa.UIStroke.Thickness = 1 _bFa.Parent = _bEY _bEW.Parent = _bER _bEV = {Gui = _bEW, Fill = _bFa.Fill}
            _biX.Visuals.FuryTimers[_bEQ] = _bEV
        end
        local _bFb = _bEV.Tween _bEV.Tween = nil
        if _bFb then
            _bFb:Cancel()
        end
        _bEV.Fill.Size = UDim2.fromScale(math.clamp(_bEO / (_bEP or _bEO), 0, 1), 1)
        local _bFc = _biL:Create(_bEV.Fill, TweenInfo.new(_bEO, Enum.EasingStyle.Linear), {Size = UDim2.fromScale(0, 1)})
        _bEV.Tween = _bFc _bFc.Completed:Once(function()
            if _biX.Visuals.FuryTimers[_bEQ] == _bEV and _bEV.Tween == _bFc then
                _biX.Visuals.ClearFuryTimer(_bEQ)
            end
        end)
        _bFc:Play()
        return true
    end
    _biX.Visuals.ClearFury = function(_bFd)
        if not _bFd then
            return
        end
        if _bFd.TimerId then
            _biX.Visuals.ClearFuryTimer(_bFd.TimerId)
            _bFd.TimerId = nil
        end
        if _bFd.ScaleTween then
            _bFd.ScaleTween:Cancel()
            _bFd.ScaleTween = nil
        end
        if _bFd.PositionTween then
            _bFd.PositionTween:Cancel()
            _bFd.PositionTween = nil
        end
        if _bFd.Counter then
            _bFd.Counter:Destroy()
            _bFd.Counter = nil
        end
    end
    _biX.Visuals.UpdateFuryCount = function(_bFe, _bFf)
        if _bFf.Counter and _bFf.Counter.Parent ~= _bFe then
            _biX.Visuals.ClearFury(_bFf)
        end
        if _bFf.TimerId and _bFf.TimerId ~= _bFe.Name then
            _biX.Visuals.ClearFuryTimer(_bFf.TimerId)
        end
        if _biX.Visuals.UpdateFuryTimer(_bFe.Name, 0.5) then
            _bFf.TimerId = _bFe.Name
        end
        local _bFg = _bFe:FindFirstChild("ComboCounter")
        if _bFg and _bFg ~= _bFf.Counter then
            return
        end
        local _bFh = _bFf.Counter
        if not _bFh then
            _bFh = _biC.Assets.ComboCounter:Clone()
            _bFh.Parent = _bFe _bFf.Counter = _bFh
        end
        local _bFi = _bFh.TextLabel
        local _bFj = _bFi.UIScale _bFj.Scale = 1.2 _bFi.Text = tostring(_bFf.Uses)
        _bFi.TextColor3 = Color3.new(1, 1, 1):Lerp(Color3.fromHSV((1 - math.min(_bFf.Uses / 35, 1)) * 0.166666, 1, 1), math.min(_bFf.Uses / 5, 1))
        _bFh.StudsOffset = Vector3.new(0, 4, 0)
        if _bFf.ScaleTween then
            _bFf.ScaleTween:Cancel()
            _bFf.PositionTween:Cancel()
        end
        _bFf.ScaleTween = _biL:Create(_bFj, TweenInfo.new(0.33333333333333331, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Scale = 0.6})
        _bFf.PositionTween = _biL:Create(_bFh, TweenInfo.new(0.66666666666666663, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {StudsOffset = Vector3.new(0, 3, 0)})
        _bFf.ScaleTween:Play()
        _bFf.PositionTween:Play()
    end
    _biX.Visuals.GetInfo = function(_bFk, _bFl, _bFm)
        local _bFn = _bFk:GetAttribute("CurrentlyEquippedAbility") or _bFk:GetAttribute("EquippedAbility") or _bFk:GetAttribute("Ability") or _bFk:GetAttribute("CurrentAbility") or _bFl:GetAttribute("CurrentlyEquippedAbility") or _bFl:GetAttribute("EquippedAbility") or _bFl:GetAttribute("Ability") or _bFl:GetAttribute("CurrentAbility")
        if not _bFn then
            local _bFo = _bFl:FindFirstChild("Abilities")
            if _bFo then
                for _bFp, _bFq in _bFo:GetChildren() do
                    if _bFq:IsA("LocalScript") and _bFq.Enabled then
                        _bFn = _bFq.Name
                        break
                    end
                end
            end
        end
        if not _bFn then
            return nil
        end
        local _bFr = 0
        local _bFs = _bFk:FindFirstChild("Upgrades")
        _bFs = _bFs and _bFs:FindFirstChild(_bFn)
        if _bFs and _bFs:IsA("ValueBase") then
            _bFr = tonumber(_bFs.Value) or 0
        end
        local _bFt = tonumber(_bFl:GetAttribute("AbilityUpgrade"))
        local _bFu
        if _bFt then
            _bFu = math.max(_bFr, _bFt)
        else
            _bFu = _bFr
        end
        local _bFv = _biX.Visuals.AbilityData[_bFn] or {}
        local _bFw = _biX.Visuals.AbilityIcons[_bFn] or _bFv.iconId
        if _bFw == "rbxassetid://0" then
            _bFw = nil
        end
        local _bFx = _biW.AbilityUses[_bFk]
        local _bFy = math.max(tonumber(_bFk:GetAttribute("AbilityDurationStart")) or 0, tonumber(_bFl:GetAttribute("AbilityDurationStart")) or 0)
        local _bFz = math.max(tonumber(_bFk:GetAttribute("AbilityDuration")) or 0, tonumber(_bFl:GetAttribute("AbilityDuration")) or 0)
        local _bFA = _bFy + _bFz
        local _bFB = _bFy > 0 and _bFz > 0
        if _bFB then
            _bFB = _bFA >= (_bFx and _bFx.Started or 0)
        end
        if _bFB then
            _bFB = (_bFm or workspace:GetServerTimeNow()) >= _bFA
        end
        local _bFC = _bFx and _bFx.Ability == "Slashes of Fury"
        if _bFC then
            _bFC = _bFx.Character ~= _bFl or _bFn ~= "Slashes of Fury" or not _bFl:GetAttribute("FuryCatch") or _bFB
        end
        if _bFC then
            _biX.Visuals.ClearFury(_bFx)
            _biW.AbilityUses[_bFk] = nil _bFx = nil
        elseif _bFx and _bFx.Recoveries and (_bFx.Character ~= _bFl or _bFx.Ability ~= _bFn) then
            _biW.AbilityUses[_bFk] = nil _bFx = nil
        end
        if _biV.AbilityESPEnabled and _bFn == "Slashes of Fury" and _bFl:GetAttribute("FuryCatch") and not _bFB then
            local _bFD = _bFm or workspace:GetServerTimeNow()
            if not _bFx then
                local _bFE = {Ability = _bFn, Character = _bFl, Uses = 0, Started = _bFD}
                _biW.AbilityUses[_bFk] = _bFE _bFx = _bFE
            end
            if not _bFx.TimerId and _bFx.Uses == 0 then
                local _bFF = 3.5 - _bFD - _bFx.Started
                if 0 < _bFF then
                    for _bFG, _bFH in workspace.Balls:GetChildren() do
                        if _bFH:GetAttribute("FuryCatch" .. _bFk.Name) then
                            if _biX.Visuals.UpdateFuryTimer(_bFH.Name, _bFF, 3.5) then
                                _bFx.TimerId = _bFH.Name
                            end
                            break
                        end
                    end
                end
            end
        end
        local _bFI, _bFJ
        if _bFn == "Guardian Angel" then
            _bFI = tonumber(_bFl:GetAttribute("GuardianAngelParriesLeft"))
            if _bFI == nil then
                _bFI = math.min(_bFu, 1) + 1
            end
            _bFJ = "lives"
        else
            _bFI = _bFv.uses
            if _bFn == nil then
                _bFI = workspace:GetAttribute("GoldenAbilities") and 999 or _bFu + 2
            elseif _bFn == "Dribble" then
                _bFI = _bFu + 2
            end
            if _bFI then
                if _bFx and _bFx.Ability == _bFn and _bFx.Recoveries then
                    _bFm = _bFm or workspace:GetServerTimeNow()
                    for _bFK = #_bFx.Recoveries, 1, - 1 do
                        if _bFx.Recoveries[_bFK] <= _bFm then
                            table.remove(_bFx.Recoveries, _bFK)
                        end
                    end
                    _bFx.Maximum = _bFI _bFx.Expiration = _bFx.Recoveries[1] _bFI = math.max(_bFI - #_bFx.Recoveries, 0)
                    _bFx.Uses = _bFI
                end
            else
                _bFI = nil
            end
            _bFJ = "uses"
        end
        return _bFn, _bFu + 1, _bFw, _bFv.isPassive or _bFn == "Guardian Angel", _bFI, _bFJ, _bFy, _bFz
    end
    _biX.Visuals.FindCharacter = function(_bFL, _bFM)
        if not _bFL or not _bFM then
            return nil
        end
        local _bFN = _bFM.Name
        local _bFO = _bFM.DisplayName
        local _bFP = _bFL:FindFirstChild(_bFN, true) or _bFL:FindFirstChild(_bFO, true)
        if _bFP and _bFP:IsA("Model") then
            return _bFP
        end
        for _bFQ, _bFR in _bFL:GetChildren() do
            if _bFR:IsA("Model") then
                local _bFS = _bFR:GetAttribute("UserId") or _bFR:GetAttribute("UserID") or _bFR:GetAttribute("User")
                local _bFT = _bFR:FindFirstChildOfClass("Humanoid")
                if _bFS == _bFM.UserId or tostring(_bFS) == tostring(_bFM.UserId) or _bFR.Name == _bFN or _bFR.Name == _bFO or _bFT and (_bFT.DisplayName == _bFO or _bFT.DisplayName == _bFN) then
                    return _bFR
                end
            end
        end
        return nil
    end
    _biX.Visuals.GetESPCharacter = function(_bFU)
        if not _bFU then
            return nil
        end
        local _bFV = _bFU.Character
        if _bFV and _bFV.Parent then
            return _bFV
        end
        local _bFW = _biX.Visuals.FindCharacter(workspace:FindFirstChild("Alive"), _bFU)
        if _bFW then
            return _bFW
        end
        local _bFX = _biX.Visuals.FindCharacter(workspace:FindFirstChild("Dead"), _bFU)
        if _bFX then
            return _bFX
        end
        return nil
    end
    _biX.Visuals.GetESPAdornee = function(_bFY)
        if not _bFY then
            return nil
        end
        local _bFZ = _bFY:FindFirstChild("Head") or _bFY:FindFirstChild("HumanoidRootPart")
        return _bFZ and _bFZ:IsA("BasePart") and _bFZ or _bFY.PrimaryPart or _bFY:FindFirstChildWhichIsA("BasePart")
    end
    _biX.Visuals.DestroyLabel = function(_bGa)
        if not _bGa then
            return
        end
        for _bGb, _bGc in pairs(_bGa.Connections) do
            _bGc:Disconnect()
        end
        if _bGa.DurationTween then
            _bGa.DurationTween:Cancel()
        end
        if _bGa.DurationProgressTween then
            _bGa.DurationProgressTween:Cancel()
        end
        if _bGa.CooldownTextTween then
            _bGa.CooldownTextTween:Cancel()
        end
        if _bGa.Billboard then
            _bGa.Billboard:Destroy()
        end
    end
    _biX.Visuals.UpdateSize = function(_bGd)
        if not _bGd or not _bGd.Billboard then
            return
        end
        local _bGe = math.clamp(tonumber(_biV.AbilityESPIconSize) or 34, 20, 60)
        local _bGf = math.clamp(tonumber(_biV.AbilityESPTextSize) or 13, 8, 20)
        local _bGg = math.max(_bGf - 1, 8)
        _bGd.Billboard.Size = UDim2.new(0, 230, 0, _bGe + 64)
        _bGd.IconHolder.Size = UDim2.new(0, _bGe, 0, _bGe)
        _bGd.IconHolder.Position = UDim2.new(0.5, - (_bGe / 2 + 3), 0, 14)
        _bGd.DurationHolder.Size = UDim2.new(0, 58, 0, _bGe)
        _bGd.DurationHolder.Position = UDim2.new(0.5, _bGe / 2 - 1, 0, 14)
        _bGd.DurationText.Size = UDim2.new(0, 48, 0, _bGf + 2)
        _bGd.DurationText.Position = UDim2.new(0, 9, 0.5, - (_bGf + 2) / 2)
        _bGd.DurationText.TextSize = _bGf _bGd.Uses.Size = UDim2.new(0, 64, 0, _bGg + 2)
        _bGd.Uses.Position = UDim2.new(0.5, _bGe / 2 - 3, 0, 14)
        _bGd.Uses.TextSize = _bGg _bGd.CooldownText.Size = UDim2.new(0, 64, 0, _bGf + 2)
        _bGd.CooldownText.TextSize = _bGf _bGd.Label.Size = UDim2.new(1, - 18, 0, _bGf + 5)
        _bGd.Label.Position = UDim2.new(0, 9, 0, _bGe + 19)
        _bGd.Label.TextSize = _bGf + 2
        local _bGh = math.clamp(tonumber(_biV.AbilityESPNameSize) or 12, 6, 30)
        _bGd.PlayerName.Size = UDim2.new(1, - 18, 0, _bGh + 4)
        _bGd.PlayerName.Position = UDim2.new(0, 9, 0, _bGe + 80)
        _bGd.PlayerName.TextSize = _bGh
    end
    _biX.Visuals.UpdateSizes = function()
        for _bGi, _bGj in pairs(_biW.ESPLabels) do
            _biX.Visuals.UpdateSize(_bGj)
        end
    end
    _biX.Visuals.AddLabel = function(_bGk, _bGl)
        if not (_biV.AbilityESPEnabled or _biV.AbilityESPShowNames) or not _bGk or _bGk == _biz then
            return
        end
        local function _bGm(_bGn)
            if not (_biV.AbilityESPEnabled or _biV.AbilityESPShowNames) or not _bGn then
                return
            end
            local _bGo = _biX.Visuals.GetESPAdornee(_bGn)
            if not _bGo then
                return
            end
            local _bGp = _biW.ESPLabels[_bGk]
            if _bGp then
                _biX.Visuals.DestroyLabel(_bGp)
            end
            for _bGq, _bGr in _bGn:GetDescendants() do
                if _bGr.Name == "Ability_ESP" and _bGr:IsA("BillboardGui") then
                    _bGr:Destroy()
                end
            end
            local _bGs = Instance.new("BillboardGui")
            _bGs.Name = "Ability_ESP" _bGs.Adornee = _bGo _bGs.Size = UDim2.new(0, 230, 0, 98)
            _bGs.StudsOffset = Vector3.new(0, 4.15, 0)
            _bGs.AlwaysOnTop = true _bGs.MaxDistance = 500 _bGs.Parent = _bGo
            local _bGt = Instance.new("Frame")
            _bGt.Size = UDim2.new(1, 0, 1, 0)
            _bGt.BackgroundTransparency = 1 _bGt.Parent = _bGs
            local _bGu = Instance.new("Frame")
            _bGu.Size = UDim2.new(0, 28, 0, 28)
            _bGu.Position = UDim2.new(0.5, - 20, 0, 14)
            _bGu.BackgroundTransparency = 1 _bGu.ClipsDescendants = true _bGu.Parent = _bGt
            local _bGv = Instance.new("ImageLabel")
            _bGv.Size = UDim2.new(1, 0, 1, 0)
            _bGv.BackgroundTransparency = 1 _bGv.ScaleType = Enum.ScaleType.Fit _bGv.ZIndex = 1 _bGv.Parent = _bGu
            local _bGw = Instance.new("Frame")
            _bGw.AnchorPoint = Vector2.new(0, 1)
            _bGw.Position = UDim2.fromScale(0, 1)
            _bGw.Size = UDim2.new(1, 0, 1, 0)
            _bGw.BackgroundColor3 = Color3.fromRGB(75, 75, 82)
            _bGw.BackgroundTransparency = 0.2 _bGw.BorderSizePixel = 0 _bGw.Visible = false _bGw.ZIndex = 3 _bGw.Parent = _bGu
            local _bGx = Instance.new("UIGradient")
            local _bGy = Color3.fromRGB
            local _bGz = nil _bGx.Color = ColorSequence.new(Color3.fromRGB(120, 120, 128), _bGy(45, _bGz, 52))
            _bGx.Rotation = 90 _bGx.Parent = _bGw
            local _bGA = Instance.new("CanvasGroup")
            _bGA.Size = UDim2.new(0, 58, 0, 28)
            _bGA.Position = UDim2.new(0.5, 16, 0, 14)
            _bGA.BackgroundTransparency = 1 _bGA.Visible = false _bGA.ZIndex = 4 _bGA.Parent = _bGt
            local _bGB = Instance.new("Frame")
            _bGB.Size = UDim2.new(0, 5, 1, 0)
            _bGB.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
            _bGB.BackgroundTransparency = 0.15 _bGB.BorderSizePixel = 0 _bGB.ClipsDescendants = true _bGB.ZIndex = 4 _bGB.Parent = _bGA
            local _bGC = Instance.new("UICorner")
            _bGC.CornerRadius = UDim.new(1, 0)
            _bGC.Parent = _bGB
            local _bGD = Instance.new("Frame")
            _bGD.AnchorPoint = Vector2.new(0, 1)
            _bGD.Size = UDim2.new(1, 0, 1, 0)
            _bGD.Position = UDim2.new(0, 0, 1, 0)
            _bGD.BackgroundColor3 = Color3.fromRGB(20, 228, 31)
            _bGD.BorderSizePixel = 0 _bGD.ZIndex = 5 _bGD.Parent = _bGB
            local _bGE = Instance.new("UIGradient")
            local _bGF = Color3.fromRGB _bGE.Color = ColorSequence.new(Color3.fromRGB(120, 255, nil), _bGF(0, 160, 20))
            _bGE.Rotation = 90 _bGE.Parent = _bGD
            local _bGG = Instance.new("TextLabel")
            _bGG.Size = UDim2.new(0, 48, 0, 14)
            _bGG.Position = UDim2.new(0, 9, 0.5, - 7)
            _bGG.BackgroundTransparency = 1 _bGG.TextColor3 = Color3.fromRGB(255, 255, 255)
            _bGG.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            _bGG.TextStrokeTransparency = 0.05 _bGG.TextSize = 13 _bGG.Font = Enum.Font.GothamBold _bGG.TextXAlignment = Enum.TextXAlignment.Left _bGG.ZIndex = 6 _bGG.Parent = _bGA
            local _bGH = Instance.new("TextLabel")
            _bGH.AnchorPoint = Vector2.new(1, 0)
            _bGH.Size = UDim2.new(0, 48, 0, 13)
            _bGH.Position = UDim2.new(0.5, 14, 0, 12)
            _bGH.BackgroundTransparency = 1 _bGH.TextColor3 = Color3.fromRGB(255, 255, 255)
            _bGH.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            _bGH.TextStrokeTransparency = 0.05 _bGH.TextSize = 12 _bGH.Font = Enum.Font.GothamBold _bGH.TextXAlignment = Enum.TextXAlignment.Right _bGH.Visible = false _bGH.ZIndex = 6 _bGH.Parent = _bGt
            local _bGI = Instance.new("TextLabel")
            _bGI.AnchorPoint = Vector2.new(0.5, 0)
            _bGI.Size = UDim2.new(0, 48, 0, 14)
            _bGI.Position = UDim2.new(0.5, - 3, 0, 0)
            _bGI.BackgroundTransparency = 1 _bGI.TextColor3 = Color3.fromRGB(255, 255, 255)
            _bGI.TextTransparency = 1 _bGI.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            _bGI.TextStrokeTransparency = 1 _bGI.TextSize = 13 _bGI.Font = Enum.Font.GothamBold _bGI.TextXAlignment = Enum.TextXAlignment.Center _bGI.Visible = false _bGI.ZIndex = 6 _bGI.Parent = _bGt
            local _bGJ = Instance.new("TextLabel")
            _bGJ.Size = UDim2.new(1, - 18, 0, 20)
            _bGJ.Position = UDim2.new(0, 9, 0, 53)
            _bGJ.BackgroundTransparency = 1 _bGJ.TextColor3 = Color3.fromRGB(255, 255, 255)
            _bGJ.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            _bGJ.TextStrokeTransparency = 0.05 _bGJ.TextScaled = false _bGJ.TextSize = 15 _bGJ.Font = Enum.Font.GothamBold _bGJ.Text = "" _bGJ.TextXAlignment = Enum.TextXAlignment.Center _bGJ.TextYAlignment = Enum.TextYAlignment.Center _bGJ.Parent = _bGt
            local _bGK = Instance.new("TextLabel")
            _bGK.Size = UDim2.new(1, - 18, 0, 16)
            _bGK.Position = UDim2.new(0, 9, 0, 72)
            _bGK.BackgroundTransparency = 1 _bGK.TextColor3 = Color3.fromRGB(225, 225, 230)
            _bGK.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            _bGK.TextStrokeTransparency = 0.1 _bGK.TextSize = 14 _bGK.Font = Enum.Font.GothamMedium _bGK.Text = _bGk.DisplayName _bGK.TextXAlignment = Enum.TextXAlignment.Center _bGK.TextYAlignment = Enum.TextYAlignment.Center _bGK.Visible = _biV.AbilityESPShowNames _bGK.Parent = _bGt
            local _bGL = {Character = _bGn, Connections = {}, Billboard = _bGs, Label = _bGJ, IconHolder = _bGu, Icon = _bGv, Cooldown = _bGw, CooldownText = _bGI, Duration = _bGD, DurationHolder = _bGA, DurationText = _bGG, Uses = _bGH, PlayerName = _bGK,}
            _biX.Visuals.UpdateSize(_bGL)
            _biW.ESPLabels[_bGk] = _bGL _bGL.Connections[#_bGL.Connections + 1] = _bGn:GetAttributeChangedSignal("FuryCatch"):Connect(function()
                if _biV.AbilityESPEnabled and _biW.ESPLabels[_bGk] == _bGL then
                    _biX.Visuals.GetInfo(_bGk, _bGn)
                end
            end)
            _bGL.Connections[#_bGL.Connections + 1] = _bGn:GetAttributeChangedSignal("AbilityActive"):Connect(function()
                if _biX.Visuals.UseBall2() or _bGn:GetAttribute("AbilityActive") ~= true or _bGn:GetAttribute("Ability") ~= "Dribble" then
                    return
                end
                local _bGM, _bGN = _biX.Visuals.GetInfo(_bGk, _bGn)
                if _bGM == nil then
                    _biX.Visuals.TrackCooldown(_bGn, _bGM, _bGN)
                end
            end)
            task.spawn(function()
                local _bGO = _bGn:FindFirstChildOfClass("Humanoid") or _bGn:WaitForChild("Humanoid", 5)
                local _bGP
                if _bGO then
                    _bGP = _bGO:FindFirstChildOfClass("Animator") or _bGO:WaitForChild("Animator", 5)
                else
                    _bGP = _bGO
                end
                if not _bGP or _biW.ESPLabels[_bGk] ~= _bGL then
                    return
                end
                _bGL.Connections[#_bGL.Connections + 1] = _bGP.AnimationPlayed:Connect(function(_bGQ)
                    if _biX.Visuals.UseBall2() then
                        return
                    end
                    local _bGR, _bGS = _biX.Visuals.GetInfo(_bGk, _bGn)
                    local _bGT = _bGR and _biW.AbilityCooldowns[_bGk]
                    if not _bGR or _bGR == "Dribble" or _bGT and _bGT.Ability == _bGR and _bGT.Ends > workspace:GetServerTimeNow() or not _biX.Visuals.IsAbilityAnimation(_bGR, _bGQ) then
                        return
                    end
                    _biX.Visuals.TrackCooldown(_bGn, _bGR, _bGS)
                end)
            end)
        end
        local _bGU = _biW.ESPConnections[_bGk]
        if _bGU then
            _bGU:Disconnect()
        end
        local _bGV = _bGl or _biX.Visuals.GetESPCharacter(_bGk)
        if _bGV then
            _bGm(_bGV)
        end
        _biW.ESPConnections[_bGk] = _bGk.CharacterAdded:Connect(function(_bGW)
            if _biV.AbilityESPEnabled or _biV.AbilityESPShowNames then
                _bGm(_bGW)
            end
        end)
    end
    _biX.Visuals.ClearESP = function()
        for _bGX in pairs(_biX.Visuals.FuryTimers) do
            _biX.Visuals.ClearFuryTimer(_bGX)
        end
        for _bGY, _bGZ in pairs(_biW.ESPLabels) do
            _biX.Visuals.DestroyLabel(_bGZ)
        end
        table.clear(_biW.ESPLabels)
        for _bHa, _bHb in pairs(_biW.ESPConnections) do
            if _bHb then
                _bHb:Disconnect()
            end
        end
        table.clear(_biW.ESPConnections)
        for _bHc, _bHd in pairs(_biW.AbilityUses) do
            if _bHd.Ability == "Slashes of Fury" then
                _biX.Visuals.ClearFury(_bHd)
                _biW.AbilityUses[_bHc] = nil
            end
        end
        local _bHe = workspace
        local _bHf = _bHe.FindFirstChild
        for _bHg, _bHh in pairs({workspace:FindFirstChild("Alive"), _bHf(_bHe, "Dead")}) do
            if _bHh then
                for _bHi, _bHj in _bHh:GetDescendants() do
                    if _bHj.Name == "Ability_ESP" and _bHj:IsA("BillboardGui") then
                        _bHj:Destroy()
                    end
                end
            end
        end
        for _bHk, _bHl in _biA:GetPlayers() do
            local _bHm = _bHl.Character
            if _bHm then
                for _bHn, _bHo in _bHm:GetDescendants() do
                    if _bHo.Name == "Ability_ESP" and _bHo:IsA("BillboardGui") then
                        _bHo:Destroy()
                    end
                end
            end
        end
    end
    _biX.Visuals.Toggle = function()
        if not _biV.AbilityESPEnabled and not _biV.AbilityESPShowNames then
            _biX.Visuals.ClearESP()
            return
        end
        if not _biV.AbilityESPEnabled then
            for _bHp in pairs(_biX.Visuals.FuryTimers) do
                _biX.Visuals.ClearFuryTimer(_bHp)
            end
            for _bHq, _bHr in pairs(_biW.AbilityUses) do
                if _bHr.Ability == "Slashes of Fury" then
                    _biX.Visuals.ClearFury(_bHr)
                    _biW.AbilityUses[_bHq] = nil
                end
            end
        end
        _biX.Visuals.RefreshESP()
    end
    _biX.Visuals.HideDuration = function(_bHs)
        if not _bHs.DurationHolder.Visible or _bHs.DurationTween then
            return
        end
        local _bHt = _biL:Create(_bHs.DurationHolder, TweenInfo.new(0.15), {GroupTransparency = 1})
        _bHs.DurationTween = _bHt _bHt.Completed:Once(function(_bHu)
            if _bHu == Enum.PlaybackState.Completed and _bHs.DurationTween == _bHt then
                _bHs.DurationHolder.Visible = false _bHs.DurationHolder.GroupTransparency = 0 _bHs.Duration.Position = UDim2.new(0, 0, 1, 0)
                _bHs.Duration.Size = UDim2.new(1, 0, 1, 0)
                _bHs.DurationTween = nil
            end
        end)
        _bHt:Play()
    end
    _biX.Visuals.SetCooldownText = function(_bHv, _bHw)
        if _bHv.CooldownTextShown == _bHw then
            return
        end
        _bHv.CooldownTextShown = _bHw
        if _bHv.CooldownTextTween then
            _bHv.CooldownTextTween:Cancel()
        end
        if _bHw then
            _bHv.CooldownText.Visible = true
        end
        local _bHx = _biL:Create(_bHv.CooldownText, TweenInfo.new(0.15), {TextTransparency = _bHw and 0 or 1, TextStrokeTransparency = _bHw and 0.05 or 1})
        _bHv.CooldownTextTween = _bHx _bHx.Completed:Once(function(_bHy)
            if _bHy ~= Enum.PlaybackState.Completed or _bHv.CooldownTextTween ~= _bHx then
                return
            end
            if not _bHw then
                _bHv.CooldownText.Visible = false
            end
            _bHv.CooldownTextTween = nil
        end)
        _bHx:Play()
    end
    _biX.Visuals.FormatAbilityTime = function(_bHz)
        local _bHA = 10
        local _bHB = math.ceil(_bHz * 10) / _bHA
        return "(" .. ((_bHB == math.floor(_bHB) and tostring(math.floor(_bHB)) or string.format("%.1f", _bHB)) .. "s") .. ")"
    end
    _biX.Visuals.GetCooldownDuration = function(_bHC, _bHD, _bHE)
        local _bHF = _biX.Visuals.AbilityData[_bHD] or {}
        local _bHG = math.max((tonumber(_bHF.cooldown) or 0) - (tonumber(_bHF.cooldownReductionPerUpgrade) or 0) * (_bHE - 1), 0)
        local _bHH
        if workspace:GetAttribute("CurrentlySelectedMode") == "Fates" then
            if _bHC:GetAttribute("Fates_DecreasedAbilityCooldown") then
                _bHH = _bHG * 0.7
            elseif _bHC:GetAttribute("Fates_IncreasedAbilityCooldown") then
                _bHH = _bHG * 1.4285714285714286
            else
                _bHH = _bHG
            end
        else
            _bHH = _bHG
        end
        return _bHH
    end
    _biX.Visuals.IsAbilityAnimation = function(_bHI, _bHJ)
        local _bHK = _bHJ.Animation _bHK = _bHK and _bHK.AnimationId:match("%d+")
        if not _bHK then
            return false
        end
        local _bHL = _biX.Visuals.AbilityAnimations[_bHI]
        if not _bHL then
            local _bHM = _biz.Character _bHM = _bHM and _bHM:FindFirstChild("Abilities")
            local _bHN = _bHM and _bHM:FindFirstChild(_bHI) or _biC.Shared.Abilities:FindFirstChild(_bHI)
            if not _bHN then
                return false
            end
            _bHL = {}
            for _bHO, _bHP in _bHN:GetDescendants() do
                if _bHP:IsA("Animation") then
                    local _bHQ = _bHP.AnimationId:match("%d+")
                    if _bHQ then
                        _bHL[_bHQ] = true
                    end
                end
            end
            if not next(_bHL) then
                return false
            end
            _biX.Visuals.AbilityAnimations[_bHI] = _bHL
        end
        return _bHL[_bHK] == true
    end
    _biX.Visuals.SetCooldown = function(_bHR, _bHS, _bHT, _bHU)
        local _bHV = workspace:GetServerTimeNow()
        local _bHW = math.max(tonumber(_bHR:GetAttribute("CooldownExpiration")) or 0, tonumber(_bHS:GetAttribute("CooldownExpiration")) or 0)
        local _bHX
        if _bHU > 0 then
            local _bHY = math.max(tonumber(_bHR:GetAttribute("AbilityDurationStart")) or 0, tonumber(_bHS:GetAttribute("AbilityDurationStart")) or 0)
            if _bHY <= 0 or _bHY > _bHV or _bHV - _bHY > _bHU then
                _bHY = _bHV
            end
            _bHX = math.max(_bHW, _bHY + _bHU)
        else
            if _bHW <= _bHV then
                return _bHV
            end
            _bHX = _bHW
        end
        _biW.AbilityCooldowns[_bHR] = {Ability = _bHT, Duration = _bHU > 0 and _bHU or _bHX - _bHV, Ends = _bHX}
        return _bHV
    end
    _biX.Visuals.TrackCooldown = function(_bHZ, _bIa, _bIb)
        local _bIc = _biA:GetPlayerFromCharacter(_bHZ)
        if not _bIc or _bIc == _biz or _bHZ.Parent ~= _biM then
            return
        end
        if not _bIa then
            _bIa, _bIb = _biX.Visuals.GetInfo(_bIc, _bHZ)
        end
        if not _bIa then
            return
        end
        local _bId = _biX.Visuals.GetCooldownDuration(_bIc, _bIa, _bIb)
        if _bIa == nil then
            _biX.Detection.TrackAbilityUse(_bIc, _bHZ, _bIa, _bIb + 1, _bId)
        end
        local _bIe = _biX.Visuals.SetCooldown(_bIc, _bHZ, _bIa, _bId)
        if _bIa == "Dash" then
            _biW.AbilityActive[_bIc] = {Ability = _bIa, Start = _bIe, Duration = 0.2, Ends = _bIe + 0.2}
        end
    end
    _biX.Visuals.NativeNameVisible = function(_bIf, _bIg)
        _bIf = _bIf and _bIf:FindFirstChildOfClass("Humanoid")
        if not _bIf or not _bIg or _bIf.DisplayDistanceType == Enum.HumanoidDisplayDistanceType.None then
            return false
        end
        if _bIf.DisplayDistanceType == Enum.HumanoidDisplayDistanceType.Viewer then
            _bIf = _biz.Character and _biz.Character:FindFirstChildOfClass("Humanoid") or _bIf
        end
        local _bIh = _bIf.NameDisplayDistance
        return _bIh > 0 and (_biN.CFrame.Position - _bIg.Position).Magnitude <= _bIh
    end
    _biX.Visuals.RefreshPlayer = function(_bIi, _bIj)
        local _bIk = _biX.Visuals.GetESPCharacter(_bIi)
        local _bIl = _biW.ESPLabels[_bIi]
        local _bIm = _biX.Visuals.GetESPAdornee(_bIk)
        if not _bIi.Parent or not _bIk or not _bIm then
            _biX.Visuals.DestroyLabel(_bIl)
            _biW.ESPLabels[_bIi] = nil
            return
        end
        if not _bIl or _bIl.Character ~= _bIk or not _bIl.Billboard.Parent or _bIl.Billboard.Adornee ~= _bIm then
            _biX.Visuals.AddLabel(_bIi, _bIk)
            _bIl = _biW.ESPLabels[_bIi]
        end
        _bIl.Character = _bIk
        local _bIn = nil
        local _bIo = nil
        local _bIp = nil
        local _bIq = nil
        local _bIr = nil
        local _bIs = nil
        local _bIt = nil
        local _bIu = nil
        if _biV.AbilityESPEnabled then
            _bIp, _bIt, _bIq, _bIr, _bIo, _bIu, _bIs, _bIn = _biX.Visuals.GetInfo(_bIi, _bIk, _bIj)
        end
        local _bIv = _bIk.Parent == _biM
        if not _bIv then
            _biW.AbilityActive[_bIi] = nil _biW.AbilityCooldowns[_bIi] = nil
            local _bIw = _biW.AbilityUses[_bIi]
            if _bIw then
                if _bIw.Ability == "Slashes of Fury" then
                    _biX.Visuals.ClearFury(_bIw)
                    _biW.AbilityUses[_bIi] = nil _bIo = nil
                else
                    _bIw.Uses = _bIw.Maximum _bIo = _bIw.Uses
                end
            end
        end
        local _bIx = _biV.AbilityESPEnabled and _bIp or nil _bIl.Billboard.Enabled = _bIx ~= nil or _biV.AbilityESPShowNames _bIl.PlayerName.Text = _biV.AbilityESPShortNames and string.sub(_bIi.DisplayName, 1, 6) or _bIi.DisplayName _bIl.PlayerName.Visible = _biV.AbilityESPShowNames and not _biX.Visuals.NativeNameVisible(_bIk, _bIl.Billboard.Adornee)
        _bIl.Label.Visible = _bIx ~= nil
        if _bIx then
            _bIl.Label.Text = _bIp .. (_bIt > 1 and " v" .. tostring(_bIt) or "")
            _bIl.Icon.Visible = _bIq ~= nil
            if _bIq then
                _bIl.Icon.Image = _bIq
            end
            _bIl.Uses.Visible = _bIo ~= nil
            if _bIo ~= nil then
                _bIl.Uses.Text = tostring(_bIo) .. " " .. (_bIo == 1 and (_bIu == "lives" and "life" or "use") or _bIu)
            end
            local _bIy = _biW.AbilityActive[_bIi]
            if _bIy and _bIy.Ability == _bIp and _bIy.Ends > _bIj then
                _bIs = _bIy.Start _bIn = _bIy.Duration
            elseif _bIy then
                _biW.AbilityActive[_bIi] = nil
            end
            local _bIz = _biX.Visuals.GetCooldownDuration(_bIi, _bIp, _bIt)
            local _bIA = _biW.AbilityCooldowns[_bIi]
            local _bIB = _bIp == "Dribble" or _bIp == "Dragon Spirit"
            local _bIC = _bIB and _biW.AbilityUses[_bIi]
            local _bID = _bIB and (_bIC and _bIC.Ability == _bIp and _bIC.Expiration or 0)
            if not _bID then
                _bID = math.max(tonumber(_bIi:GetAttribute("CooldownExpiration")) or 0, tonumber(_bIk:GetAttribute("CooldownExpiration")) or 0)
            end
            if _bIv and _bID > _bIj then
                if not _bIA or _bIA.Ability ~= _bIp or _bIA.Ends < _bID then
                    _bIA = {Ability = _bIp, Duration = _bIz > 0 and _bIz or _bID - _bIj, Ends = _bID}
                    _biW.AbilityCooldowns[_bIi] = _bIA
                end
            elseif _bIB then
                _biW.AbilityCooldowns[_bIi] = nil _bIA = nil
            elseif not _bIB and _bIv and _bIz > 0 and _bIs > 0 and _bIl.CooldownStart ~= _bIs then
                _bIl.CooldownStart = _bIs _bIA = {Ability = _bIp, Duration = _bIz, Ends = _bIs + _bIz}
                _biW.AbilityCooldowns[_bIi] = _bIA
            end
            local _bIE = _bIv and _bIA and _bIA.Ability == _bIp and math.max(_bIA.Ends - _bIj, 0) or 0 _bIz = _bIA and _bIA.Duration or _bIz
            if not _bIr and _bIE > 0 and _bIz > 0 then
                local _bIF = math.max(1, _bIl.Icon.AbsoluteSize.Y * math.clamp(_bIE / _bIz, 0, 1))
                _bIl.Cooldown.Visible = true _bIl.Cooldown.Size = UDim2.new(1, 0, 0, _bIF)
                _bIl.CooldownText.Text = _biX.Visuals.FormatAbilityTime(_bIE)
                _biX.Visuals.SetCooldownText(_bIl, true)
            else
                _bIl.Cooldown.Visible = false _biX.Visuals.SetCooldownText(_bIl, false)
            end
            local _bIG = _bIn > 0 and math.clamp((_bIj - _bIs) / _bIn, 0, 1) or 1
            if _bIv and not _bIr and _bIs > 0 and _bIG < 1 and _bIp ~= "Rapture" and _bIp ~= "Raging Deflection" and _bIp ~= "Calming Deflection" then
                if _bIl.DurationTween then
                    _bIl.DurationTween:Cancel()
                    _bIl.DurationTween = nil
                end
                _bIl.DurationHolder.GroupTransparency = 0 _bIl.DurationHolder.Visible = true _bIl.DurationText.Text = _biX.Visuals.FormatAbilityTime(_bIn - _bIj - _bIs)
                if _bIl.DurationStart ~= _bIs or _bIl.DurationTime ~= _bIn then
                    if _bIl.DurationProgressTween then
                        _bIl.DurationProgressTween:Cancel()
                    end
                    _bIl.DurationStart = _bIs _bIl.DurationTime = _bIn _bIl.Duration.Size = UDim2.new(1, 0, 1 - _bIG, 0)
                    _bIl.DurationProgressTween = _biL:Create(_bIl.Duration, TweenInfo.new(_bIn * (1 - _bIG), Enum.EasingStyle.Linear), {Size = UDim2.new(1, 0, 0, 0)})
                    _bIl.DurationProgressTween:Play()
                end
            else
                if _bIl.DurationProgressTween then
                    _bIl.DurationProgressTween:Cancel()
                    _bIl.DurationProgressTween = nil
                end
                _bIl.DurationStart = nil _bIl.DurationTime = nil
                if _bIl.DurationHolder.Visible then
                    if not _bIl.DurationTween then
                        _biX.Visuals.HideDuration(_bIl)
                    end
                else
                    _bIl.Duration.Position = UDim2.new(0, 0, 1, 0)
                    _bIl.Duration.Size = UDim2.new(1, 0, 1, 0)
                end
            end
        else
            _bIl.Icon.Visible = false _bIl.Uses.Visible = false _bIl.Cooldown.Visible = false _bIl.CooldownText.Visible = false _bIl.CooldownTextShown = false
            if _bIl.CooldownTextTween then
                _bIl.CooldownTextTween:Cancel()
            end
            _bIl.CooldownTextTween = nil
            if _bIl.DurationTween then
                _bIl.DurationTween:Cancel()
            end
            if _bIl.DurationProgressTween then
                _bIl.DurationProgressTween:Cancel()
            end
            _bIl.DurationTween = nil _bIl.DurationProgressTween = nil _bIl.DurationHolder.Visible = false _bIl.DurationHolder.GroupTransparency = 0 _bIl.DurationStart = nil _bIl.DurationTime = nil
        end
    end
    _biX.Visuals.RefreshESP = function()
        if not _biV.AbilityESPEnabled and not _biV.AbilityESPShowNames then
            return
        end
        local _bIH = workspace:GetServerTimeNow()
        local _bII = _biA:GetPlayers()
        local _bIJ = _biV.LowImpactExtras ~= false
        local _bIK = _bIJ and 4 or math.max(#_bII, 1)
        local _bIL = 0
        for _bIM, _bIN in ipairs(_bII) do
            if _bIN ~= _biz then
                pcall(_biX.Visuals.RefreshPlayer, _bIN, _bIH)
                _bIL += 1
                if _bIJ and _bIL % _bIK == 0 and _bIL < #_bII then
                    _biB.Heartbeat:Wait()
                end
            end
        end
    end
    _biX.Visuals.RefreshLoop = function()
        _bju("Ability ESP")
        if not _biV.AbilityESPEnabled and not _biV.AbilityESPShowNames then
            return
        end
        _biW.Connections["Ability ESP"] = task.spawn(function()
            while _biV.AbilityESPEnabled or _biV.AbilityESPShowNames do
                _biX.Visuals.RefreshESP()
                if _biV.LowImpactExtras ~= false then
                    local _bIO = _biB.Heartbeat:Wait()
                    local _bIP = _bIO > (1 / 45) and 0.60 or (_bIO > (1 / 55) and 0.42 or 0.30)
                    task.wait(_bIP)
                else
                    task.wait(0.2)
                end
            end
        end)
    end
    _biX.Visuals.ObserveCooldowns = function()
        local _bIQ = _biC.Remotes:FindFirstChild("ActivateAbility")
        if _bIQ then
            _biW.Connections["Ability Cooldown"] = _bIQ.OnClientEvent:Connect(function(_bIR)
                _biX.Visuals.TrackCooldown(_bIR)
            end)
        end
        local _bIS = _biC.Remotes:FindFirstChild("PlrDragonSummonedEvent")
        if _bIS then
            _biW.Connections["Dragon Spirit Uses"] = _bIS.OnClientEvent:Connect(function(_bIT)
                local _bIU = _biA:GetPlayerFromCharacter(_bIT)
                if not _bIU or _bIU == _biz or workspace:GetAttribute("GoldenAbilities") then
                    return
                end
                local _bIV, _bIW = _biX.Visuals.GetInfo(_bIU, _bIT)
                if _bIV == "Dragon Spirit" then
                    _biX.Detection.TrackAbilityUse(_bIU, _bIT, _bIV, _bIW + 1, _biX.Visuals.GetCooldownDuration(_bIU, _bIV, _bIW))
                end
            end)
        end
    end
    _biX.Visuals.ObserveCooldowns()
    local function _bIX(_bIY, ...)
        local _bIZ = getthreadidentity and getthreadidentity()
        local _bJa = table.pack(pcall(_bIY, ...))
        if _bIZ and setthreadidentity then
            setthreadidentity(_bIZ)
        end
        if not _bJa[1] then
            warn("[Apex] Extras error: " .. tostring(_bJa[2]))
        end
        return table.unpack(_bJa, 2, _bJa.n)
    end
    local function _bJb()
        for _bJc, _bJd in pairs(_biV) do
            if type(_bJd) == "boolean" then
                _biV[_bJc] = false
            end
        end
        if _biX.UnlockAll and (_biX.UnlockAll.Status or _biX.UnlockAll.Run > 0) then
            _bjm(_biX.UnlockAll.Stop, true)
        end
        pcall(_biX.Rewards.Toggle)
        pcall(_biX.Streak.Stop)
        pcall(_biX.AFK.Toggle, false)
        pcall(_biX.AutoPlay.ToggleVote, false)
        pcall(_biX.Visuals.ClearESP)
        if _biP then
            _bjm(_biP.Destroy)
        end
        for _bJe in pairs(_biW.Connections) do
            _bju(_bJe)
        end
    end
    return{Flags = _biV, UnlockAll = _biX.UnlockAll, Rewards = _biX.Rewards, Streak = _biX.Streak, AFK = _biX.AFK, AutoPlay = _biX.AutoPlay, Visuals = _biX.Visuals, Avatar = _biP, Stop = _bJb, Call = _bIX,}
end)
if setthreadidentity and _biu then
    setthreadidentity(_biu)
end
if not _bJf then
    warn("[Apex] Flyte extras failed to load: " .. tostring(_bJg))
    _bJg = nil
else
    table.insert(_bs.Cleanups, function()
        pcall(_bJg.Call, _bJg.Stop)
    end)
end
local _bJh = {"Thunder Dash", "Super Jump", "Dash", "Blink"}
local _bJi = {Running = true, Enabled = {["Thunder Dash"] = false, ["Super Jump"] = false, ["Dash"] = false, ["Blink"] = false,}, Cache = {}, BlinkState = {Script = nil, Function = nil, OriginalCount = nil, Applied = false, LastSearch = 0,},}
local function _bJj(_bJk)
    local _bJl = _bt:FindFirstChild("Shared")
    local _bJm = _bJl and _bJl:FindFirstChild("Abilities")
    local _bJn = _bJm and _bJm:FindFirstChild(_bJk)
    if not _bJn or not _bJn:IsA("ModuleScript") then
        return nil
    end
    local _bJo = _bJi.Cache[_bJk]
    if _bJo and _bJo.Module == _bJn then
        return _bJo
    end
    if _bJo and _bJo.Applied and _bJo.Data then
        pcall(function()
            _bJo.Data.cooldown = _bJo.Original.cooldown _bJo.Data.cooldownReductionPerUpgrade = _bJo.Original.cooldownReductionPerUpgrade
        end)
    end
    local _bJp, _bJq = pcall(require, _bJn)
    if not _bJp or type(_bJq) ~= "table" then
        return nil
    end
    local _bJr = {Module = _bJn, Data = _bJq, Original = {cooldown = _bJq.cooldown, cooldownReductionPerUpgrade = _bJq.cooldownReductionPerUpgrade,}, HasCooldown = type(_bJq.cooldown) == "number", Applied = false,}
    _bJi.Cache[_bJk] = _bJr
    return _bJr
end
local function _bJs()
    local _bJt = _bu.LocalPlayer
    local _bJu = _bJt and _bJt.Character
    local _bJv = _bJu and _bJu:FindFirstChild("Abilities")
    local _bJw = _bJv and _bJv:FindFirstChild("Blink")
    if not _bJw then
        return nil
    end
    local _bJx = _bJi.BlinkState
    if _bJx.Script == _bJw and _bJx.Function then
        return _bJx
    end
    if _bJx.Script == _bJw and os.clock() - (_bJx.LastSearch or 0) < 2 then
        return nil
    end
    _bJx.Script = _bJw _bJx.Function = nil _bJx.OriginalCount = nil _bJx.Applied = false _bJx.LastSearch = os.clock()
    if type(getgc) ~= "function" or type(debug.getupvalues) ~= "function" or type(debug.setupvalue) ~= "function" then
        return nil
    end
    local _bJy, _bJz = pcall(getgc, true)
    if not _bJy or type(_bJz) ~= "table" then
        return nil
    end
    for _bJA, _bJB in pairs(_bJz) do
        if type(_bJB) == "function" then
            local _bJC, _bJD = pcall(getfenv, _bJB)
            if _bJC and _bJD and _bJD.script == _bJw then
                local _bJE, _bJF = pcall(debug.getupvalues, _bJB)
                if _bJE and type(_bJF) == "table" then
                    local _bJG = _bJF[2]
                    local _bJH = _bJF[3]
                    local _bJI = _bJF[4]
                    local _bJJ = typeof(_bJG) == "Instance" and _bJG.Name == "ReplicatedStorage" and _bJG.ClassName == "ReplicatedStorage"
                    local _bJK = typeof(_bJH) == "Instance" and _bJH:IsA("Player") and _bJH.UserId == _bJt.UserId
                    local _bJL = type(_bJF[1]) == "number" and _bJJ and _bJK and typeof(_bJI) == "Instance" and _bJI:IsA("Humanoid") and _bJI.Parent == _bJu and type(_bJF[5]) == "function" and type(_bJF[6]) == "boolean" and _bJF[7] == _bJu
                    if _bJL then
                        _bJx.Function = _bJB _bJx.OriginalCount = _bJF[1]
                        return _bJx
                    end
                end
            end
        end
    end
    return nil
end
local function _bJM(_bJN)
    local _bJO = _bJs()
    if not _bJO or not _bJO.Function then
        return false
    end
    if _bJN then
        local _bJP = pcall(debug.setupvalue, _bJO.Function, 1, 1000000)
        if not _bJP then
            return false
        end
        _bJO.Applied = true
        local _bJQ = _bu.LocalPlayer
        local _bJR = _bJQ and _bJQ:FindFirstChild("PlayerGui")
        _bJR = _bJR and _bJR:FindFirstChild("Hotbar")
        _bJR = _bJR and _bJR:FindFirstChild("Ability")
        _bJR = _bJR and _bJR:FindFirstChild("ready")
        _bJR = _bJR and _bJR:FindFirstChild("counts")
        if _bJR and _bJR:IsA("TextLabel") then
            _bJR.Text = "\\226\\136\\158"
        end
        return true
    end
    if _bJO.Applied then
        pcall(debug.setupvalue, _bJO.Function, 1, _bJO.OriginalCount or 3)
        _bJO.Applied = false
        local _bJS = _bu.LocalPlayer
        local _bJT = _bJS and _bJS:FindFirstChild("PlayerGui")
        _bJT = _bJT and _bJT:FindFirstChild("Hotbar")
        _bJT = _bJT and _bJT:FindFirstChild("Ability")
        _bJT = _bJT and _bJT:FindFirstChild("ready")
        _bJT = _bJT and _bJT:FindFirstChild("counts")
        if _bJT and _bJT:IsA("TextLabel") then
            _bJT.Text = tostring(_bJO.OriginalCount or 3)
        end
    end
    return true
end
local function _bJU(_bJV, _bJW)
    local _bJX = _bJi.Cache[_bJV]
    if _bJW then
        _bJX = _bJj(_bJV)
        if not _bJX or not _bJX.HasCooldown then
            return false
        end
        _bJX.Data.cooldown = 0 _bJX.Data.cooldownReductionPerUpgrade = 0 _bJX.Applied = true
        if _bJV == "Blink" then
            local _bJY = _bJM(true)
            if not _bJY then
                warn("[Apex] Blink cooldown was set to zero, but its local charge counter closure was not found.")
            end
            return true, _bJY
        end
        return true
    end
    if _bJX and _bJX.Applied and _bJX.Data then
        _bJX.Data.cooldown = _bJX.Original.cooldown _bJX.Data.cooldownReductionPerUpgrade = _bJX.Original.cooldownReductionPerUpgrade _bJX.Applied = false
    end
    if _bJV == "Blink" then
        _bJM(false)
    end
    return true
end
task.spawn(function()
    while _bJi.Running do
        for _bJZ, _bKa in ipairs(_bJh) do
            if _bJi.Enabled[_bKa] then
                pcall(_bJU, _bKa, true)
            end
        end
        task.wait(0.3)
    end
end)
table.insert(_bs.Cleanups, function()
    _bJi.Running = false
    for _bKb, _bKc in ipairs(_bJh) do
        _bJi.Enabled[_bKc] = false pcall(_bJU, _bKc, false)
    end
end) do
    _FH.Window:AddLabel("General")
    local _bKd = _FH.Window:AddTab({Name = "Combat", Icon = "shield"})
    pcall(function()
        _bs.Apex.BuildDeviceSection(_bKd)
    end)
    local _bKe = _FH.Window:AddTab({Name = "Visuals", Icon = "box"}) do
        local _bKf = _FH.Window:AddTab({Name = "Movement", Icon = "wind"})
        local _bKg, _bKh = pcall(function()
            _bs.Apex.BuildMovementTab(_bKf)
        end)
        if not _bKg then
            warn("[Apex] Movement tab failed: " .. tostring(_bKh))
        end
        local _bKi = _FH.Window:AddTab({Name = "Shader", Icon = "cloud-snow"})
        local _bKj, _bKk = pcall(function()
            _bs.Apex.BuildShaderTab(_bKi)
        end)
        if not _bKj then
            warn("[Apex] Shader tab failed: " .. tostring(_bKk))
        end
    end
    local _bKl = _FH.Window:AddTab({Name = "Music", Icon = "music"})
    local _bKm = _bKl:AddSection({Name = "Music Players", Position = "left"})
    local function _bKn(_bKo, _bKp)
        task.spawn(function()
            _oa.new("Apex", "Loading " .. _bKo .. "...", 3)
            local _bKt, _bKu = pcall(function()
                local _bKq = game:HttpGet(_bKp)
                if type(_bKq) ~= "string" or _bKq == "" then
                    error("The downloaded script is empty.")
                end
                if type(loadstring) ~= "function" then
                    error("loadstring is unavailable in this executor.")
                end
                local _bKr, _bKs = loadstring(_bKq)
                if type(_bKr) ~= "function" then
                    error(_bKs or "The downloaded script could not be compiled.")
                end
                _bKr()
            end)
            if _bKt then
                _oa.new("Apex", _bKo .. " loaded.", 4)
            else
                warn("[Apex Music] " .. _bKo .. " failed: " .. tostring(_bKu))
                _oa.new("Apex", _bKo .. " failed to load. Check console.", 5)
            end
        end)
    end
    _bKm:AddButton({Name = "Toxic Spotify", Callback = function()
        _bKn("Toxic Spotify", "https://raw.githubusercontent.com/foreverspacexc-blip/Roblox/refs/heads/main/Toxic_Spoitfy.lua")
    end,})
    _bKm:AddButton({Name = "YT Music", Callback = function()
        _bKn("YT Music", "https://rawscripts.net/raw/Universal-Script-YouTube-Music-Player-V8-236600")
    end,})
    local _bKv = _bKd:AddSection({Name = "Auto Parry", Position = "left"})
    local _bKw = _bKd:AddSection({Name = "Lobby Auto Parry", Position = "right"})
    local _bKx = _bKd:AddSection({Name = "Auto Spam Parry", Position = "left"})
    local _bKy = _bKd:AddSection({Name = "Manual Spam", Position = "right"})
    local _bKz = _bKd:AddSection({Name = "Trigger Bot", Position = "right"})
    local _bKA = _bKd:AddSection({Name = "Detection", Position = "left"}) do
        _FH.AutoParryToggle = _bKv:AddToggle({Name = "Enabled", Default = _os.Config.AutoParry.Enabled, Callback = function(_bKB)
            _os.Config.AutoParry.Enabled = _bKB
            if not _bKB and _SP then
                _SP:SetValue("Effective range: Auto Parry is disabled")
            end
        end,})
        _bKv:AddSlider({Name = "Accuracy", Min = 1, Max = 100, Round = 1, Default = _os.Config.ParrySettings.AutoParryAccuracy, Type = "%", Callback = function(_bKC)
            local _bKD = math.clamp(tonumber(_bKC) or 1, 1, 100)
            _SU.ManualValue = _bKD
            if _os.Config.ParrySettings.AutoParryAutoAccuracy ~= true then
                _os.Config.ParrySettings.AutoParryAccuracy = _bKD
            end
            if _SP then
                _SP:SetValue(string.format("Accuracy: %d%% | Updating effective range...", math.floor(_bKD + 0.5)))
            end
        end,})
        _bKv:AddSlider({Name = "Parry Range Multiplier", Min = 0, Max = 5, Round = 1, Default = _os.Config.ParrySettings.AutoParryRangeMultiplier, Type = " step", Callback = function(_bKE)
            local _bKF = math.clamp(tonumber(_bKE) or 0, 0, 5)
            _os.Config.ParrySettings.AutoParryRangeMultiplier = _bKF
            local _bKG = 1 + (_bKF * 0.1)
            if _SP then
                _SP:SetValue(string.format("Parry Range: x%.1f | Effective range updates with target", _bKG))
            end
        end,})
        _SP = _bKv:AddLabel("Effective range: waiting for a ball targeting you")
        _bKv:AddToggle({Name = "Auto Accuracy", Default = _os.Config.ParrySettings.AutoParryAutoAccuracy == true, Callback = function(_bKH)
            local _bKI = _os.Config.ParrySettings
            if _bKH then
                _SU.ManualValue = tonumber(_bKI.AutoParryAccuracy) or _SU.ManualValue
            else
                _bKI.AutoParryAccuracy = _SU.ManualValue
            end
            _bKI.AutoParryAutoAccuracy = _bKH == true _SX(os.clock())
        end,})
        _SQ = _bKv:AddLabel("UPD | Calculating recommended Accuracy from live FPS...")
        _SR = _bKv:AddLabel("AP: OFF")
        _bKv:AddKeybind({Name = "Keybind", Default = _os.Config.AutoParry.Keybind, Callback = function(_bKJ)
            _os.Config.AutoParry.Keybind = _bKJ
        end,})
        _bKv:AddToggle({Name = "Animation Fix", Default = _os.Config.AutoParry.AnimationFix, Callback = function(_bKK)
            _os.Config.AutoParry.AnimationFix = _bKK
        end,})
        _bKv:AddDivider({Color = Color3.fromRGB(50, 50, 50), Height = 1})
        _bKv:AddToggle({Name = "Anti Curve", Default = _os.Config.AutoParry.AntiCurveEnabled, Callback = function(_bKL)
            _os.Config.AutoParry.AntiCurveEnabled = _bKL
        end,})
    end do
        _bKA:AddDivider({Color = Color3.fromRGB(50, 50, 50), Height = 1})
        _bKA:AddToggle({Name = "Infinity Detection", Default = _os.Config.ParrySettings.Detections.InfinityBall.Enabled, Callback = function(_bKM)
            _os.Config.ParrySettings.Detections.InfinityBall.Enabled = _bKM
        end,})
        _bKA:AddToggle({Name = "Death Slash Detection", Default = _os.Config.ParrySettings.Detections.DeathSlashBall.Enabled, Callback = function(_bKN)
            _os.Config.ParrySettings.Detections.DeathSlashBall.Enabled = _bKN
        end,})
        _bKA:AddToggle({Name = "Time Hole Detection", Default = _os.Config.ParrySettings.Detections.TimeHole.Enabled, Callback = function(_bKO)
            _os.Config.ParrySettings.Detections.TimeHole.Enabled = _bKO
        end,})
        _bKA:AddToggle({Name = "Tornado Detection", Default = false, Callback = function(_bKP)
            _os.Config.ParrySettings.Detections.Tornado.Enabled = _bKP
        end,})
        _bKA:AddToggle({Name = "Phantom Detection", Default = false, Callback = function(_bKQ)
            _os.Config.ParrySettings.Detections.Phantom.Enabled = _bKQ
        end,})
        _bKA:AddToggle({Name = "Guardian Dragon Detection", Default = false, Callback = function(_bKR)
            _os.Config.ParrySettings.Detections.GuardianDragon.Enabled = _bKR
        end,})
        _bKA:AddToggle({Name = "Staff Detection", Default = false, Callback = function(_bKS)
            _os.Config.ParrySettings.Detections.Staff.Enabled = _bKS _SE()
        end,})
        _bKA:AddToggle({Name = "Leave On Staff", Default = false, Callback = function(_bKT)
            _os.Config.ParrySettings.Detections.Staff.Kick = _bKT
        end,})
        _bKA:AddDivider({Color = Color3.fromRGB(50, 50, 50), Height = 1})
        _bKA:AddToggle({Name = "Slashes of Fury Detection", Default = _os.Config.ParrySettings.Detections.SlashesofFury.Enabled, Callback = function(_bKU)
            _os.Config.ParrySettings.Detections.SlashesofFury.Enabled = _bKU
        end,})
        _bKA:AddSlider({Name = "Count", Min = 1, Max = 100, Round = 0, Default = _os.Config.ParrySettings.SlashesofFuryDetectionMaxParryCount, Type = "", Callback = function(_bKV)
            _os.Config.ParrySettings.SlashesofFuryDetectionMaxParryCount = _bKV
        end,})
        _bKA:AddSlider({Name = "Delay", Min = 0.001, Max = 0.25, Round = 3, Default = _os.Config.ParrySettings.SlashesofFuryDetectionParryDelay, Type = "", Callback = function(_bKW)
            _os.Config.ParrySettings.SlashesofFuryDetectionParryDelay = _bKW
        end,})
        _bKA:AddToggle({Name = "Telekinesis Detection", Default = _os.Config.Tools.TelekinesisDetection, Callback = function(_bKX)
            _os.Config.Tools.TelekinesisDetection = _bKX _Or(true)
        end,})
    end do
        _bKw:AddToggle({Name = "Enabled", Default = _os.Config.LobbyAutoParry.Enabled, Callback = function(_bKY)
            _os.Config.LobbyAutoParry.Enabled = _bKY
        end,})
        _bKw:AddSlider({Name = "Accuracy", Min = 1, Max = 100, Round = 1, Default = _os.Config.ParrySettings.LobbyAutoParryAccuracy, Type = "%", Callback = function(_bKZ)
            local _bLa = math.clamp(tonumber(_bKZ) or 1, 1, 100)
            _os.Config.ParrySettings.LobbyAutoParryAccuracy = _bLa
        end,})
        _bKw:AddToggle({Name = "Anti Curve", Default = _os.Config.LobbyAutoParry.AntiCurveEnabled, Callback = function(_bLb)
            _os.Config.LobbyAutoParry.AntiCurveEnabled = _bLb
        end,})
        _bKw:AddToggle({Name = "Animation Fix", Default = _os.Config.LobbyAutoParry.AnimationFix, Callback = function(_bLc)
            _os.Config.LobbyAutoParry.AnimationFix = _bLc
        end,})
    end do
        _FH.AutoSpamParryToggle = _bKx:AddToggle({Name = "Enabled", Default = _os.Config.AutoSpamParry.Enabled, Callback = function(_bLd)
            _bgT(_bLd, false)
        end,})
        local _bLe = _os.Config.AutoSpamParry.DetectionMode
        if _bLe ~= "Distance" and _bLe ~= "Speed" then
            _bLe = "Speed" _os.Config.AutoSpamParry.DetectionMode = _bLe
        end
        _bKx:AddDropdown({Name = "Detection Mode", Default = _bLe, Values = {"Distance", "Speed"}, Callback = function(_bLf)
            _os.Config.AutoSpamParry.DetectionMode = _bLf == "Distance" and "Distance" or "Speed"
        end,})
        _bKx:AddSlider({Name = "Spam Speed", Min = 1, Max = 5, Round = 0, Default = _os.Config.AutoSpamParry.SpeedLevel, Type = "", Callback = function(_bLg)
            local _bLh = math.clamp(math.floor(_bLg + 0.5), 1, 5)
            local _bLi = {60, 90, 140, 220, 320}
            local _bLj = {6, 8, 10, 14, 18}
            _os.Config.AutoSpamParry.SpeedLevel = _bLh _os.Config.AutoSpamParry.CPS = _bLi[_bLh] _os.Config.AutoSpamParry.FastBallBoostMax = _bLj[_bLh]
        end,})
        _bKx:AddToggle({Name = "Animation Fix", Default = _os.Config.AutoSpamParry.AnimationFix, Callback = function(_bLk)
            _os.Config.AutoSpamParry.AnimationFix = _bLk
        end,})
        _bKx:AddToggle({Name = "Network Safe", Default = _os.Config.AutoSpamParry.NetworkSafe, Callback = function(_bLl)
            _os.Config.AutoSpamParry.NetworkSafe = _bLl
        end,})
        _bKx:AddButton({Name = "Reset Limiter", Callback = function()
            _Jv()
        end,})
    end do
        _FH.ManualSpamParryToggle = _bKy:AddToggle({Name = "Active", NoSave = true, Default = false, Callback = function(_bLm)
            _bia(_bLm, false)
        end,})
        _bKy:AddSlider({Name = "Spam Speed", Min = 1, Max = 15, Round = 0, Default = math.clamp(tonumber(_os.Config.ManualSpamParry.SpeedLevel) or 4, 1, 15), Type = "", Callback = function(_bLn)
            _os.Config.ManualSpamParry.SpeedLevel = math.clamp(math.floor(_bLn + 0.5), 1, 15)
        end,})
        _bKy:AddToggle({Name = "UI", Default = _os.Config.ManualSpamParry.UI, Callback = function(_bLo)
            _os.Config.ManualSpamParry.UI = _bLo _Jp:Visible(_bLo)
        end,})
        _bKy:AddKeybind({Name = "Keybind", Default = _os.Config.ManualSpamParry.Keybind, Callback = function(_bLp)
            _os.Config.ManualSpamParry.Keybind = _bLp
        end,})
        _bKy:AddToggle({Name = "Animation Fix", Default = _os.Config.ManualSpamParry.AnimationFix, Callback = function(_bLq)
            _os.Config.ManualSpamParry.AnimationFix = _bLq
        end,})
        _FH.ManualSpamStatusLabel = _bKy:AddLabel("IDLE \\226\\128\\162 MANUAL SPAM OFF", "Runtime Status")
        _FH.ManualSpamAdaptiveLabel = _bKy:AddLabel("Adaptive: waiting for network sample", "Network / Performance")
    end do
        _FH.TriggerBotToggle = _bKz:AddToggle({Name = "Active", Default = _os.Config.TriggerBot.Enabled, Callback = function(_bLr)
            _os.Config.TriggerBot.Enabled = _bLr _Jq:SetColor(_bLr)
        end,})
        _bKz:AddToggle({Name = "UI", Default = _os.Config.TriggerBot.UI, Callback = function(_bLs)
            _os.Config.TriggerBot.UI = _bLs _Jq:Visible(_bLs)
        end,})
        _bKz:AddKeybind({Name = "Keybind", Default = _os.Config.TriggerBot.Keybind, Callback = function(_bLt)
            _os.Config.TriggerBot.Keybind = _bLt
        end,})
        _bKz:AddToggle({Name = "Animation Fix", Default = _os.Config.TriggerBot.AnimationFix, Callback = function(_bLu)
            _os.Config.TriggerBot.AnimationFix = _bLu
        end,})
        _bKz:AddDivider({Color = Color3.fromRGB(50, 50, 50), Height = 1})
        _bKz:AddToggle({Name = "Infinity Detection", Default = _os.Config.TriggerBot.InfinityDetection, Callback = function(_bLv)
            _os.Config.TriggerBot.InfinityDetection = _bLv
        end,})
    end
    local _bLw = _bKe:AddSection({Name = "Visualiser", Position = "left"})
    _bLw:AddToggle({Name = "Enabled", Default = _ou.VisualisersEnabled, Callback = function(_bLx)
        _ou.VisualisersEnabled = _bLx _ou.VisualiserService:Enabled(_bLx)
    end,})
    local _bLy = _bKe:AddSection({Name = "Effects", Position = "right"})
    _bLy:AddToggle({Name = "Hit Effect", Default = _ou.HitEffectEnabled, Callback = function(_bLz)
        _ou.HitEffectEnabled = _bLz
    end,})
    local _bLA = _FH.Window:AddTab({Name = "Apex", Icon = "flame"})
    local _bLB = _bLA:AddSection({Name = "Tools", Position = "left"})
    local _bLC = _bLA:AddSection({Name = "Client Controls", Position = "right"}) do
        local _bLD
        local _bLE = false
        local function _bLF(_bLG)
            if _bLD and type(_bLD.SetValue) == "function" then
                _bLE = true pcall(_bLD.SetValue, _bLD, _bLG)
                _bLE = false
            end
        end
        _bLD = _bLB:AddToggle({Name = "Anti Lag", Default = false, Callback = function(_bLH)
            if _bLE then
                return
            end
            if _bLH and _bs.Apex.Shader and _bs.Apex.Shader.Active then
                _os.Config.Tools.AntiLag = false pcall(function()
                    _oa.new("APEX", "Anti Lag can't be enabled while a shader is on.", 4)
                end)
                task.defer(_bLF, false)
                return
            end
            _os.Config.Tools.AntiLag = _bLH
            if _bLH then
                _bcF.Enable()
            else
                _bcF.Restore()
            end
        end,})
        _bs.Apex.DisableAntiLag = function()
            if _os.Config.Tools.AntiLag then
                _os.Config.Tools.AntiLag = false _bcF.Restore()
                _bLF(false)
            end
        end
        _bLB:AddToggle({Name = "Auto Ability (Support All Abilities)", Default = false, Callback = function(_bLI)
            _os.Config.Tools.AutoAbility = _bLI _bfh.Reset()
        end,})
        _bLB:AddToggle({Name = "FOV Changer", Default = false, Callback = function(_bLJ)
            _os.Config.Tools.FOV = _bLJ
        end,})
        _bLB:AddSlider({Name = "FOV", Min = 40, Max = 120, Round = 0, Default = _os.Config.Tools.FOVValue, Type = "", Callback = function(_bLK)
            _os.Config.Tools.FOVValue = _bLK
        end,})
        _bLB:AddButton({Name = "Rejoin", Callback = function()
            task.spawn(_bfY)
        end,})
        _bLB:AddButton({Name = "Server Hop", Callback = function()
            task.spawn(_bgc)
        end,})
    end
    _bLC:AddToggle({Name = "Open Select Mode", Default = _os.Config.Tools.OpenSelectMode == true, Callback = function(_bLL)
        _bfG(_bLL)
    end,})
    _bLC:AddToggle({Name = "Fake Admin AP (Client)", Default = _os.Config.Tools.FakeAdminAP == true, Description = "Client-side visual only. Hides Hotbar.Block.UIGradient; it does not grant server admin permissions.", Callback = function(_bLM)
        _bfK(_bLM)
    end,})
    _FH.Window:AddLabel("Miscellaneous")
    local _bLN = _FH.Window:AddTab({Name = "Exclusive", Icon = "layers"})
    local _bLO = _bLN:AddSection({Name = "Animation Disabler", Position = "left"})
    _bLO:AddToggle({Name = "Disable Parry Animation", Default = false, Callback = function(_bLP)
        for _bLQ, _bLR in pairs(_ob.SwordAPI.Collection:GetDescendants()) do
            if _bLR.Name == "SuccessParry" then
                _bLR:SetAttribute("SuccessParry", not _bLP)
            end
        end
    end,})
    _bLO:AddToggle({Name = "Disable Grab Animation", Default = false, Callback = function(_bLS)
        for _bLT, _bLU in pairs(_ob.SwordAPI.Collection:GetDescendants()) do
            if _bLU.Name == "GrabParry" then
                _bLU:SetAttribute("GrabParry", not _bLS)
            end
        end
    end,})
    local _bLV = _bLN:AddSection({Name = "Optimization", Position = "left"})
    _bLV:AddToggle({Name = "No Render", Default = _oy.NoRenderEnabled, Callback = function(_bLW)
        _oy.NoRenderEnabled = _bLW
    end,})
    _bLV:AddToggle({Name = "Hide Server Rendering", Default = _oy.HideServerRendering, Callback = function(_bLX)
        _oy.HideServerRendering = _bLX
    end,})
    local _bLY = _bLN:AddSection({Name = "Stats", Position = "right"})
    _bLY:AddToggle({Name = "Ball Stats", Default = _os.Config.BallStats.Enabled, Callback = function(_bLZ)
        _os.Config.BallStats.Enabled = _bLZ _Jr:Visible(_bLZ)
    end,})
    _bLY:AddToggle({Name = "Client Stats", Default = _os.Config.ClientStats.Enabled, Callback = function(_bMa)
        _os.Config.ClientStats.Enabled = _bMa _Js:Visible(_bMa)
    end,})
    local _bMb = _bLN:AddSection({Name = "Sword Skin Changer", Position = "right"})
    _bMb:AddToggle({Name = "Enabled", Default = _ox.Enabled, Callback = function(_bMc)
        _ox.Enabled = _bMc
        if _ox.Enabled then
            _ox.System.functions.updateSword(_ox.Targets.SwordModel.ModelName)
        end
    end,})
    _bMb:AddDivider({Color = Color3.fromRGB(50, 50, 50), Height = 2})
    _bMb:AddToggle({Name = "Change Model", Default = _ox.Targets.SwordModel.Enabled, Callback = function(_bMd)
        _ox.Targets.SwordModel.Enabled = _bMd
        if _ox.Enabled then
            _ox.System.functions.updateSword(_ox.Targets.SwordModel.ModelName)
        end
    end,})
    _bMb:AddInput({Name = "Model", Default = "", Callback = function(_bMe)
        _ox.Targets.SwordModel.ModelName = _bMe
        if _ox.Enabled and _ox.Targets.SwordModel.Enabled then
            _ox.System.functions.updateSword(_ox.Targets.SwordModel.ModelName)
        end
    end,})
    _bMb:AddDivider({Color = Color3.fromRGB(50, 50, 50), Height = 1})
    _bMb:AddToggle({Name = "Change Animations", Default = _ox.Targets.SwordAnimation.Enabled, Callback = function(_bMf)
        _ox.Targets.SwordAnimation.Enabled = _bMf
        if _ox.Enabled then
            _ox.System.functions.updateSword(_ox.Targets.SwordModel.ModelName)
        end
    end,})
    _bMb:AddInput({Name = "Animation", Default = "", Callback = function(_bMg)
        _ox.Targets.SwordAnimation.AnimationName = _bMg
        if _ox.Enabled and _ox.Targets.SwordAnimation.Enabled then
            _ox.System.functions.updateSword(_ox.Targets.SwordModel.ModelName)
        end
    end,})
    _bMb:AddDivider({Color = Color3.fromRGB(50, 50, 50), Height = 1})
    _bMb:AddToggle({Name = "Change FX", Default = _ox.Targets.SwordFX.Enabled, Callback = function(_bMh)
        _ox.Targets.SwordFX.Enabled = _bMh
        if _ox.Enabled then
            _ox.System.functions.updateSword(_ox.Targets.SwordModel.ModelName)
        end
    end,})
    _bMb:AddInput({Name = "FX", Default = "", Callback = function(_bMi)
        _ox.Targets.SwordFX.FXName = _bMi
        if _ox.Enabled and _ox.Targets.SwordFX.Enabled then
            _ox.System.functions.updateSword(_ox.Targets.SwordModel.ModelName)
        end
    end,})
    _bMb:AddDivider({Color = Color3.fromRGB(50, 50, 50), Height = 2})
    _bMb:AddButton({Name = "Refresh Skin", Callback = function()
        if _ox.Enabled then
            _ox.System.functions.updateSword(_ox.Targets.SwordModel.ModelName)
        end
    end,})
    if _bJg then
        local function _bMj(_bMk)
            return setmetatable({}, {__index = function(_bMl, _bMm)
                return function(_bMn, _bMo, ...)
                    if type(_bMo) == "table" and type(_bMo.Callback) == "function" then
                        local _bMp = _bMo.Callback _bMo.Callback = function(...)
                            return _bJg.Call(_bMp, ...)
                        end
                    end
                    return _bMk[_bMm](_bMk, _bMo, ...)
                end
            end,})
        end
        local _bMq = _FH.Window:AddTab({Name = "Extras", Icon = "gift"})
        local _bMr = _bMj(_bMq:AddSection({Name = "Inventory", Position = "left"}))
        _bMr:AddToggle({Name = "Unlock All (Client)", Description = "Client-only inventory preview. Catalog and shop loading are spread across frames to reduce stutter.", Default = false, Callback = function(_bMs)
            _bJg.Flags.UnlockAllEnabled = _bMs _bJg.UnlockAll.Toggle(_bMs)
        end,})
        local _bMt = _bMj(_bMq:AddSection({Name = "Infinite Abilities", Position = "left"}))
        for _bMu, _bMv in ipairs(_bJh) do
            local _bMw = "Inf " .. _bMv
            if _bMv == "Blink" then
                _bMw = "Inf Blink"
            end
            _bMt:AddToggle({Name = _bMw, Default = false, Callback = function(_bMx)
                _bJi.Enabled[_bMv] = _bMx
                local _bMy, _bMz, _bMA = pcall(_bJU, _bMv, _bMx)
                if not _bMy or _bMz == false then
                    warn("[Apex] " .. _bMv .. " cooldown update failed: " .. tostring(_bMz))
                    _oa.new("Apex", _bMv .. " cooldown data was not found.", 4)
                elseif _bMv == "Blink" and _bMx and _bMA == false then
                    _oa.new("Apex", "Blink cooldown is changed, but its charge counter was not found.", 5)
                end
            end,})
        end
        _bMt:AddLabel("Client cooldown data only. Original skill scripts keep their animations and visual effects.")
        _bMt:AddLabel("Blink also attempts to refresh its separate client-side charge counter; if the game changes that script, it may remain limited to 3 charges.")
        local _bMB = _bMj(_bMq:AddSection({Name = "Auto Rewards", Position = "left"}))
        for _bMC, _bMD in pairs(_bJg.Rewards.Items) do
            _bMB:AddToggle({Name = _bMD.Name, Default = false, Callback = function(_bME)
                _bJg.Flags[_bMD.ID] = _bME _bJg.Rewards.Toggle()
            end,})
        end
        local _bMF = _bMj(_bMq:AddSection({Name = "Ability ESP", Position = "left"}))
        _bMF:AddToggle({Name = "Ability ESP", Default = false, Callback = function(_bMG)
            _bJg.Flags.AbilityESPEnabled = _bMG _bJg.Visuals.Toggle(_bMG)
            _bJg.Visuals.RefreshLoop()
        end,})
        _bMF:AddToggle({Name = "Show Names", Default = false, Callback = function(_bMH)
            _bJg.Flags.AbilityESPShowNames = _bMH _bJg.Visuals.Toggle()
            _bJg.Visuals.RefreshLoop()
        end,})
        _bMF:AddSlider({Name = "Icon Size", Min = 20, Max = 60, Round = 1, Default = 34, Callback = function(_bMI)
            _bJg.Flags.AbilityESPIconSize = _bMI pcall(_bJg.Visuals.UpdateSizes)
        end,})
        _bMF:AddSlider({Name = "Text Size", Min = 8, Max = 20, Round = 1, Default = 13, Callback = function(_bMJ)
            _bJg.Flags.AbilityESPTextSize = _bMJ pcall(_bJg.Visuals.UpdateSizes)
        end,})
        _bMF:AddSlider({Name = "Name Size", Min = 6, Max = 30, Round = 0, Default = 12, Callback = function(_bMK)
            _bJg.Flags.AbilityESPNameSize = _bMK pcall(_bJg.Visuals.UpdateSizes)
        end,})
        _bMF:AddToggle({Name = "Short Names", Default = false, Callback = function(_bML)
            _bJg.Flags.AbilityESPShortNames = _bML pcall(_bJg.Visuals.RefreshESP)
        end,})
        local _bMM = _bMj(_bMq:AddSection({Name = "Avatar Changer", Position = "right"}))
        _bMM:AddToggle({Name = "Avatar Changer", Default = false, Callback = function(_bMN)
            _bJg.Flags.AvatarEnabled = _bMN _bJg.Avatar.Toggle(_bMN)
        end,})
        _bMM:AddToggle({Name = "Korblox/Headless", Default = false, Callback = function(_bMO)
            _bJg.Flags.KHEnabled = _bMO _bJg.Avatar.ToggleKH(_bMO)
        end,})
        _bMM:AddInput({Name = "Avatar User/ID", Default = "", Placeholder = "user/userid", FireOnEnter = true, FireOnLostFocus = true, Callback = function(_bMP)
            _bJg.Flags.AvatarUser = _bMP
            if _bJg.Flags.AvatarEnabled then
                task.spawn(_bJg.Avatar.Apply)
            end
        end,})
        local _bMQ = _bMj(_bMq:AddSection({Name = "Custom Streak", Position = "right"}))
        _bMQ:AddToggle({Name = "Enabled", Default = false, Callback = function(_bMR)
            _bJg.Flags.CustomStreakEnabled = _bMR _bJg.Streak.Toggle(_bMR)
        end,})
        _bMQ:AddInput({Name = "Streak", Default = "", Placeholder = "Streak here", Numeric = true, FireOnEnter = true, FireOnLostFocus = true, Callback = function(_bMS)
            _bJg.Flags.CustomStreak = _bMS
            if _bJg.Flags.CustomStreakEnabled then
                _bJg.Streak.Toggle(true)
            end
        end,})
        local _bMT = _bMj(_bMq:AddSection({Name = "Misc", Position = "right"}))
        _bMT:AddToggle({Name = "Auto Vote Map", Default = false, Callback = function(_bMU)
            _bJg.AutoPlay.ToggleVote(_bMU)
        end,})
        _bMT:AddToggle({Name = "Anti AFK", Default = false, Callback = function(_bMV)
            _bJg.AFK.Toggle(_bMV)
        end,})
        _bMT:AddToggle({Name = "Low Impact Extras", Description = "Batches Unlock All loading, spreads Ability ESP updates, and slows background polling when needed.", Default = _bJg.Flags.LowImpactExtras ~= false, Callback = function(_bMW)
            _bJg.Flags.LowImpactExtras = _bMW
        end,})
        _bMT:AddButton({Name = "Unlock FPS", Description = "Sets the client FPS cap to 999; this does not reduce FPS drops and may increase GPU/CPU load. Use Low Impact Extras to reduce script stutter.", Callback = function()
            local _bMX, _bMY = pcall(function()
                if type(setfpscap) ~= "function" then
                    error("This executor does not support setfpscap")
                end
                setfpscap(999)
            end)
            if _bMX then
                _oa.new("Apex", "FPS cap set to 999.", 5)
            else
                _oa.new("Apex", "Unlock FPS failed: " .. tostring(_bMY), 5)
            end
        end,})
    end
    local _bMZ = _FH.Window:AddTab({Name = "News", Icon = "newspaper"})
    _Jn:ExcludeTab(_bMZ)
    local _bNa = _bMZ:AddSection({Name = "What's New - v2.37", Position = "left"})
    _bNa:AddLabel("v1.73: Rain and snow visual effects have been improved.")
    _bNa:AddLabel("v1.74: Guardian Dragon detection stability has been improved.")
    _bNa:AddLabel("v1.81: Auto Parry timing options have been refined.")
    _bNa:AddLabel("v1.83: Interface text and presentation have been refined.")
    _bNa:AddLabel("v1.84: Window controls and Settings layout have been refined.")
    _bNa:AddLabel("v2.02: Parry event handling and repeated-send protection have been improved.")
    _bNa:AddLabel("v2.03: Movement controls and lobby parry consistency have been improved.")
    _bNa:AddLabel("v2.09: Fixed scrolling inside the selected tab content; retained black / neon-cyan theme.")
    _bNa:AddLabel("v2.10: Replaced missing tab image icons with clear symbol icons and added animated cyan text shimmer.")
    _bNa:AddLabel("v2.15: Fixed Manual Spam worker ownership, Auto Spam conflicts and session-only activation. Added animated text shimmer and improved inner-page scroll measurement.")
    _bNa:AddLabel("v2.17: Replaced sidebar symbol placeholders with Roblox Creator Store decal thumbnails and added a safe fallback when an icon cannot load.")
    _bNa:AddLabel("v2.19: Tornado Detection now releases Auto Parry to its normal checks only below 8.5ms time-to-impact.")
    _bNa:AddLabel("v2.21: Tab icons now use bundled Lucide image asset IDs directly instead of decal thumbnails.")
    _bNa:AddLabel("v2.22: Restored the Infinite Abilities controls for Thunder Dash, Super Jump, Dash, and Blink.")
    _bNa:AddLabel("v2.23: Added actual Lucide ImageLabels to the active tab buttons, a bright multi-colour text-motion palette, and Manual Spam speed levels 11-15.")
    _bNa:AddLabel("v2.25: Adaptive high-speed prediction lead and faster event re-check for incoming balls at 250+ studs/s; 24-stud configured Accuracy cap retained and Anti-Curve suspicion is respected.")
    _bNa:AddLabel("v2.29: Added Apex Admin Message. Admin announcements appear in Roblox chat and on-screen with a notice sound, with duplicate protection and an expiry timer.")
    _bNa:AddLabel("v2.30: Added Google Admin accounts, removed the legacy INVISHUB loader URL, and restricted remote rejoin to the Blade Ball universe only.")
    _bNa:AddLabel("v2.31: Improved FPS-based timing and added a per-ball repeat guard to prevent duplicate parries.")
    _bNa:AddLabel("v2.32: Close-redirect re-arm, upward-launch range-speed hysteresis, and rising-away direction gating; core Virex formula and 14.5-stud clash range retained.")
    _bNa:AddLabel("v2.33: Exact Virex speed/accuracy/ping radius, 1.21x downward-dive range, normal 3D checks within 15 studs below, and immediate global Guardian Dragon Auto Parry pause.")
    _bNa:AddLabel("v2.36: Virex-matched parry logic; hard per-ball anti-repeat survives target flips; removed cross-ball global time gate; no VisualCD.")
    _bNa:AddLabel("v2.38: Restored v1.64 global Auto Parry anti-repeat: one successful-send latch releases on a real target change or 1-second timeout. Preserved v2.36 target deduplication and ParrySuccessAll target probes.")
    _bNa:AddLabel("Apex continues to receive gameplay, interface, and stability improvements.")
    _bNa:AddLabel("Visual updates and customization options are refined across releases.")
    _bNa:AddLabel("For announcements and support, use the official Apex community channels.")
    local _bNb = _FH.Window:AddTab({Name = "Settings", Icon = "settings"})
    local _bNc = _bNb:AddSection({Name = "Automatic Config", Position = "left"})
    _bs.Apex.BuildConfigSection(_bNc)
    local _bNd = _bNb:AddSection({Name = "Window", Position = "right"})
    _bs.Apex.BuildWindowSection(_bNd)
    local _bNe = _bNb:AddSection({Name = "Auto Execute", Position = "left"})
    _bs.Apex.BuildAutoExecSection(_bNe)
    local _bNf = _bNb:AddSection({Name = "Parry System", Position = "right"})
    _bNf:AddDropdown({Name = "Method", Default = _os.Config.ParrySettings.ParryMethod, Values = {"Legit", "Blatant"}, Callback = function(_bNg)
        _os.Config.ParrySettings.ParryMethod = _bNg
    end,})
    _bNf:AddDivider({Color = Color3.fromRGB(50, 50, 50), Height = 2})
    _bNf:AddButton({Name = "Refetch function", Callback = function()
        _oa.new("Apex", "Attempting to re-fetch parry function, might cause a possible freeze", 5)
        local _bNh = _od()
        _oc.ParryFunction = _bNh.ParryFunction _oc.ParryRemote = _bNh.ParryRemote
        if _oc.ParryFunction and _oc.ParryRemote then
            _oa.new("Apex", "Successfully fetched game data.", 5)
        else
            _oa.new("Apex", "Failed to fetch game data, please check developer console.", 5)
        end
    end,})
    _bNf:AddDivider({Color = Color3.fromRGB(50, 50, 50), Height = 1})
    _bNf:AddDropdown({Name = "Curve Direction", Default = _os.Config.ParrySettings.ParryCurveDirection, Values = {"Camera", "Straight", "Up", "Down", "Left", "Right", "Backward", "Back + Up", "Accelerate", "Decelerate", "Random"}, Callback = function(_bNi)
        _os.Config.ParrySettings.ParryCurveDirection = _bNi
    end,})
    _bNf:AddToggle({Name = "Safe Mode", Default = _os.Config.ParrySettings.SafeMode, Callback = function(_bNj)
        _os.Config.ParrySettings.SafeMode = _bNj
    end,})
    local _bNk = _bNb:AddSection({Name = "Animation Fix", Position = "left"})
    _bNk:AddSlider({Name = "Max Rate", Min = 30, Max = 240, Round = 1, Default = _Jt.Rate, Type = " FPS", Callback = function(_bNl)
        _Jt.Rate = _bNl
    end,})
    _bNk:AddToggle({Name = "Spam FE", Default = _Jt.FEMode, Callback = function(_bNm)
        _Jt.FEMode = _bNm
    end,})
    local _bNn = _bNb:AddSection({Name = "Maintenance", Position = "right"})
    _bNn:AddButton({Name = "Clear Cache", Callback = function()
        _Ju()
    end,})
    _bNn:AddButton({Name = "Unload", Callback = function()
        _Jw()
    end,})
    local _bNo = _FH.Window:AddTab({Name = "Language", Icon = "languages"})
    _Jn:ExcludeTab(_bNo)
    local _bNp = _bNo:AddSection({Name = "MyMemory Translation", Position = "left"})
    _bNp:AddLabel("Translate the GUI using MyMemory. No API token or extra website is required.")
    _bNp:AddLabel("Anonymous free limit: 5,000 characters/day. Each request supports up to 500 UTF-8 bytes.")
    _bNp:AddDropdown({Name = "Target Language", Default = "English (Original)", Values = {"English (Original)", "\\224\\185\\132\\224\\184\\151\\224\\184\\162 (Thai)", "Portugu\\195\\170s (Brazil)", "Espa\\195\\177ol (Spanish)", "\\208\\160\\209\\131\\209\\129\\209\\129\\208\\186\\208\\184\\208\\185 (Russian)", "Bahasa Indonesia", "Ti\\225\\186\\191ng Vi\\225\\187\\135t", "Fran\\195\\167ais (French)", "Deutsch (German)", "\\230\\151\\165\\230\\156\\172\\232\\170\\158 (Japanese)", "\\237\\149\\156\\234\\181\\173\\236\\150\\180 (Korean)", "\\231\\174\\128\\228\\189\\147\\228\\184\\173\\230\\150\\135 (Chinese)", "\\231\\185\\129\\233\\171\\148\\228\\184\\173\\230\\150\\135 (Traditional Chinese)", "T\\195\\188rk\\195\\167e (Turkish)", "\\216\\167\\217\\132\\216\\185\\216\\177\\216\\168\\217\\138\\216\\169 (Arabic)",}, Callback = function(_bNq)
        _Jn:SetLanguage(_bNq)
    end,})
    _bNp:AddToggle({Name = "Auto Translate GUI", Default = true, Callback = function(_bNr)
        _Jn:SetEnabled(_bNr)
    end,})
    local _bNs = _bNp:AddLabel("Status: English (original). Select a target language.")
    _Jn:SetStatusLabel(_bNs)
    local _bNt = _bNp:AddLabel("Today's MyMemory: CHECKING | Waiting for first live check")
    _Jn:SetHealthStatusLabel(_bNt)
    _bNp:AddButton({Name = "Check MyMemory Availability", Callback = function()
        _Jn:CheckAvailability()
    end,})
    _bNp:AddLabel("Auto-check every 10 minutes. Each live check uses 1 character from the daily quota.")
    _bNp:AddLabel("MyMemory does not provide an exact remaining-character counter; status confirms live availability only.")
    _bNp:AddButton({Name = "Translate / Refresh GUI", Callback = function()
        _Jn:Refresh()
    end,})
    local _bNu = "Hello, how are you?" _bNp:AddInput({Name = "Test Text", Default = _bNu, Placeholder = "Enter text to test", Callback = function(_bNv)
        _bNu = tostring(_bNv or "")
    end,})
    _bNp:AddButton({Name = "Test MyMemory", Callback = function()
        _Jn:TranslateTest(_bNu)
    end,})
    local _bNw = _bNo:AddSection({Name = "Cache & Help", Position = "right"})
    _bNw:AddButton({Name = "Clear Translation Cache", Callback = function()
        _Jn:ClearCache()
    end,})
    _bNw:AddLabel("Translations are cached and saved to a local JSON file when executor file access is available.")
    _bNw:AddLabel("Source language is English. Switch back to English (Original) to restore the original GUI text.")
end do
    _FH.SpamUI.ScreenGui = Instance.new("ScreenGui")
    _FH.SpamUI.ScreenGui.Name = "ScreenGui" _FH.SpamUI.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling _FH.SpamUI.ScreenGui.ResetOnSpawn = false _FH.SpamUI.ScreenGui.IgnoreGuiInset = true _bs:ConfigureScreenGui(_FH.SpamUI.ScreenGui)
    _h(_FH.SpamUI.ScreenGui)
    _bs.ProtectGui(_FH.SpamUI.ScreenGui)
    _FH.SpamUI.Handler = Instance.new("CanvasGroup")
    _FH.SpamUI.Handler.Name = "Handler" _FH.SpamUI.Handler.Position = UDim2.new(0.5, 0, 0.5, 0)
    _FH.SpamUI.Handler.Size = UDim2.new(0, 140, 0, 80)
    _FH.SpamUI.Handler.BackgroundColor3 = Color3.new(1, 1, 1)
    _FH.SpamUI.Handler.BackgroundTransparency = 1 _FH.SpamUI.Handler.BorderSizePixel = 0 _FH.SpamUI.Handler.BorderColor3 = Color3.new(0, 0, 0)
    _FH.SpamUI.Handler.AnchorPoint = Vector2.new(0.5, 0.5)
    _FH.SpamUI.Handler.Transparency = 1 _FH.SpamUI.Handler.ClipsDescendants = true _FH.SpamUI.Handler.Active = true _FH.SpamUI.Handler.Parent = _FH.SpamUI.ScreenGui
    local _bNx = Instance.new("UICorner")
    _bNx.Name = "UICorner" _bNx.CornerRadius = UDim.new(0, 9)
    _bNx.Parent = _FH.SpamUI.Handler
    local _bNy = Instance.new("Frame")
    _bNy.Name = "ButtonFrame" _bNy.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bNy.Size = UDim2.new(1, 0, 1, 0)
    _bNy.BackgroundColor3 = Color3.new(0.0470588, 0.0470588, 0.0470588)
    _bNy.BackgroundTransparency = 0.1 _bNy.BorderSizePixel = 0 _bNy.BorderColor3 = Color3.new(0, 0, 0)
    _bNy.AnchorPoint = Vector2.new(0.5, 0.5)
    _bNy.Transparency = 0.1 _bNy.Parent = _FH.SpamUI.Handler _FH.SpamUI.SpamButton = Instance.new("TextButton")
    _FH.SpamUI.SpamButton.Name = "SpamButton" _FH.SpamUI.SpamButton.Position = UDim2.new(0.5, 0, 0.5, 0)
    _FH.SpamUI.SpamButton.Size = UDim2.new(1, - 15, 1, - 15)
    _FH.SpamUI.SpamButton.BackgroundColor3 = Color3.new(152 / 255, 152 / 255, 152 / 255)
    _FH.SpamUI.SpamButton.BackgroundTransparency = 0.75 _FH.SpamUI.SpamButton.BorderSizePixel = 0 _FH.SpamUI.SpamButton.BorderColor3 = Color3.new(0, 0, 0)
    _FH.SpamUI.SpamButton.AnchorPoint = Vector2.new(0.5, 0.5)
    _FH.SpamUI.SpamButton.TextTransparency = 0.25 _FH.SpamUI.SpamButton.Text = "SPAM" _FH.SpamUI.SpamButton.TextColor3 = Color3.new(1, 1, 1)
    _FH.SpamUI.SpamButton.TextSize = 18 _FH.SpamUI.SpamButton.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    _FH.SpamUI.SpamButton.TextScaled = false _FH.SpamUI.SpamButton.TextWrapped = true _FH.SpamUI.SpamButton.Parent = _bNy
    local _bNz = Instance.new("UICorner")
    _bNz.Name = "UICorner" _bNz.CornerRadius = UDim.new(0, 9)
    _bNz.Parent = _FH.SpamUI.SpamButton
    local _bNA = Instance.new("UIStroke")
    _bNA.Name = "UIStroke" _bNA.Color = Color3.new(152 / 255, 152 / 255, 152 / 255)
    _bNA.Transparency = 0.5 _bNA.ApplyStrokeMode = Enum.ApplyStrokeMode.Border _bNA.Parent = _FH.SpamUI.SpamButton
    local _bNB = Instance.new("UIStroke")
    _bNB.Name = "UIStroke" _bNB.Color = Color3.new(0, 0.0980392, 0.133333)
    _bNB.Transparency = 0.85 _bNB.Parent = _FH.SpamUI.Handler
    local _bNC = Instance.new("UIAspectRatioConstraint")
    _bNC.Name = "UIAspectRatioConstraint" _bNC.AspectRatio = 2 _bNC.Parent = _FH.SpamUI.Handler
    local function _bND()
        _bia(not _os.Config.ManualSpamParry.Spamming, true)
    end
    _FH.SpamUI.SpamButton.MouseButton1Click:Connect(_bND)
    _bbA(_FH.SpamUI.Handler, _FH.SpamUI.Handler, 0.2)
end do
    _FH.TriggerBotUI.ScreenGui = Instance.new("ScreenGui")
    _FH.TriggerBotUI.ScreenGui.Name = "TriggerScreenGui" _FH.TriggerBotUI.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling _FH.TriggerBotUI.ScreenGui.ResetOnSpawn = false _FH.TriggerBotUI.ScreenGui.IgnoreGuiInset = true _bs:ConfigureScreenGui(_FH.TriggerBotUI.ScreenGui)
    _h(_FH.TriggerBotUI.ScreenGui)
    _bs.ProtectGui(_FH.TriggerBotUI.ScreenGui)
    _FH.TriggerBotUI.Handler = Instance.new("CanvasGroup")
    _FH.TriggerBotUI.Handler.Name = "TriggerHandler" _FH.TriggerBotUI.Handler.Position = UDim2.new(0.3, 0, 0.5, 0)
    _FH.TriggerBotUI.Handler.Size = UDim2.new(0, 140, 0, 80)
    _FH.TriggerBotUI.Handler.BackgroundColor3 = Color3.new(1, 1, 1)
    _FH.TriggerBotUI.Handler.BackgroundTransparency = 1 _FH.TriggerBotUI.Handler.BorderSizePixel = 0 _FH.TriggerBotUI.Handler.BorderColor3 = Color3.new(0, 0, 0)
    _FH.TriggerBotUI.Handler.AnchorPoint = Vector2.new(0.5, 0.5)
    _FH.TriggerBotUI.Handler.Transparency = 1 _FH.TriggerBotUI.Handler.ClipsDescendants = true _FH.TriggerBotUI.Handler.Active = true _FH.TriggerBotUI.Handler.Parent = _FH.TriggerBotUI.ScreenGui
    local _bNE = Instance.new("UICorner")
    _bNE.Name = "UICorner" _bNE.CornerRadius = UDim.new(0, 9)
    _bNE.Parent = _FH.TriggerBotUI.Handler
    local _bNF = Instance.new("Frame")
    _bNF.Name = "TriggerButtonFrame" _bNF.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bNF.Size = UDim2.new(1, 0, 1, 0)
    _bNF.BackgroundColor3 = Color3.new(0.0470588, 0.0470588, 0.0470588)
    _bNF.BackgroundTransparency = 0.1 _bNF.BorderSizePixel = 0 _bNF.BorderColor3 = Color3.new(0, 0, 0)
    _bNF.AnchorPoint = Vector2.new(0.5, 0.5)
    _bNF.Transparency = 0.1 _bNF.Parent = _FH.TriggerBotUI.Handler _FH.TriggerBotUI.TriggerButton = Instance.new("TextButton")
    _FH.TriggerBotUI.TriggerButton.Name = "TriggerButton" _FH.TriggerBotUI.TriggerButton.Position = UDim2.new(0.5, 0, 0.5, 0)
    _FH.TriggerBotUI.TriggerButton.Size = UDim2.new(1, - 15, 1, - 15)
    _FH.TriggerBotUI.TriggerButton.BackgroundColor3 = Color3.new(152 / 255, 152 / 255, 152 / 255)
    _FH.TriggerBotUI.TriggerButton.BackgroundTransparency = 0.75 _FH.TriggerBotUI.TriggerButton.BorderSizePixel = 0 _FH.TriggerBotUI.TriggerButton.BorderColor3 = Color3.new(0, 0, 0)
    _FH.TriggerBotUI.TriggerButton.AnchorPoint = Vector2.new(0.5, 0.5)
    _FH.TriggerBotUI.TriggerButton.TextTransparency = 0.25 _FH.TriggerBotUI.TriggerButton.Text = "TRIGGER BOT" _FH.TriggerBotUI.TriggerButton.TextColor3 = Color3.new(1, 1, 1)
    _FH.TriggerBotUI.TriggerButton.TextSize = 18 _FH.TriggerBotUI.TriggerButton.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    _FH.TriggerBotUI.TriggerButton.TextScaled = false _FH.TriggerBotUI.TriggerButton.TextWrapped = true _FH.TriggerBotUI.TriggerButton.Parent = _bNF
    local _bNG = Instance.new("UICorner")
    _bNG.Name = "UICorner" _bNG.CornerRadius = UDim.new(0, 9)
    _bNG.Parent = _FH.TriggerBotUI.TriggerButton
    local _bNH = Instance.new("UIStroke")
    _bNH.Name = "UIStroke" _bNH.Color = Color3.new(152 / 255, 152 / 255, 152 / 255)
    _bNH.Transparency = 0.5 _bNH.ApplyStrokeMode = Enum.ApplyStrokeMode.Border _bNH.Parent = _FH.TriggerBotUI.TriggerButton
    local _bNI = Instance.new("UIStroke")
    _bNI.Name = "UIStroke" _bNI.Color = Color3.new(0, 0.0980392, 0.133333)
    _bNI.Transparency = 0.85 _bNI.Parent = _FH.TriggerBotUI.Handler
    local _bNJ = Instance.new("UIAspectRatioConstraint")
    _bNJ.Name = "UIAspectRatioConstraint" _bNJ.AspectRatio = 2 _bNJ.Parent = _FH.TriggerBotUI.Handler
    local function _bNK()
        _os.Config.TriggerBot.Enabled = not _os.Config.TriggerBot.Enabled _FH.TriggerBotToggle:SetValue(_os.Config.TriggerBot.Enabled)
        _Jq:SetColor(_os.Config.TriggerBot.Enabled)
    end
    _FH.TriggerBotUI.TriggerButton.MouseButton1Click:Connect(_bNK)
    _bbA(_FH.TriggerBotUI.Handler, _FH.TriggerBotUI.Handler, 0.2)
end do
    _FH.BallStats.ScreenGui = Instance.new("ScreenGui")
    _FH.BallStats.ScreenGui.Name = "BallStatsUI" _FH.BallStats.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling _FH.BallStats.ScreenGui.ResetOnSpawn = false _FH.BallStats.ScreenGui.IgnoreGuiInset = true _bs:ConfigureScreenGui(_FH.BallStats.ScreenGui)
    _FH.BallStats.ScreenGui.Enabled = false _h(_FH.BallStats.ScreenGui)
    _bs.ProtectGui(_FH.BallStats.ScreenGui)
    _FH.BallStats.Handler = Instance.new("CanvasGroup")
    _FH.BallStats.Handler.Name = "Handler" _FH.BallStats.Handler.Position = UDim2.new(0.5, 0, 0.5, 0)
    _FH.BallStats.Handler.Size = UDim2.new(0, 170, 0, 90)
    _FH.BallStats.Handler.BackgroundColor3 = Color3.new(1, 1, 1)
    _FH.BallStats.Handler.BackgroundTransparency = 1 _FH.BallStats.Handler.BorderSizePixel = 0 _FH.BallStats.Handler.BorderColor3 = Color3.new(0, 0, 0)
    _FH.BallStats.Handler.AnchorPoint = Vector2.new(0.5, 0.5)
    _FH.BallStats.Handler.ClipsDescendants = true _FH.BallStats.Handler.Active = true _FH.BallStats.Handler.Parent = _FH.BallStats.ScreenGui
    local _bNL = Instance.new("UICorner")
    _bNL.Name = "UICorner" _bNL.CornerRadius = UDim.new(0, 9)
    _bNL.Parent = _FH.BallStats.Handler
    local _bNM = Instance.new("Frame")
    _bNM.Name = "MainFrame" _bNM.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bNM.Size = UDim2.new(1, 0, 1, 0)
    _bNM.BackgroundColor3 = Color3.new(0.0470588, 0.0470588, 0.0470588)
    _bNM.BackgroundTransparency = 0.1 _bNM.BorderSizePixel = 0 _bNM.BorderColor3 = Color3.new(0, 0, 0)
    _bNM.AnchorPoint = Vector2.new(0.5, 0.5)
    _bNM.Parent = _FH.BallStats.Handler
    local _bNN = Instance.new("Frame")
    _bNN.Name = "LabelFrame" _bNN.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bNN.Size = UDim2.new(1, - 15, 1, - 15)
    _bNN.BackgroundColor3 = Color3.new(1, 1, 1)
    _bNN.BackgroundTransparency = 1 _bNN.BorderSizePixel = 0 _bNN.BorderColor3 = Color3.new(0, 0, 0)
    _bNN.AnchorPoint = Vector2.new(0.5, 0.5)
    _bNN.Parent = _bNM
    local _bNO = Instance.new("Frame")
    _bNO.Name = "Speed" _bNO.Size = UDim2.new(1, 0, 0.5, 0)
    _bNO.BackgroundColor3 = Color3.new(1, 1, 1)
    _bNO.BackgroundTransparency = 1 _bNO.BorderSizePixel = 0 _bNO.BorderColor3 = Color3.new(0, 0, 0)
    _bNO.Parent = _bNN
    local _bNP = Instance.new("TextLabel")
    _bNP.Name = "Title" _bNP.Position = UDim2.new(0.5, 0, 0, 10)
    _bNP.Size = UDim2.new(1, 0, 0, 10)
    _bNP.BackgroundColor3 = Color3.new(1, 1, 1)
    _bNP.BackgroundTransparency = 1 _bNP.BorderSizePixel = 0 _bNP.BorderColor3 = Color3.new(0, 0, 0)
    _bNP.AnchorPoint = Vector2.new(0.5, 0.5)
    _bNP.Text = "CURRENT SPEED" _bNP.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _bNP.TextSize = 14 _bNP.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _bNP.TextXAlignment = Enum.TextXAlignment.Left _bNP.Parent = _bNO _FH.BallStats.SpeedValue = Instance.new("TextLabel")
    _FH.BallStats.SpeedValue.Name = "Value" _FH.BallStats.SpeedValue.Position = UDim2.new(0.5, 0, 1, 0)
    _FH.BallStats.SpeedValue.Size = UDim2.new(1, 0, 0, 20)
    _FH.BallStats.SpeedValue.BackgroundColor3 = Color3.new(1, 1, 1)
    _FH.BallStats.SpeedValue.BackgroundTransparency = 1 _FH.BallStats.SpeedValue.BorderSizePixel = 0 _FH.BallStats.SpeedValue.BorderColor3 = Color3.new(0, 0, 0)
    _FH.BallStats.SpeedValue.AnchorPoint = Vector2.new(0.5, 1)
    _FH.BallStats.SpeedValue.Text = "0" _FH.BallStats.SpeedValue.TextColor3 = Color3.fromRGB(255, 255, 255)
    _FH.BallStats.SpeedValue.TextSize = 20 _FH.BallStats.SpeedValue.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _FH.BallStats.SpeedValue.TextXAlignment = Enum.TextXAlignment.Left _FH.BallStats.SpeedValue.Parent = _bNO
    local _bNQ = Instance.new("Frame")
    _bNQ.Name = "PeakSpeed" _bNQ.Position = UDim2.new(0, 0, 0.5, 0)
    _bNQ.Size = UDim2.new(1, 0, 0.5, 0)
    _bNQ.BackgroundColor3 = Color3.new(1, 1, 1)
    _bNQ.BackgroundTransparency = 1 _bNQ.BorderSizePixel = 0 _bNQ.BorderColor3 = Color3.new(0, 0, 0)
    _bNQ.Parent = _bNN _FH.BallStats.PeakSpeedValue = Instance.new("TextLabel")
    _FH.BallStats.PeakSpeedValue.Name = "Value" _FH.BallStats.PeakSpeedValue.Position = UDim2.new(0.5, 0, 1, 0)
    _FH.BallStats.PeakSpeedValue.Size = UDim2.new(1, 0, 0, 20)
    _FH.BallStats.PeakSpeedValue.BackgroundColor3 = Color3.new(1, 1, 1)
    _FH.BallStats.PeakSpeedValue.BackgroundTransparency = 1 _FH.BallStats.PeakSpeedValue.BorderSizePixel = 0 _FH.BallStats.PeakSpeedValue.BorderColor3 = Color3.new(0, 0, 0)
    _FH.BallStats.PeakSpeedValue.AnchorPoint = Vector2.new(0.5, 1)
    _FH.BallStats.PeakSpeedValue.Text = "0" _FH.BallStats.PeakSpeedValue.TextColor3 = Color3.fromRGB(255, 255, 255)
    _FH.BallStats.PeakSpeedValue.TextSize = 20 _FH.BallStats.PeakSpeedValue.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _FH.BallStats.PeakSpeedValue.TextXAlignment = Enum.TextXAlignment.Left _FH.BallStats.PeakSpeedValue.Parent = _bNQ
    local _bNR = Instance.new("TextLabel")
    _bNR.Name = "Title" _bNR.Position = UDim2.new(0.5, 0, 0, 10)
    _bNR.Size = UDim2.new(1, 0, 0, 10)
    _bNR.BackgroundColor3 = Color3.new(1, 1, 1)
    _bNR.BackgroundTransparency = 1 _bNR.BorderSizePixel = 0 _bNR.BorderColor3 = Color3.new(0, 0, 0)
    _bNR.AnchorPoint = Vector2.new(0.5, 0.5)
    _bNR.Text = "PEAK SPEED" _bNR.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _bNR.TextSize = 14 _bNR.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _bNR.TextXAlignment = Enum.TextXAlignment.Left _bNR.Parent = _bNQ
    local _bNS = Instance.new("UIStroke")
    _bNS.Name = "UIStroke" _bNS.Color = Color3.new(0, 0.0980392, 0.133333)
    _bNS.Transparency = 0.85 _bNS.Parent = _FH.BallStats.Handler _bbA(_FH.BallStats.Handler, _FH.BallStats.Handler, 0.2)
end do
    _FH.StatsUI.ScreenGui = Instance.new("ScreenGui")
    _FH.StatsUI.ScreenGui.Name = "StatsUI" _FH.StatsUI.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling _FH.StatsUI.ScreenGui.ResetOnSpawn = false _FH.StatsUI.ScreenGui.IgnoreGuiInset = true _bs:ConfigureScreenGui(_FH.StatsUI.ScreenGui)
    _FH.StatsUI.ScreenGui.Enabled = false _h(_FH.StatsUI.ScreenGui)
    _bs.ProtectGui(_FH.StatsUI.ScreenGui)
    _FH.StatsUI.Handler = Instance.new("CanvasGroup")
    _FH.StatsUI.Handler.Name = "Handler" _FH.StatsUI.Handler.Position = UDim2.new(0.5, 0, 0.5, 0)
    _FH.StatsUI.Handler.Size = UDim2.new(0, 327, 0, 45)
    _FH.StatsUI.Handler.BackgroundColor3 = Color3.new(1, 1, 1)
    _FH.StatsUI.Handler.BackgroundTransparency = 1 _FH.StatsUI.Handler.BorderSizePixel = 0 _FH.StatsUI.Handler.BorderColor3 = Color3.new(0, 0, 0)
    _FH.StatsUI.Handler.AnchorPoint = Vector2.new(0.5, 0.5)
    _FH.StatsUI.Handler.ClipsDescendants = true _FH.StatsUI.Handler.Active = true _FH.StatsUI.Handler.Parent = _FH.StatsUI.ScreenGui
    local _bNT = Instance.new("UICorner")
    _bNT.Name = "UICorner" _bNT.CornerRadius = UDim.new(0, 9)
    _bNT.Parent = _FH.StatsUI.Handler
    local _bNU = Instance.new("Frame")
    _bNU.Name = "MainFrame" _bNU.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bNU.Size = UDim2.new(1, 0, 1, 0)
    _bNU.BackgroundColor3 = Color3.new(0.0470588, 0.0470588, 0.0470588)
    _bNU.BackgroundTransparency = 0.10000000149011612 _bNU.BorderSizePixel = 0 _bNU.BorderColor3 = Color3.new(0, 0, 0)
    _bNU.AnchorPoint = Vector2.new(0.5, 0.5)
    _bNU.Parent = _FH.StatsUI.Handler
    local _bNV = Instance.new("Frame")
    _bNV.Name = "LabelFrame" _bNV.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bNV.Size = UDim2.new(1, - 15, 1, - 15)
    _bNV.BackgroundColor3 = Color3.new(1, 1, 1)
    _bNV.BackgroundTransparency = 1 _bNV.BorderSizePixel = 0 _bNV.BorderColor3 = Color3.new(0, 0, 0)
    _bNV.AnchorPoint = Vector2.new(0.5, 0.5)
    _bNV.Parent = _bNU
    local _bNW = Instance.new("Frame")
    _bNW.Name = "FPS" _bNW.Position = UDim2.new(0, 0, 0.5, 0)
    _bNW.Size = UDim2.new(0, 78, 1, 0)
    _bNW.BackgroundColor3 = Color3.new(1, 1, 1)
    _bNW.BackgroundTransparency = 1 _bNW.BorderSizePixel = 0 _bNW.BorderColor3 = Color3.new(0, 0, 0)
    _bNW.AnchorPoint = Vector2.new(0, 0.5)
    _bNW.Parent = _bNV
    local _bNX = Instance.new("TextLabel")
    _bNX.Name = "Title" _bNX.Position = UDim2.new(0.5, 0, 0, 0)
    _bNX.Size = UDim2.new(1, 0, 0, 10)
    _bNX.BackgroundColor3 = Color3.new(1, 1, 1)
    _bNX.BackgroundTransparency = 1 _bNX.BorderSizePixel = 0 _bNX.BorderColor3 = Color3.new(0, 0, 0)
    _bNX.AnchorPoint = Vector2.new(0.5, 0)
    _bNX.Text = "FPS" _bNX.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _bNX.TextSize = 12 _bNX.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _bNX.TextXAlignment = Enum.TextXAlignment.Left _bNX.Parent = _bNW _FH.StatsUI.States.FPS = Instance.new("TextLabel")
    _FH.StatsUI.States.FPS.Name = "Value" _FH.StatsUI.States.FPS.Position = UDim2.new(0.5, 0, 1, 0)
    _FH.StatsUI.States.FPS.Size = UDim2.new(1, 0, 0, 20)
    _FH.StatsUI.States.FPS.BackgroundColor3 = Color3.new(1, 1, 1)
    _FH.StatsUI.States.FPS.BackgroundTransparency = 1 _FH.StatsUI.States.FPS.BorderSizePixel = 0 _FH.StatsUI.States.FPS.BorderColor3 = Color3.new(0, 0, 0)
    _FH.StatsUI.States.FPS.AnchorPoint = Vector2.new(0.5, 1)
    _FH.StatsUI.States.FPS.Text = "0" _FH.StatsUI.States.FPS.TextColor3 = Color3.new(1, 1, 1)
    _FH.StatsUI.States.FPS.TextSize = 17 _FH.StatsUI.States.FPS.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _FH.StatsUI.States.FPS.TextXAlignment = Enum.TextXAlignment.Left _FH.StatsUI.States.FPS.TextYAlignment = Enum.TextYAlignment.Bottom _FH.StatsUI.States.FPS.Parent = _bNW
    local _bNY = Instance.new("Frame")
    _bNY.Name = "PING" _bNY.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bNY.Size = UDim2.new(0, 78, 1, 0)
    _bNY.BackgroundColor3 = Color3.new(1, 1, 1)
    _bNY.BackgroundTransparency = 1 _bNY.BorderSizePixel = 0 _bNY.BorderColor3 = Color3.new(0, 0, 0)
    _bNY.AnchorPoint = Vector2.new(0, 0.5)
    _bNY.Parent = _bNV
    local _bNZ = Instance.new("TextLabel")
    _bNZ.Name = "Title" _bNZ.Position = UDim2.new(0.5, 0, 0, 0)
    _bNZ.Size = UDim2.new(1, 0, 0, 10)
    _bNZ.BackgroundColor3 = Color3.new(1, 1, 1)
    _bNZ.BackgroundTransparency = 1 _bNZ.BorderSizePixel = 0 _bNZ.BorderColor3 = Color3.new(0, 0, 0)
    _bNZ.AnchorPoint = Vector2.new(0.5, 0)
    _bNZ.Text = "PING" _bNZ.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _bNZ.TextSize = 12 _bNZ.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _bNZ.TextXAlignment = Enum.TextXAlignment.Left _bNZ.Parent = _bNY _FH.StatsUI.States.PING = Instance.new("TextLabel")
    _FH.StatsUI.States.PING.Name = "Value" _FH.StatsUI.States.PING.Position = UDim2.new(0.5, 0, 1, 0)
    _FH.StatsUI.States.PING.Size = UDim2.new(1, 0, 0, 20)
    _FH.StatsUI.States.PING.BackgroundColor3 = Color3.new(1, 1, 1)
    _FH.StatsUI.States.PING.BackgroundTransparency = 1 _FH.StatsUI.States.PING.BorderSizePixel = 0 _FH.StatsUI.States.PING.BorderColor3 = Color3.new(0, 0, 0)
    _FH.StatsUI.States.PING.AnchorPoint = Vector2.new(0.5, 1)
    _FH.StatsUI.States.PING.Text = "0ms" _FH.StatsUI.States.PING.TextColor3 = Color3.new(1, 1, 1)
    _FH.StatsUI.States.PING.TextSize = 17 _FH.StatsUI.States.PING.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _FH.StatsUI.States.PING.TextXAlignment = Enum.TextXAlignment.Left _FH.StatsUI.States.PING.TextYAlignment = Enum.TextYAlignment.Bottom _FH.StatsUI.States.PING.Parent = _bNY
    local _bOa = Instance.new("UIListLayout")
    _bOa.Name = "UIListLayout" _bOa.FillDirection = Enum.FillDirection.Horizontal _bOa.VerticalAlignment = Enum.VerticalAlignment.Center _bOa.SortOrder = Enum.SortOrder.LayoutOrder _bOa.Parent = _bNV
    local _bOb = Instance.new("Frame")
    _bOb.Name = "CPU" _bOb.Position = UDim2.new(0, 0, 0.5, 0)
    _bOb.Size = UDim2.new(0, 78, 1, 0)
    _bOb.BackgroundColor3 = Color3.new(1, 1, 1)
    _bOb.BackgroundTransparency = 1 _bOb.BorderSizePixel = 0 _bOb.BorderColor3 = Color3.new(0, 0, 0)
    _bOb.AnchorPoint = Vector2.new(0, 0.5)
    _bOb.Parent = _bNV
    local _bOc = Instance.new("TextLabel")
    _bOc.Name = "Title" _bOc.Position = UDim2.new(0.5, 0, 0, 0)
    _bOc.Size = UDim2.new(1, 0, 0, 10)
    _bOc.BackgroundColor3 = Color3.new(1, 1, 1)
    _bOc.BackgroundTransparency = 1 _bOc.BorderSizePixel = 0 _bOc.BorderColor3 = Color3.new(0, 0, 0)
    _bOc.AnchorPoint = Vector2.new(0.5, 0)
    _bOc.Text = "CPU" _bOc.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _bOc.TextSize = 12 _bOc.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _bOc.TextXAlignment = Enum.TextXAlignment.Left _bOc.Parent = _bOb _FH.StatsUI.States.CPU = Instance.new("TextLabel")
    _FH.StatsUI.States.CPU.Name = "Value" _FH.StatsUI.States.CPU.Position = UDim2.new(0.5, 0, 1, 0)
    _FH.StatsUI.States.CPU.Size = UDim2.new(1, 0, 0, 20)
    _FH.StatsUI.States.CPU.BackgroundColor3 = Color3.new(1, 1, 1)
    _FH.StatsUI.States.CPU.BackgroundTransparency = 1 _FH.StatsUI.States.CPU.BorderSizePixel = 0 _FH.StatsUI.States.CPU.BorderColor3 = Color3.new(0, 0, 0)
    _FH.StatsUI.States.CPU.AnchorPoint = Vector2.new(0.5, 1)
    _FH.StatsUI.States.CPU.Text = "0%" _FH.StatsUI.States.CPU.TextColor3 = Color3.new(1, 1, 1)
    _FH.StatsUI.States.CPU.TextSize = 17 _FH.StatsUI.States.CPU.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _FH.StatsUI.States.CPU.TextXAlignment = Enum.TextXAlignment.Left _FH.StatsUI.States.CPU.TextYAlignment = Enum.TextYAlignment.Bottom _FH.StatsUI.States.CPU.Parent = _bOb
    local _bOd = Instance.new("Frame")
    _bOd.Name = "MEMORY" _bOd.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bOd.Size = UDim2.new(0, 78, 1, 0)
    _bOd.BackgroundColor3 = Color3.new(1, 1, 1)
    _bOd.BackgroundTransparency = 1 _bOd.BorderSizePixel = 0 _bOd.BorderColor3 = Color3.new(0, 0, 0)
    _bOd.AnchorPoint = Vector2.new(0, 0.5)
    _bOd.Parent = _bNV
    local _bOe = Instance.new("TextLabel")
    _bOe.Name = "Title" _bOe.Position = UDim2.new(0.5, 0, 0, 0)
    _bOe.Size = UDim2.new(1, 0, 0, 10)
    _bOe.BackgroundColor3 = Color3.new(1, 1, 1)
    _bOe.BackgroundTransparency = 1 _bOe.BorderSizePixel = 0 _bOe.BorderColor3 = Color3.new(0, 0, 0)
    _bOe.AnchorPoint = Vector2.new(0.5, 0)
    _bOe.Text = "MEMORY" _bOe.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _bOe.TextSize = 12 _bOe.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _bOe.TextXAlignment = Enum.TextXAlignment.Left _bOe.Parent = _bOd _FH.StatsUI.States.MEMORY = Instance.new("TextLabel")
    _FH.StatsUI.States.MEMORY.Name = "Value" _FH.StatsUI.States.MEMORY.Position = UDim2.new(0.5, 0, 1, 0)
    _FH.StatsUI.States.MEMORY.Size = UDim2.new(1, 0, 0, 20)
    _FH.StatsUI.States.MEMORY.BackgroundColor3 = Color3.new(1, 1, 1)
    _FH.StatsUI.States.MEMORY.BackgroundTransparency = 1 _FH.StatsUI.States.MEMORY.BorderSizePixel = 0 _FH.StatsUI.States.MEMORY.BorderColor3 = Color3.new(0, 0, 0)
    _FH.StatsUI.States.MEMORY.AnchorPoint = Vector2.new(0.5, 1)
    _FH.StatsUI.States.MEMORY.Text = "2300mb" _FH.StatsUI.States.MEMORY.TextColor3 = Color3.new(1, 1, 1)
    _FH.StatsUI.States.MEMORY.TextSize = 17 _FH.StatsUI.States.MEMORY.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _FH.StatsUI.States.MEMORY.TextXAlignment = Enum.TextXAlignment.Left _FH.StatsUI.States.MEMORY.TextYAlignment = Enum.TextYAlignment.Bottom _FH.StatsUI.States.MEMORY.Parent = _bOd
    local _bOf = Instance.new("UIStroke")
    _bOf.Name = "UIStroke" _bOf.Color = Color3.new(0, 0.0980392, 0.133333)
    _bOf.Transparency = 0.85 _bOf.Parent = _FH.StatsUI.Handler _bbA(_FH.StatsUI.Handler, _FH.StatsUI.Handler, 0.2)
end
_bs:Track(_bw.InputBegan:Connect(function(_bOg, _bOh)
    if _bOh or _bs.KeybindCaptureActive or _bw:GetFocusedTextBox() then
        return
    end
    if _bOg.UserInputType ~= Enum.UserInputType.Keyboard then
        return
    end
    if _os.Config.AutoParry.Keybind and _bOg.KeyCode == _os.Config.AutoParry.Keybind then
        _os.Config.AutoParry.Enabled = not _os.Config.AutoParry.Enabled _FH.AutoParryToggle:SetValue(_os.Config.AutoParry.Enabled)
        _oa.new("Apex", _os.Config.AutoParry.Enabled and "Auto Parry enabled." or "Auto Parry disabled.", 3)
    end
    if _os.Config.ManualSpamParry.Keybind and _bOg.KeyCode == _os.Config.ManualSpamParry.Keybind then
        _bia(not _os.Config.ManualSpamParry.Spamming, true)
        _oa.new("Apex", _os.Config.ManualSpamParry.Spamming and "Manual Spam enabled." or "Manual Spam disabled.", 3)
    end
    if _os.Config.TriggerBot.Keybind and _bOg.KeyCode == _os.Config.TriggerBot.Keybind then
        _os.Config.TriggerBot.Enabled = not _os.Config.TriggerBot.Enabled _FH.TriggerBotToggle:SetValue(_os.Config.TriggerBot.Enabled)
        _oa.new("Apex", _os.Config.TriggerBot.Enabled and "Trigger Bot enabled." or "Trigger Bot disabled.", 3)
    end
end)) do
    local _bOi = {"ParrySuccessAll", "ParryAttempt", "ParrySuccess", "PlaySound", "PlayVisuals"}
    local _bOj = setmetatable({}, {__mode = "k"})
    local _bOk = {}
    local _bOl = {}
    local _bOm = true
    local _bOn = nil
    local function _bOo(_bOp)
        local _bOq = _os.Player.LocalPlayer
        local _bOr = _Jx()
        for _bOs = 1, _bOp.n do
            local _bOt = _bOp[_bOs]
            if _bOt == _bOq or (_bOr and _bOt == _bOr) then
                return true
            end
            if type(_bOt) == "string" and _bOt == _bOq.Name then
                return true
            end
            local _bOu, _bOv = pcall(tostring, _bOt)
            if _bOu and _bOv == _bOq.Name then
                return true
            end
        end
        return false
    end
    local function _bOw(_bOx, _bOy)
        if not _ox.Enabled or not _bOo(_bOy) then
            return
        end
        local _bOz = _ox.System.functions.getSelectedSwordModel()
        local _bOA = _ox.System.functions.getSelectedSwordFX(_bOz)
        if _bOA == "" then
            return
        end
        local _bOB = _ox.System.functions.getSlashName(_bOA)
        _ox.System.SlashName = _bOB
        local _bOC = _bt:FindFirstChild("Shared") and _bt.Shared:FindFirstChild("ReplicatedInstances") and _bt.Shared.ReplicatedInstances:FindFirstChild("Swords")
        local _bOD = false
        local _bOE = false
        for _bOF = 1, _bOy.n do
            local _bOG = _bOy[_bOF]
            if type(_bOG) == "string" then
                if not _bOE and (_bOG:match("Slash") or _bOG == "Default" or _bOG:match("Effect")) then
                    _bOy[_bOF] = _bOB _bOE = true
                elseif not _bOD then
                    local _bOH = false
                    if _bOC then
                        pcall(function()
                            _bOH = _bOC:FindFirstChild(_bOG) ~= nil
                        end)
                    end
                    local _bOI = "" pcall(function()
                        _bOI = tostring(_os.Player.LocalPlayer:GetAttribute("CurrentlyEquippedSword") or "")
                    end)
                    if _bOH or _bOG == _bOI or _bOG == _bOz then
                        _bOy[_bOF] = _bOA _bOD = true
                    end
                end
            end
        end
        if not _bOE and type(_bOy[1]) == "string" then
            _bOy[1] = _bOB
        end
        if not _bOD and type(_bOy[3]) == "string" then
            _bOy[3] = _bOA
        end
    end
    local function _bOJ(_bOK)
        local _bOL = _bt:FindFirstChild("Remotes")
        local _bOM = _bOL and _bOL:FindFirstChild(_bOK)
        if not _bOM or not _bOM:IsA("RemoteEvent") then
            return
        end
        if type(getconnections) ~= "function" then
            return
        end
        local _bON, _bOO = pcall(getconnections, _bOM.OnClientEvent)
        if not _bON or type(_bOO) ~= "table" then
            return
        end
        for _bOP, _bOQ in ipairs(_bOO) do
            local _bOR = _bOQ and _bOQ.Function
            if type(_bOR) == "function" and not _bOj[_bOR] then
                local _bOS = pcall(function()
                    _bOQ:Disable()
                end)
                if not _bOS then
                    continue
                end
                _bOj[_bOR] = true table.insert(_bOk, _bOQ)
                if _bOK == "ParrySuccessAll" then
                    _ox.System.parrySuccessAllConnection = _bOQ _ox.System.playParryFunc = _bOR
                end
                local _bOW = function(...)
                    local _bOT = table.pack(...)
                    if _bOK == "ParrySuccessAll" then
                        if tostring(_bOT[4]) ~= _os.Player.LocalPlayer.Name then
                            _ox.System.lastOtherParryTimestamp = tick()
                        end
                        if _oy.NoRenderEnabled then
                            _bOT[1] = nil _bOT[3] = nil
                        else
                            _bOw(_bOK, _bOT)
                        end
                    else
                        _bOw(_bOK, _bOT)
                    end
                    if setthreadidentity then
                        pcall(setthreadidentity, 2)
                    end
                    local _bOU, _bOV = pcall(_bOR, table.unpack(_bOT, 1, _bOT.n))
                    if not _bOU then
                        warn("[Apex Sword Skin] " .. _bOK .. " callback failed: " .. tostring(_bOV))
                    end
                end
                _bOj[_bOW] = true
                local _bOX, _bOY = pcall(function()
                    return _bOM.OnClientEvent:Connect(_bOW)
                end)
                if _bOX and _bOY then
                    table.insert(_bOl, _bOY)
                    _bs:Track(_bOY)
                else
                    pcall(function()
                        _bOQ:Enable()
                    end)
                    table.remove(_bOk)
                    _bOj[_bOR] = nil
                end
            end
        end
    end
    _ox.System.functions.restore = function()
        _bOm = false
        if _bOn then
            pcall(task.cancel, _bOn)
            _bOn = nil
        end
        for _bOZ, _bPa in ipairs(_bOl) do
            pcall(function()
                _bPa:Disconnect()
            end)
        end
        table.clear(_bOl)
        for _bPb, _bPc in ipairs(_bOk) do
            pcall(function()
                _bPc:Enable()
            end)
        end
        table.clear(_bOk)
    end
    pcall(function()
        local _bPd = _bt.Remotes:FindFirstChild("ParrySuccessClient")
        if _bPd and _bPd:IsA("BindableEvent") then
            for _bPe, _bPf in ipairs(getconnections(_bPd.Event)) do
                local _bPg = _bPf.Function
                local _bPh = _bPg and debug and debug.getinfo and debug.getinfo(_bPg)
                if _bPg and _bPh and _bPh.name == "parrySuccessAll" then
                    pcall(function()
                        _bPf:Disable()
                    end)
                    table.insert(_bOk, _bPf)
                    _ox.System.parrySuccessClientConnection = _bPf
                end
            end
        end
    end)
    _bOn = task.spawn(function()
        while _bOm do
            for _bPi, _bPj in ipairs(_bOi) do
                _bOJ(_bPj)
            end
            task.wait(1)
        end
    end)
    local _bPn = task.spawn(function()
        while _bOm do
            if _ox.Enabled then
                local _bPk = _ox.Targets.SwordModel
                if _bPk.Enabled and type(_bPk.ModelName) == "string" and _bPk.ModelName ~= "" then
                    local _bPl = _Jx()
                    if _bPl then
                        local _bPm = "" pcall(function()
                            _bPm = tostring(_os.Player.LocalPlayer:GetAttribute("CurrentlyEquippedSword") or "")
                        end)
                        if _bPm ~= _bPk.ModelName or not _bPl:FindFirstChild(_bPk.ModelName) then
                            pcall(_ox.System.functions.setSword)
                        end
                    end
                end
            end
            task.wait(1)
        end
    end)
    _ox.System.functions.restoreWatchdog = function()
        if _bPn then
            pcall(task.cancel, _bPn)
            _bPn = nil
        end
    end
end do
    _bs:Track(_ob.Runtime.ChildAdded:Connect(function(_bPo)
        if _oy.HideServerRendering then
            _bD:AddItem(_bPo, 0)
        end
    end))
end do
    _bs:Track(_bt.Remotes.DeathBall.OnClientEvent:Connect(function(_bPp, _bPq)
        _os.Config.ParrySettings.Detections.DeathSlashBall.Flag = _bPq
    end))
    _bs:Track(_bt.Remotes.InfinityBall.OnClientEvent:Connect(function(_bPr, _bPs)
        _os.Config.ParrySettings.Detections.InfinityBall.Flag = _bPs
    end))
    _bs:Track(_bt.Remotes.TimeHoleHoldBall.OnClientEvent:Connect(function(_bPt, _bPu)
        _os.Config.ParrySettings.Detections.TimeHole.Flag = _bPu
    end))
end
_bs:Track(_bt.Remotes.ParrySuccess.OnClientEvent:Connect(function()
    if _os.Config.Animation.SpamAnimationParries < 5 then
        _os.Config.Animation.SpamAnimationParries += 1 task.delay(0.05, function()
            if _os.Config.Animation.SpamAnimationParries > 0 then
                _os.Config.Animation.SpamAnimationParries -= 1
            end
        end)
    end
    if _os.Config.ParrySettings.VisualiserParries < 10 then
        _os.Config.ParrySettings.VisualiserParries += 1 task.delay(0.25, function()
            if _os.Config.ParrySettings.VisualiserParries > 0 then
                _os.Config.ParrySettings.VisualiserParries -= 1
            end
        end)
    end
    _JT = true
    local _bPv = _Jy()
    if _bPv and _os.Config.ParrySettings.ParryMethod ~= "Legit" then
        for _bPw, _bPx in pairs(_bPv.Animator:GetPlayingAnimationTracks()) do
            if _bPx.Name == "GrabParry" or _bPx.Name == "Grab" then
                if not _os.Config.Animation.AnimationSpammingMode and not _Jt.FEMode then
                    _bPx.TimePosition = 0
                end
                _JA(_bPx)
            end
        end
    end
    if _ou.HitEffectEnabled then
        for _bPy, _bPz in pairs(_Ph()) do
            _ou.HitEffectService:Emit(_bPz, _bPz.Position)
        end
    end
end))
local _bPA = 0
local _bPB = {}
local _bPC = os.clock()
local function _bPD(_bPE)
    _os.Config.Animation.AnimationSpammingMode = _os.Config.Animation.SpamAnimationParries > 1
    if _ou.VisualisersEnabled then
        if _Jx() and _Jx():FindFirstChild("HumanoidRootPart") then
            local _bPF = _Jx()
            local _bPG = _bPF.HumanoidRootPart
            local _bPH = _os.Config.AutoSpamParry.Spamming or _os.Config.ManualSpamParry.Spamming
            local _bPI = _bPH and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(255, 255, 255)
            local _bPJ = (_bPH and 40 + _os.Config.ParrySettings.VisualiserParries or math.clamp(_os.Global.AutoParryCurrentAccuracy, 10, 220))
            _ou.VisualiserService:SetColor(_bPI)
            _ou.VisualiserService:Update(_bPF, _bPG.Position, _bPJ)
        end
    end
    if _os.Config.BallStats.Enabled then
        local _bPK = _Ph()
        local _bPL = 0
        for _bPM, _bPN in pairs(_bPK) do
            if _bPN then
                local _bPO = _bPN.AssemblyLinearVelocity.Magnitude _bPL = _bPO
                if _bPO > _FH.BallStats.PeakSpeed then
                    _FH.BallStats.PeakSpeed = _bPO
                end
                break
            end
        end
        _FH.BallStats.SpeedValue.Text = tostring(math.floor(_bPL))
        _FH.BallStats.PeakSpeedValue.Text = tostring(math.floor(_FH.BallStats.PeakSpeed))
    end
    if _os.Config.ClientStats.Enabled then
        local _bPP = 0
        local _bPQ = 0
        local _bPR = 0
        local _bPS = 0 do
            _bPA = os.clock()
            for _bPT = #_bPB, 1, - 1 do
                _bPB[_bPT + 1] = _bPB[_bPT] >= _bPA - 1 and _bPB[_bPT] or nil
            end
            _bPB[1] = _bPA _bPP = (math.floor(os.clock() - _bPC >= 1 and #_bPB or #_bPB / (os.clock() - _bPC)))
        end
        _bPQ = _bv.Network.ServerStatsItem["Data Ping"]:GetValue()
        _bPS = _bv:GetTotalMemoryUsageMb()
        _bPR = math.clamp(_bPS / 50, 1, 100)
        _FH.StatsUI.States.FPS.Text = tostring(math.floor(_bPP))
        _FH.StatsUI.States.PING.Text = string.format("%sms", tostring(math.floor(_bPQ)))
        _FH.StatsUI.States.CPU.Text = tostring(math.floor(_bPR)) .. "%" _FH.StatsUI.States.MEMORY.Text = string.format("%smb", tostring(math.floor(_bPS)))
    end
end
local function _bPU(_bPV)
    _bPD(_bPV)
end do
    local _bPW = 0.05
    local _bPX = 10
    local _bPY = 18
    local _bPZ = 6
    local _bQa = {Accumulator = 0, Throttle = 1, Sent = 0, WindowStart = os.clock(), NetCheckAt = 0, BasePing = nil, CurrentFPS = 0, CurrentSendKbps = 0, DynamicSendLimitKbps = 705, FastBallSpeed = 0, FastBallBonus = _bPZ,}
    local function _bQb()
        local _bQc = _os.Config
        return _bQc.AutoSpamParry.Spamming and not _Or()
    end
    local function _bQd(_bQe, _bQf)
        if _bQe - _bQa.NetCheckAt < 0.25 then
            return
        end
        _bQa.NetCheckAt = _bQe
        local _bQg = _os.Config.AutoSpamParry
        local _bQh, _bQi = pcall(function()
            return _bv.Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        if _bQh and type(_bQi) == "number" and _bQi > 0 then
            if _bQf then
                _bQa.BasePing = _bQa.BasePing and (_bQa.BasePing + (_bQi - _bQa.BasePing) * 0.2) or _bQi
            end
        end
        local _bQj = (_bQh and tonumber(_bQi)) or _bQa.BasePing or 0
        local _bQk, _bQl = _bgF(_bQg.SendLimitKbps or 705, _bQj)
        _bQa.CurrentFPS = _bQk _bQa.DynamicSendLimitKbps = _bQl
        local _bQm, _bQn = pcall(function()
            return _bv.Network.ServerStatsItem["Data Send Kbps"]:GetValue()
        end)
        if _bQm and type(_bQn) == "number" and _bQn >= 0 then
            _bQa.CurrentSendKbps = _bQn
        end
        if _bQf then
            _bQa.Throttle = 1
            return
        end
        if not _bQg.NetworkSafe then
            _bQa.Throttle = 1
            return
        end
        local _bQo = false
        if _bQh and _bQi and _bQa.BasePing then
            _bQo = _bQi > _bQa.BasePing * 1.6 + 40
        end
        if _bQa.CurrentSendKbps > _bQl then
            _bQo = true
        end
        if _bQk < 30 then
            _bQo = true
        elseif _bQk < 45 and _bQa.Throttle > 0.75 then
            _bQa.Throttle = 0.75
        end
        if _bQo then
            _bQa.Throttle = math.max(0.2, _bQa.Throttle * 0.8)
        else
            _bQa.Throttle = math.min(1, _bQa.Throttle + 0.1)
        end
    end
    local function _bQp()
        local _bQq = _os.Config.AutoSpamParry
        local _bQr = tonumber(_os.Global.AutoSpamBallSpeed) or 0
        local _bQs = math.clamp(math.floor(tonumber(_bQq.SpeedLevel) or 3), 1, 5)
        local _bQt = {500, 500, 500, 500, 500}
        local _bQu = {6, 8, 10, 14, 18}
        local _bQv = _bQt[_bQs]
        local _bQw = _bQu[_bQs]
        local _bQx = _bPZ
        if _bQr > _bQv then
            _bQx += math.floor((_bQr - _bQv) / 100)
        end
        _bQx = math.clamp(_bQx, _bPZ, _bQw)
        _bQx = math.max(_bPZ, math.floor(_bQx * _bQa.Throttle + 0.5))
        _bQa.FastBallSpeed = _bQr _bQa.FastBallBonus = _bQx
        return _bQx
    end
    local function _bQy(_bQz)
        if _bQz - _bQa.WindowStart < 1 then
            return
        end
        local _bQA = _bQz - _bQa.WindowStart
        local _bQB = _bQa.Sent / _bQA _bQa.Sent = 0 _bQa.WindowStart = _bQz
        if _FH.SpamLoopRPSLabel and _FH.SpamAccumulatorLabel and _FH.SpamFastBallLabel then
            pcall(function()
                _FH.SpamLoopRPSLabel:SetValue(string.format("Loop RPS: %d", math.floor(_bQB + 0.5)))
                _FH.SpamAccumulatorLabel:SetValue(string.format("Network limiter: %d%% | %d FPS | %.0f/%.0f kbps", math.floor(_bQa.Throttle * 100 + 0.5), _bQa.CurrentFPS, _bQa.CurrentSendKbps, _bQa.DynamicSendLimitKbps))
                _FH.SpamFastBallLabel:SetValue(string.format("Fast ball: %.0f studs/s | boost: +%d/18", _bQa.FastBallSpeed, _bQa.FastBallBonus))
            end)
        end
    end
    _bs:Track(_bx.PreSimulation:Connect(function(_bQC)
        local _bQD = os.clock()
        if not _bQb() then
            _bQa.Accumulator = 0 _bQa.FastBallSpeed = 0 _bQa.FastBallBonus = _bPZ _bQd(_bQD, true)
            _bQy(_bQD)
            return
        end
        _bQd(_bQD, false)
        local _bQE = _os.Config.AutoSpamParry
        local _bQF = math.clamp(math.floor(tonumber(_bQE.SpeedLevel) or 3), 1, 5)
        local _bQG = {60, 90, 140, 220, 320}
        local _bQH = _bQG[_bQF]
        local _bQI = _bQH * _bQa.Throttle
        local _bQJ = tonumber(_bQC) or 0
        if _bQJ < 0 or _bQJ > _bPW then
            _bQJ = 0
        end
        _bQa.Accumulator += _bQJ
        local _bQK = math.floor(_bQa.Accumulator * _bQI)
        if _bQK >= 1 and _bQI > 0 then
            _bQa.Accumulator = math.max(0, _bQa.Accumulator - _bQK / _bQI)
            if _bQK >= _bPX then
                _bQa.Accumulator = math.min(_bQa.Accumulator, 0.5 / _bQI)
            end
            local _bQL = _bQp()
            local _bQM = math.min(_bQK, _bPX)
            local _bQN = math.min(_bQM + _bQL, _bPY)
            local _bQO = _Pg(_bQN)
            _bQa.Sent += _bQO
            local _bQP = _os.Config
            if _bQO > 0 and _bQP.ParrySettings.ParryMethod ~= "Legit" and _bQP.AutoSpamParry.AnimationFix and _bQP.AutoSpamParry.Spamming then
                _Ki()
            end
        else
            _bQp()
        end
        _bQy(_bQD)
    end))
    _Jv = function()
        _bQa.Accumulator = 0 _bQa.Throttle = 1
    end
end
_os.Config.ManualSpamParry.Spamming = false _Jp:Visible(_os.Config.ManualSpamParry.UI)
_Jp:SetColor(false)
_bgV("IDLE \\226\\128\\162 MANUAL SPAM OFF", true)
_Jq:Visible(_os.Config.TriggerBot.UI)
local _bQQ = _bx.PreSimulation or _bx.Heartbeat _bs:Track(_bQQ:Connect(_bao))
_bs:Track(_bx.Heartbeat:Connect(_bPU))
_Ju = function()
    _Jt.Cache = {}
    if _Jn then
        _Jn:ClearCache()
    end
    _oa.new("Apex", "Cleared internal caches.", 5)
end
_Jw = function()
    if _Jn then
        pcall(function()
            _Jn:Stop()
        end)
    end
    if _FH and _FH.Window and type(_FH.Window.Destroy) == "function" then
        pcall(function()
            _FH.Window:Destroy()
        end)
    end
    pcall(function()
        _ox.System.functions.restoreWatchdog()
    end)
    pcall(function()
        _ox.System.functions.restore()
    end)
    _bs:Unload()
    local _bQR = _os.Config _bgS += 1
    if _bgR then
        pcall(task.cancel, _bgR)
        _bgR = nil
    end
    _bQR.AutoParry.Enabled = false _bQR.ManualSpamParry.Spamming = false _bQR.TriggerBot.Enabled = false _bQR.AutoSpamParry.Enabled = false _ou.VisualiserService:ClearAll()
    _ox.Enabled = false _FH.StatsUI.ScreenGui:Destroy()
    _FH.BallStats.ScreenGui:Destroy()
    _FH.SpamUI.ScreenGui:Destroy()
    _FH.TriggerBotUI.ScreenGui:Destroy()
    _bs:Unload()
end
_bs:Track(_os.Player.LocalPlayer.CharacterAdded:Connect(function()
    _ou.VisualiserService:ClearAll()
    task.delay(1.5, function()
        if _ox.Enabled then
            pcall(function()
                _ox.System.functions.updateSword()
            end)
        end
    end)
end))
pcall(function()
    _bs.Apex.MigrateOldSaves()
end)
pcall(function()
    _bs.SaveManager:Boot()
end)
pcall(function()
    local _bQS = _os.Config.AutoSpamParry
    if _bQS.DetectionMode ~= "Distance" and _bQS.DetectionMode ~= "Speed" then
        _bQS.DetectionMode = "Speed"
    end
end) do
    local _bQT = "https://ysliushmitzoyahakeow.supabase.co/functions/v1/apex-rejoin"
    local _bQU = "sb_publishable_GO_cBCqm82xZ3pSF5gU4pw_Ya8EDgPa"
    local _bQV = game:GetService("Players")
    local _bQW = game:GetService("TeleportService")
    local _bQX = game:GetService("HttpService")
    local _bQY = _bQV.LocalPlayer
    local _bQZ = "Apex/remote_rejoin_last.txt"
    local _bRa = _G
    if type(getgenv) == "function" then
        local _bRb, _bRc = pcall(getgenv)
        if _bRb and type(_bRc) == "table" then
            _bRa = _bRc
        end
    end
    local function _bRd(_bRe)
        local _bRf = request or http_request or (syn and syn.request)
        if type(_bRf) == "function" then
            local _bRg, _bRh = pcall(_bRf, {Url = _bRe, Method = "GET", Headers = {apikey = _bQU},})
            if _bRg and type(_bRh) == "table" then
                local _bRi = tonumber(_bRh.StatusCode or _bRh.Status or 200)
                if _bRi and _bRi >= 200 and _bRi < 300 then
                    return _bRh.Body or _bRh.body
                end
            end
        end
        local _bRj, _bRk = pcall(function()
            return _bQX:RequestAsync({Url = _bRe, Method = "GET", Headers = {apikey = _bQU},})
        end)
        if _bRj and type(_bRk) == "table" and _bRk.Success then
            return _bRk.Body
        end
        local _bRl, _bRm = pcall(function()
            return game:HttpGet(_bRe)
        end)
        return _bRl and _bRm or nil
    end
    local _bRn = 4777817887
    local function _bRo()
        if tonumber(game.GameId) ~= _bRn then
            return nil
        end
        local _bRp = _bQT .. "?t=" .. tostring(os.time())
        local _bRq = _bRd(_bRp)
        if type(_bRq) ~= "string" or _bRq == "" then
            return nil
        end
        local _bRr, _bRs = pcall(function()
            return _bQX:JSONDecode(_bRq)
        end)
        if not _bRr or type(_bRs) ~= "table" or _bRs.ok ~= true then
            return nil
        end
        if _bRs.active ~= true and type(_bRs.announcement) ~= "table" then
            return nil
        end
        return _bRs
    end
    local function _bRt()
        if type(isfile) == "function" and type(readfile) == "function" then
            local _bRu, _bRv = pcall(function()
                if isfile(_bQZ) then
                    return readfile(_bQZ)
                end
            end)
            if _bRu and type(_bRv) == "string" then
                return _bRv
            end
        end
        return _bRa.ApexRemoteRejoinCommand
    end
    local function _bRw(_bRx)
        _bRa.ApexRemoteRejoinCommand = _bRx
        if type(writefile) == "function" then
            pcall(function()
                if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder("Apex") then
                    makefolder("Apex")
                end
                writefile(_bQZ, _bRx)
            end)
        end
    end
    local _bRy = "Apex/admin_message_last.txt"
    local _bRz = "rbxassetid://6696469190"
    local function _bRA()
        if type(isfile) == "function" and type(readfile) == "function" then
            local _bRB, _bRC = pcall(function()
                if isfile(_bRy) then
                    return readfile(_bRy)
                end
            end)
            if _bRB and type(_bRC) == "string" then
                return _bRC
            end
        end
        return _bRa.ApexAdminMessageId
    end
    local function _bRD(_bRE)
        _bRa.ApexAdminMessageId = _bRE
        if type(writefile) == "function" then
            pcall(function()
                if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder("Apex") then
                    makefolder("Apex")
                end
                writefile(_bRy, _bRE)
            end)
        end
    end
    local function _bRF(_bRG)
        local _bRH = false pcall(function()
            local _bRI = game:GetService("TextChatService")
            local _bRJ = _bRI:FindFirstChild("TextChannels")
            if not _bRJ then
                return
            end
            local _bRK = _bRJ:FindFirstChild("RBXGeneral")
            if not _bRK then
                for _bRL, _bRM in ipairs(_bRJ:GetChildren()) do
                    if _bRM:IsA("TextChannel") then
                        _bRK = _bRM
                        break
                    end
                end
            end
            if _bRK then
                _bRK:DisplaySystemMessage("[APEX ADMIN] " .. _bRG)
                _bRH = true
            end
        end)
        if not _bRH then
            pcall(function()
                game:GetService("StarterGui"):SetCore("ChatMakeSystemMessage", {Text = "[APEX ADMIN] " .. _bRG, Color = Color3.fromRGB(90, 205, 255), Font = Enum.Font.GothamBold, TextSize = 18,})
                _bRH = true
            end)
        end
        return _bRH
    end
    local function _bRN()
        pcall(function()
            local _bRO = Instance.new("Sound")
            _bRO.Name = "ApexAdminNotice" _bRO.SoundId = _bRz _bRO.Volume = 0.65 _bRO.RollOffMode = Enum.RollOffMode.Linear
            local _bRP = game:GetService("SoundService")
            _bRO.Parent = _bRP _bRP:PlayLocalSound(_bRO)
            _bD:AddItem(_bRO, 5)
        end)
    end
    local function _bRQ(_bRR)
        if type(_bRR) ~= "table" then
            return false
        end
        local _bRS = tostring(_bRR.message_id or "")
        local _bRT = tostring(_bRR.message or "")
        if _bRS == "" or _bRT == "" then
            return false
        end
        if#_bRT > 240 then
            _bRT = string.sub(_bRT, 1, 240)
        end
        if _bRA() == _bRS then
            return false
        end
        _bRD(_bRS)
        _bRF(_bRT)
        pcall(function()
            _oa.new("APEX ADMIN MESSAGE", _bRT, 9)
        end)
        _bRN()
        return true
    end
    local function _bRU(_bRV)
        return string.format("if not game:IsLoaded() then game.Loaded:Wait() end\\010if game.GameId ~= %.0f then return end\\010local source = game:HttpGet(%q)\\010local chunk, compileError = loadstring(source)\\010if not chunk then error(compileError or \"Apex update compile failed\") end\\010return chunk()\\010", tonumber(game.GameId) or 0, _bRV)
    end
    local function _bRW(_bRX)
        local _bRY = _bRU(_bRX)
        local _bRZ = queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport)
        if type(_bRZ) == "function" then
            local _bSa = pcall(_bRZ, _bRY)
            if _bSa then
                return true, "queued"
            end
        end
        if type(writefile) == "function" then
            local _bSb = pcall(writefile, "../autoexec/Apex_RemoteUpdate.lua", _bRY)
            if _bSb then
                return true, "autoexec"
            end
        end
        local _bSc = setclipboard or toclipboard or (syn and syn.write_clipboard)
        if type(_bSc) == "function" then
            pcall(_bSc, "loadstring(game:HttpGet(\"" .. _bRX .. "\"))()")
        end
        return false, "manual"
    end
    local function _bSd(_bSe)
        if tonumber(game.GameId) ~= _bRn then
            return false
        end
        local _bSf = tostring(_bSe.command_id or "")
        local _bSg = tostring(_bSe.target_version or "")
        local _bSh = tostring(_bs.Version or "")
        local _bSi = tostring(_bSe.message or "UPD APEX!")
        local _bSj = tostring(_bSe.loadstring_url or "")
        if _bSf == "" or _bSg == "" or _bSg == _bSh then
            return false
        end
        if _bRt() == _bSf then
            return false
        end
        if not _bSj:match("^https://raw%.githubusercontent%.com/foreverspacexc%-blip/Apex/") then
            return false
        end
        _bRw(_bSf)
        if _bs.Apex and _bs.Apex.Cfg then
            _bs.Apex.Cfg.LoadstringUrl = _bSj
        end
        pcall(function()
            _oa.new("Apex", _bSi, 4)
        end)
        task.wait(1)
        local _bSk, _bSl = _bRW(_bSj)
        if not _bSk then
            pcall(function()
                _oa.new("Apex", "Rejoin started. Auto-run is unavailable; the loadstring was copied if supported.", 5)
            end)
        end
        local _bSm, _bSn = pcall(function()
            _bQW:TeleportToPlaceInstance(game.PlaceId, game.JobId, _bQY)
        end)
        if not _bSm then
            _bSm, _bSn = pcall(function()
                _bQW:Teleport(game.PlaceId, _bQY)
            end)
        end
        if not _bSm then
            _bRa.ApexRemoteRejoinCommand = nil
            if type(delfile) == "function" then
                pcall(delfile, _bQZ)
            end
            pcall(function()
                _oa.new("Apex", "Rejoin failed: " .. tostring(_bSn), 5)
            end)
            return false
        end
        return true
    end
    local _bSo = _bQX:GenerateGUID(false)
    _bRa.ApexRemoteRejoinMonitor = _bSo task.spawn(function()
        while _bRa.ApexRemoteRejoinMonitor == _bSo do
            local _bSp = _bRo()
            if _bSp then
                if type(_bSp.announcement) == "table" then
                    pcall(_bRQ, _bSp.announcement)
                end
                if _bSp.active == true then
                    local _bSq, _bSr = pcall(_bSd, _bSp)
                    if _bSq and _bSr then
                        break
                    end
                end
            end
            task.wait(5)
        end
    end)
end
pcall(function()
    _bs.Apex.Init()
end)
task.delay(0.75, function()
    pcall(function()
        _Jn:Start()
    end)
end)
_oa.new("Apex", "Loaded.", 10)
