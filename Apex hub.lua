-- not renamed. do it urself

-- Decompiled by decoding the embedded string table and folding constant arithmetic.
-- Original logic and obfuscated identifier names are preserved. Do not execute untrusted scripts.

local _bK = (function()
    local _a = game:GetService("TweenService")
    local _b = game:GetService("CoreGui")
    local _c = game:GetService("SoundService")
    local _d = game:GetService("Players")
    local _e = "https://raw.githubusercontent.com/foreverspacexc-blip/OTHERHUB/refs/heads/main/Screenshot%202026-12-18%20200512.png"
    local _f = "rbxassetid://9041782366"
    local _g, _h = 740, 414
    local _i, _j, _k
    local _l = false
    local _m = false
    local _n = false
    local _o = false
    local _p = Instance.new("BindableEvent")
    local function _q()
        if _m then
            return
        end
        _m = true
        _n = false
        _o = false
        if _k then
            pcall(
                function()
                    _k:Stop()
                    _k:Destroy()
                end
            )
            _k = nil
        end
        if _i then
            pcall(
                function()
                    _i:Destroy()
                end
            )
            _i = nil
        end
        _p:Fire()
    end
    local _bI, _bJ = pcall(
        function()
            _i = Instance.new("ScreenGui")
            _i.Name = "ApexIntro"
            _i.IgnoreGuiInset = true
            _i.ResetOnSpawn = false
            _i.DisplayOrder = 2147483647
            _i.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            pcall(
                function()
                    _i.AutoLocalize = false
                end
            )
            local _r = protect_gui or protectgui or (syn and syn.protect_gui)
            if _r then
                pcall(_r, _i)
            end
            _j = Instance.new("CanvasGroup")
            _j.Name = "Root"
            _j.Size = UDim2.fromScale(1, 1)
            _j.BackgroundColor3 = Color3.fromRGB(5, 7, 13)
            _j.BorderSizePixel = 0
            _j.GroupTransparency = 0
            _j.Parent = _i
            local _s = Instance.new("UIGradient")
            _s.Color = ColorSequence.new(
                {
                    ColorSequenceKeypoint.new(
                        0,
                        Color3.fromRGB(7, 9, 18)
                    ),
                    ColorSequenceKeypoint.new(
                        0.5, Color3.fromRGB(15, 12, 28)
                    ),
                    ColorSequenceKeypoint.new(
                        1, Color3.fromRGB(3, 8, 16)
                    ),
                }
            )
            _s.Rotation = 35
            _s.Parent = _j
            local _t = Instance.new("Frame")
            _t.Name = "TitleGlow"
            _t.AnchorPoint = Vector2.new(0.5, 0.5)
            _t.Position = UDim2.fromScale(0.5, 0.48)
            _t.Size = UDim2.fromScale(0.7, 0.28)
            _t.BackgroundColor3 = Color3.fromRGB(88, 55, 190)
            _t.BackgroundTransparency = 0.82
            _t.BorderSizePixel = 0
            _t.ZIndex = 1
            _t.Parent = _j
            local _u = Instance.new("UICorner")
            _u.CornerRadius = UDim.new(1, 0)
            _u.Parent = _t
            local _v = Instance.new("TextLabel")
            _v.Name = "MainTitle"
            _v.BackgroundTransparency = 1
            _v.AnchorPoint = Vector2.new(0.5, 0.5)
            _v.Position = UDim2.fromScale(0.5, 0.48)
            _v.Size = UDim2.fromScale(0.9, 0.2)
            _v.Font = Enum.Font.GothamBlack
            _v.Text = "APEX"
            _v.TextScaled = true
            _v.TextColor3 = Color3.fromRGB(245, 245, 255)
            _v.TextTransparency = 1
            _v.ZIndex = 2
            _v.Parent = _j
            local _w = Instance.new("UITextSizeConstraint")
            _w.MinTextSize = 28
            _w.MaxTextSize = 92
            _w.Parent = _v
            local _x = Instance.new("UIGradient")
            _x.Color = ColorSequence.new(
                {
                    ColorSequenceKeypoint.new(
                        0,
                        Color3.fromRGB(165, 145, 255)
                    ),
                    ColorSequenceKeypoint.new(
                        0.5, Color3.fromRGB(255, 255, 255)
                    ),
                    ColorSequenceKeypoint.new(
                        1, Color3.fromRGB(110, 205, 255)
                    ),
                }
            )
            _x.Parent = _v
            local _y = Instance.new("TextLabel")
            _y.BackgroundTransparency = 1
            _y.AnchorPoint = Vector2.new(0.5, 0.5)
            _y.Position = UDim2.fromScale(0.5, 0.61)
            _y.Size = UDim2.fromScale(0.75, 0.04)
            _y.Font = Enum.Font.GothamMedium
            _y.Text = "BLADE BALL  \226\128\162  GET READY"
            _y.TextSize = 14
            _y.TextColor3 = Color3.fromRGB(161, 169, 194)
            _y.TextTransparency = 1
            _y.ZIndex = 2
            _y.Parent = _j
            local _z = Instance.new("TextLabel")
            _z.BackgroundTransparency = 1
            _z.AnchorPoint = Vector2.new(0.5, 1)
            _z.Position = UDim2.new(0.5, 0, 0.96, 0)
            _z.Size = UDim2.fromOffset(220, 22)
            _z.Font = Enum.Font.GothamMedium
            _z.Text = "VERSION 1.60"
            _z.TextSize = 11
            _z.TextColor3 = Color3.fromRGB(120, 126, 151)
            _z.ZIndex = 3
            _z.Parent = _j
            local _A = Instance.new("Frame")
            _A.Name = "CardShadow"
            _A.AnchorPoint = Vector2.new(0.5, 0.5)
            _A.Position = UDim2.fromScale(0.5, 0.455)
            _A.Size = UDim2.fromScale(0.765, 0.59)
            _A.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            _A.BackgroundTransparency = 0.38
            _A.BorderSizePixel = 0
            _A.ZIndex = 4
            _A.Parent = _j
            Instance.new("UICorner", _A).CornerRadius = UDim.new(0, 14)
            local _B = Instance.new("UIAspectRatioConstraint")
            _B.AspectRatio = _g / _h
            _B.Parent = _A
            local _C = Instance.new("Frame")
            _C.Name = "Card"
            _C.AnchorPoint = Vector2.new(0.5, 0.5)
            _C.Position = UDim2.fromScale(0.5, 0.445)
            _C.Size = UDim2.fromScale(0.75, 0.58)
            _C.BackgroundColor3 = Color3.fromRGB(12, 13, 22)
            _C.BorderSizePixel = 0
            _C.ClipsDescendants = true
            _C.ZIndex = 5
            _C.Parent = _j
            Instance.new("UICorner", _C).CornerRadius = UDim.new(0, 12)
            local _D = Instance.new("UIAspectRatioConstraint")
            _D.AspectRatio = _g / _h
            _D.Parent = _C
            local _E = Instance.new("ImageLabel")
            _E.Name = "CardImage"
            _E.BackgroundTransparency = 1
            _E.Size = UDim2.fromScale(1, 1)
            _E.Image = _e
            _E.ScaleType = Enum.ScaleType.Fit
            _E.ImageTransparency = 1
            _E.ZIndex = 6
            _E.Parent = _C
            local _F = Instance.new("UIStroke")
            _F.Color = Color3.fromRGB(180, 158, 255)
            _F.Transparency = 0.3
            _F.Thickness = 1.5
            _F.Parent = _C
            local _H = pcall(
                function()
                    _i.Parent = _b
                end
            )
            if not _H then
                _i.Parent = _d.LocalPlayer:WaitForChild("PlayerGui")
            end
            task.spawn(
                function()
                    local _bG, _bH = pcall(
                        function()
                            task.wait(0.08)
                            if _l then
                                return
                            end
                            _a:Create(
                                _E,
                                TweenInfo.new(
                                    0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
                                ), {ImageTransparency = 0}
                            ):Play()
                            _a:Create(
                                _C,
                                TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                                {Position = UDim2.fromScale(0.5, 0.45)}
                            ):Play()
                            _a:Create(_A, TweenInfo.new(0.42), {BackgroundTransparency = 0.38}):Play(
                            )
                            task.wait(0.42)
                            if _l then
                                return
                            end
                            local _I = Instance.new("Frame")
                            _I.Name = "EnergyStreakGlow"
                            _I.AnchorPoint = Vector2.new(0.5, 0.5)
                            _I.Position = UDim2.fromScale(-0.3, 0.45)
                            _I.Size = UDim2.new(
                                0, 920, 0, 34
                            )
                            _I.Rotation = -15
                            _I.BackgroundColor3 = Color3.fromRGB(
                                130, 90, 255
                            )
                            _I.BackgroundTransparency = 0.28
                            _I.BorderSizePixel = 0
                            _I.ZIndex = 12
                            _I.Parent = _j
                            local _J = Instance.new("UIGradient")
                            _J.Transparency = NumberSequence.new(
                                {
                                    NumberSequenceKeypoint.new(0, 1),
                                    NumberSequenceKeypoint.new(0.22, 0.15),
                                    NumberSequenceKeypoint.new(0.5, 0),
                                    NumberSequenceKeypoint.new(0.78, 0.15),
                                    NumberSequenceKeypoint.new(1, 1),
                                }
                            )
                            _J.Parent = _I
                            local _K = Instance.new("Frame")
                            _K.AnchorPoint = Vector2.new(0.5, 0.5)
                            _K.Position = UDim2.fromScale(-0.3, 0.45)
                            _K.Size = UDim2.new(
                                0, 900, 0, 4
                            )
                            _K.Rotation = -15
                            _K.BackgroundColor3 = Color3.fromRGB(
                                244, 245, 255
                            )
                            _K.BorderSizePixel = 0
                            _K.ZIndex = 13
                            _K.Parent = _j
                            local _L = Instance.new("UIGradient")
                            _L.Transparency = _J.Transparency
                            _L.Parent = _K
                            local _M = TweenInfo.new(0.3, Enum.EasingStyle.Linear)
                            _a:Create(_I, _M, {Position = UDim2.fromScale(1.3, 0.45)}):Play()
                            local _N = _a:Create(_K, _M, {Position = UDim2.fromScale(1.3, 0.45)})
                            _N:Play()
                            task.wait(0.3)
                            _I:Destroy()
                            _K:Destroy()
                            if _l then
                                return
                            end
                            task.wait(0.3)
                            if _l then
                                return
                            end
                            local _O = _C.AbsoluteSize
                            local _P = _C.Position
                            local _Q = _C.AnchorPoint
                            local _R = _C.Size
                            local _S = Instance.new("Frame")
                            _S.Name = "SplitCard"
                            _S.AnchorPoint = _Q
                            _S.Position = _P
                            _S.Size = _R
                            _S.BackgroundTransparency = 1
                            _S.ZIndex = 7
                            _S.Parent = _j
                            local _T = math.max(1, _O.X)
                            local _U = math.max(1, _O.Y)
                            local _V = 14
                            local _W = _U / _V
                            local _X = {}
                            for _Y = 1, _V do
                                local _Z = math.floor((_Y - 1) * _h / _V)
                                local _ba = math.floor(_Y * _h / _V)
                                local _bb = math.max(1, _ba - _Z)
                                local _bc = (_Y - 1) * _W
                                local _bd = (_Y - 0.5) / _V
                                local _be = math.clamp(0.5 + ((_bd - 0.5) * 0.42), 0.28, 0.72)
                                local _bf = math.floor(_T * _be)
                                local _bg = math.floor(_g * _be)
                                local _bh = Instance.new("Frame")
                                _bh.BackgroundTransparency = 1
                                _bh.BorderSizePixel = 0
                                _bh.ClipsDescendants = true
                                _bh.Position = UDim2.fromOffset(0, _bc)
                                _bh.Size = UDim2.fromOffset(_bf, _W + 1)
                                _bh.ZIndex = 7
                                _bh.Parent = _S
                                local _bi = Instance.new("ImageLabel")
                                _bi.BackgroundTransparency = 1
                                _bi.Size = UDim2.fromScale(1, 1)
                                _bi.Image = _e
                                _bi.ScaleType = Enum.ScaleType.Stretch
                                _bi.ImageRectOffset = Vector2.new(0, _Z)
                                _bi.ImageRectSize = Vector2.new(math.max(1, _bg), _bb)
                                _bi.ZIndex = 7
                                _bi.Parent = _bh
                                local _bj = Instance.new("Frame")
                                _bj.BackgroundTransparency = 1
                                _bj.BorderSizePixel = 0
                                _bj.ClipsDescendants = true
                                _bj.Position = UDim2.fromOffset(_bf, _bc)
                                _bj.Size = UDim2.fromOffset(_T - _bf, _W + 1)
                                _bj.ZIndex = 8
                                _bj.Parent = _S
                                local _bk = Instance.new("ImageLabel")
                                _bk.BackgroundTransparency = 1
                                _bk.Size = UDim2.fromScale(1, 1)
                                _bk.Image = _e
                                _bk.ScaleType = Enum.ScaleType.Stretch
                                _bk.ImageRectOffset = Vector2.new(_bg, _Z)
                                _bk.ImageRectSize = Vector2.new(
                                    math.max(1, _g - _bg), _bb
                                )
                                _bk.ZIndex = 8
                                _bk.Parent = _bj
                                table.insert(_X, {_bh, _bj})
                            end
                            _C.Visible = false
                            _A.Visible = false
                            for _bl, _bm in ipairs(_X) do
                                local _bn = 28 + (_bl % 4) * 8
                                local _bo, _bp = _bm[1], _bm[2]
                                _a:Create(
                                    _bo,
                                    TweenInfo.new(
                                        0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
                                    ),
                                    {Position = _bo.Position + UDim2.fromOffset(
                                        -_bn, -5
                                    )}
                                ):Play()
                                _a:Create(
                                    _bp,
                                    TweenInfo.new(
                                        0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
                                    ),
                                    {Position = _bp.Position + UDim2.fromOffset(_bn, 5)}
                                ):Play()
                                _a:Create(
                                    _bo:FindFirstChildOfClass("ImageLabel"), TweenInfo.new(0.42),
                                    {ImageTransparency = 1}
                                ):Play()
                                _a:Create(
                                    _bp:FindFirstChildOfClass("ImageLabel"), TweenInfo.new(0.42),
                                    {ImageTransparency = 1}
                                ):Play()
                            end
                            _a:Create(
                                _v,
                                TweenInfo.new(
                                    0.48, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
                                ),
                                {TextTransparency = 0, Position = UDim2.fromScale(
                                    0.5, 0.47
                                )}
                            ):Play()
                            _a:Create(_y, TweenInfo.new(0.55), {TextTransparency = 0}):Play(
                            )
                            _a:Create(_t, TweenInfo.new(0.7), {BackgroundTransparency = 0.66}):Play(
                            )
                            _n = true
                            task.spawn(
                                function()
                                    while _n and _i and _i.Parent do
                                        local _bq = math.random(2, 98) / 100
                                        local _br = Instance.new("Frame")
                                        _br.Name = "RainDrop"
                                        _br.AnchorPoint = Vector2.new(0.5, 0.5)
                                        _br.Position = UDim2.fromScale(_bq, -0.04)
                                        _br.Size = UDim2.fromOffset(
                                            1, math.random(16, 30)
                                        )
                                        _br.Rotation = 14
                                        _br.BackgroundColor3 = Color3.fromRGB(
                                            150, 190, 255
                                        )
                                        _br.BackgroundTransparency = 0.3
                                        _br.BorderSizePixel = 0
                                        _br.ZIndex = 20
                                        _br.Parent = _j
                                        local _bs = math.random(45, 78) / 100
                                        _a:Create(
                                            _br, TweenInfo.new(_bs, Enum.EasingStyle.Linear),
                                            {Position = UDim2.fromScale(_bq + 0.055, 1.08), BackgroundTransparency = 1}
                                        ):Play()
                                        task.delay(
                                            _bs + 0.08,
                                            function()
                                                if _br and _br.Parent then
                                                    _br:Destroy()
                                                end
                                            end
                                        )
                                        task.wait(0.035)
                                    end
                                end
                            )
                            local _bt = Instance.new("Frame")
                            _bt.Name = "LightningFlash"
                            _bt.Size = UDim2.fromScale(1, 1)
                            _bt.BackgroundColor3 = Color3.fromRGB(
                                225, 235, 255
                            )
                            _bt.BackgroundTransparency = 1
                            _bt.BorderSizePixel = 0
                            _bt.ZIndex = 29
                            _bt.Parent = _j
                            local function _bu()
                                local _bv = _j.AbsoluteSize
                                local _bw = math.random(
                                    40,
                                    math.max(41, math.floor(_bv.X - 40))
                                )
                                local _bx = 0
                                for _by = 1, 8 do
                                    local _bz = math.clamp(
                                        _bw + math.random(-34, 34),
                                        8,
                                        math.max(9, _bv.X - 8)
                                    )
                                    local _bA = math.floor(_by * _bv.Y / 8)
                                    local _bB, _bC = _bz - _bw, _bA - _bx
                                    local _bD = math.sqrt(_bB * _bB + _bC * _bC)
                                    local _bE = Instance.new("Frame")
                                    _bE.Name = "Lightning"
                                    _bE.AnchorPoint = Vector2.new(0.5, 0.5)
                                    _bE.Position = UDim2.fromOffset(
                                        (_bw + _bz) / 2, (_bx + _bA) / 2
                                    )
                                    _bE.Size = UDim2.fromOffset(
                                        _bD,
                                        _by % 2 == 0 and 2 or 3
                                    )
                                    _bE.Rotation = math.deg(math.atan2(_bC, _bB))
                                    _bE.BackgroundColor3 = Color3.fromRGB(
                                        230, 242, 255
                                    )
                                    _bE.BorderSizePixel = 0
                                    _bE.ZIndex = 30
                                    _bE.Parent = _j
                                    task.delay(
                                        0.22,
                                        function()
                                            if _bE and _bE.Parent then
                                                _a:Create(
                                                    _bE, TweenInfo.new(0.18),
                                                    {BackgroundTransparency = 1}
                                                ):Play()
                                                task.delay(
                                                    0.2,
                                                    function()
                                                        if _bE and _bE.Parent then
                                                            _bE:Destroy()
                                                        end
                                                    end
                                                )
                                            end
                                        end
                                    )
                                    _bw, _bx = _bz, _bA
                                end
                                _bt.BackgroundTransparency = 0.88
                                _a:Create(
                                    _bt, TweenInfo.new(0.22),
                                    {BackgroundTransparency = 1}
                                ):Play()
                            end
                            _o = true
                            task.spawn(
                                function()
                                    while _o and _i and _i.Parent do
                                        task.wait(
                                            math.random(8, 14) / 10
                                        )
                                        if _o and not _l then
                                            _bu()
                                        end
                                    end
                                end
                            )
                            _k = Instance.new("Sound")
                            _k.Name = "ApexIntroMusic"
                            _k.SoundId = _f
                            _k.Volume = 0
                            _k.Looped = true
                            _k.Parent = _c
                            pcall(
                                function()
                                    _k:Play()
                                end
                            )
                            _a:Create(
                                _k,
                                TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
                                {Volume = 0.38}
                            ):Play()
                            task.wait(2)
                            if _l then
                                return
                            end
                            local _bF = _a:Create(
                                _j,
                                TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                                {GroupTransparency = 1}
                            )
                            _bF:Play()
                            task.wait(0.46)
                        end
                    )
                    if not _bG then
                        warn("[Apex] Intro animation issue: " .. tostring(_bH))
                    end
                    _q()
                end
            )
        end
    )
    if not _bI then
        warn("[Apex] Intro could not be created: " .. tostring(_bJ))
        _q()
    end
    return {
        Close = function()
            if _l then
                return
            end
            _l = true
            _q()
        end,
        Wait = function()
            if not _m then
                _p.Event:Wait()
            end
            pcall(
                function()
                    _p:Destroy()
                end
            )
        end, Ok = _bI,
    }
end)()
repeat
    task.wait()
until game:IsLoaded()
_bK.Wait()
local _bL = true
if not hookmetamethod or not newcclosure or not islclosure or not getconnections or not debug.getupvalues or not checkcaller or not getgc or not setthreadidentity or not getthreadidentity then
    _bL = false
end
local _bM = {Version = "1.60", KeybindCaptureActive = false,};
local _bN = cloneref(game:GetService("ReplicatedStorage"))
local _bO = cloneref(game:GetService("Players"))
local _bP = cloneref(game:GetService("Stats"))
local _bQ = cloneref(game:GetService("UserInputService"))
local _bR = cloneref(game:GetService("RunService"))
local _bS = cloneref(game:GetService("TweenService"))
local _bT = cloneref(game:GetService("CollectionService"))
local _bU = cloneref(game:GetService("CoreGui"))
local _bV = cloneref(game:GetService("Workspace"))
local _bW = cloneref(game:GetService("TextService"));
local _bX = cloneref(game:GetService("Debris"))
do
    local _bY = workspace.CurrentCamera;
    local _bZ = _bO.LocalPlayer;
    local _ca = _bZ:GetMouse();
    _bM.ProtectGui = protect_gui or protectgui or (syn and syn.protect_gui) or function() end;
    _bM.MinimumTabSize = 600;
    _bM.Connections = {};
    _bM.Guis = {};
    _bM.Cleanups = {};
    function _bM:Track(_cb)
        table.insert(_bM.Connections, _cb);
        return _cb;
    end;
    _bM.ConfiguredGuiRoots = setmetatable({}, {__mode = "k"})
    function _bM:ConfigureScreenGui(_cc)
        if not _cc then
            return false
        end
        local _cd = false
        pcall(
            function()
                _cd = _cc:IsA("ScreenGui")
            end
        )
        if not _cd then
            return false
        end
        pcall(
            function()
                _cc.DisplayOrder = 2147483647
            end
        )
        pcall(
            function()
                _cc.AutoLocalize = false
            end
        )
        local function _ce(_cf)
            pcall(
                function()
                    if _cf:IsA("GuiBase2d") then
                        _cf.AutoLocalize = false
                    end
                end
            )
        end
        for _cg, _ch in ipairs(_cc:GetDescendants()) do
            _ce(_ch)
        end
        if not self.ConfiguredGuiRoots[_cc] then
            self.ConfiguredGuiRoots[_cc] = true
            local _ci = _cc.DescendantAdded:Connect(_ce)
            self:Track(_ci)
        end
        return true
    end
    function _bM:IsMouseOverFrame(_cj)
        local _ck, _cl = _cj.AbsolutePosition, _cj.AbsoluteSize;
        if _ca.X >= _ck.X and _ca.X <= _ck.X + _cl.X and _ca.Y >= _ck.Y and _ca.Y <= _ck.Y + _cl.Y then
            return true;
        end;
    end;
    function _bM:NewInput(_cm, _cn)
        local _co = Instance.new("TextButton", _cm);
        _co.ZIndex = _cm.ZIndex + 10;
        _co.Size = UDim2.fromScale(1, 1);
        _co.BackgroundTransparency = 1;
        _co.TextTransparency = 1;
        if _cn then
            _co.MouseButton1Click:Connect(_cn)
        end
        return _co;
    end;
    _bM.Lucide = {
        ["lucide-accessibility"] = "rbxassetid://10709751939", ["lucide-activity"] = "rbxassetid://10709752035", ["lucide-air-vent"] = "rbxassetid://10709752131", ["lucide-airplay"] = "rbxassetid://10709752254",
        ["lucide-alarm-check"] = "rbxassetid://10709752405", ["lucide-alarm-clock"] = "rbxassetid://10709752630", ["lucide-alarm-clock-off"] = "rbxassetid://10709752508", ["lucide-alarm-minus"] = "rbxassetid://10709752732",
        ["lucide-alarm-plus"] = "rbxassetid://10709752825", ["lucide-album"] = "rbxassetid://10709752906", ["lucide-alert-circle"] = "rbxassetid://10709752996", ["lucide-alert-octagon"] = "rbxassetid://10709753064",
        ["lucide-alert-triangle"] = "rbxassetid://10709753149", ["lucide-align-center"] = "rbxassetid://10709753570", ["lucide-align-center-horizontal"] = "rbxassetid://10709753272", ["lucide-align-center-vertical"] = "rbxassetid://10709753421",
        ["lucide-align-end-horizontal"] = "rbxassetid://10709753692", ["lucide-align-end-vertical"] = "rbxassetid://10709753808", ["lucide-align-horizontal-distribute-center"] = "rbxassetid://10747779791", ["lucide-align-horizontal-distribute-end"] = "rbxassetid://10747784534",
        ["lucide-align-horizontal-distribute-start"] = "rbxassetid://10709754118", ["lucide-align-horizontal-justify-center"] = "rbxassetid://10709754204", ["lucide-align-horizontal-justify-end"] = "rbxassetid://10709754317", ["lucide-align-horizontal-justify-start"] = "rbxassetid://10709754436",
        ["lucide-align-horizontal-space-around"] = "rbxassetid://10709754590", ["lucide-align-horizontal-space-between"] = "rbxassetid://10709754749", ["lucide-align-justify"] = "rbxassetid://10709759610",
        ["lucide-align-left"] = "rbxassetid://10709759764", ["lucide-align-right"] = "rbxassetid://10709759895", ["lucide-align-start-horizontal"] = "rbxassetid://10709760051",
        ["lucide-align-start-vertical"] = "rbxassetid://10709760244", ["lucide-align-vertical-distribute-center"] = "rbxassetid://10709760351", ["lucide-align-vertical-distribute-end"] = "rbxassetid://10709760434",
        ["lucide-align-vertical-distribute-start"] = "rbxassetid://10709760612", ["lucide-align-vertical-justify-center"] = "rbxassetid://10709760814", ["lucide-align-vertical-justify-end"] = "rbxassetid://10709761003",
        ["lucide-align-vertical-justify-start"] = "rbxassetid://10709761176", ["lucide-align-vertical-space-around"] = "rbxassetid://10709761324", ["lucide-align-vertical-space-between"] = "rbxassetid://10709761434",
        ["lucide-anchor"] = "rbxassetid://10709761530", ["lucide-angry"] = "rbxassetid://10709761629", ["lucide-annoyed"] = "rbxassetid://10709761722",
        ["lucide-aperture"] = "rbxassetid://10709761813", ["lucide-apple"] = "rbxassetid://10709761889", ["lucide-archive"] = "rbxassetid://10709762233",
        ["lucide-archive-restore"] = "rbxassetid://10709762058", ["lucide-armchair"] = "rbxassetid://10709762327", ["lucide-arrow-big-down"] = "rbxassetid://10747796644",
        ["lucide-arrow-big-left"] = "rbxassetid://10709762574", ["lucide-arrow-big-right"] = "rbxassetid://10709762727", ["lucide-arrow-big-up"] = "rbxassetid://10709762879",
        ["lucide-arrow-down"] = "rbxassetid://10709767827", ["lucide-arrow-down-circle"] = "rbxassetid://10709763034", ["lucide-arrow-down-left"] = "rbxassetid://10709767656",
        ["lucide-arrow-down-right"] = "rbxassetid://10709767750", ["lucide-arrow-left"] = "rbxassetid://10709768114", ["lucide-arrow-left-circle"] = "rbxassetid://10709767936",
        ["lucide-arrow-left-right"] = "rbxassetid://10709768019", ["lucide-arrow-right"] = "rbxassetid://10709768347", ["lucide-arrow-right-circle"] = "rbxassetid://10709768226",
        ["lucide-arrow-up"] = "rbxassetid://10709768939", ["lucide-arrow-up-circle"] = "rbxassetid://10709768432", ["lucide-arrow-up-down"] = "rbxassetid://10709768538",
        ["lucide-arrow-up-left"] = "rbxassetid://10709768661", ["lucide-arrow-up-right"] = "rbxassetid://10709768787", ["lucide-asterisk"] = "rbxassetid://10709769095",
        ["lucide-at-sign"] = "rbxassetid://10709769286", ["lucide-award"] = "rbxassetid://10709769406", ["lucide-axe"] = "rbxassetid://10709769508",
        ["lucide-axis-3d"] = "rbxassetid://10709769598", ["lucide-baby"] = "rbxassetid://10709769732", ["lucide-backpack"] = "rbxassetid://10709769841",
        ["lucide-baggage-claim"] = "rbxassetid://10709769935", ["lucide-banana"] = "rbxassetid://10709770005", ["lucide-banknote"] = "rbxassetid://10709770178",
        ["lucide-bar-chart"] = "rbxassetid://10709773755", ["lucide-bar-chart-2"] = "rbxassetid://10709770317", ["lucide-bar-chart-3"] = "rbxassetid://10709770431",
        ["lucide-bar-chart-4"] = "rbxassetid://10709770560", ["lucide-bar-chart-horizontal"] = "rbxassetid://10709773669", ["lucide-barcode"] = "rbxassetid://10747360675",
        ["lucide-baseline"] = "rbxassetid://10709773863", ["lucide-bath"] = "rbxassetid://10709773963", ["lucide-battery"] = "rbxassetid://10709774640",
        ["lucide-battery-charging"] = "rbxassetid://10709774068", ["lucide-battery-full"] = "rbxassetid://10709774206", ["lucide-battery-low"] = "rbxassetid://10709774370",
        ["lucide-battery-medium"] = "rbxassetid://10709774513", ["lucide-beaker"] = "rbxassetid://10709774756", ["lucide-bed"] = "rbxassetid://10709775036",
        ["lucide-bed-double"] = "rbxassetid://10709774864", ["lucide-bed-single"] = "rbxassetid://10709774968", ["lucide-beer"] = "rbxassetid://10709775167",
        ["lucide-bell"] = "rbxassetid://10709775704", ["lucide-bell-minus"] = "rbxassetid://10709775241", ["lucide-bell-off"] = "rbxassetid://10709775320",
        ["lucide-bell-plus"] = "rbxassetid://10709775448", ["lucide-bell-ring"] = "rbxassetid://10709775560", ["lucide-bike"] = "rbxassetid://10709775894",
        ["lucide-binary"] = "rbxassetid://10709776050", ["lucide-bitcoin"] = "rbxassetid://10709776126", ["lucide-bluetooth"] = "rbxassetid://10709776655",
        ["lucide-bluetooth-connected"] = "rbxassetid://10709776240", ["lucide-bluetooth-off"] = "rbxassetid://10709776344", ["lucide-bluetooth-searching"] = "rbxassetid://10709776501",
        ["lucide-bold"] = "rbxassetid://10747813908", ["lucide-bomb"] = "rbxassetid://10709781460", ["lucide-bone"] = "rbxassetid://10709781605",
        ["lucide-book"] = "rbxassetid://10709781824", ["lucide-book-open"] = "rbxassetid://10709781717", ["lucide-bookmark"] = "rbxassetid://10709782154",
        ["lucide-bookmark-minus"] = "rbxassetid://10709781919", ["lucide-bookmark-plus"] = "rbxassetid://10709782044", ["lucide-bot"] = "rbxassetid://10709782230",
        ["lucide-box"] = "rbxassetid://10709782497", ["lucide-box-select"] = "rbxassetid://10709782342", ["lucide-boxes"] = "rbxassetid://10709782582",
        ["lucide-briefcase"] = "rbxassetid://10709782662", ["lucide-brush"] = "rbxassetid://10709782758", ["lucide-bug"] = "rbxassetid://10709782845",
        ["lucide-building"] = "rbxassetid://10709783051", ["lucide-building-2"] = "rbxassetid://10709782939", ["lucide-bus"] = "rbxassetid://10709783137",
        ["lucide-cake"] = "rbxassetid://10709783217", ["lucide-calculator"] = "rbxassetid://10709783311", ["lucide-calendar"] = "rbxassetid://10709789505",
        ["lucide-calendar-check"] = "rbxassetid://10709783474", ["lucide-calendar-check-2"] = "rbxassetid://10709783392", ["lucide-calendar-clock"] = "rbxassetid://10709783577",
        ["lucide-calendar-days"] = "rbxassetid://10709783673", ["lucide-calendar-heart"] = "rbxassetid://10709783835", ["lucide-calendar-minus"] = "rbxassetid://10709783959",
        ["lucide-calendar-off"] = "rbxassetid://10709788784", ["lucide-calendar-plus"] = "rbxassetid://10709788937", ["lucide-calendar-range"] = "rbxassetid://10709789053",
        ["lucide-calendar-search"] = "rbxassetid://10709789200", ["lucide-calendar-x"] = "rbxassetid://10709789407", ["lucide-calendar-x-2"] = "rbxassetid://10709789329",
        ["lucide-camera"] = "rbxassetid://10709789686", ["lucide-camera-off"] = "rbxassetid://10747822677", ["lucide-car"] = "rbxassetid://10709789810",
        ["lucide-carrot"] = "rbxassetid://10709789960", ["lucide-cast"] = "rbxassetid://10709790097", ["lucide-charge"] = "rbxassetid://10709790202",
        ["lucide-check"] = "rbxassetid://10709790644", ["lucide-check-circle"] = "rbxassetid://10709790387", ["lucide-check-circle-2"] = "rbxassetid://10709790298",
        ["lucide-check-square"] = "rbxassetid://10709790537", ["lucide-chef-hat"] = "rbxassetid://10709790757", ["lucide-cherry"] = "rbxassetid://10709790875",
        ["lucide-chevron-down"] = "rbxassetid://10709790948", ["lucide-chevron-first"] = "rbxassetid://10709791015", ["lucide-chevron-last"] = "rbxassetid://10709791130",
        ["lucide-chevron-left"] = "rbxassetid://10709791281", ["lucide-chevron-right"] = "rbxassetid://10709791437", ["lucide-chevron-up"] = "rbxassetid://10709791523",
        ["lucide-chevrons-down"] = "rbxassetid://10709796864", ["lucide-chevrons-down-up"] = "rbxassetid://10709791632", ["lucide-chevrons-left"] = "rbxassetid://10709797151",
        ["lucide-chevrons-left-right"] = "rbxassetid://10709797006", ["lucide-chevrons-right"] = "rbxassetid://10709797382", ["lucide-chevrons-right-left"] = "rbxassetid://10709797274",
        ["lucide-chevrons-up"] = "rbxassetid://10709797622", ["lucide-chevrons-up-down"] = "rbxassetid://10709797508", ["lucide-chrome"] = "rbxassetid://10709797725",
        ["lucide-circle"] = "rbxassetid://10709798174", ["lucide-circle-dot"] = "rbxassetid://10709797837", ["lucide-circle-ellipsis"] = "rbxassetid://10709797985",
        ["lucide-circle-slashed"] = "rbxassetid://10709798100", ["lucide-citrus"] = "rbxassetid://10709798276", ["lucide-clapperboard"] = "rbxassetid://10709798350",
        ["lucide-clipboard"] = "rbxassetid://10709799288", ["lucide-clipboard-check"] = "rbxassetid://10709798443", ["lucide-clipboard-copy"] = "rbxassetid://10709798574",
        ["lucide-clipboard-edit"] = "rbxassetid://10709798682", ["lucide-clipboard-list"] = "rbxassetid://10709798792", ["lucide-clipboard-signature"] = "rbxassetid://10709798890",
        ["lucide-clipboard-type"] = "rbxassetid://10709798999", ["lucide-clipboard-x"] = "rbxassetid://10709799124", ["lucide-clock"] = "rbxassetid://10709805144",
        ["lucide-clock-1"] = "rbxassetid://10709799535", ["lucide-clock-10"] = "rbxassetid://10709799718", ["lucide-clock-11"] = "rbxassetid://10709799818",
        ["lucide-clock-12"] = "rbxassetid://10709799962", ["lucide-clock-2"] = "rbxassetid://10709803876", ["lucide-clock-3"] = "rbxassetid://10709803989",
        ["lucide-clock-4"] = "rbxassetid://10709804164", ["lucide-clock-5"] = "rbxassetid://10709804291", ["lucide-clock-6"] = "rbxassetid://10709804435",
        ["lucide-clock-7"] = "rbxassetid://10709804599", ["lucide-clock-8"] = "rbxassetid://10709804784", ["lucide-clock-9"] = "rbxassetid://10709804996",
        ["lucide-cloud"] = "rbxassetid://10709806740", ["lucide-cloud-cog"] = "rbxassetid://10709805262", ["lucide-cloud-drizzle"] = "rbxassetid://10709805371",
        ["lucide-cloud-fog"] = "rbxassetid://10709805477", ["lucide-cloud-hail"] = "rbxassetid://10709805596", ["lucide-cloud-lightning"] = "rbxassetid://10709805727",
        ["lucide-cloud-moon"] = "rbxassetid://10709805942", ["lucide-cloud-moon-rain"] = "rbxassetid://10709805838", ["lucide-cloud-off"] = "rbxassetid://10709806060",
        ["lucide-cloud-rain"] = "rbxassetid://10709806277", ["lucide-cloud-rain-wind"] = "rbxassetid://10709806166", ["lucide-cloud-snow"] = "rbxassetid://10709806374",
        ["lucide-cloud-sun"] = "rbxassetid://10709806631", ["lucide-cloud-sun-rain"] = "rbxassetid://10709806475", ["lucide-cloudy"] = "rbxassetid://10709806859",
        ["lucide-clover"] = "rbxassetid://10709806995", ["lucide-code"] = "rbxassetid://10709810463", ["lucide-code-2"] = "rbxassetid://10709807111",
        ["lucide-codepen"] = "rbxassetid://10709810534", ["lucide-codesandbox"] = "rbxassetid://10709810676", ["lucide-coffee"] = "rbxassetid://10709810814",
        ["lucide-cog"] = "rbxassetid://10709810948", ["lucide-coins"] = "rbxassetid://10709811110", ["lucide-columns"] = "rbxassetid://10709811261",
        ["lucide-command"] = "rbxassetid://10709811365", ["lucide-compass"] = "rbxassetid://10709811445", ["lucide-component"] = "rbxassetid://10709811595",
        ["lucide-concierge-bell"] = "rbxassetid://10709811706", ["lucide-connection"] = "rbxassetid://10747361219", ["lucide-contact"] = "rbxassetid://10709811834",
        ["lucide-contrast"] = "rbxassetid://10709811939", ["lucide-cookie"] = "rbxassetid://10709812067", ["lucide-copy"] = "rbxassetid://10709812159",
        ["lucide-copyleft"] = "rbxassetid://10709812251", ["lucide-copyright"] = "rbxassetid://10709812311", ["lucide-corner-down-left"] = "rbxassetid://10709812396",
        ["lucide-corner-down-right"] = "rbxassetid://10709812485", ["lucide-corner-left-down"] = "rbxassetid://10709812632", ["lucide-corner-left-up"] = "rbxassetid://10709812784",
        ["lucide-corner-right-down"] = "rbxassetid://10709812939", ["lucide-corner-right-up"] = "rbxassetid://10709813094", ["lucide-corner-up-left"] = "rbxassetid://10709813185",
        ["lucide-corner-up-right"] = "rbxassetid://10709813281", ["lucide-cpu"] = "rbxassetid://10709813383", ["lucide-croissant"] = "rbxassetid://10709818125",
        ["lucide-crop"] = "rbxassetid://10709818245", ["lucide-cross"] = "rbxassetid://10709818399", ["lucide-crosshair"] = "rbxassetid://10709818534",
        ["lucide-crown"] = "rbxassetid://10709818626", ["lucide-cup-soda"] = "rbxassetid://10709818763", ["lucide-curly-braces"] = "rbxassetid://10709818847",
        ["lucide-currency"] = "rbxassetid://10709818931", ["lucide-database"] = "rbxassetid://10709818996", ["lucide-delete"] = "rbxassetid://10709819059",
        ["lucide-diamond"] = "rbxassetid://10709819149", ["lucide-dice-1"] = "rbxassetid://10709819266", ["lucide-dice-2"] = "rbxassetid://10709819361",
        ["lucide-dice-3"] = "rbxassetid://10709819508", ["lucide-dice-4"] = "rbxassetid://10709819670", ["lucide-dice-5"] = "rbxassetid://10709819801",
        ["lucide-dice-6"] = "rbxassetid://10709819896", ["lucide-dices"] = "rbxassetid://10723343321", ["lucide-diff"] = "rbxassetid://10723343416",
        ["lucide-disc"] = "rbxassetid://10723343537", ["lucide-divide"] = "rbxassetid://10723343805", ["lucide-divide-circle"] = "rbxassetid://10723343636",
        ["lucide-divide-square"] = "rbxassetid://10723343737", ["lucide-dollar-sign"] = "rbxassetid://10723343958", ["lucide-download"] = "rbxassetid://10723344270",
        ["lucide-download-cloud"] = "rbxassetid://10723344088", ["lucide-droplet"] = "rbxassetid://10723344432", ["lucide-droplets"] = "rbxassetid://10734883356",
        ["lucide-drumstick"] = "rbxassetid://10723344737", ["lucide-edit"] = "rbxassetid://10734883598", ["lucide-edit-2"] = "rbxassetid://10723344885",
        ["lucide-edit-3"] = "rbxassetid://10723345088", ["lucide-egg"] = "rbxassetid://10723345518", ["lucide-egg-fried"] = "rbxassetid://10723345347",
        ["lucide-electricity"] = "rbxassetid://10723345749", ["lucide-electricity-off"] = "rbxassetid://10723345643", ["lucide-equal"] = "rbxassetid://10723345990",
        ["lucide-equal-not"] = "rbxassetid://10723345866", ["lucide-eraser"] = "rbxassetid://10723346158", ["lucide-euro"] = "rbxassetid://10723346372",
        ["lucide-expand"] = "rbxassetid://10723346553", ["lucide-external-link"] = "rbxassetid://10723346684", ["lucide-eye"] = "rbxassetid://10723346959",
        ["lucide-eye-off"] = "rbxassetid://10723346871", ["lucide-factory"] = "rbxassetid://10723347051", ["lucide-fan"] = "rbxassetid://10723354359",
        ["lucide-fast-forward"] = "rbxassetid://10723354521", ["lucide-feather"] = "rbxassetid://10723354671", ["lucide-figma"] = "rbxassetid://10723354801",
        ["lucide-file"] = "rbxassetid://10723374641", ["lucide-file-archive"] = "rbxassetid://10723354921", ["lucide-file-audio"] = "rbxassetid://10723355148",
        ["lucide-file-audio-2"] = "rbxassetid://10723355026", ["lucide-file-axis-3d"] = "rbxassetid://10723355272", ["lucide-file-badge"] = "rbxassetid://10723355622",
        ["lucide-file-badge-2"] = "rbxassetid://10723355451", ["lucide-file-bar-chart"] = "rbxassetid://10723355887", ["lucide-file-bar-chart-2"] = "rbxassetid://10723355746",
        ["lucide-file-box"] = "rbxassetid://10723355989", ["lucide-file-check"] = "rbxassetid://10723356210", ["lucide-file-check-2"] = "rbxassetid://10723356100",
        ["lucide-file-clock"] = "rbxassetid://10723356329", ["lucide-file-code"] = "rbxassetid://10723356507", ["lucide-file-cog"] = "rbxassetid://10723356830",
        ["lucide-file-cog-2"] = "rbxassetid://10723356676", ["lucide-file-diff"] = "rbxassetid://10723357039", ["lucide-file-digit"] = "rbxassetid://10723357151",
        ["lucide-file-down"] = "rbxassetid://10723357322", ["lucide-file-edit"] = "rbxassetid://10723357495", ["lucide-file-heart"] = "rbxassetid://10723357637",
        ["lucide-file-image"] = "rbxassetid://10723357790", ["lucide-file-input"] = "rbxassetid://10723357933", ["lucide-file-json"] = "rbxassetid://10723364435",
        ["lucide-file-json-2"] = "rbxassetid://10723364361", ["lucide-file-key"] = "rbxassetid://10723364605", ["lucide-file-key-2"] = "rbxassetid://10723364515",
        ["lucide-file-line-chart"] = "rbxassetid://10723364725", ["lucide-file-lock"] = "rbxassetid://10723364957", ["lucide-file-lock-2"] = "rbxassetid://10723364861",
        ["lucide-file-minus"] = "rbxassetid://10723365254", ["lucide-file-minus-2"] = "rbxassetid://10723365086", ["lucide-file-output"] = "rbxassetid://10723365457",
        ["lucide-file-pie-chart"] = "rbxassetid://10723365598", ["lucide-file-plus"] = "rbxassetid://10723365877", ["lucide-file-plus-2"] = "rbxassetid://10723365766",
        ["lucide-file-question"] = "rbxassetid://10723365987", ["lucide-file-scan"] = "rbxassetid://10723366167", ["lucide-file-search"] = "rbxassetid://10723366550",
        ["lucide-file-search-2"] = "rbxassetid://10723366340", ["lucide-file-signature"] = "rbxassetid://10723366741", ["lucide-file-spreadsheet"] = "rbxassetid://10723366962",
        ["lucide-file-symlink"] = "rbxassetid://10723367098", ["lucide-file-terminal"] = "rbxassetid://10723367244", ["lucide-file-text"] = "rbxassetid://10723367380",
        ["lucide-file-type"] = "rbxassetid://10723367606", ["lucide-file-type-2"] = "rbxassetid://10723367509", ["lucide-file-up"] = "rbxassetid://10723367734",
        ["lucide-file-video"] = "rbxassetid://10723373884", ["lucide-file-video-2"] = "rbxassetid://10723367834", ["lucide-file-volume"] = "rbxassetid://10723374172",
        ["lucide-file-volume-2"] = "rbxassetid://10723374030", ["lucide-file-warning"] = "rbxassetid://10723374276", ["lucide-file-x"] = "rbxassetid://10723374544",
        ["lucide-file-x-2"] = "rbxassetid://10723374378", ["lucide-files"] = "rbxassetid://10723374759", ["lucide-film"] = "rbxassetid://10723374981",
        ["lucide-filter"] = "rbxassetid://10723375128", ["lucide-fingerprint"] = "rbxassetid://10723375250", ["lucide-flag"] = "rbxassetid://10723375890",
        ["lucide-flag-off"] = "rbxassetid://10723375443", ["lucide-flag-triangle-left"] = "rbxassetid://10723375608", ["lucide-flag-triangle-right"] = "rbxassetid://10723375727",
        ["lucide-flame"] = "rbxassetid://10723376114", ["lucide-flashlight"] = "rbxassetid://10723376471", ["lucide-flashlight-off"] = "rbxassetid://10723376365",
        ["lucide-flask-conical"] = "rbxassetid://10734883986", ["lucide-flask-round"] = "rbxassetid://10723376614", ["lucide-flip-horizontal"] = "rbxassetid://10723376884",
        ["lucide-flip-horizontal-2"] = "rbxassetid://10723376745", ["lucide-flip-vertical"] = "rbxassetid://10723377138", ["lucide-flip-vertical-2"] = "rbxassetid://10723377026",
        ["lucide-flower"] = "rbxassetid://10747830374", ["lucide-flower-2"] = "rbxassetid://10723377305", ["lucide-focus"] = "rbxassetid://10723377537",
        ["lucide-folder"] = "rbxassetid://10723387563", ["lucide-folder-archive"] = "rbxassetid://10723384478", ["lucide-folder-check"] = "rbxassetid://10723384605",
        ["lucide-folder-clock"] = "rbxassetid://10723384731", ["lucide-folder-closed"] = "rbxassetid://10723384893", ["lucide-folder-cog"] = "rbxassetid://10723385213",
        ["lucide-folder-cog-2"] = "rbxassetid://10723385036", ["lucide-folder-down"] = "rbxassetid://10723385338", ["lucide-folder-edit"] = "rbxassetid://10723385445",
        ["lucide-folder-heart"] = "rbxassetid://10723385545", ["lucide-folder-input"] = "rbxassetid://10723385721", ["lucide-folder-key"] = "rbxassetid://10723385848",
        ["lucide-folder-lock"] = "rbxassetid://10723386005", ["lucide-folder-minus"] = "rbxassetid://10723386127", ["lucide-folder-open"] = "rbxassetid://10723386277",
        ["lucide-folder-output"] = "rbxassetid://10723386386", ["lucide-folder-plus"] = "rbxassetid://10723386531", ["lucide-folder-search"] = "rbxassetid://10723386787",
        ["lucide-folder-search-2"] = "rbxassetid://10723386674", ["lucide-folder-symlink"] = "rbxassetid://10723386930", ["lucide-folder-tree"] = "rbxassetid://10723387085",
        ["lucide-folder-up"] = "rbxassetid://10723387265", ["lucide-folder-x"] = "rbxassetid://10723387448", ["lucide-folders"] = "rbxassetid://10723387721",
        ["lucide-form-input"] = "rbxassetid://10723387841", ["lucide-forward"] = "rbxassetid://10723388016", ["lucide-frame"] = "rbxassetid://10723394389",
        ["lucide-framer"] = "rbxassetid://10723394565", ["lucide-frown"] = "rbxassetid://10723394681", ["lucide-fuel"] = "rbxassetid://10723394846",
        ["lucide-function-square"] = "rbxassetid://10723395041", ["lucide-gamepad"] = "rbxassetid://10723395457", ["lucide-gamepad-2"] = "rbxassetid://10723395215",
        ["lucide-gauge"] = "rbxassetid://10723395708", ["lucide-gavel"] = "rbxassetid://10723395896", ["lucide-gem"] = "rbxassetid://10723396000",
        ["lucide-ghost"] = "rbxassetid://10723396107", ["lucide-gift"] = "rbxassetid://10723396402", ["lucide-gift-card"] = "rbxassetid://10723396225",
        ["lucide-git-branch"] = "rbxassetid://10723396676", ["lucide-git-branch-plus"] = "rbxassetid://10723396542", ["lucide-git-commit"] = "rbxassetid://10723396812",
        ["lucide-git-compare"] = "rbxassetid://10723396954", ["lucide-git-fork"] = "rbxassetid://10723397049", ["lucide-git-merge"] = "rbxassetid://10723397165",
        ["lucide-git-pull-request"] = "rbxassetid://10723397431", ["lucide-git-pull-request-closed"] = "rbxassetid://10723397268", ["lucide-git-pull-request-draft"] = "rbxassetid://10734884302",
        ["lucide-glass"] = "rbxassetid://10723397788", ["lucide-glass-2"] = "rbxassetid://10723397529", ["lucide-glass-water"] = "rbxassetid://10723397678",
        ["lucide-glasses"] = "rbxassetid://10723397895", ["lucide-globe"] = "rbxassetid://10723404337", ["lucide-globe-2"] = "rbxassetid://10723398002",
        ["lucide-grab"] = "rbxassetid://10723404472", ["lucide-graduation-cap"] = "rbxassetid://10723404691", ["lucide-grape"] = "rbxassetid://10723404822",
        ["lucide-grid"] = "rbxassetid://10723404936", ["lucide-grip-horizontal"] = "rbxassetid://10723405089", ["lucide-grip-vertical"] = "rbxassetid://10723405236",
        ["lucide-hammer"] = "rbxassetid://10723405360", ["lucide-hand"] = "rbxassetid://10723405649", ["lucide-hand-metal"] = "rbxassetid://10723405508",
        ["lucide-hard-drive"] = "rbxassetid://10723405749", ["lucide-hard-hat"] = "rbxassetid://10723405859", ["lucide-hash"] = "rbxassetid://10723405975",
        ["lucide-haze"] = "rbxassetid://10723406078", ["lucide-headphones"] = "rbxassetid://10723406165", ["lucide-heart"] = "rbxassetid://10723406885",
        ["lucide-heart-crack"] = "rbxassetid://10723406299", ["lucide-heart-handshake"] = "rbxassetid://10723406480", ["lucide-heart-off"] = "rbxassetid://10723406662",
        ["lucide-heart-pulse"] = "rbxassetid://10723406795", ["lucide-help-circle"] = "rbxassetid://10723406988", ["lucide-hexagon"] = "rbxassetid://10723407092",
        ["lucide-highlighter"] = "rbxassetid://10723407192", ["lucide-history"] = "rbxassetid://10723407335", ["lucide-home"] = "rbxassetid://10723407389",
        ["lucide-hourglass"] = "rbxassetid://10723407498", ["lucide-ice-cream"] = "rbxassetid://10723414308", ["lucide-image"] = "rbxassetid://10723415040",
        ["lucide-image-minus"] = "rbxassetid://10723414487", ["lucide-image-off"] = "rbxassetid://10723414677", ["lucide-image-plus"] = "rbxassetid://10723414827",
        ["lucide-import"] = "rbxassetid://10723415205", ["lucide-inbox"] = "rbxassetid://10723415335", ["lucide-indent"] = "rbxassetid://10723415494",
        ["lucide-indian-rupee"] = "rbxassetid://10723415642", ["lucide-infinity"] = "rbxassetid://10723415766", ["lucide-info"] = "rbxassetid://10723415903",
        ["lucide-inspect"] = "rbxassetid://10723416057", ["lucide-italic"] = "rbxassetid://10723416195", ["lucide-japanese-yen"] = "rbxassetid://10723416363",
        ["lucide-joystick"] = "rbxassetid://10723416527", ["lucide-key"] = "rbxassetid://10723416652", ["lucide-keyboard"] = "rbxassetid://10723416765",
        ["lucide-lamp"] = "rbxassetid://10723417513", ["lucide-lamp-ceiling"] = "rbxassetid://10723416922", ["lucide-lamp-desk"] = "rbxassetid://10723417016",
        ["lucide-lamp-floor"] = "rbxassetid://10723417131", ["lucide-lamp-wall-down"] = "rbxassetid://10723417240", ["lucide-lamp-wall-up"] = "rbxassetid://10723417356",
        ["lucide-landmark"] = "rbxassetid://10723417608", ["lucide-languages"] = "rbxassetid://10723417703", ["lucide-laptop"] = "rbxassetid://10723423881",
        ["lucide-laptop-2"] = "rbxassetid://10723417797", ["lucide-lasso"] = "rbxassetid://10723424235", ["lucide-lasso-select"] = "rbxassetid://10723424058",
        ["lucide-laugh"] = "rbxassetid://10723424372", ["lucide-layers"] = "rbxassetid://10723424505", ["lucide-layout"] = "rbxassetid://10723425376",
        ["lucide-layout-dashboard"] = "rbxassetid://10723424646", ["lucide-layout-grid"] = "rbxassetid://10723424838", ["lucide-layout-list"] = "rbxassetid://10723424963",
        ["lucide-layout-template"] = "rbxassetid://10723425187", ["lucide-leaf"] = "rbxassetid://10723425539", ["lucide-library"] = "rbxassetid://10723425615",
        ["lucide-life-buoy"] = "rbxassetid://10723425685", ["lucide-lightbulb"] = "rbxassetid://10723425852", ["lucide-lightbulb-off"] = "rbxassetid://10723425762",
        ["lucide-line-chart"] = "rbxassetid://10723426393", ["lucide-link"] = "rbxassetid://10723426722", ["lucide-link-2"] = "rbxassetid://10723426595",
        ["lucide-link-2-off"] = "rbxassetid://10723426513", ["lucide-list"] = "rbxassetid://10723433811", ["lucide-list-checks"] = "rbxassetid://10734884548",
        ["lucide-list-end"] = "rbxassetid://10723426886", ["lucide-list-minus"] = "rbxassetid://10723426986", ["lucide-list-music"] = "rbxassetid://10723427081",
        ["lucide-list-ordered"] = "rbxassetid://10723427199", ["lucide-list-plus"] = "rbxassetid://10723427334", ["lucide-list-start"] = "rbxassetid://10723427494",
        ["lucide-list-video"] = "rbxassetid://10723427619", ["lucide-list-x"] = "rbxassetid://10723433655", ["lucide-loader"] = "rbxassetid://10723434070",
        ["lucide-loader-2"] = "rbxassetid://10723433935", ["lucide-locate"] = "rbxassetid://10723434557", ["lucide-locate-fixed"] = "rbxassetid://10723434236",
        ["lucide-locate-off"] = "rbxassetid://10723434379", ["lucide-lock"] = "rbxassetid://10723434711", ["lucide-log-in"] = "rbxassetid://10723434830",
        ["lucide-log-out"] = "rbxassetid://10723434906", ["lucide-luggage"] = "rbxassetid://10723434993", ["lucide-magnet"] = "rbxassetid://10723435069",
        ["lucide-mail"] = "rbxassetid://10734885430", ["lucide-mail-check"] = "rbxassetid://10723435182", ["lucide-mail-minus"] = "rbxassetid://10723435261",
        ["lucide-mail-open"] = "rbxassetid://10723435342", ["lucide-mail-plus"] = "rbxassetid://10723435443", ["lucide-mail-question"] = "rbxassetid://10723435515",
        ["lucide-mail-search"] = "rbxassetid://10734884739", ["lucide-mail-warning"] = "rbxassetid://10734885015", ["lucide-mail-x"] = "rbxassetid://10734885247",
        ["lucide-mails"] = "rbxassetid://10734885614", ["lucide-map"] = "rbxassetid://10734886202", ["lucide-map-pin"] = "rbxassetid://10734886004",
        ["lucide-map-pin-off"] = "rbxassetid://10734885803", ["lucide-maximize"] = "rbxassetid://10734886735", ["lucide-maximize-2"] = "rbxassetid://10734886496",
        ["lucide-medal"] = "rbxassetid://10734887072", ["lucide-megaphone"] = "rbxassetid://10734887454", ["lucide-megaphone-off"] = "rbxassetid://10734887311",
        ["lucide-meh"] = "rbxassetid://10734887603", ["lucide-menu"] = "rbxassetid://10734887784", ["lucide-message-circle"] = "rbxassetid://10734888000",
        ["lucide-message-square"] = "rbxassetid://10734888228", ["lucide-mic"] = "rbxassetid://10734888864", ["lucide-mic-2"] = "rbxassetid://10734888430",
        ["lucide-mic-off"] = "rbxassetid://10734888646", ["lucide-microscope"] = "rbxassetid://10734889106", ["lucide-microwave"] = "rbxassetid://10734895076",
        ["lucide-milestone"] = "rbxassetid://10734895310", ["lucide-minimize"] = "rbxassetid://10734895698", ["lucide-minimize-2"] = "rbxassetid://10734895530",
        ["lucide-minus"] = "rbxassetid://10734896206", ["lucide-minus-circle"] = "rbxassetid://10734895856", ["lucide-minus-square"] = "rbxassetid://10734896029",
        ["lucide-monitor"] = "rbxassetid://10734896881", ["lucide-monitor-off"] = "rbxassetid://10734896360", ["lucide-monitor-speaker"] = "rbxassetid://10734896512",
        ["lucide-moon"] = "rbxassetid://10734897102", ["lucide-more-horizontal"] = "rbxassetid://10734897250", ["lucide-more-vertical"] = "rbxassetid://10734897387",
        ["lucide-mountain"] = "rbxassetid://10734897956", ["lucide-mountain-snow"] = "rbxassetid://10734897665", ["lucide-mouse"] = "rbxassetid://10734898592",
        ["lucide-mouse-pointer"] = "rbxassetid://10734898476", ["lucide-mouse-pointer-2"] = "rbxassetid://10734898194", ["lucide-mouse-pointer-click"] = "rbxassetid://10734898355",
        ["lucide-move"] = "rbxassetid://10734900011", ["lucide-move-3d"] = "rbxassetid://10734898756", ["lucide-move-diagonal"] = "rbxassetid://10734899164",
        ["lucide-move-diagonal-2"] = "rbxassetid://10734898934", ["lucide-move-horizontal"] = "rbxassetid://10734899414", ["lucide-move-vertical"] = "rbxassetid://10734899821",
        ["lucide-music"] = "rbxassetid://10734905958", ["lucide-music-2"] = "rbxassetid://10734900215", ["lucide-music-3"] = "rbxassetid://10734905665",
        ["lucide-music-4"] = "rbxassetid://10734905823", ["lucide-navigation"] = "rbxassetid://10734906744", ["lucide-navigation-2"] = "rbxassetid://10734906332",
        ["lucide-navigation-2-off"] = "rbxassetid://10734906144", ["lucide-navigation-off"] = "rbxassetid://10734906580", ["lucide-network"] = "rbxassetid://10734906975",
        ["lucide-newspaper"] = "rbxassetid://10734907168", ["lucide-octagon"] = "rbxassetid://10734907361", ["lucide-option"] = "rbxassetid://10734907649",
        ["lucide-outdent"] = "rbxassetid://10734907933", ["lucide-package"] = "rbxassetid://10734909540", ["lucide-package-2"] = "rbxassetid://10734908151",
        ["lucide-package-check"] = "rbxassetid://10734908384", ["lucide-package-minus"] = "rbxassetid://10734908626", ["lucide-package-open"] = "rbxassetid://10734908793",
        ["lucide-package-plus"] = "rbxassetid://10734909016", ["lucide-package-search"] = "rbxassetid://10734909196", ["lucide-package-x"] = "rbxassetid://10734909375",
        ["lucide-paint-bucket"] = "rbxassetid://10734909847", ["lucide-paintbrush"] = "rbxassetid://10734910187", ["lucide-paintbrush-2"] = "rbxassetid://10734910030",
        ["lucide-palette"] = "rbxassetid://10734910430", ["lucide-palmtree"] = "rbxassetid://10734910680", ["lucide-paperclip"] = "rbxassetid://10734910927",
        ["lucide-party-popper"] = "rbxassetid://10734918735", ["lucide-pause"] = "rbxassetid://10734919336", ["lucide-pause-circle"] = "rbxassetid://10735024209",
        ["lucide-pause-octagon"] = "rbxassetid://10734919143", ["lucide-pen-tool"] = "rbxassetid://10734919503", ["lucide-pencil"] = "rbxassetid://10734919691",
        ["lucide-percent"] = "rbxassetid://10734919919", ["lucide-person-standing"] = "rbxassetid://10734920149", ["lucide-phone"] = "rbxassetid://10734921524",
        ["lucide-phone-call"] = "rbxassetid://10734920305", ["lucide-phone-forwarded"] = "rbxassetid://10734920508", ["lucide-phone-incoming"] = "rbxassetid://10734920694",
        ["lucide-phone-missed"] = "rbxassetid://10734920845", ["lucide-phone-off"] = "rbxassetid://10734921077", ["lucide-phone-outgoing"] = "rbxassetid://10734921288",
        ["lucide-pie-chart"] = "rbxassetid://10734921727", ["lucide-piggy-bank"] = "rbxassetid://10734921935", ["lucide-pin"] = "rbxassetid://10734922324",
        ["lucide-pin-off"] = "rbxassetid://10734922180", ["lucide-pipette"] = "rbxassetid://10734922497", ["lucide-pizza"] = "rbxassetid://10734922774",
        ["lucide-plane"] = "rbxassetid://10734922971", ["lucide-play"] = "rbxassetid://10734923549", ["lucide-play-circle"] = "rbxassetid://10734923214",
        ["lucide-plus"] = "rbxassetid://10734924532", ["lucide-plus-circle"] = "rbxassetid://10734923868", ["lucide-plus-square"] = "rbxassetid://10734924219",
        ["lucide-podcast"] = "rbxassetid://10734929553", ["lucide-pointer"] = "rbxassetid://10734929723", ["lucide-pound-sterling"] = "rbxassetid://10734929981",
        ["lucide-power"] = "rbxassetid://10734930466", ["lucide-power-off"] = "rbxassetid://10734930257", ["lucide-printer"] = "rbxassetid://10734930632",
        ["lucide-puzzle"] = "rbxassetid://10734930886", ["lucide-quote"] = "rbxassetid://10734931234", ["lucide-radio"] = "rbxassetid://10734931596",
        ["lucide-radio-receiver"] = "rbxassetid://10734931402", ["lucide-rectangle-horizontal"] = "rbxassetid://10734931777", ["lucide-rectangle-vertical"] = "rbxassetid://10734932081",
        ["lucide-recycle"] = "rbxassetid://10734932295", ["lucide-redo"] = "rbxassetid://10734932822", ["lucide-redo-2"] = "rbxassetid://10734932586",
        ["lucide-refresh-ccw"] = "rbxassetid://10734933056", ["lucide-refresh-cw"] = "rbxassetid://10734933222", ["lucide-refrigerator"] = "rbxassetid://10734933465",
        ["lucide-regex"] = "rbxassetid://10734933655", ["lucide-repeat"] = "rbxassetid://10734933966", ["lucide-repeat-1"] = "rbxassetid://10734933826",
        ["lucide-reply"] = "rbxassetid://10734934252", ["lucide-reply-all"] = "rbxassetid://10734934132", ["lucide-rewind"] = "rbxassetid://10734934347",
        ["lucide-rocket"] = "rbxassetid://10734934585", ["lucide-rocking-chair"] = "rbxassetid://10734939942", ["lucide-rotate-3d"] = "rbxassetid://10734940107",
        ["lucide-rotate-ccw"] = "rbxassetid://10734940376", ["lucide-rotate-cw"] = "rbxassetid://10734940654", ["lucide-rss"] = "rbxassetid://10734940825",
        ["lucide-ruler"] = "rbxassetid://10734941018", ["lucide-russian-ruble"] = "rbxassetid://10734941199", ["lucide-sailboat"] = "rbxassetid://10734941354",
        ["lucide-save"] = "rbxassetid://10734941499", ["lucide-scale"] = "rbxassetid://10734941912", ["lucide-scale-3d"] = "rbxassetid://10734941739",
        ["lucide-scaling"] = "rbxassetid://10734942072", ["lucide-scan"] = "rbxassetid://10734942565", ["lucide-scan-face"] = "rbxassetid://10734942198",
        ["lucide-scan-line"] = "rbxassetid://10734942351", ["lucide-scissors"] = "rbxassetid://10734942778", ["lucide-screen-share"] = "rbxassetid://10734943193",
        ["lucide-screen-share-off"] = "rbxassetid://10734942967", ["lucide-scroll"] = "rbxassetid://10734943448", ["lucide-search"] = "rbxassetid://10734943674",
        ["lucide-send"] = "rbxassetid://10734943902", ["lucide-separator-horizontal"] = "rbxassetid://10734944115", ["lucide-separator-vertical"] = "rbxassetid://10734944326",
        ["lucide-server"] = "rbxassetid://10734949856", ["lucide-server-cog"] = "rbxassetid://10734944444", ["lucide-server-crash"] = "rbxassetid://10734944554",
        ["lucide-server-off"] = "rbxassetid://10734944668", ["lucide-settings"] = "rbxassetid://10734950309", ["lucide-settings-2"] = "rbxassetid://10734950020",
        ["lucide-share"] = "rbxassetid://10734950813", ["lucide-share-2"] = "rbxassetid://10734950553", ["lucide-sheet"] = "rbxassetid://10734951038",
        ["lucide-shield"] = "rbxassetid://10734951847", ["lucide-shield-alert"] = "rbxassetid://10734951173", ["lucide-shield-check"] = "rbxassetid://10734951367",
        ["lucide-shield-close"] = "rbxassetid://10734951535", ["lucide-shield-off"] = "rbxassetid://10734951684", ["lucide-shirt"] = "rbxassetid://10734952036",
        ["lucide-shopping-bag"] = "rbxassetid://10734952273", ["lucide-shopping-cart"] = "rbxassetid://10734952479", ["lucide-shovel"] = "rbxassetid://10734952773",
        ["lucide-shower-head"] = "rbxassetid://10734952942", ["lucide-shrink"] = "rbxassetid://10734953073", ["lucide-shrub"] = "rbxassetid://10734953241",
        ["lucide-shuffle"] = "rbxassetid://10734953451", ["lucide-sidebar"] = "rbxassetid://10734954301", ["lucide-sidebar-close"] = "rbxassetid://10734953715",
        ["lucide-sidebar-open"] = "rbxassetid://10734954000", ["lucide-sigma"] = "rbxassetid://10734954538", ["lucide-signal"] = "rbxassetid://10734961133",
        ["lucide-signal-high"] = "rbxassetid://10734954807", ["lucide-signal-low"] = "rbxassetid://10734955080", ["lucide-signal-medium"] = "rbxassetid://10734955336",
        ["lucide-signal-zero"] = "rbxassetid://10734960878", ["lucide-siren"] = "rbxassetid://10734961284", ["lucide-skip-back"] = "rbxassetid://10734961526",
        ["lucide-skip-forward"] = "rbxassetid://10734961809", ["lucide-skull"] = "rbxassetid://10734962068", ["lucide-slack"] = "rbxassetid://10734962339",
        ["lucide-slash"] = "rbxassetid://10734962600", ["lucide-slice"] = "rbxassetid://10734963024", ["lucide-sliders"] = "rbxassetid://10734963400",
        ["lucide-sliders-horizontal"] = "rbxassetid://10734963191", ["lucide-smartphone"] = "rbxassetid://10734963940", ["lucide-smartphone-charging"] = "rbxassetid://10734963671",
        ["lucide-smile"] = "rbxassetid://10734964441", ["lucide-smile-plus"] = "rbxassetid://10734964188", ["lucide-snowflake"] = "rbxassetid://10734964600",
        ["lucide-sofa"] = "rbxassetid://10734964852", ["lucide-sort-asc"] = "rbxassetid://10734965115", ["lucide-sort-desc"] = "rbxassetid://10734965287",
        ["lucide-speaker"] = "rbxassetid://10734965419", ["lucide-sprout"] = "rbxassetid://10734965572", ["lucide-square"] = "rbxassetid://10734965702",
        ["lucide-star"] = "rbxassetid://10734966248", ["lucide-star-half"] = "rbxassetid://10734965897", ["lucide-star-off"] = "rbxassetid://10734966097",
        ["lucide-stethoscope"] = "rbxassetid://10734966384", ["lucide-sticker"] = "rbxassetid://10734972234", ["lucide-sticky-note"] = "rbxassetid://10734972463",
        ["lucide-stop-circle"] = "rbxassetid://10734972621", ["lucide-stretch-horizontal"] = "rbxassetid://10734972862", ["lucide-stretch-vertical"] = "rbxassetid://10734973130",
        ["lucide-strikethrough"] = "rbxassetid://10734973290", ["lucide-subscript"] = "rbxassetid://10734973457", ["lucide-sun"] = "rbxassetid://10734974297",
        ["lucide-sun-dim"] = "rbxassetid://10734973645", ["lucide-sun-medium"] = "rbxassetid://10734973778", ["lucide-sun-moon"] = "rbxassetid://10734973999",
        ["lucide-sun-snow"] = "rbxassetid://10734974130", ["lucide-sunrise"] = "rbxassetid://10734974522", ["lucide-sunset"] = "rbxassetid://10734974689",
        ["lucide-superscript"] = "rbxassetid://10734974850", ["lucide-swiss-franc"] = "rbxassetid://10734975024", ["lucide-switch-camera"] = "rbxassetid://10734975214",
        ["lucide-sword"] = "rbxassetid://10734975486", ["lucide-swords"] = "rbxassetid://10734975692", ["lucide-syringe"] = "rbxassetid://10734975932",
        ["lucide-table"] = "rbxassetid://10734976230", ["lucide-table-2"] = "rbxassetid://10734976097", ["lucide-tablet"] = "rbxassetid://10734976394",
        ["lucide-tag"] = "rbxassetid://10734976528", ["lucide-tags"] = "rbxassetid://10734976739", ["lucide-target"] = "rbxassetid://10734977012",
        ["lucide-tent"] = "rbxassetid://10734981750", ["lucide-terminal"] = "rbxassetid://10734982144", ["lucide-terminal-square"] = "rbxassetid://10734981995",
        ["lucide-text-cursor"] = "rbxassetid://10734982395", ["lucide-text-cursor-input"] = "rbxassetid://10734982297", ["lucide-thermometer"] = "rbxassetid://10734983134",
        ["lucide-thermometer-snowflake"] = "rbxassetid://10734982571", ["lucide-thermometer-sun"] = "rbxassetid://10734982771", ["lucide-thumbs-down"] = "rbxassetid://10734983359",
        ["lucide-thumbs-up"] = "rbxassetid://10734983629", ["lucide-ticket"] = "rbxassetid://10734983868", ["lucide-timer"] = "rbxassetid://10734984606",
        ["lucide-timer-off"] = "rbxassetid://10734984138", ["lucide-timer-reset"] = "rbxassetid://10734984355", ["lucide-toggle-left"] = "rbxassetid://10734984834",
        ["lucide-toggle-right"] = "rbxassetid://10734985040", ["lucide-tornado"] = "rbxassetid://10734985247", ["lucide-toy-brick"] = "rbxassetid://10747361919",
        ["lucide-train"] = "rbxassetid://10747362105", ["lucide-trash"] = "rbxassetid://10747362393", ["lucide-trash-2"] = "rbxassetid://10747362241",
        ["lucide-tree-deciduous"] = "rbxassetid://10747362534", ["lucide-tree-pine"] = "rbxassetid://10747362748", ["lucide-trees"] = "rbxassetid://10747363016",
        ["lucide-trending-down"] = "rbxassetid://10747363205", ["lucide-trending-up"] = "rbxassetid://10747363465", ["lucide-triangle"] = "rbxassetid://10747363621",
        ["lucide-trophy"] = "rbxassetid://10747363809", ["lucide-truck"] = "rbxassetid://10747364031", ["lucide-tv"] = "rbxassetid://10747364593",
        ["lucide-tv-2"] = "rbxassetid://10747364302", ["lucide-type"] = "rbxassetid://10747364761", ["lucide-umbrella"] = "rbxassetid://10747364971",
        ["lucide-underline"] = "rbxassetid://10747365191", ["lucide-undo"] = "rbxassetid://10747365484", ["lucide-undo-2"] = "rbxassetid://10747365359",
        ["lucide-unlink"] = "rbxassetid://10747365771", ["lucide-unlink-2"] = "rbxassetid://10747397871", ["lucide-unlock"] = "rbxassetid://10747366027",
        ["lucide-upload"] = "rbxassetid://10747366434", ["lucide-upload-cloud"] = "rbxassetid://10747366266", ["lucide-usb"] = "rbxassetid://10747366606",
        ["lucide-user"] = "rbxassetid://10747373176", ["lucide-user-check"] = "rbxassetid://10747371901", ["lucide-user-cog"] = "rbxassetid://10747372167",
        ["lucide-user-minus"] = "rbxassetid://10747372346", ["lucide-user-plus"] = "rbxassetid://10747372702", ["lucide-user-x"] = "rbxassetid://10747372992",
        ["lucide-users"] = "rbxassetid://10747373426", ["lucide-utensils"] = "rbxassetid://10747373821", ["lucide-utensils-crossed"] = "rbxassetid://10747373629",
        ["lucide-venetian-mask"] = "rbxassetid://10747374003", ["lucide-verified"] = "rbxassetid://10747374131", ["lucide-vibrate"] = "rbxassetid://10747374489",
        ["lucide-vibrate-off"] = "rbxassetid://10747374269", ["lucide-video"] = "rbxassetid://10747374938", ["lucide-video-off"] = "rbxassetid://10747374721",
        ["lucide-view"] = "rbxassetid://10747375132", ["lucide-voicemail"] = "rbxassetid://10747375281", ["lucide-volume"] = "rbxassetid://10747376008",
        ["lucide-volume-1"] = "rbxassetid://10747375450", ["lucide-volume-2"] = "rbxassetid://10747375679", ["lucide-volume-x"] = "rbxassetid://10747375880",
        ["lucide-wallet"] = "rbxassetid://10747376205", ["lucide-wand"] = "rbxassetid://10747376565", ["lucide-wand-2"] = "rbxassetid://10747376349",
        ["lucide-watch"] = "rbxassetid://10747376722", ["lucide-waves"] = "rbxassetid://10747376931", ["lucide-webcam"] = "rbxassetid://10747381992",
        ["lucide-wifi"] = "rbxassetid://10747382504", ["lucide-wifi-off"] = "rbxassetid://10747382268", ["lucide-wind"] = "rbxassetid://10747382750",
        ["lucide-wrap-text"] = "rbxassetid://10747383065", ["lucide-wrench"] = "rbxassetid://10747383470", ["lucide-x"] = "rbxassetid://10747384394",
        ["lucide-x-circle"] = "rbxassetid://10747383819", ["lucide-x-octagon"] = "rbxassetid://10747384037", ["lucide-x-square"] = "rbxassetid://10747384217",
        ["lucide-zoom-in"] = "rbxassetid://10747384552", ["lucide-zoom-out"] = "rbxassetid://10747384679",
    };
    local function _cp(_cq, _cr, _cs, _ct)
        local _cu = _cr
        local _cv = _ct
        local _cw = _cs - _cq
        local _cx = (_cu.x * _cw.x) + (_cu.y * _cw.y) + (_cu.z * _cw.z)
        local _cy = (_cu.x * _cv.x) + (_cu.y * _cv.y) + (_cu.z * _cv.z)
        local _cz = -_cx / _cy
        return _cs + (_cz * _ct), _cz;
    end;
    function _bM:SetBlur(_cA, _cB)
        local _cC = Instance.new("Part", workspace.Camera);
        local _cD = Instance.new("DepthOfFieldEffect", cloneref(game:GetService("Lighting")));
        local _cE = Instance.new("SurfaceGui", _cC);
        local _cF = Instance.new("BlockMesh");
        _cF.Parent = _cC;
        _cC.Material = Enum.Material.Glass;
        _cC.Transparency = 1;
        _cC.Reflectance = 1;
        _cC.CastShadow = false;
        _cC.Anchored = true;
        _cC.CanCollide = false;
        _cC.CanQuery = false;
        _cC.CollisionGroup = _bM:RandomString();
        _cC.Size = Vector3.new(1, 1, 1) * 0.01;
        _cC.Color = Color3.fromRGB(0, 0, 0);
        _bS:Create(
            _cC, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
            {Transparency = 0.8;}
        ):Play()
        _cD.Enabled = true;
        _cD.FarIntensity = 1;
        _cD.FocusDistance = 0;
        _cD.InFocusRadius = 500;
        _cD.NearIntensity = 1;
        _cE.AlwaysOnTop = true;
        _cE.Adornee = _cC;
        _cE.Active = true;
        _cE.Face = Enum.NormalId.Front;
        _cE.ZIndexBehavior = Enum.ZIndexBehavior.Global;
        _cD.Name = _bM:RandomString();
        _cC.Name = _bM:RandomString();
        _cE.Name = _bM:RandomString();
        local _cG = {
            Update = nil, Collection = _cE, Enabled = true,
            Instances = {BlockMesh = _cF, Part = _cC, DepthOfField = _cD, SurfaceGui = _cE,},
            Signal = nil
        };
        local _cV = function()
            local _cJ, _cK = pcall(
                function()
                    local _cH = UserSettings():GetService("UserGameSettings")
                    local _cI = _cH.SavedQualityLevel.Value
                    if not _cB then
                        if _cI < 8 then
                            _bS:Create(
                                _cC,
                                TweenInfo.new(
                                    1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
                                ), {Transparency = 1;}
                            ):Play()
                            _cA.BackgroundTransparency = 0.01
                        else
                            _bS:Create(
                                _cC,
                                TweenInfo.new(
                                    1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
                                ), {Transparency = 0.8;}
                            ):Play()
                            _cA.BackgroundTransparency = 0.075
                        end;
                    end;
                end
            )
            local _cL = _cA.AbsolutePosition;
            local _cM = _cL + _cA.AbsoluteSize;
            local _cN = _bY.ScreenPointToRay(_bY, _cL.X, _cL.Y, 1);
            local _cO = _bY.ScreenPointToRay(_bY, _cM.X, _cM.Y, 1);
            local _cP = _bY.CFrame.Position + _bY.CFrame.LookVector * (0.05 - _bY.NearPlaneZ);
            local _cQ = _bY.CFrame.LookVector;
            local _cR = _cp(_cP, _cQ, _cN.Origin, _cN.Direction);
            local _cS = _cp(_cP, _cQ, _cO.Origin, _cO.Direction);
            _cR = _bY.CFrame:PointToObjectSpace(_cR);
            _cS = _bY.CFrame:PointToObjectSpace(_cS);
            local _cT = _cS - _cR;
            local _cU = (_cR + _cS) / 2;
            _cF.Offset = _cU
            _cF.Scale = _cT / 0.0101;
            _cC.CFrame = _bY.CFrame;
        end
        _cG.Update = _cV;
        _cG.Signal = _bM:Track(_bR.RenderStepped:Connect(_cV));
        pcall(
            function()
                _cG.Signal2 = _bM:Track(
                    _bY:GetPropertyChangedSignal("CFrame"):Connect(
                        function()
                            _cC.CFrame = _bY.CFrame;
                        end
                    )
                );
            end
        )
        _cG.Destroy = function()
            _cG.Signal:Disconnect();
            _cG.Signal2:Disconnect();
            _cG.Update = function() end;
            _bS:Create(_cC, TweenInfo.new(1), {Transparency = 1}):Play();
            _cD:Destroy();
            _cC:Destroy()
        end;
        return _cG;
    end;
    function _bM:GetIcon(_cW)
        return _bM.Lucide["lucide-" .. tostring(_cW)] or _bM.Lucide[_cW] or _bM.Lucide[tostring(
            _cW
        )] or "";
    end;
    function _bM:RandomString()
        return string.char(math.random(60, 120)) .. string.char(
            math.random(60, 120)
        ) .. string.char(math.random(60, 120)) .. string.char(
            math.random(60, 120)
        ) .. string.char(math.random(60, 120)) .. string.char(
            math.random(60, 120)
        ) .. string.char(math.random(60, 120)) .. string.char(
            math.random(60, 120)
        ) .. string.char(math.random(60, 120)) .. string.char(
            math.random(60, 120)
        ) .. string.char(math.random(60, 120)) .. string.char(
            math.random(60, 120)
        ) .. string.char(math.random(60, 120)) .. string.char(
            math.random(60, 120)
        )
    end;
    function _bM:Rounding(_cX, _cY)
        local _cZ = 10 ^ (_cY or 0)
        return math.floor(_cX * _cZ + 0.5) / _cZ
    end;
    _bM.Theme = {
        WindowBackgroundColor = Color3.fromRGB(8, 10, 17),
        HeadText = Color3.fromRGB(244, 246, 255),
        LineColor = Color3.fromRGB(43, 39, 68),
        BackgroundColor = Color3.fromRGB(20, 22, 34),
        SectionColor = Color3.fromRGB(12, 14, 24),
        Hightlight = Color3.fromRGB(161, 128, 255),
        StrokeColor = Color3.fromRGB(44, 41, 70),
        StrokeColor2 = Color3.fromRGB(93, 87, 126),
        BackgroundColor2 = Color3.fromRGB(15, 18, 29),
        IconColor = Color3.fromRGB(194, 177, 255),
    }
    function _bM:SetTheme(_da)
        if _da == "Default" or _da == "Gamesense" or _da == "Skeet" then
            _bM.Theme = {
                WindowBackgroundColor = Color3.fromRGB(8, 10, 17),
                HeadText = Color3.fromRGB(244, 246, 255),
                LineColor = Color3.fromRGB(43, 39, 68),
                BackgroundColor = Color3.fromRGB(20, 22, 34),
                SectionColor = Color3.fromRGB(12, 14, 24),
                Hightlight = Color3.fromRGB(161, 128, 255),
                StrokeColor = Color3.fromRGB(44, 41, 70),
                StrokeColor2 = Color3.fromRGB(93, 87, 126),
                BackgroundColor2 = Color3.fromRGB(15, 18, 29),
                IconColor = Color3.fromRGB(194, 177, 255),
            }
        elseif _da == "Neverlose" then
            _bM.Theme = {
                WindowBackgroundColor = Color3.fromRGB(6, 8, 5),
                HeadText = Color3.fromRGB(233, 239, 237),
                LineColor = Color3.fromRGB(18, 20, 19),
                BackgroundColor = Color3.fromRGB(6, 8, 5),
                SectionColor = Color3.fromRGB(9, 11, 10),
                Hightlight = Color3.fromRGB(0, 169, 239),
                StrokeColor = Color3.fromRGB(18, 20, 19),
                StrokeColor2 = Color3.fromRGB(77, 90, 92),
                BackgroundColor2 = Color3.fromRGB(10, 14, 13),
                IconColor = Color3.fromRGB(5, 164, 233),
            };
        elseif _da == "Fatality" then
            _bM.Theme = {
                WindowBackgroundColor = Color3.fromRGB(8, 7, 20),
                HeadText = Color3.fromRGB(245, 245, 245),
                LineColor = Color3.fromRGB(54, 47, 86),
                BackgroundColor = Color3.fromRGB(11, 10, 26),
                SectionColor = Color3.fromRGB(17, 14, 36),
                Hightlight = Color3.fromRGB(198, 9, 85),
                StrokeColor = Color3.fromRGB(54, 47, 86),
                StrokeColor2 = Color3.fromRGB(54, 47, 86),
                BackgroundColor2 = Color3.fromRGB(21, 18, 45),
                IconColor = Color3.fromRGB(233, 5, 89),
            };
        elseif _da == "Anyx" then
            _bM.Theme = {
                WindowBackgroundColor = Color3.fromRGB(17, 17, 17),
                HeadText = Color3.fromRGB(245, 245, 245),
                LineColor = Color3.fromRGB(42, 42, 42),
                BackgroundColor = Color3.fromRGB(20, 20, 20),
                SectionColor = Color3.fromRGB(20, 20, 20),
                Hightlight = Color3.fromRGB(81, 195, 206),
                StrokeColor = Color3.fromRGB(29, 35, 38),
                StrokeColor2 = Color3.fromRGB(29, 35, 38),
                BackgroundColor2 = Color3.fromRGB(31, 31, 31),
                IconColor = Color3.fromRGB(128, 174, 172),
            };
        elseif _da == "Hyperion" then
            _bM.Theme = {
                WindowBackgroundColor = Color3.fromRGB(23, 26, 29),
                HeadText = Color3.fromRGB(211, 34, 35),
                LineColor = Color3.fromRGB(52, 55, 60),
                BackgroundColor = Color3.fromRGB(38, 43, 49),
                SectionColor = Color3.fromRGB(38, 42, 48),
                Hightlight = Color3.fromRGB(197, 29, 29),
                StrokeColor = Color3.fromRGB(48, 51, 56),
                StrokeColor2 = Color3.fromRGB(54, 58, 63),
                BackgroundColor2 = Color3.fromRGB(43, 48, 55),
                IconColor = Color3.fromRGB(220, 221, 222),
            };
        elseif _da == "Airflow" then
            _bM.Theme = {
                WindowBackgroundColor = Color3.fromRGB(
                    41, 40, 38
                ), HeadText = Color3.fromRGB(229, 229, 228),
                LineColor = Color3.fromRGB(49, 49, 48),
                BackgroundColor = Color3.fromRGB(69, 66, 63),
                SectionColor = Color3.fromRGB(42, 41, 40),
                Hightlight = Color3.fromRGB(143, 107, 190),
                StrokeColor = Color3.fromRGB(49, 49, 48),
                StrokeColor2 = Color3.fromRGB(36, 36, 35),
                BackgroundColor2 = Color3.fromRGB(46, 46, 44),
                IconColor = Color3.fromRGB(143, 107, 190),
            };
        end;
    end;
    function _bM.new(_db)
        _db = _db or {};
        _db.Name = _db.Name or "NEVERZEN";
        _db.Keybind = _db.Keybind or Enum.KeyCode.LeftControl;
        _db.Scale = _db.Scale or UDim2.new(
            0, 611, 0, 396
        );
        _db.Resizable = _db.Resizable;
        _db.Shadow = _db.Shadow or false;
        _db.ShowProfile = _db.ShowProfile or false;
        _db.Acrylic = _db.Acrylic or false;
        local _dc = {};
        _dc.SelectedTab = nil;
        _dc.Tabs = {};
        _dc.Config = _db;
        _dc.Toggle = true;
        _dc.FrameMemory = {WindowBackgroundColor = {}, HeadText = {}, LineColor = {},};
        local _dd = Instance.new("ScreenGui")
        local _de = Instance.new("Frame")
        local _df = Instance.new("UICorner")
        local _dg = Instance.new("UIStroke")
        local _dh = Instance.new("Frame")
        local _di = Instance.new("TextLabel")
        local _dj = Instance.new("TextLabel")
        local _dk = Instance.new("Frame")
        local _dl = Instance.new("Frame")
        local _dm = Instance.new("UIListLayout")
        local _dn = Instance.new("Frame")
        local _do = Instance.new("ImageButton")
        local _dp = Instance.new("UIStroke")
        local _dq = Instance.new("UICorner")
        local _dr = Instance.new("TextBox")
        local _ds = Instance.new("ImageButton")
        local _dt = Instance.new("Frame")
        local _du = Instance.new("Frame")
        local _dv = Instance.new("Frame")
        local _dw = Instance.new("ImageLabel")
        local _dx = Instance.new("UICorner")
        local _dy = Instance.new("UIStroke")
        local _dz = Instance.new("TextLabel")
        local _dA = Instance.new("UIGradient")
        local _dB = Instance.new("Frame")
        local _dC = Instance.new("ScrollingFrame")
        local _dD = Instance.new("UIListLayout")
        local _dE = Instance.new("Frame")
        local _dF = Instance.new("Frame")
        _dd.Name = _bM:RandomString()
        _dd.Parent = _bU;
        _dd.ResetOnSpawn = false
        _dd.IgnoreGuiInset = true
        _dd.ZIndexBehavior = Enum.ZIndexBehavior.Global;
        _bM:ConfigureScreenGui(_dd)
        table.insert(_bM.Guis, _dd);
        _bM.ProtectGui(_dd);
        _de.Name = _bM:RandomString()
        _de.Parent = _dd
        _de.BackgroundColor3 = _bM.Theme.WindowBackgroundColor
        _de.BackgroundTransparency = 0.1
        _de.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _de.BorderSizePixel = 0
        _de.ClipsDescendants = true
        _de.Position = UDim2.new(0, 177, 0, 177)
        _de.Size = UDim2.new(0, 0, 0, 0)
        _de.Active = true
        table.insert(_dc.FrameMemory.WindowBackgroundColor, _de)
        if _db.Shadow then
            local _dG = Instance.new("ImageLabel")
            _dG.Name = _bM:RandomString()
            _dG.Parent = _de
            _dG.AnchorPoint = Vector2.new(0.5, 0.5)
            _dG.BackgroundTransparency = 1.000
            _dG.BorderSizePixel = 0
            _dG.Position = UDim2.new(0.5, 0, 0.5, 0)
            _dG.Rotation = 0.01
            _dG.Size = UDim2.new(1, 47, 1, 47)
            _dG.ZIndex = -1
            _dG.Image = "rbxassetid://6015897843"
            _dG.ImageColor3 = Color3.fromRGB(0, 0, 0)
            _dG.ImageTransparency = 1
            _dG.ScaleType = Enum.ScaleType.Slice
            _dG.SliceCenter = Rect.new(49, 49, 450, 450)
            task.delay(
                1,
                function()
                    _bS:Create(
                        _dG,
                        TweenInfo.new(
                            1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut
                        ), {ImageTransparency = 0.75}
                    ):Play()
                end
            )
        end
        _bS:Create(
            _de, TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            {
                Size = _db.Scale,
                Position = UDim2.new(0, 75, 0, 75)
            }
        ):Play()
        if _db.Acrylic == nil then
            _db.Acrylic = true
        end
        if _db.Acrylic then
            local _dH = _bM:SetBlur(_de)
            table.insert(_bM.Cleanups, _dH.Destroy);
        end;
        function _dc:SetScale(_dI)
            _dc.Config.Scale = _dI;
            _bS:Create(
                _de, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                {Size = _dI,}
            ):Play()
        end;
        function _dc:SetSubTitle(_dJ)
            _dj.Text = _dJ or ""
        end;
        _df.CornerRadius = UDim.new(0, 4)
        _df.Parent = _de
        _dg.Transparency = 0.850
        _dg.Color = Color3.fromRGB(0, 25, 34)
        _dg.Parent = _de
        _dh.Name = _bM:RandomString()
        _dh.Parent = _de
        _dh.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _dh.BackgroundTransparency = 1.000
        _dh.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dh.BorderSizePixel = 0
        _dh.ClipsDescendants = true
        _dh.Size = UDim2.new(1, 0, 0, 45)
        _dh.Position = UDim2.new(0, 0, 0, -50)
        _dh.Active = true
        task.delay(
            0.2,
            function()
                _bS:Create(
                    _dh,
                    TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        0, 0, 0, 0
                    )}
                ):Play()
            end
        )
        _di.Name = _bM:RandomString()
        _di.Parent = _dh
        _di.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _di.BackgroundTransparency = 1.000
        _di.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _di.BorderSizePixel = 0
        _di.Position = UDim2.new(0, 10, 0, 3)
        _di.Size = UDim2.new(0, 160, 1, -20)
        _di.Font = Enum.Font.GothamBold
        _di.Text = _db.Name;
        _di.TextColor3 = _bM.Theme.HeadText
        _di.TextScaled = false
        _di.TextXAlignment = Enum.TextXAlignment.Left
        _di.TextSize = 25.000
        _di.TextWrapped = true
        table.insert(_dc.FrameMemory.HeadText, _di)
        task.delay(
            0.4,
            function()
                _bS:Create(
                    _di,
                    TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        0, 10, 0, 5
                    )}
                ):Play()
            end
        )
        _dk.Name = _bM:RandomString()
        _dk.Parent = _dh
        _dk.AnchorPoint = Vector2.new(0, 1)
        _dk.BackgroundColor3 = _bM.Theme.LineColor
        _dk.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dk.BorderSizePixel = 0
        _dk.Position = UDim2.new(0, 170, 1, 0)
        _dk.Size = UDim2.new(1, -170, 0, 1)
        _dj.Name = _bM:RandomString()
        _dj.Parent = _dh
        _dj.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _dj.BackgroundTransparency = 1.000
        _dj.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dj.BorderSizePixel = 0
        _dj.AnchorPoint = Vector2.new(0, 0.5)
        _dj.Position = UDim2.new(0, 10, 0.7, 0)
        _dj.Size = UDim2.new(0, 160, 0, 15)
        _dj.Font = Enum.Font.GothamMedium
        _dj.Text = _db.SubTitle or ""
        _dj.TextColor3 = _bM.Theme.HeadText
        _dj.TextSize = 12.000
        _dj.TextTransparency = 0.500
        _dj.TextXAlignment = Enum.TextXAlignment.Left
        _dj.ClipsDescendants = true
        _dl.Parent = _dh
        _dl.AnchorPoint = Vector2.new(1, 0.5)
        _dl.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _dl.BackgroundTransparency = 1.000
        _dl.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dl.BorderSizePixel = 0
        _dl.Position = UDim2.new(1, -10, -0.5, 0)
        _dl.Size = UDim2.new(0, 150, 0.5, 0)
        _dl.ZIndex = 5
        task.delay(
            0.6,
            function()
                _bS:Create(
                    _dl,
                    TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(1, -10, 0.5, 0)}
                ):Play()
            end
        )
        _dm.Parent = _dl
        _dm.FillDirection = Enum.FillDirection.Horizontal
        _dm.HorizontalAlignment = Enum.HorizontalAlignment.Right
        _dm.SortOrder = Enum.SortOrder.LayoutOrder
        _dm.VerticalAlignment = Enum.VerticalAlignment.Center
        _dm.Padding = UDim.new(0, 5)
        _dn.Name = _bM:RandomString()
        _dn.Parent = _dl
        _dn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _dn.BackgroundTransparency = 1.000
        _dn.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dn.BorderSizePixel = 0
        _dn.ClipsDescendants = true
        _dn.Size = UDim2.new(0, 140, 0, 22)
        _do.Name = _bM:RandomString()
        _do.Parent = _dn
        _do.AnchorPoint = Vector2.new(1, 0.5)
        _do.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _do.BackgroundTransparency = 1.000
        _do.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _do.BorderSizePixel = 0
        _do.Position = UDim2.new(1, -2, 0.5, 0)
        _do.Size = UDim2.new(0.800000012, 0, 0.800000012, 0)
        _do.SizeConstraint = Enum.SizeConstraint.RelativeYY
        _do.Image = "rbxassetid://10734943674"
        _do.ImageTransparency = 0.200
        _dp.Color = _bM.Theme.LineColor;
        _dp.Parent = _dn
        _dq.CornerRadius = UDim.new(0, 4)
        _dq.Parent = _dn
        _dr.Parent = _dn
        _dr.AnchorPoint = Vector2.new(0, 0.5)
        _dr.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _dr.BackgroundTransparency = 1.000
        _dr.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dr.BorderSizePixel = 0
        _dr.Position = UDim2.new(0, 5, 0.5, 0)
        _dr.Size = UDim2.new(1, -27, 0.649999976, 0)
        _dr.ClearTextOnFocus = false
        _dr.Font = Enum.Font.GothamMedium
        _dr.PlaceholderText = "Search"
        _dr.Text = ""
        _dr.TextColor3 = Color3.fromRGB(255, 255, 255)
        _dr.TextSize = 14.000
        _dr.TextTransparency = 0.200
        _dr.TextXAlignment = Enum.TextXAlignment.Left
        _dr:GetPropertyChangedSignal("Text"):Connect(
            function()
                if _dc.SelectedTab then
                    if _dr.Text:byte() then
                        _dc.SelectedTab.Search(_dr.Text);
                    else
                        _dc.SelectedTab.Search(nil);
                    end
                end;
            end
        )
        _ds.Name = _bM:RandomString()
        _ds.Parent = _dl
        _ds.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _ds.BackgroundTransparency = 1.000
        _ds.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _ds.BorderSizePixel = 0
        _ds.Size = UDim2.new(1, 0, 1, 0)
        _ds.SizeConstraint = Enum.SizeConstraint.RelativeYY
        _ds.Image = _bM:GetIcon("scan")
        _ds.ImageTransparency = 0.200
        _dt.Name = _bM:RandomString()
        _dt.Parent = _de
        _dt.BackgroundColor3 = _bM.Theme.LineColor
        _dt.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dt.BorderSizePixel = 0
        _dt.Position = UDim2.new(0, 170, 0, 0)
        _dt.Size = UDim2.new(0, 1, 1, 0)
        _du.Name = _bM:RandomString()
        _du.Parent = _de
        _du.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _du.BackgroundTransparency = 1.000
        _du.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _du.BorderSizePixel = 0
        _du.Position = UDim2.new(-1, 0, 0, 45)
        _du.Size = UDim2.new(0, 170, 1, -45)
        task.delay(
            0.3,
            function()
                _bS:Create(
                    _du,
                    TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        0, 0, 0, 45
                    )}
                ):Play()
            end
        )
        _dv.Name = _bM:RandomString()
        _dv.Parent = _du
        _dv.AnchorPoint = Vector2.new(0, 1)
        _dv.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _dv.BackgroundTransparency = 1.000
        _dv.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dv.BorderSizePixel = 0
        _dv.Position = UDim2.new(0, 0, 1, 55)
        _dv.Size = UDim2.new(1, 0, 0, 45)
        _dv.Visible = _db.ShowProfile
        task.delay(
            0.3,
            function()
                _bS:Create(
                    _dv,
                    TweenInfo.new(
                        1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut
                    ),
                    {Position = UDim2.new(
                        0, 0, 1, 0
                    )}
                ):Play()
            end
        )
        _dw.Name = _bM:RandomString()
        _dw.Parent = _dv
        _dw.Active = true
        _dw.AnchorPoint = Vector2.new(0, 0.5)
        _dw.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _dw.BackgroundTransparency = 1.000
        _dw.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dw.BorderSizePixel = 0
        _dw.Position = UDim2.new(0, 5, 1.3, 0)
        _dw.Size = UDim2.new(0, 35, 0, 35)
        pcall(
            function()
                _dw.Image = _bO:GetUserThumbnailAsync(
                    _bZ.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150
                )
            end
        )
        task.delay(
            0.45,
            function()
                _bS:Create(
                    _dw,
                    TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(0, 5, 0.5, 0)}
                ):Play()
            end
        )
        _dx.CornerRadius = UDim.new(1, 0)
        _dx.Parent = _dw
        _dy.Thickness = 2.000
        _dy.Color = _bM.Theme.LineColor
        _dy.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        _dy.Parent = _dw
        _dz.Name = _bM:RandomString()
        _dz.Parent = _dv
        _dz.AnchorPoint = Vector2.new(0, 0.5)
        _dz.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _dz.BackgroundTransparency = 1.000
        _dz.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dz.BorderSizePixel = 0
        _dz.Position = UDim2.new(0, 47, 1.4, 0)
        _dz.Size = UDim2.new(1, -35, 0, -25)
        _dz.Font = Enum.Font.GothamBold
        _dz.Text = string.sub(
            _bZ.DisplayName, 0, math.round(#_bZ.DisplayName / 2)
        ) .. string.rep("*", math.round(#_bZ.DisplayName / 2));
        _dz.TextColor3 = Color3.fromRGB(206, 206, 206)
        _dz.TextSize = 14.000
        _dz.TextXAlignment = Enum.TextXAlignment.Left
        task.delay(
            0.5,
            function()
                _bS:Create(
                    _dz,
                    TweenInfo.new(
                        1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut
                    ), {Position = UDim2.new(0, 47, 0.5, 0)}
                ):Play()
            end
        )
        _dA.Rotation = 90
        _dA.Transparency = NumberSequence.new{
            NumberSequenceKeypoint.new(0.00, 1.00), NumberSequenceKeypoint.new(0.20, 0.24),
            NumberSequenceKeypoint.new(0.50, 0.00), NumberSequenceKeypoint.new(0.80, 0.24),
            NumberSequenceKeypoint.new(1.00, 1.00)
        }
        _dA.Parent = _dz
        _dB.Name = _bM:RandomString()
        _dB.Parent = _du
        _dB.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _dB.BackgroundTransparency = 1.000
        _dB.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dB.BorderSizePixel = 0
        _dB.ClipsDescendants = true
        _dB.Size = UDim2.new(0, 170, 1.13661206, -100)
        _dC.Name = _bM:RandomString()
        _dC.Parent = _dB
        _dC.Active = true
        _dC.AnchorPoint = Vector2.new(0.5, 0.5)
        _dC.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _dC.BackgroundTransparency = 1.000
        _dC.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dC.BorderSizePixel = 0
        _dC.ClipsDescendants = false
        _dC.Position = UDim2.new(-0.4, 0, 0.5, 0)
        _dC.Size = UDim2.new(1, -5, 1, -5)
        _dC.ZIndex = 2
        _dC.BottomImage = ""
        _dC.ScrollBarThickness = 0
        _dC.TopImage = ""
        task.delay(
            0.3,
            function()
                _bS:Create(
                    _dC,
                    TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(0.5, 0, 0.5, 0)}
                ):Play()
            end
        )
        _dD.Parent = _dC
        _dD.HorizontalAlignment = Enum.HorizontalAlignment.Center
        _dD.SortOrder = Enum.SortOrder.LayoutOrder
        _dD.Padding = UDim.new(0, 3)
        _dD:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(
            function()
                _dC.CanvasSize = UDim2.fromOffset(
                    0, _dD.AbsoluteContentSize.Y + 5
                )
            end
        )
        _dE.Name = _bM:RandomString()
        _dE.Parent = _du
        _dE.AnchorPoint = Vector2.new(0, 1)
        _dE.BackgroundColor3 = _bM.Theme.LineColor
        _dE.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dE.BorderSizePixel = 0
        _dE.Position = UDim2.new(0, 0, 1, -45)
        _dE.Size = UDim2.new(0, 170, 0, 1)
        _dE.Visible = _db.ShowProfile
        _dF.Name = _bM:RandomString()
        _dF.Parent = _de
        _dF.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _dF.BackgroundTransparency = 1.000
        _dF.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _dF.BorderSizePixel = 0
        _dF.Position = UDim2.new(0, 170, 1, 45)
        _dF.Size = UDim2.new(1, -170, 1, -45)
        _dF.ZIndex = 2
        task.delay(
            0.3,
            function()
                _bS:Create(
                    _dF, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        0, 170, 0, 45
                    )}
                ):Play()
            end
        );
        function _dc:StatusBar()
            local _dK = Instance.new("Frame")
            local _dL = Instance.new("UIListLayout")
            _dK.Name = _bM:RandomString();
            _dK.Parent = _dd;
            _dK.AnchorPoint = Vector2.new(1, 0)
            _dK.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _dK.BackgroundTransparency = 1.000
            _dK.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _dK.BorderSizePixel = 0
            _dK.Position = UDim2.new(
                1, -5, 0, 5
            )
            _dK.Size = UDim2.new(0, 150, 0, 1)
            _dL.Parent = _dK
            _dL.HorizontalAlignment = Enum.HorizontalAlignment.Right
            _dL.SortOrder = Enum.SortOrder.LayoutOrder
            _dL.Padding = UDim.new(0, 3);
            return {
                create = function(_dM)
                    local _dN = Instance.new("Frame")
                    local _dO = Instance.new("UICorner")
                    local _dP = Instance.new("TextLabel")
                    _dN.Parent = _dK
                    _dN.BackgroundColor3 = _bM.Theme.WindowBackgroundColor
                    _dN.BackgroundTransparency = 0.100
                    _dN.BorderColor3 = Color3.fromRGB(
                        0, 0, 0
                    )
                    _dN.BorderSizePixel = 0
                    _dN.Size = UDim2.new(
                        0, 250, 0, 20
                    )
                    _dO.CornerRadius = UDim.new(0, 4)
                    _dO.Parent = _dN
                    _dP.Name = _bM:RandomString()
                    _dP.Parent = _dN
                    _dP.AnchorPoint = Vector2.new(0.5, 0.5)
                    _dP.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _dP.BackgroundTransparency = 1.000
                    _dP.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _dP.BorderSizePixel = 0
                    _dP.Position = UDim2.new(0.5, 0, 0.5, 0)
                    _dP.Size = UDim2.new(1, -10, 0.699999988, 0)
                    _dP.Font = Enum.Font.GothamMedium
                    _dP.Text = _dM or ""
                    _dP.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _dP.TextSize = 14.000
                    _dP.TextXAlignment = Enum.TextXAlignment.Left
                    return {
                        Visible = function(_dQ, _dR)
                            if _dR then
                                _dN.Visible = true
                            else
                                _dN.Visible = false
                            end
                        end,
                        Text = function(_dS, _dT)
                            _dP.Text = _dT or ""
                        end,
                    }
                end,
            };
        end;
        function _dc:AddLabel(_dU)
            local _dV = Instance.new("TextLabel")
            _dV.Name = _bM:RandomString()
            _dV.Parent = _dC
            _dV.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _dV.BackgroundTransparency = 1.000
            _dV.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _dV.BorderSizePixel = 0
            _dV.Size = UDim2.new(1, -17, 0, 15)
            _dV.ZIndex = 5
            _dV.Font = Enum.Font.GothamBold
            _dV.Text = _dU
            _dV.TextColor3 = Color3.fromRGB(255, 255, 255)
            _dV.TextSize = 14.000
            _dV.TextTransparency = 1
            _dV.TextXAlignment = Enum.TextXAlignment.Left
            task.delay(
                #_dc.Tabs / 5,
                function()
                    _bS:Create(_dV, TweenInfo.new(0.45), {TextTransparency = 0.75}):Play()
                end
            )
            table.insert(_dc.Tabs, {_dV});
        end;
        function _dc:AddTab(_dW)
            _dW = _dW or {};
            _dW.Name = _dW.Name or "Example";
            _dW.Icon = _dW.Icon or "target";
            _dW.SingleMode = _dW.SingleMode or false;
            local _dX = {};
            local _dY = Instance.new("Frame")
            local _dZ = Instance.new("UICorner")
            local _ea = Instance.new("ImageLabel")
            local _eb = Instance.new("TextLabel")
            _dY.Name = _bM:RandomString()
            _dY.Parent = _dC
            _dY.BackgroundColor3 = _bM.Theme.BackgroundColor2
            _dY.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _dY.BorderSizePixel = 0
            _dY.Size = UDim2.new(0, 0, 0, 35)
            _dY.ZIndex = 5
            _dZ.CornerRadius = UDim.new(0, 4)
            _dZ.Parent = _dY
            _ea.Name = _bM:RandomString()
            _ea.Parent = _dY
            _ea.AnchorPoint = Vector2.new(0, 0.5)
            _ea.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _ea.BackgroundTransparency = 1.000
            _ea.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _ea.BorderSizePixel = 0
            _ea.Position = UDim2.new(0, 7, 0.5, 0)
            _ea.Size = UDim2.new(0, 20, 0, 20)
            _ea.ZIndex = 5
            _ea.Image = _bM:GetIcon(_dW.Icon);
            _ea.ImageTransparency = 1
            _ea.ImageColor3 = _bM.Theme.IconColor
            _eb.Name = _bM:RandomString()
            _eb.Parent = _dY
            _eb.AnchorPoint = Vector2.new(0, 0.5)
            _eb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _eb.BackgroundTransparency = 1.000
            _eb.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _eb.BorderSizePixel = 0
            _eb.Position = UDim2.new(0, 37, 0.5, 0)
            _eb.Size = UDim2.new(1, -45, 0, 15)
            _eb.ZIndex = 5
            _eb.Font = Enum.Font.GothamMedium
            _eb.Text = _dW.Name
            _eb.TextColor3 = Color3.fromRGB(255, 255, 255)
            _eb.TextScaled = true
            _eb.TextSize = 14.000
            _eb.TextTransparency = 1
            _eb.TextWrapped = true
            _eb.TextXAlignment = Enum.TextXAlignment.Left
            local _ec = Instance.new("Frame")
            local _ed = Instance.new("ScrollingFrame")
            local _ee = Instance.new("UIListLayout")
            local _ef = Instance.new("ScrollingFrame")
            local _eg = Instance.new("UIListLayout")
            local _eh = Instance.new("ScrollingFrame")
            local _ei = Instance.new("UIListLayout")
            _ec.Name = _bM:RandomString()
            _ec.Parent = _dF
            _ec.AnchorPoint = Vector2.new(0.5, 0.5)
            _ec.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _ec.BackgroundTransparency = 1.000
            _ec.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _ec.BorderSizePixel = 0
            _ec.ClipsDescendants = true
            _ec.Position = UDim2.new(0.5, 0, 0.5, 0)
            _ec.Size = UDim2.new(1, -2, 1, -2)
            _ec.ZIndex = 4
            _eh.Name = _bM:RandomString()
            _eh.Parent = _ec
            _eh.Active = true
            _eh.AnchorPoint = Vector2.new(0.5, 0.5)
            _eh.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _eh.BackgroundTransparency = 1.000
            _eh.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _eh.BorderSizePixel = 0
            _eh.ClipsDescendants = false
            _eh.Position = UDim2.new(0.5, 0, 0.5, 0)
            _eh.Size = UDim2.new(1, -1, 1, -3)
            _eh.CanvasSize = UDim2.new(0, 0, 0, 450)
            _eh.ScrollBarThickness = 0
            _eh.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left
            _ei.Parent = _eh
            _ei.FillDirection = Enum.FillDirection.Horizontal
            _ei.HorizontalAlignment = Enum.HorizontalAlignment.Center
            _ei.SortOrder = Enum.SortOrder.LayoutOrder
            _ei.Padding = UDim.new(0, 2)
            _ed.Name = _bM:RandomString()
            _ed.Parent = _eh
            _ed.Active = true
            _ed.AnchorPoint = Vector2.new(0.5, 0.5)
            _ed.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _ed.BackgroundTransparency = 1.000
            _ed.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _ed.BorderSizePixel = 0
            _ed.ClipsDescendants = false
            _ed.Position = UDim2.new(0.25, 0, 0.5, 0)
            _ed.Size = UDim2.new(0.5, -5, 1, -3)
            _ed.ScrollBarThickness = 0
            _ed.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left
            _ee.Parent = _ed
            _ee.HorizontalAlignment = Enum.HorizontalAlignment.Center
            _ee.SortOrder = Enum.SortOrder.LayoutOrder
            _ee.Padding = UDim.new(0, 5)
            _ee:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(
                function()
                    _ed.CanvasSize = UDim2.fromOffset(
                        0, _ee.AbsoluteContentSize.Y + 5
                    )
                end
            )
            _ef.Name = _bM:RandomString()
            _ef.Parent = _eh
            _ef.Active = true
            _ef.AnchorPoint = Vector2.new(0.5, 0.5)
            _ef.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _ef.BackgroundTransparency = 1.000
            _ef.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _ef.BorderSizePixel = 0
            _ef.ClipsDescendants = false
            _ef.Position = UDim2.new(0.75, 0, 0.5, 0)
            _ef.Size = UDim2.new(0.5, -5, 1, -3)
            _ef.ScrollBarThickness = 0
            _eg.Parent = _ef
            _eg.HorizontalAlignment = Enum.HorizontalAlignment.Center
            _eg.SortOrder = Enum.SortOrder.LayoutOrder
            _eg.Padding = UDim.new(0, 5)
            _eg:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(
                function()
                    _ef.CanvasSize = UDim2.fromOffset(
                        0, _eg.AbsoluteContentSize.Y + 5
                    )
                end
            )
            task.spawn(
                function()
                    while true do
                        task.wait(0.1)
                        if _dc.Config.Scale.X.Offset <= _bM.MinimumTabSize or _dW.SingleMode then
                            _ei.FillDirection = Enum.FillDirection.Vertical
                            _ei.HorizontalAlignment = Enum.HorizontalAlignment.Center
                            _ei.SortOrder = Enum.SortOrder.LayoutOrder
                            _eh.ScrollingEnabled = true
                            _bS:Create(
                                _ef, TweenInfo.new(0.2),
                                {
                                    Size = UDim2.new(
                                        1, -5, 0,
                                        _eg.AbsoluteContentSize.Y + 2
                                    )
                                }
                            ):Play()
                            _bS:Create(
                                _ed, TweenInfo.new(0.2),
                                {
                                    Size = UDim2.new(
                                        1, -5, 0,
                                        _ee.AbsoluteContentSize.Y + 3
                                    )
                                }
                            ):Play()
                            _bS:Create(
                                _ei, TweenInfo.new(0.2),
                                {Padding = UDim.new(0, 2)}
                            ):Play()
                            _ef.ScrollingEnabled = false
                            _ed.ScrollingEnabled = false
                            _ef.CanvasPosition = Vector2.new(0, 0)
                            _ed.CanvasPosition = Vector2.new(0, 0)
                            _eh.CanvasSize = UDim2.fromOffset(
                                0, _ei.AbsoluteContentSize.Y
                            )
                        else
                            _eh.CanvasSize = UDim2.fromOffset(0, 0)
                            _bS:Create(
                                _ei, TweenInfo.new(0.2),
                                {Padding = UDim.new(0, 5)}
                            ):Play()
                            _bS:Create(
                                _ef, TweenInfo.new(0.2),
                                {Size = UDim2.new(
                                    0.5, -5, 1, -3
                                )}
                            ):Play()
                            _bS:Create(
                                _ed, TweenInfo.new(0.2),
                                {Size = UDim2.new(0.5, -5, 1, -3)}
                            ):Play()
                            _eh.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left
                            _ei.FillDirection = Enum.FillDirection.Horizontal
                            _ei.HorizontalAlignment = Enum.HorizontalAlignment.Center
                            _ei.SortOrder = Enum.SortOrder.LayoutOrder
                            _eh.ScrollingEnabled = false
                            _ef.ScrollingEnabled = true
                            _ed.ScrollingEnabled = true
                            _eh.CanvasPosition = Vector2.new(0, 0)
                        end;
                    end;
                end
            );
            local _ek = function(_ej)
                if _ej then
                    _ec.Visible = true;
                    _bS:Create(_dY, TweenInfo.new(0.2), {BackgroundTransparency = 0.1}):Play()
                    _bS:Create(
                        _ea, TweenInfo.new(0.3),
                        {
                            ImageTransparency = 0.25,
                            Size = UDim2.new(
                                0, 25, 0, 25
                            ),
                            Position = UDim2.new(0, 4, 0.5, 0)
                        }
                    ):Play()
                    _bS:Create(
                        _eb, TweenInfo.new(0.1),
                        {TextTransparency = 0.1, Position = UDim2.new(
                            0, 37, 0.5, 0
                        )}
                    ):Play()
                else
                    _ec.Visible = false;
                    _bS:Create(_dY, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play(
                    )
                    _bS:Create(
                        _ea, TweenInfo.new(0.3),
                        {
                            ImageTransparency = 0.5,
                            Position = UDim2.new(0, 7, 0.5, 0),
                            Size = UDim2.new(
                                0, 20, 0, 20
                            )
                        }
                    ):Play()
                    _bS:Create(
                        _eb, TweenInfo.new(0.1),
                        {TextTransparency = 0.2, Position = UDim2.new(
                            0, 33, 0.5, 0
                        )}
                    ):Play()
                end;
            end;
            local _el = {};
            local _er = function(_em)
                if _em and _em:byte() then
                    for _en, _eo in next, _el do
                        if (_en % 25) == 1 then
                            task.wait()
                        end
                        if string.find(
                            string.lower(_eo.Name), string.lower(_em), 1, true
                        ) then
                            _eo.Frame.Visible = true;
                            task.wait()
                        else
                            _eo.Frame.Visible = false;
                        end;
                    end;
                else
                    for _ep, _eq in next, _el do
                        if (_ep % 25) == 1 then
                            task.wait()
                        end
                        _eq.Frame.Visible = true;
                    end;
                end;
            end;
            local _es = {call = _ek, target = _dY, Search = _er,};
            task.delay(
                #_dc.Tabs / 8,
                function()
                    _bS:Create(
                        _dY, TweenInfo.new(0.35),
                        {Size = UDim2.new(
                            1, 0, 0, 35
                        )}
                    ):Play()
                end
            )
            _ek(_dc.SelectedTab == nil and true)
            table.insert(_dc.Tabs, _es);
            _dc.SelectedTab = _es;
            task.delay(
                0.1,
                function()
                    _dc.SelectedTab = _es;
                end
            )
            _bM:NewInput(
                _dY,
                function()
                    if not _dd.Enabled or not _dd.Parent then
                        return;
                    end;
                    _dc.SelectedTab = _es;
                    for _et, _eu in next, _dc.Tabs do
                        if _eu.target == _dY then
                            _ek(true)
                        else
                            if _eu.call then
                                _eu.call(false)
                            end
                        end;
                    end;
                end
            );
            function _dX:AddSection(_ev)
                _ev = _ev or {};
                _ev.Name = _ev.Name or "Section";
                _ev.Position = _ev.Position or "left";
                local _ew = {};
                local _ex = Instance.new("Frame")
                local _ey = Instance.new("UICorner")
                local _ez = Instance.new("UIStroke")
                local _eA = Instance.new("Frame")
                local _eB = Instance.new("TextLabel")
                local _eC = Instance.new("Frame")
                local _eD = Instance.new("UIListLayout")
                _ex.Name = _bM:RandomString()
                _ex.Parent = (string.lower(_ev.Position) == "left" and _ed) or _ef;
                _ex.BackgroundColor3 = _bM.Theme.SectionColor
                _ex.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _ex.BorderSizePixel = 0
                _ex.ClipsDescendants = true
                _ex.Size = UDim2.new(1, 0, 0, 25)
                _ey.CornerRadius = UDim.new(0, 4)
                _ey.Parent = _ex
                _ez.Color = _bM.Theme.BackgroundColor
                _ez.Parent = _ex
                _eA.Name = "head"
                _eA.Parent = _ex
                _eA.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _eA.BackgroundTransparency = 1.000
                _eA.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _eA.BorderSizePixel = 0
                _eA.Size = UDim2.new(1, 0, 0, 24)
                _eB.Name = "Label"
                _eB.Parent = _eA
                _eB.AnchorPoint = Vector2.new(0.5, 0)
                _eB.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _eB.BackgroundTransparency = 1.000
                _eB.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _eB.BorderSizePixel = 0
                _eB.Position = UDim2.new(0.5, 0, 0, 2)
                _eB.Size = UDim2.new(1, -10, 0, 20)
                _eB.Font = Enum.Font.GothamMedium
                _eB.Text = _ev.Name
                _eB.TextColor3 = Color3.fromRGB(254, 254, 254)
                _eB.TextSize = 14.000
                _eB.TextTransparency = 0.200
                _eB.TextXAlignment = Enum.TextXAlignment.Left
                _eC.Parent = _eA
                _eC.AnchorPoint = Vector2.new(0, 1)
                _eC.BackgroundColor3 = _bM.Theme.BackgroundColor
                _eC.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _eC.BorderSizePixel = 0
                _eC.Position = UDim2.new(0, 0, 1, 0)
                _eC.Size = UDim2.new(1, 0, 0, 1)
                _eC.ZIndex = 6
                _eD.Parent = _ex
                _eD.HorizontalAlignment = Enum.HorizontalAlignment.Center
                _eD.SortOrder = Enum.SortOrder.LayoutOrder
                _eD.Padding = UDim.new(0, 3)
                _eD:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(
                    function()
                        _bS:Create(
                            _ex, TweenInfo.new(0.3, Enum.EasingStyle.Quint),
                            {
                                Size = UDim2.new(
                                    1, 0, 0,
                                    _eD.AbsoluteContentSize.Y + 3
                                )
                            }
                        ):Play()
                    end
                )
                function _ew:AddDivider(_eE)
                    _eE = _eE or {};
                    _eE.Color = _eE.Color or _bM.Theme.LineColor;
                    _eE.Height = _eE.Height or 1;
                    local _eF = Instance.new("Frame");
                    local _eG = Instance.new("UICorner");
                    table.insert(_el, {Frame = _eF, Name = ""});
                    _eF.Name = _bM:RandomString();
                    _eF.Parent = _ex;
                    _eF.BackgroundColor3 = _eE.Color;
                    _eF.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _eF.BorderSizePixel = 0;
                    _eF.Size = UDim2.new(1, -10, 0, _eE.Height);
                    _eG.CornerRadius = UDim.new(0, 2);
                    _eG.Parent = _eF;
                    return {
                        SetColor = function(_eH, _eI)
                            _eE.Color = _eI;
                            _eF.BackgroundColor3 = _eI;
                        end,
                        SetHeight = function(_eJ, _eK)
                            _eE.Height = _eK;
                            _eF.Size = UDim2.new(1, -10, 0, _eK);
                        end,
                        Visible = function(_eL, _eM)
                            _eF.Visible = _eM;
                        end,
                        Destroy = function(_eN)
                            _eF:Destroy();
                        end
                    };
                end;
                function _ew:AddToggle(_eO)
                    _eO = _eO or {};
                    _eO.Default = _eO.Default or false;
                    _eO.Name = _eO.Name or "Toggle";
                    _eO.Callback = _eO.Callback or function() end;
                    local _eP = Instance.new("Frame")
                    local _eQ = Instance.new("TextLabel")
                    local _eR = Instance.new("Frame")
                    local _eS = Instance.new("UICorner")
                    local _eT = Instance.new("Frame")
                    local _eU = Instance.new("UICorner")
                    local _eV = Instance.new("UIStroke")
                    table.insert(_el, {Frame = _eP, Name = _eO.Name})
                    _eP.Name = _bM:RandomString()
                    _eP.Parent = _ex
                    _eP.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _eP.BackgroundTransparency = 1.000
                    _eP.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _eP.BorderSizePixel = 0
                    _eP.Size = UDim2.new(
                        1, -5, 0, 25
                    )
                    _eQ.Name = "Label"
                    _eQ.Parent = _eP
                    _eQ.AnchorPoint = Vector2.new(0, 0.5)
                    _eQ.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _eQ.BackgroundTransparency = 1.000
                    _eQ.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _eQ.BorderSizePixel = 0
                    _eQ.Position = UDim2.new(0, 5, 0.5, 0)
                    _eQ.Size = UDim2.new(
                        1, -25, 0.649999976, 0
                    )
                    _eQ.Font = Enum.Font.GothamMedium
                    _eQ.Text = _eO.Name
                    _eQ.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _eQ.TextSize = 14.000
                    _eQ.TextTransparency = 0.100
                    _eQ.TextXAlignment = Enum.TextXAlignment.Left
                    _eR.Name = "sys"
                    _eR.Parent = _eP
                    _eR.AnchorPoint = Vector2.new(1, 0.5)
                    _eR.BackgroundColor3 = _bM.Theme.BackgroundColor
                    _eR.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _eR.BorderSizePixel = 0
                    _eR.Position = UDim2.new(1, -3, 0.5, 0)
                    _eR.Size = UDim2.new(0, 25, 0, 15)
                    _eS.CornerRadius = UDim.new(1, 0)
                    _eS.Parent = _eR
                    _eT.Name = "color"
                    _eT.Parent = _eR
                    _eT.AnchorPoint = Vector2.new(0.5, 0.5)
                    _eT.BackgroundColor3 = _bM.Theme.Hightlight
                    _eT.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _eT.BorderSizePixel = 0
                    _eT.Position = UDim2.new(0.75, 0, 0.5, 0)
                    _eT.Size = UDim2.new(
                        1, 0, 1, 0
                    )
                    _eT.SizeConstraint = Enum.SizeConstraint.RelativeYY
                    _eU.CornerRadius = UDim.new(1, 0)
                    _eU.Parent = _eT
                    _eV.Color = _bM.Theme.StrokeColor
                    _eV.Parent = _eR
                    local _eX = function(_eW)
                        if _eW then
                            _bS:Create(
                                _eT, TweenInfo.new(0.2),
                                {
                                    Position = UDim2.new(0.75, 0, 0.5, 0),
                                    BackgroundColor3 = _bM.Theme.Hightlight
                                }
                            ):Play()
                            _bS:Create(_eQ, TweenInfo.new(0.4), {TextTransparency = 0.1}):Play()
                        else
                            _bS:Create(_eQ, TweenInfo.new(0.4), {TextTransparency = 0.4}):Play()
                            _bS:Create(
                                _eT, TweenInfo.new(0.2),
                                {
                                    Position = UDim2.new(0.25, 0, 0.5, 0),
                                    BackgroundColor3 = Color3.fromRGB(
                                        152, 152, 152
                                    )
                                }
                            ):Play()
                        end;
                    end;
                    _eX(_eO.Default);
                    _bM:NewInput(
                        _eP,
                        function()
                            if not _dd.Enabled or not _dd.Parent then
                                return;
                            end;
                            _eO.Default = not _eO.Default
                            _eX(_eO.Default)
                            _eO.Callback(_eO.Default, _eO)
                        end
                    );
                    return {
                        SetValue = function(_eY, _eZ)
                            _eO.Default = _eZ
                            _eX(_eO.Default)
                            _eO.Callback(_eO.Default, _eO)
                        end,
                        Visible = function(_fa, _fb)
                            _eP.Visible = _fb;
                        end,
                    }
                end;
                function _ew:AddLabel(_fc)
                    local _fd = Instance.new("TextLabel")
                    table.insert(_el, {Frame = _fd, Name = _fc})
                    _fd.Name = _bM:RandomString()
                    _fd.Parent = _ex
                    _fd.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _fd.BackgroundTransparency = 1.000
                    _fd.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fd.BorderSizePixel = 0
                    _fd.Size = UDim2.new(
                        1, -10, 0, 20
                    )
                    _fd.ZIndex = 5
                    _fd.Font = Enum.Font.GothamBold
                    _fd.Text = _fc
                    _fd.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _fd.TextSize = 13.000
                    _fd.TextTransparency = 0.200
                    _fd.TextXAlignment = Enum.TextXAlignment.Left
                    return {
                        SetValue = function(_fe, _ff)
                            _fd.Text = _ff
                        end,
                        Visible = function(_fg, _fh)
                            _fd.Visible = _fh;
                        end,
                    }
                end;
                function _ew:AddButton(_fi)
                    _fi = _fi or {};
                    _fi.Name = _fi.Name or "Button";
                    _fi.Callback = _fi.Callback or function() end;
                    local _fj = Instance.new("Frame")
                    local _fk = Instance.new("TextLabel")
                    local _fl = Instance.new("ImageLabel")
                    local _fm = Instance.new("UICorner")
                    local _fn = Instance.new("UIStroke")
                    table.insert(_el, {Frame = _fj, Name = _fi.Name})
                    _fj.Name = _bM:RandomString()
                    _fj.Parent = _ex
                    _fj.BackgroundColor3 = _bM.Theme.BackgroundColor
                    _fj.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fj.BorderSizePixel = 0
                    _fj.Size = UDim2.new(
                        1, -10, 0, 25
                    )
                    _fk.Name = "Label"
                    _fk.Parent = _fj
                    _fk.AnchorPoint = Vector2.new(0.5, 0.5)
                    _fk.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _fk.BackgroundTransparency = 1.000
                    _fk.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fk.BorderSizePixel = 0
                    _fk.Position = UDim2.new(0.5, 0, 0.5, 0)
                    _fk.Size = UDim2.new(1, -25, 0.649999976, 0)
                    _fk.Font = Enum.Font.GothamMedium
                    _fk.Text = _fi.Name
                    _fk.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _fk.TextSize = 14.000
                    _fk.TextTransparency = 0.100
                    _fk.Size = UDim2.new(1, -52, 0.65, 0)
                    _fk.ZIndex = _fj.ZIndex + 2
                    _fl.Name = "FingerWatermark"
                    _fl.Parent = _fj
                    _fl.BackgroundTransparency = 1
                    _fl.BorderSizePixel = 0
                    _fl.AnchorPoint = Vector2.new(1, 0.5)
                    _fl.Position = UDim2.new(1, -7, 0.5, 0)
                    _fl.Size = UDim2.fromOffset(30, 30)
                    _fl.Image = _bM.Lucide["lucide-hand"] or _bM.Lucide["lucide-pointer"] or ""
                    _fl.ImageColor3 = _bM.Theme.IconColor
                    _fl.ImageTransparency = 0.78
                    _fl.ZIndex = _fj.ZIndex + 1
                    _fm.CornerRadius = UDim.new(0, 4)
                    _fm.Parent = _fj
                    _fn.Color = _bM.Theme.StrokeColor
                    _fn.Parent = _fj
                    local _fo = _bM:NewInput(
                        _fj,
                        function()
                            if not _dd.Enabled or not _dd.Parent then
                                return;
                            end;
                            _fi.Callback(_fi);
                        end
                    )
                    _fo.MouseEnter:Connect(
                        function()
                            _bS:Create(
                                _fj, TweenInfo.new(0.1), {BackgroundColor3 = _bM.Theme.Hightlight}
                            ):Play()
                        end
                    )
                    _fo.MouseLeave:Connect(
                        function()
                            _bS:Create(
                                _fj, TweenInfo.new(0.1),
                                {BackgroundColor3 = _bM.Theme.BackgroundColor}
                            ):Play()
                        end
                    )
                    return {
                        SetText = function(_fp, _fq)
                            _fk.Text = _fq
                        end, Fire = _fi.Callback,
                        Visible = function(_fr, _fs)
                            _fj.Visible = _fs;
                        end,
                    };
                end;
                function _ew:AddSlider(_ft)
                    _ft = _ft or {};
                    _ft.Name = _ft.Name or "Slider"
                    _ft.Min = _ft.Min or 0;
                    _ft.Max = _ft.Max or 100;
                    _ft.Default = _ft.Default or _ft.Min;
                    _ft.Round = _ft.Round or 0;
                    _ft.Type = _ft.Type or "";
                    _ft.Callback = _ft.Callback or function() end;
                    local _fu = Instance.new("Frame")
                    local _fv = Instance.new("Frame")
                    local _fw = Instance.new("UICorner")
                    local _fx = Instance.new("TextLabel")
                    local _fy = Instance.new("UIStroke")
                    local _fz = Instance.new("TextLabel")
                    local _fA = Instance.new("Frame")
                    local _fB = Instance.new("UICorner")
                    local _fC = Instance.new("UIStroke")
                    local _fD = Instance.new("Frame")
                    local _fE = Instance.new("UICorner")
                    local _fF = Instance.new("Frame")
                    local _fG = Instance.new("UICorner")
                    table.insert(_el, {Frame = _fu, Name = _ft.Name})
                    _fu.Name = _bM:RandomString()
                    _fu.Parent = _ex
                    _fu.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _fu.BackgroundTransparency = 1.000
                    _fu.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fu.BorderSizePixel = 0
                    _fu.Size = UDim2.new(
                        1, -5, 0, 22
                    )
                    _fv.Name = "value"
                    _fv.Parent = _fu
                    _fv.AnchorPoint = Vector2.new(1, 0.5)
                    _fv.BackgroundColor3 = _bM.Theme.BackgroundColor
                    _fv.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fv.BorderSizePixel = 0
                    _fv.Position = UDim2.new(1, -3, 0.5, 0)
                    _fv.Size = UDim2.new(
                        0, 35, 0, 15
                    )
                    _fw.CornerRadius = UDim.new(0, 4)
                    _fw.Parent = _fv
                    _fx.Name = "LabelValue"
                    _fx.Parent = _fv
                    _fx.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _fx.BackgroundTransparency = 1.000
                    _fx.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fx.BorderSizePixel = 0
                    _fx.Size = UDim2.new(
                        1, 0, 1, 0
                    )
                    _fx.Font = Enum.Font.GothamMedium
                    _fx.Text = tostring(_ft.Default) .. tostring(_ft.Type)
                    _fx.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _fx.TextSize = 10.000
                    _fx.TextTransparency = 0.250
                    _fy.Color = _bM.Theme.StrokeColor
                    _fy.Parent = _fv
                    _fz.Name = "Label"
                    _fz.Parent = _fu
                    _fz.AnchorPoint = Vector2.new(0, 0.5)
                    _fz.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _fz.BackgroundTransparency = 1.000
                    _fz.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fz.BorderSizePixel = 0
                    _fz.Position = UDim2.new(0, 5, 0.5, 0)
                    _fz.Size = UDim2.new(1, -40, 0.649999976, 0)
                    _fz.Font = Enum.Font.GothamMedium
                    _fz.Text = _ft.Name
                    _fz.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _fz.TextSize = 14.000
                    _fz.TextTransparency = 0.250
                    _fz.TextXAlignment = Enum.TextXAlignment.Left
                    _fA.Name = "con"
                    _fA.Parent = _fu
                    _fA.AnchorPoint = Vector2.new(1, 0.5)
                    _fA.BackgroundColor3 = _bM.Theme.BackgroundColor
                    _fA.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fA.BorderSizePixel = 0
                    _fA.Position = UDim2.new(1, -40, 0.5, 0)
                    _fA.Size = UDim2.new(
                        1, -140, 1, -1
                    )
                    _fB.CornerRadius = UDim.new(1, 0)
                    _fB.Parent = _fA
                    _fC.Color = _bM.Theme.StrokeColor
                    _fC.Parent = _fA
                    local _fH = Instance.new("Frame")
                    _fH.Name = "hitArea"
                    _fH.Parent = _fA
                    _fH.BackgroundTransparency = 1
                    _fH.AnchorPoint = Vector2.new(0.5, 0.5)
                    _fH.Position = UDim2.new(0.5, 0, 0.5, 0)
                    _fH.Size = UDim2.new(
                        1, 0, 0,
                        _bQ.TouchEnabled and 44 or 20
                    )
                    _fH.ZIndex = _fA.ZIndex + 5
                    _fD.Name = "block"
                    _fD.Parent = _fA
                    _fD.BackgroundColor3 = _bM.Theme.Hightlight
                    _fD.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fD.BorderSizePixel = 0
                    _fD.Size = UDim2.new(
                        ((_ft.Default - _ft.Min) / (_ft.Max - _ft.Min)), 0,
                        1, 0
                    )
                    _fD.ZIndex = 15
                    _fD.Active = true
                    _fE.CornerRadius = UDim.new(1, 0)
                    _fE.Parent = _fD
                    _fF.Name = "move"
                    _fF.Parent = _fD
                    _fF.AnchorPoint = Vector2.new(0.5, 0.5)
                    _fF.BackgroundColor3 = _bM.Theme.Hightlight
                    _fF.BackgroundTransparency = 1
                    _fF.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fF.BorderSizePixel = 0
                    _fF.Position = UDim2.new(1, 0, 0.5, 0)
                    _fF.Size = UDim2.new(2, 0, 2, 0)
                    _fF.SizeConstraint = Enum.SizeConstraint.RelativeYY
                    _fG.CornerRadius = UDim.new(1, 0)
                    _fG.Parent = _fF
                    local _fI = false;
                    local _fO = function()
                        local _fJ = "2." .. string.rep(
                            "4", (_ft.Round or 0) + 1
                        ) .. tostring(_ft.Type);
                        local _fK = _bW:GetTextSize(
                            _fJ, _fx.TextSize, _fx.Font, Vector2.new(math.huge, math.huge)
                        );
                        local _fL = _bW:GetTextSize(
                            _fz.Text, _fz.TextSize, _fz.Font, Vector2.new(math.huge, math.huge)
                        );
                        local _fM = math.max(_fK.X + 10, 35)
                        local _fN = _fL.X + 10
                        _fv.Size = UDim2.new(0, _fM, 0, 15)
                        _fA.Position = UDim2.new(
                            1, -(_fM + 8), 0.5, 0
                        )
                        _fA.Size = UDim2.new(
                            1, -(_fN + _fM + 15), 0.200000003, 0
                        )
                    end
                    _fO()
                    local function _fP(_fQ)
                        local _fR = math.clamp(
                            (((_fQ.Position.X) - _fA.AbsolutePosition.X) / _fA.AbsoluteSize.X),
                            0, 1
                        );
                        local _fS = ((_ft.Max - _ft.Min) * _fR) + _ft.Min;
                        local _fT = _bM:Rounding(_fS, _ft.Round);
                        local _fU = (_fT - _ft.Min) / (_ft.Max - _ft.Min);
                        _bS:Create(
                            _fD, TweenInfo.new(0.04),
                            {Size = UDim2.new(_fU, 0, 1, 0)}
                        ):Play();
                        _fx.Text = tostring(_fT) .. tostring(_ft.Type)
                        _fO()
                        _ft.Callback(_fT, _ft)
                    end;
                    local function _fV(_fW)
                        if _fW.UserInputType == Enum.UserInputType.MouseButton1 or _fW.UserInputType == Enum.UserInputType.Touch then
                            _fI = true
                            _fP(_fW)
                        end
                    end
                    _fA.InputBegan:Connect(_fV)
                    _fH.InputBegan:Connect(_fV)
                    _bM:Track(
                        _bQ.InputEnded:Connect(
                            function(_fX)
                                if _fX.UserInputType == Enum.UserInputType.MouseButton1 or _fX.UserInputType == Enum.UserInputType.Touch then
                                    _fI = false
                                end
                            end
                        )
                    )
                    _bM:Track(
                        _bQ.InputChanged:Connect(
                            function(_fY)
                                if _fI then
                                    if (_fY.UserInputType == Enum.UserInputType.MouseMovement or _fY.UserInputType == Enum.UserInputType.Touch) then
                                        _fP(_fY)
                                    end
                                end
                            end
                        )
                    );
                    return {
                        SetValue = function(_fZ, _ga)
                            _ft.Default = _ga;
                            _fD.Size = UDim2.new(
                                ((_ft.Default - _ft.Min) / (_ft.Max - _ft.Min)), 0,
                                1, 0
                            )
                            _fx.Text = tostring(_ft.Default) .. tostring(_ft.Type)
                            _fO()
                        end, Fire = _ft.Callback,
                        Visible = function(_gb, _gc)
                            _fu.Visible = _gc;
                        end,
                    };
                end;
                function _ew:AddKeybind(_gd)
                    _gd = _gd or {};
                    _gd.Name = _gd.Name or "Keybind";
                    _gd.Default = _gd.Default or nil;
                    _gd.Callback = _gd.Callback or function() end;
                    local _ge = {
                        One = "1", Two = "2", Three = "3", Four = "4",
                        Five = "5", Six = "6", Seven = "7", Eight = "8",
                        Nine = "9", Zero = "0", ["Minus"] = "-",
                        ["Plus"] = "+", BackSlash = "\\", Slash = "/",
                        Period = ".", Semicolon = ";", Colon = ":",
                        LeftControl = "LCtrl", RightControl = "RCtrl", LeftShift = "LShift",
                        RightShift = "RShift",
                    };
                    local _gg = function(_gf)
                        if _gf == nil or _gf == Enum.KeyCode.Unknown then
                            return "NONE"
                        end
                        if typeof(_gf) == "EnumItem" then
                            return _ge[_gf.Name] or _gf.Name
                        end
                        return _ge[tostring(_gf)] or string.upper(tostring(_gf))
                    end
                    local _gh = Instance.new("Frame")
                    local _gi = Instance.new("Frame")
                    local _gj = Instance.new("UICorner")
                    local _gk = Instance.new("TextLabel")
                    local _gl = Instance.new("UIStroke")
                    local _gm = Instance.new("TextLabel")
                    table.insert(_el, {Frame = _gh, Name = _gd.Name})
                    _gh.Name = _bM:RandomString()
                    _gh.Parent = _ex
                    _gh.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _gh.BackgroundTransparency = 1.000
                    _gh.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _gh.BorderSizePixel = 0
                    _gh.Size = UDim2.new(
                        1, -5, 0, 25
                    )
                    _gi.Name = "sys"
                    _gi.Parent = _gh
                    _gi.AnchorPoint = Vector2.new(1, 0.5)
                    _gi.BackgroundColor3 = _bM.Theme.BackgroundColor
                    _gi.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _gi.BorderSizePixel = 0
                    _gi.Position = UDim2.new(1, -3, 0.5, 0)
                    _gi.Size = UDim2.new(
                        0, 25, 0, 15
                    )
                    _gj.CornerRadius = UDim.new(0, 4)
                    _gj.Parent = _gi
                    _gk.Name = "value"
                    _gk.Parent = _gi
                    _gk.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _gk.BackgroundTransparency = 1.000
                    _gk.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _gk.BorderSizePixel = 0
                    _gk.Size = UDim2.new(
                        1, 0, 1, 0
                    )
                    _gk.Font = Enum.Font.GothamMedium
                    _gk.Text = _gg(_gd.Default)
                    _gk.TextColor3 = _bM.Theme.Hightlight;
                    _gk.TextSize = 12.000
                    _gk.TextTransparency = 0.250
                    _gl.Color = _bM.Theme.StrokeColor
                    _gl.Parent = _gi
                    _gm.Name = "Label"
                    _gm.Parent = _gh
                    _gm.AnchorPoint = Vector2.new(0, 0.5)
                    _gm.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _gm.BackgroundTransparency = 1.000
                    _gm.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _gm.BorderSizePixel = 0
                    _gm.Position = UDim2.new(0, 5, 0.5, 0)
                    _gm.Size = UDim2.new(1, -25, 0.649999976, 0)
                    _gm.Font = Enum.Font.GothamMedium
                    _gm.Text = _gd.Name
                    _gm.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _gm.TextSize = 14.000
                    _gm.TextTransparency = 0.250
                    _gm.TextXAlignment = Enum.TextXAlignment.Left
                    local _go = function()
                        local _gn = _bW:GetTextSize(
                            _gk.Text, _gk.TextSize, _gk.Font, Vector2.new(math.huge, math.huge)
                        );
                        _bS:Create(
                            _gi, TweenInfo.new(0.1),
                            {Size = UDim2.new(
                                0, _gn.X + 10, 0, 15
                            )}
                        ):Play();
                    end;
                    _go();
                    local _gp = _bM:NewInput(_gh)
                    local _gq = false
                    local _gr = nil
                    local function _gs()
                        if _gr then
                            pcall(
                                function()
                                    _gr:Disconnect()
                                end
                            )
                            _gr = nil
                        end
                        _gq = false
                        _bM.KeybindCaptureActive = false
                        _gk.Text = _gg(_gd.Default)
                        _go()
                    end
                    _gp.MouseButton1Click:Connect(
                        function()
                            if not _dd.Enabled or not _dd.Parent or _gq then
                                return
                            end
                            _gq = true
                            _bM.KeybindCaptureActive = true
                            _gk.Text = "..."
                            _go()
                            _gr = _bQ.InputBegan:Connect(
                                function(_gt)
                                    if _gt.UserInputType ~= Enum.UserInputType.Keyboard then
                                        return
                                    end
                                    if _gt.KeyCode == Enum.KeyCode.Escape then
                                        _gs()
                                        return
                                    end
                                    if _gt.KeyCode == Enum.KeyCode.Unknown then
                                        return
                                    end
                                    local _gu = _gt.KeyCode
                                    if _gu == Enum.KeyCode.Backspace or _gu == Enum.KeyCode.Delete then
                                        _gu = Enum.KeyCode.Unknown
                                    end
                                    if _gr then
                                        pcall(
                                            function()
                                                _gr:Disconnect()
                                            end
                                        )
                                        _gr = nil
                                    end
                                    _gq = false
                                    _bM.KeybindCaptureActive = false
                                    _gd.Default = _gu
                                    _gk.Text = _gg(_gu)
                                    _go()
                                    _gd.Callback(_gu, _gd)
                                end
                            )
                            _bM:Track(_gr)
                        end
                    )
                    table.insert(
                        _bM.Cleanups,
                        function()
                            if _gr then
                                pcall(
                                    function()
                                        _gr:Disconnect()
                                    end
                                )
                                _gr = nil
                            end
                            if _gq then
                                _bM.KeybindCaptureActive = false
                                _gq = false
                            end
                        end
                    )
                    return {
                        SetValue = function(_gv, _gw)
                            if _gw == nil then
                                _gw = Enum.KeyCode.Unknown
                            end
                            _gd.Default = _gw
                            _gk.Text = _gg(_gw)
                            _go()
                            _gd.Callback(_gw, _gd)
                        end, Fire = _gd.Callback,
                        Visible = function(_gx, _gy)
                            _gh.Visible = _gy;
                        end,
                    };
                end;
                function _ew:AddInput(_gz)
                    _gz = _gz or {};
                    _gz.Name = _gz.Name or "Input";
                    _gz.Default = _gz.Default or "";
                    _gz.Placeholder = _gz.Placeholder or "Type here...";
                    _gz.ClearTextOnFocus = _gz.ClearTextOnFocus or false;
                    _gz.Callback = _gz.Callback or function() end;
                    _gz.FireOnEnter = _gz.FireOnEnter or false;
                    _gz.FireOnLostFocus = _gz.FireOnLostFocus or false;
                    _gz.Numeric = _gz.Numeric or false;
                    _gz.MaxLength = _gz.MaxLength or 100;
                    local _gA = Instance.new("Frame");
                    local _gB = Instance.new("TextLabel");
                    local _gC = Instance.new("Frame");
                    local _gD = Instance.new("UICorner");
                    local _gE = Instance.new("UIStroke");
                    local _gF = Instance.new("TextBox");
                    local _gG = Instance.new("UICorner");
                    table.insert(_el, {Frame = _gA, Name = _gz.Name});
                    _gA.Name = _bM:RandomString();
                    _gA.Parent = _ex;
                    _gA.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    );
                    _gA.BackgroundTransparency = 1.000;
                    _gA.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _gA.BorderSizePixel = 0;
                    _gA.Size = UDim2.new(
                        1, -5, 0, 25
                    );
                    _gB.Name = _bM:RandomString();
                    _gB.Parent = _gA;
                    _gB.AnchorPoint = Vector2.new(0, 0.5);
                    _gB.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    );
                    _gB.BackgroundTransparency = 1.000;
                    _gB.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _gB.BorderSizePixel = 0;
                    _gB.Position = UDim2.new(0, 5, 0.5, 0);
                    _gB.Size = UDim2.new(0, 80, 0.649999976, 0);
                    _gB.Font = Enum.Font.GothamMedium;
                    _gB.Text = _gz.Name;
                    _gB.TextColor3 = Color3.fromRGB(255, 255, 255);
                    _gB.TextSize = 14.000;
                    _gB.TextTransparency = 0.250;
                    _gB.TextXAlignment = Enum.TextXAlignment.Left;
                    _gC.Name = _bM:RandomString();
                    _gC.Parent = _gA;
                    _gC.AnchorPoint = Vector2.new(1, 0.5);
                    _gC.BackgroundColor3 = _bM.Theme.BackgroundColor;
                    _gC.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _gC.BorderSizePixel = 0;
                    _gC.Position = UDim2.new(1, -3, 0.5, 0);
                    _gC.Size = UDim2.new(
                        1, -85, 0, 15
                    );
                    _gD.CornerRadius = UDim.new(0, 4);
                    _gD.Parent = _gC;
                    _gE.Color = _bM.Theme.StrokeColor;
                    _gE.Parent = _gC;
                    _gF.Name = _bM:RandomString();
                    _gF.Parent = _gC;
                    _gF.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
                    _gF.BackgroundTransparency = 1.000;
                    _gF.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _gF.BorderSizePixel = 0;
                    _gF.Position = UDim2.new(
                        0, 2, 0, 0
                    );
                    _gF.Size = UDim2.new(
                        1, -4, 1, 0
                    );
                    _gF.Font = Enum.Font.GothamMedium;
                    _gF.Text = _gz.Default;
                    _gF.TextColor3 = Color3.fromRGB(255, 255, 255);
                    _gF.TextSize = 12.000;
                    _gF.TextTransparency = 0.250;
                    _gF.TextXAlignment = Enum.TextXAlignment.Left;
                    _gF.PlaceholderText = _gz.Placeholder;
                    _gF.PlaceholderColor3 = Color3.fromRGB(
                        150, 150, 150
                    );
                    _gF.ClearTextOnFocus = _gz.ClearTextOnFocus;
                    _gF.MaxVisibleGraphemes = _gz.MaxLength;
                    if _gz.Numeric then
                        _gF.Text = tostring(_gz.Default);
                        _gF:GetPropertyChangedSignal("Text"):Connect(
                            function()
                                local _gH = _gF.Text
                                local _gI = ""
                                for _gJ = 1, #_gH do
                                    local _gK = _gH:sub(_gJ, _gJ)
                                    if _gK:match("[0-9]") or _gK == "." or (_gK == "-" and _gJ == 1) then
                                        _gI = _gI .. _gK
                                    end
                                end
                                if _gI ~= _gH then
                                    _gF.Text = _gI
                                end
                            end
                        )
                    end
                    _gG.CornerRadius = UDim.new(0, 3);
                    _gG.Parent = _gF;
                    local function _gL()
                        if _gz.Numeric then
                            local _gM = tonumber(_gF.Text) or 0
                            _gz.Callback(_gM, _gz)
                        else
                            _gz.Callback(_gF.Text, _gz)
                        end
                    end
                    local _gN = false
                    _gF.Focused:Connect(
                        function()
                            _gN = true
                            _bS:Create(
                                _gC, TweenInfo.new(0.2),
                                {BackgroundColor3 = _bM.Theme.BackgroundColor2}
                            ):Play()
                            _bS:Create(_gE, TweenInfo.new(0.2), {Color = _bM.Theme.Hightlight}):Play(
                            )
                            _bS:Create(_gF, TweenInfo.new(0.2), {TextTransparency = 0.1}):Play()
                        end
                    )
                    _gF.FocusLost:Connect(
                        function(_gO)
                            _gN = false
                            _bS:Create(
                                _gC, TweenInfo.new(0.2),
                                {BackgroundColor3 = _bM.Theme.BackgroundColor}
                            ):Play()
                            _bS:Create(_gE, TweenInfo.new(0.2), {Color = _bM.Theme.StrokeColor}):Play(
                            )
                            _bS:Create(_gF, TweenInfo.new(0.2), {TextTransparency = 0.250}):Play()
                            if _gz.FireOnLostFocus or (_gO and _gz.FireOnEnter) then
                                _gL()
                            end
                        end
                    )
                    if not _gz.Numeric then
                        _gF:GetPropertyChangedSignal("Text"):Connect(
                            function()
                                if not _gz.FireOnLostFocus and not _gz.FireOnEnter then
                                    _gL()
                                end
                            end
                        )
                    else
                        if not _gz.FireOnLostFocus and not _gz.FireOnEnter then
                            _gF:GetPropertyChangedSignal("Text"):Connect(
                                function()
                                    _gL()
                                end
                            )
                        end
                    end
                    _gF.FocusLost:Connect(
                        function(_gP)
                            if _gP and _gz.FireOnEnter then
                                _gL()
                            end
                        end
                    )
                    return {
                        SetValue = function(_gQ, _gR)
                            _gF.Text = tostring(_gR)
                            if not _gz.FireOnLostFocus and not _gz.FireOnEnter then
                                _gL()
                            end
                        end,
                        GetValue = function(_gS)
                            if _gz.Numeric then
                                return tonumber(_gF.Text) or 0
                            else
                                return _gF.Text
                            end
                        end,
                        SetPlaceholder = function(_gT, _gU)
                            _gz.Placeholder = _gU
                            _gF.PlaceholderText = _gU
                        end,
                        Clear = function(_gV)
                            _gF.Text = ""
                        end,
                        Focus = function(_gW)
                            _gF:CaptureFocus()
                        end,
                        SetLabel = function(_gX, _gY)
                            _gz.Name = _gY
                            _gB.Text = _gY
                        end,
                        SetMaxLength = function(_gZ, _ha)
                            _gz.MaxLength = _ha
                            _gF.MaxVisibleGraphemes = _ha
                        end,
                        SetNumeric = function(_hb, _hc)
                            _gz.Numeric = _hc
                            if _hc then
                                local _hd = _gF.Text
                                local _he = ""
                                for _hf = 1, #_hd do
                                    local _hg = _hd:sub(_hf, _hf)
                                    if _hg:match("[0-9]") or _hg == "." or (_hg == "-" and _hf == 1) then
                                        _he = _he .. _hg
                                    end
                                end
                                _gF.Text = _he
                            end
                        end,
                        Disable = function(_hh)
                            _gF.TextEditable = false
                            _gF.ClearTextOnFocus = false
                            _bS:Create(_gF, TweenInfo.new(0.2), {TextTransparency = 0.5}):Play()
                            _bS:Create(_gB, TweenInfo.new(0.2), {TextTransparency = 0.5}):Play()
                        end,
                        Enable = function(_hi)
                            _gF.TextEditable = true
                            _gF.ClearTextOnFocus = _gz.ClearTextOnFocus
                            _bS:Create(_gF, TweenInfo.new(0.2), {TextTransparency = 0.250}):Play()
                            _bS:Create(_gB, TweenInfo.new(0.2), {TextTransparency = 0.250}):Play()
                        end,
                        Visible = function(_hj, _hk)
                            _gA.Visible = _hk
                        end, Fire = _gz.Callback, FireCallback = _gL
                    };
                end;
                function _ew:AddDropdown(_hl)
                    _hl = _hl or {};
                    _hl.Name = _hl.Name or "Dropdown";
                    _hl.Values = _hl.Values or {};
                    _hl.Default = _hl.Default or {};
                    _hl.Multi = _hl.Multi or false;
                    _hl.Callback = _hl.Callback or function() end;
                    local _ht = function(_hm)
                        if not _hm then
                            return "NONE"
                        end;
                        if typeof(_hm) == "table" then
                            if #_hm > 0 then
                                local _hn = {};
                                for _ho, _hp in next, _hm do
                                    table.insert(_hn, tostring(_hp))
                                end;
                                return table.concat(_hn, " , ")
                            else
                                local _hq = {};
                                for _hr, _hs in next, _hm do
                                    if _hs == true then
                                        table.insert(_hq, tostring(_hr))
                                    end
                                end;
                                return table.concat(_hq, " , ")
                            end;
                        else
                            return tostring(_hm);
                        end;
                    end;
                    local _hu = Instance.new("Frame")
                    local _hv = Instance.new("Frame")
                    local _hw = Instance.new("UICorner")
                    local _hx = Instance.new("TextLabel")
                    local _hy = Instance.new("UIStroke")
                    local _hz = Instance.new("TextLabel")
                    table.insert(_el, {Frame = _hu, Name = _hl.Name})
                    _hu.Name = _bM:RandomString()
                    _hu.Parent = _ex
                    _hu.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _hu.BackgroundTransparency = 1.000
                    _hu.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _hu.BorderSizePixel = 0
                    _hu.Size = UDim2.new(
                        1, -5, 0, 25
                    )
                    _hv.Name = _bM:RandomString()
                    _hv.Parent = _hu
                    _hv.AnchorPoint = Vector2.new(1, 0.5)
                    _hv.BackgroundColor3 = _bM.Theme.BackgroundColor
                    _hv.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _hv.BorderSizePixel = 0
                    _hv.Position = UDim2.new(1, -3, 0.5, 0)
                    _hv.Size = UDim2.new(0, 55, 0, 15)
                    _hw.CornerRadius = UDim.new(0, 4)
                    _hw.Parent = _hv
                    _hx.Name = _bM:RandomString()
                    _hx.Parent = _hv
                    _hx.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _hx.BackgroundTransparency = 1.000
                    _hx.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _hx.BorderSizePixel = 0
                    _hx.Size = UDim2.new(
                        1, 0, 1, 0
                    )
                    _hx.Font = Enum.Font.GothamMedium
                    _hx.Text = _ht(_hl.Default)
                    _hx.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _hx.TextSize = 12.000
                    _hx.TextTransparency = 0.250
                    _hy.Color = _bM.Theme.StrokeColor
                    _hy.Parent = _hv
                    _hz.Name = _bM:RandomString()
                    _hz.Parent = _hu
                    _hz.AnchorPoint = Vector2.new(0, 0.5)
                    _hz.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _hz.BackgroundTransparency = 1.000
                    _hz.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _hz.BorderSizePixel = 0
                    _hz.Position = UDim2.new(0, 5, 0.5, 0)
                    _hz.Size = UDim2.new(1, -25, 0.649999976, 0)
                    _hz.Font = Enum.Font.GothamMedium
                    _hz.Text = _hl.Name
                    _hz.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _hz.TextSize = 14.000
                    _hz.TextTransparency = 0.250
                    _hz.TextXAlignment = Enum.TextXAlignment.Left
                    local _hA = Instance.new("Frame")
                    local _hB = Instance.new("UICorner")
                    local _hC = Instance.new("UIStroke")
                    local _hD = Instance.new("ScrollingFrame")
                    local _hE = Instance.new("UIListLayout")
                    local _hF = Instance.new("ImageLabel")
                    _hA.Name = _bM:RandomString()
                    _hA.Parent = _dd
                    _hA.BackgroundColor3 = _bM.Theme.WindowBackgroundColor
                    _hA.BackgroundTransparency = 0.050
                    _hA.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _hA.BorderSizePixel = 0
                    _hA.ClipsDescendants = true
                    _hA.Position = UDim2.new(
                        0.518932879, 0, 0.54108721, 0
                    )
                    _hA.Size = UDim2.new(0, 165, 0, 0)
                    _hA.ZIndex = 100
                    _hA.Visible = false
                    table.insert(_dc.FrameMemory.WindowBackgroundColor, _hA)
                    _hB.CornerRadius = UDim.new(0, 4)
                    _hB.Parent = _hA
                    _hC.Color = _bM.Theme.BackgroundColor
                    _hC.Parent = _hA
                    _hD.Name = _bM:RandomString()
                    _hD.Parent = _hA
                    _hD.Active = true
                    _hD.AnchorPoint = Vector2.new(0.5, 0.5)
                    _hD.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _hD.BackgroundTransparency = 1.000
                    _hD.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _hD.BorderSizePixel = 0
                    _hD.ClipsDescendants = false
                    _hD.Position = UDim2.new(0.5, 0, 0.5, 0)
                    _hD.Size = UDim2.new(
                        1, -5, 1, -5
                    )
                    _hD.ZIndex = 101
                    _hD.ScrollBarThickness = 0
                    _hE.Parent = _hD
                    _hE.HorizontalAlignment = Enum.HorizontalAlignment.Center
                    _hE.SortOrder = Enum.SortOrder.LayoutOrder
                    _hE.Padding = UDim.new(0, 5)
                    _hE:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(
                        function(...)
                            _hD.CanvasSize = UDim2.fromOffset(
                                0, _hE.AbsoluteContentSize.Y + 2
                            )
                        end
                    )
                    _hF.Name = _bM:RandomString()
                    _hF.Parent = _hA
                    _hF.AnchorPoint = Vector2.new(0.5, 0.5)
                    _hF.BackgroundTransparency = 1.000
                    _hF.BorderSizePixel = 0
                    _hF.Position = UDim2.new(0.5, 0, 0.5, 0)
                    _hF.Rotation = 0.000
                    _hF.Size = UDim2.new(1, 47, 1, 47)
                    _hF.ZIndex = 99
                    _hF.Image = "rbxassetid://6015897843"
                    _hF.ImageColor3 = Color3.fromRGB(0, 0, 0)
                    _hF.ImageTransparency = 0.500
                    _hF.ScaleType = Enum.ScaleType.Slice
                    _hF.SliceCenter = Rect.new(
                        49, 49, 450, 450
                    )
                    _hA:GetPropertyChangedSignal("Size"):Connect(
                        function()
                            if _hA.Size.Y.Offset < 5 then
                                _hA.Visible = false
                            else
                                _hA.Visible = true
                            end
                        end
                    );
                    local _hG = {Selected = "rbxassetid://10734923868", Normal = "rbxassetid://10734895856"}
                    local _hI = function()
                        local _hH = _bW:GetTextSize(
                            _hx.Text, _hx.TextSize, _hx.Font, Vector2.new(math.huge, math.huge)
                        );
                        _bS:Create(
                            _hv, TweenInfo.new(0.1),
                            {Size = UDim2.new(
                                0, _hH.X + 10, 0, 15
                            )}
                        ):Play()
                    end;
                    _hI()
                    _bM:Track(
                        _bQ.InputBegan:Connect(
                            function(_hJ)
                                if _hJ.UserInputType ~= Enum.UserInputType.MouseButton1 or _hJ.UserInputType ~= Enum.UserInputType.Touch then
                                    if not _bM:IsMouseOverFrame(_hA) then
                                        _bS:Create(
                                            _hA, TweenInfo.new(0.1),
                                            {Size = UDim2.new(
                                                0, 165, 0,
                                                0
                                            )}
                                        ):Play()
                                        _hA:SetAttribute("OPENED", false)
                                    end;
                                end;
                            end
                        )
                    )
                    _bM:Track(
                        _bR.Stepped:Connect(
                            function()
                                if _hA:GetAttribute("OPENED") then
                                    _bS:Create(
                                        _hA, TweenInfo.new(0.1),
                                        {
                                            Position = UDim2.fromOffset(
                                                _hv.AbsolutePosition.X - (_hA.AbsoluteSize.X / 2),
                                                _hv.AbsolutePosition.Y
                                            ),
                                            Size = UDim2.new(
                                                0, 165, 0,
                                                math.clamp(
                                                    _hE.AbsoluteContentSize.Y + 5,
                                                    15, 150
                                                )
                                            )
                                        }
                                    ):Play()
                                else
                                    _hA.Position = UDim2.fromOffset(
                                        _hv.AbsolutePosition.X - (_hA.AbsoluteSize.X / 2),
                                        _hv.AbsolutePosition.Y
                                    )
                                end;
                            end
                        )
                    );
                    local _hR = function(_hK, _hL)
                        local _hM = Instance.new("Frame")
                        local _hN = Instance.new("ImageLabel")
                        local _hO = Instance.new("TextLabel")
                        local _hP = Instance.new("UIStroke")
                        local _hQ = Instance.new("UICorner")
                        _hM.Name = _bM:RandomString()
                        _hM.Parent = _hD
                        _hM.BackgroundColor3 = _bM.Theme.BackgroundColor2
                        _hM.BorderColor3 = Color3.fromRGB(
                            0, 0, 0
                        )
                        _hM.BorderSizePixel = 0
                        _hM.Size = UDim2.new(
                            1, 0, 0, 25
                        )
                        _hM.ZIndex = 102
                        _hN.Name = _bM:RandomString()
                        _hN.Parent = _hM
                        _hN.AnchorPoint = Vector2.new(0, 0.5)
                        _hN.BackgroundColor3 = Color3.fromRGB(
                            255, 255, 255
                        )
                        _hN.BackgroundTransparency = 1.000
                        _hN.BorderColor3 = Color3.fromRGB(
                            0, 0, 0
                        )
                        _hN.BorderSizePixel = 0
                        _hN.Position = UDim2.new(0, 2, 0.5, 0)
                        _hN.Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
                        _hN.SizeConstraint = Enum.SizeConstraint.RelativeYY
                        _hN.ZIndex = 102
                        _hN.ImageTransparency = 0.500
                        _hO.Name = _bM:RandomString()
                        _hO.Parent = _hM
                        _hO.AnchorPoint = Vector2.new(0, 0.5)
                        _hO.BackgroundColor3 = Color3.fromRGB(
                            255, 255, 255
                        )
                        _hO.BackgroundTransparency = 1.000
                        _hO.BorderColor3 = Color3.fromRGB(
                            0, 0, 0
                        )
                        _hO.BorderSizePixel = 0
                        _hO.Position = UDim2.new(0, 25, 0.5, 0)
                        _hO.Size = UDim2.new(
                            1, -25, 0.649999976, 0
                        )
                        _hO.ZIndex = 102
                        _hO.Font = Enum.Font.GothamMedium
                        _hO.Text = tostring(_hK)
                        _hO.TextColor3 = Color3.fromRGB(255, 255, 255)
                        _hO.TextSize = 12.000
                        _hO.TextTransparency = 0.500
                        _hO.TextXAlignment = Enum.TextXAlignment.Left
                        _hP.Transparency = 0.850
                        _hP.Color = _bM.Theme.StrokeColor2
                        _hP.Parent = _hM
                        _hQ.CornerRadius = UDim.new(0, 4)
                        _hQ.Parent = _hM
                        return _hM, _hN
                    end;
                    local _il = function()
                        for _hS, _hT in next, _hD:GetChildren() do
                            if _hT:IsA("Frame") then
                                _hT:Destroy()
                            end;
                        end;
                        local _hU = (typeof(_hl.Default) == "table" and table.clone(_hl.Default)) or _hl.Default;
                        local _hV;
                        if _hl.Multi then
                            if typeof(_hU) == "table" and #_hU > 0 then
                                local _hW = {};
                                for _hX, _hY in next, _hU do
                                    _hW[_hY] = true;
                                end;
                                table.clear(_hU)
                                _hU = {};
                                _hU = _hW;
                            end;
                        end;
                        _hl.Default = _hU;
                        for _hZ, _ia in next, _hl.Values do
                            local _ib = _hl.Default == _ia or (typeof(_hU) == "table" and (_hl.Default[_ia] or table.find(
                                _hl.Default, _ia
                            )));
                            local _ic, _id = _hR(_ia, _ib);
                            local _ig = function(_ie)
                                local _if = _bS:Create(
                                    _id, TweenInfo.new(0.4),
                                    {Rotation = (_ie and 180) or -180}
                                );
                                _if:Play()
                                _if.Completed:Connect(
                                    function()
                                        _id.Rotation = 0
                                    end
                                )
                            end;
                            local _ii = function(_ih)
                                if _ih then
                                    if _id.Image ~= _hG.Selected then
                                        _ig(true)
                                    end
                                    _id.Image = _hG.Selected
                                    _id.ImageTransparency = 0.1
                                    _id.ImageColor3 = _bM.Theme.Hightlight;
                                else
                                    if _id.Image ~= _hG.Normal then
                                        _ig(false)
                                    end
                                    _id.Image = _hG.Normal
                                    _id.ImageTransparency = 0.5
                                    _id.ImageColor3 = Color3.fromRGB(
                                        255, 255, 255
                                    );
                                end;
                            end;
                            if _ib then
                                _hV = _ii;
                                _ii(true)
                            else
                                _ii(false)
                            end;
                            _bM:NewInput(
                                _ic,
                                function()
                                    if not _dd.Enabled or not _dd.Parent then
                                        return;
                                    end;
                                    if _hl.Multi then
                                        _hl.Default[_ia] = not (_hl.Default[_ia] or table.find(
                                            _hl.Default, _ia
                                        ));
                                        _ii(_hl.Default[_ia])
                                        if #_hl.Default > 0 then
                                            for _ij, _ik in ipairs(_hl.Default) do
                                                table.remove(_hl.Default, _ij)
                                            end
                                        end;
                                        _hx.Text = _ht(_hl.Default)
                                        _hI()
                                        _hl.Callback(_hl.Default)
                                    else
                                        _hl.Default = _ia;
                                        if _hV then
                                            _hV(false)
                                        end;
                                        _ii(true)
                                        _hV = _ii;
                                        _hx.Text = _ht(_hl.Default)
                                        _hI()
                                        _hl.Callback(_hl.Default)
                                    end;
                                end
                            );
                        end;
                    end;
                    local _im = _bM:NewInput(_hu);
                    _hA:SetAttribute("OPENED", false)
                    _im.MouseButton1Click:Connect(
                        function()
                            if not _dd.Enabled or not _dd.Parent then
                                return;
                            end;
                            _hA:SetAttribute("OPENED", true)
                            _bS:Create(
                                _hA, TweenInfo.new(0.1),
                                {
                                    Size = UDim2.new(
                                        0, 165, 0,
                                        math.clamp(
                                            _hE.AbsoluteContentSize.Y, 15, 150
                                        )
                                    )
                                }
                            ):Play()
                            _il()
                        end
                    );
                    return {
                        SetValue = function(_in, _io)
                            _hl.Default = _io;
                            _hx.Text = _ht(_io)
                            _hI();
                        end,
                        SetValues = function(_ip, _iq)
                            _hl.Values = _iq
                        end, Fire = _hl.Callback,
                        Visible = function(_ir, _is)
                            _hu.Visible = _is;
                        end,
                    };
                end;
                function _ew:AddColorPicker(_it)
                    _it = _it or {};
                    _it.Name = _it.Name or "Color";
                    _it.Default = _it.Default or Color3.fromRGB(
                        255, 255, 255
                    );
                    _it.Callback = _it.Callback or function() end;
                    local _iu = _it.Default;
                    local _iv = Instance.new("Frame")
                    local _iw = Instance.new("TextLabel")
                    local _ix = Instance.new("Frame")
                    local _iy = Instance.new("UICorner")
                    local _iz = Instance.new("UIStroke")
                    table.insert(_el, {Frame = _iv, Name = _it.Name})
                    _iv.Name = _bM:RandomString()
                    _iv.Parent = _ex
                    _iv.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _iv.BackgroundTransparency = 1
                    _iv.BorderSizePixel = 0
                    _iv.Size = UDim2.new(
                        1, -5, 0, 25
                    )
                    _iw.Parent = _iv
                    _iw.AnchorPoint = Vector2.new(0, 0.5)
                    _iw.BackgroundTransparency = 1
                    _iw.BorderSizePixel = 0
                    _iw.Position = UDim2.new(0, 5, 0.5, 0)
                    _iw.Size = UDim2.new(1, -35, 0.65, 0)
                    _iw.Font = Enum.Font.GothamMedium
                    _iw.Text = _it.Name
                    _iw.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _iw.TextSize = 14
                    _iw.TextTransparency = 0.25
                    _iw.TextXAlignment = Enum.TextXAlignment.Left
                    _ix.Name = "Swatch"
                    _ix.Parent = _iv
                    _ix.AnchorPoint = Vector2.new(1, 0.5)
                    _ix.BackgroundColor3 = _iu
                    _ix.BorderSizePixel = 0
                    _ix.Position = UDim2.new(1, -3, 0.5, 0)
                    _ix.Size = UDim2.new(
                        0, 28, 0, 15
                    )
                    _iy.CornerRadius = UDim.new(0, 4)
                    _iy.Parent = _ix
                    _iz.Color = _bM.Theme.StrokeColor
                    _iz.Parent = _ix
                    local _iA = Instance.new("Frame")
                    local _iB = Instance.new("UICorner")
                    local _iC = Instance.new("UIStroke")
                    local _iD = Instance.new("Frame")
                    local _iE = Instance.new("UIGradient")
                    local _iF = Instance.new("Frame")
                    local _iG = Instance.new("UIGradient")
                    local _iH = Instance.new("Frame")
                    local _iI = Instance.new("UICorner")
                    local _iJ = Instance.new("Frame")
                    local _iK = Instance.new("UIGradient")
                    local _iL = Instance.new("UICorner")
                    local _iM = Instance.new("Frame")
                    local _iN = Instance.new("UICorner")
                    local _iO = Instance.new("Frame")
                    local _iP = Instance.new("UIListLayout")
                    local _iQ = Instance.new("Frame")
                    local _iR = Instance.new("UICorner")
                    local _iS = Instance.new("UIStroke")
                    local _iT = Instance.new("TextBox")
                    _iA.Name = _bM:RandomString()
                    _iA.Parent = _dd
                    _iA.BackgroundColor3 = _bM.Theme.WindowBackgroundColor
                    _iA.BackgroundTransparency = 0.05
                    _iA.BorderSizePixel = 0
                    _iA.Size = UDim2.new(
                        0, 165, 0, 175
                    )
                    _iA.ZIndex = 200
                    _iA.Visible = false
                    _iA.ClipsDescendants = true
                    _iB.CornerRadius = UDim.new(0, 5)
                    _iB.Parent = _iA
                    _iC.Color = _bM.Theme.BackgroundColor
                    _iC.Parent = _iA
                    _iD.Name = "SVField"
                    _iD.Parent = _iA
                    _iD.BackgroundColor3 = Color3.fromHSV(
                        0, 1, 1
                    )
                    _iD.BorderSizePixel = 0
                    _iD.Position = UDim2.new(
                        0, 8, 0, 8
                    )
                    _iD.Size = UDim2.new(
                        1, -16, 0, 100
                    )
                    _iD.ZIndex = 201
                    _iD.ClipsDescendants = true
                    local _iU = Instance.new("UICorner")
                    _iU.CornerRadius = UDim.new(0, 3)
                    _iU.Parent = _iD
                    _iE.Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(
                            0, Color3.new(1, 1, 1)
                        ),
                        ColorSequenceKeypoint.new(
                            1, Color3.new(1, 1, 1)
                        )
                    }
                    _iE.Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(1, 1)
                    }
                    _iE.Rotation = 0
                    _iE.Parent = _iD
                    _iF.BackgroundColor3 = Color3.new(0, 0, 0)
                    _iF.BorderSizePixel = 0
                    _iF.Size = UDim2.fromScale(1, 1)
                    _iF.ZIndex = 202
                    _iF.Parent = _iD
                    local _iV = Instance.new("UICorner")
                    _iV.CornerRadius = UDim.new(0, 3)
                    _iV.Parent = _iF
                    _iG.Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0)
                    }
                    _iG.Rotation = 90
                    _iG.Parent = _iF
                    _iH.BackgroundColor3 = Color3.new(1, 1, 1)
                    _iH.BorderSizePixel = 0
                    _iH.AnchorPoint = Vector2.new(0.5, 0.5)
                    _iH.Size = UDim2.fromOffset(8, 8)
                    _iH.ZIndex = 205
                    _iH.Parent = _iD
                    _iI.CornerRadius = UDim.new(1, 0)
                    _iI.Parent = _iH
                    local _iW = Instance.new("UIStroke")
                    _iW.Color = Color3.new(0, 0, 0)
                    _iW.Thickness = 1.5
                    _iW.Parent = _iH
                    _iJ.Parent = _iA
                    _iJ.BackgroundColor3 = Color3.new(1, 1, 1)
                    _iJ.BorderSizePixel = 0
                    _iJ.Position = UDim2.new(
                        0, 8, 0, 116
                    )
                    _iJ.Size = UDim2.new(
                        1, -16, 0, 10
                    )
                    _iJ.ZIndex = 201
                    _iL.CornerRadius = UDim.new(1, 0)
                    _iL.Parent = _iJ
                    _iK.Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(
                            0, Color3.fromHSV(0, 1, 1)
                        ),
                        ColorSequenceKeypoint.new(
                            0.167, Color3.fromHSV(0.167, 1, 1)
                        ),
                        ColorSequenceKeypoint.new(
                            0.333, Color3.fromHSV(0.333, 1, 1)
                        ),
                        ColorSequenceKeypoint.new(
                            0.5, Color3.fromHSV(0.5, 1, 1)
                        ),
                        ColorSequenceKeypoint.new(
                            0.667, Color3.fromHSV(0.667, 1, 1)
                        ),
                        ColorSequenceKeypoint.new(
                            0.833, Color3.fromHSV(0.833, 1, 1)
                        ),
                        ColorSequenceKeypoint.new(
                            1,
                            Color3.fromHSV(1, 1, 1)
                        ),
                    }
                    _iK.Parent = _iJ
                    _iM.BackgroundColor3 = Color3.new(1, 1, 1)
                    _iM.BorderSizePixel = 0
                    _iM.AnchorPoint = Vector2.new(0.5, 0.5)
                    _iM.Size = UDim2.fromOffset(6, 14)
                    _iM.Position = UDim2.new(0, 0, 0.5, 0)
                    _iM.ZIndex = 205
                    _iM.Parent = _iJ
                    _iN.CornerRadius = UDim.new(0, 2)
                    _iN.Parent = _iM
                    local _iX = Instance.new("UIStroke")
                    _iX.Color = Color3.new(0, 0, 0)
                    _iX.Thickness = 1
                    _iX.Parent = _iM
                    _iQ.Parent = _iA
                    _iQ.BackgroundColor3 = _bM.Theme.BackgroundColor
                    _iQ.BorderSizePixel = 0
                    _iQ.Position = UDim2.new(
                        0, 8, 0, 134
                    )
                    _iQ.Size = UDim2.new(1, -16, 0, 16)
                    _iQ.ZIndex = 201
                    _iR.CornerRadius = UDim.new(0, 4)
                    _iR.Parent = _iQ
                    _iS.Color = _bM.Theme.StrokeColor
                    _iS.Parent = _iQ
                    _iT.Parent = _iQ
                    _iT.BackgroundTransparency = 1
                    _iT.BorderSizePixel = 0
                    _iT.Position = UDim2.new(
                        0, 5, 0, 0
                    )
                    _iT.Size = UDim2.new(
                        1, -10, 1, 0
                    )
                    _iT.Font = Enum.Font.GothamMedium
                    _iT.Text = _iu:ToHex():upper()
                    _iT.TextColor3 = Color3.new(1, 1, 1)
                    _iT.TextTransparency = 0.2
                    _iT.TextSize = 11
                    _iT.TextXAlignment = Enum.TextXAlignment.Left
                    _iT.ZIndex = 202
                    _iT.ClearTextOnFocus = false
                    _iT.MaxVisibleGraphemes = 6
                    local _iY = Instance.new("Frame")
                    _iY.Parent = _iA
                    _iY.BackgroundTransparency = 1
                    _iY.BorderSizePixel = 0
                    _iY.Position = UDim2.new(
                        0, 8, 0, 156
                    )
                    _iY.Size = UDim2.new(
                        1, -16, 0, 13
                    )
                    _iY.ZIndex = 201
                    local _iZ = Instance.new("Frame")
                    _iZ.Parent = _iY
                    _iZ.BackgroundColor3 = _iu
                    _iZ.BorderSizePixel = 0
                    _iZ.AnchorPoint = Vector2.new(1, 0.5)
                    _iZ.Position = UDim2.new(1, 0, 0.5, 0)
                    _iZ.Size = UDim2.fromOffset(28, 13)
                    _iZ.ZIndex = 202
                    local _ja = Instance.new("UICorner")
                    _ja.CornerRadius = UDim.new(0, 3)
                    _ja.Parent = _iZ
                    local _jb = Instance.new("TextLabel")
                    _jb.Parent = _iY
                    _jb.BackgroundTransparency = 1
                    _jb.BorderSizePixel = 0
                    _jb.AnchorPoint = Vector2.new(0, 0.5)
                    _jb.Position = UDim2.new(0, 0, 0.5, 0)
                    _jb.Size = UDim2.new(
                        1, -36, 1, 0
                    )
                    _jb.Font = Enum.Font.GothamMedium
                    _jb.TextColor3 = Color3.new(1, 1, 1)
                    _jb.TextTransparency = 0.4
                    _jb.TextSize = 10
                    _jb.TextXAlignment = Enum.TextXAlignment.Left
                    _jb.ZIndex = 202
                    local function _jc(_jd)
                        return math.round(_jd.R * 255) .. ", " .. math.round(
                            _jd.G * 255
                        ) .. ", " .. math.round(_jd.B * 255)
                    end
                    local _je, _jf, _jg = Color3.toHSV(_iu)
                    local function _jh(_ji, _jj, _jk)
                        _je, _jf, _jg = _ji, _jj, _jk
                        _iu = Color3.fromHSV(_ji, _jj, _jk)
                        _ix.BackgroundColor3 = _iu
                        _iZ.BackgroundColor3 = _iu
                        _iD.BackgroundColor3 = Color3.fromHSV(_ji, 1, 1)
                        _iT.Text = _iu:ToHex():upper()
                        _jb.Text = _jc(_iu)
                        _iH.Position = UDim2.new(
                            _jj, 0, 1 - _jk, 0
                        )
                        _iM.Position = UDim2.new(_ji, 0, 0.5, 0)
                        _it.Callback(_iu, _it)
                    end
                    _jh(_je, _jf, _jg)
                    local _jl = false
                    local _jm = false
                    _bM:Track(
                        _iD.InputBegan:Connect(
                            function(_jn)
                                if _jn.UserInputType == Enum.UserInputType.MouseButton1 or _jn.UserInputType == Enum.UserInputType.Touch then
                                    _jl = true
                                    local _jo = _jn.Position - _iD.AbsolutePosition
                                    local _jp = math.clamp(
                                        _jo.X / _iD.AbsoluteSize.X, 0, 1
                                    )
                                    local _jq = math.clamp(
                                        1 - (_jo.Y / _iD.AbsoluteSize.Y),
                                        0, 1
                                    )
                                    _jh(_je, _jp, _jq)
                                end
                            end
                        )
                    )
                    _bM:Track(
                        _iJ.InputBegan:Connect(
                            function(_jr)
                                if _jr.UserInputType == Enum.UserInputType.MouseButton1 or _jr.UserInputType == Enum.UserInputType.Touch then
                                    _jm = true
                                    local _js = _jr.Position - _iJ.AbsolutePosition
                                    local _jt = math.clamp(
                                        _js.X / _iJ.AbsoluteSize.X, 0, 1
                                    )
                                    _jh(_jt, _jf, _jg)
                                end
                            end
                        )
                    )
                    _bM:Track(
                        _bQ.InputEnded:Connect(
                            function(_ju)
                                if _ju.UserInputType == Enum.UserInputType.MouseButton1 or _ju.UserInputType == Enum.UserInputType.Touch then
                                    _jl = false
                                    _jm = false
                                end
                            end
                        )
                    )
                    _bM:Track(
                        _bQ.InputChanged:Connect(
                            function(_jv)
                                if _jv.UserInputType == Enum.UserInputType.MouseMovement or _jv.UserInputType == Enum.UserInputType.Touch then
                                    if _jl then
                                        local _jw = _jv.Position - _iD.AbsolutePosition
                                        local _jx = math.clamp(
                                            _jw.X / _iD.AbsoluteSize.X, 0,
                                            1
                                        )
                                        local _jy = math.clamp(
                                            1 - (_jw.Y / _iD.AbsoluteSize.Y),
                                            0, 1
                                        )
                                        _jh(_je, _jx, _jy)
                                    elseif _jm then
                                        local _jz = _jv.Position - _iJ.AbsolutePosition
                                        local _jA = math.clamp(
                                            _jz.X / _iJ.AbsoluteSize.X, 0,
                                            1
                                        )
                                        _jh(_jA, _jf, _jg)
                                    end
                                end
                            end
                        )
                    )
                    _iT.FocusLost:Connect(
                        function()
                            local _jB = _iT.Text:gsub("#", "")
                            if #_jB == 6 then
                                local _jC, _jD = pcall(
                                    function()
                                        return Color3.fromHex(_jB)
                                    end
                                )
                                if _jC then
                                    local _jE, _jF, _jG = Color3.toHSV(_jD)
                                    _jh(_jE, _jF, _jG)
                                end
                            end
                            _iT.Text = _iu:ToHex():upper()
                        end
                    )
                    local _jH = false
                    local function _jI()
                        _iA.Position = UDim2.fromOffset(
                            _ix.AbsolutePosition.X + _ix.AbsoluteSize.X - _iA.AbsoluteSize.X,
                            _ix.AbsolutePosition.Y + _ix.AbsoluteSize.Y + 4
                        )
                    end
                    _bM:NewInput(
                        _ix,
                        function()
                            if not _dd.Enabled or not _dd.Parent then
                                return
                            end
                            _jH = not _jH
                            if _jH then
                                _jI()
                                _iA.Visible = true
                            else
                                _iA.Visible = false
                            end
                        end
                    )
                    _bQ.InputBegan:Connect(
                        function(_jJ)
                            if _jJ.UserInputType == Enum.UserInputType.MouseButton1 or _jJ.UserInputType == Enum.UserInputType.Touch then
                                if _jH and not _bM:IsMouseOverFrame(_iA) and not _bM:IsMouseOverFrame(
                                    _ix
                                ) then
                                    _jH = false
                                    _iA.Visible = false
                                end
                            end
                        end
                    )
                    return {
                        SetValue = function(_jK, _jL)
                            local _jM, _jN, _jO = Color3.toHSV(_jL)
                            _jh(_jM, _jN, _jO)
                        end,
                        GetValue = function(_jP)
                            return _iu
                        end, Fire = _it.Callback,
                        Visible = function(_jQ, _jR)
                            _iv.Visible = _jR
                        end,
                    }
                end;
                return _ew;
            end;
            function _dX:Rename(_jS)
                _eb.Text = _jS;
            end;
            function _dX:Icon(_jT)
                _ea.Image = _bM:GetIcon(_jT);
            end;
            _dX.Frame = _ec
            _dX.Button = _dY
            _dX.ConfigName = _dW.Name
            return _dX;
        end;
        local _jU;
        local _jW = function(_jV)
            if _jU then
                _jU.Visible = (_jV and true) or false;
            end;
            if not _jV then
                _bS:Create(
                    _de, TweenInfo.new(0.7, Enum.EasingStyle.Back, Enum.EasingDirection.In),
                    {Size = UDim2.fromOffset(210, 44)}
                ):Play()
                _bS:Create(
                    _du, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        -1, 0, 0, 45
                    )}
                ):Play()
                _bS:Create(
                    _dv, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        0, 0, 1, 55
                    )}
                ):Play()
                _bS:Create(
                    _dF, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        1, 170, 0, 45
                    )}
                ):Play()
                _bS:Create(
                    _dn, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Size = UDim2.new(0, 0, 0, 22)}
                ):Play()
                _bS:Create(
                    _dp, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Transparency = 1}
                ):Play()
            else
                _bS:Create(
                    _dp, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Transparency = 0}
                ):Play()
                _bS:Create(
                    _dn,
                    TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Size = UDim2.new(0, 140, 0, 22)}
                ):Play()
                _bS:Create(
                    _dv, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        0, 0, 1, 0
                    )}
                ):Play()
                _bS:Create(
                    _du, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        0, 0, 0, 45
                    )}
                ):Play()
                _bS:Create(
                    _dF, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        0, 170, 0, 45
                    )}
                ):Play()
                _bS:Create(
                    _de, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                    {Size = _dc.Config.Scale}
                ):Play()
            end;
        end;
        _ds.MouseButton1Click:Connect(
            function()
                _dc.Toggle = not _dc.Toggle;
                _jW(_dc.Toggle)
            end
        )
        _G.NZ_RESET = function(_jX)
            _bS:Create(
                _de, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                {Position = UDim2.fromOffset(115, 155)}
            ):Play()
        end;
        _bM:Track(
            _bQ.InputBegan:Connect(
                function(_jY, _jZ)
                    if _jZ or _bM.KeybindCaptureActive or _bQ:GetFocusedTextBox() then
                        return
                    end
                    if _jY.UserInputType ~= Enum.UserInputType.Keyboard then
                        return
                    end
                    if _jY.KeyCode == _dc.Config.Keybind then
                        _dc.Toggle = not _dc.Toggle
                        _jW(_dc.Toggle)
                    end
                end
            )
        )
        if _db.Resizable then
            local _ka = Instance.new("TextButton")
            local _kb = false;
            _ka.Name = _bM:RandomString();
            _ka.Parent = _de
            _ka.AnchorPoint = Vector2.new(0.5, 0.5)
            _ka.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _ka.BackgroundTransparency = 1.000
            _ka.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _ka.BorderSizePixel = 0
            _ka.Position = UDim2.new(1, 0, 1, 0)
            _ka.Rotation = 0.010
            _ka.Size = UDim2.new(0.075000003, 0, 0.075000003, 0)
            _ka.SizeConstraint = Enum.SizeConstraint.RelativeYY
            _ka.ZIndex = 100
            _ka.Font = Enum.Font.SourceSans
            _ka.Text = ""
            _ka.TextColor3 = Color3.fromRGB(0, 0, 0)
            _ka.TextSize = 14.000
            _ka.Active = true
            _jU = _ka;
            local _kc = Instance.new("ImageLabel", _ka)
            _kc.BackgroundTransparency = 1
            _kc.Size = UDim2.fromOffset(10, 10)
            _kc.ZIndex = _ka.ZIndex + 1
            _kc.Image = _bM:GetIcon("minimize-2")
            _kc.Position = UDim2.fromScale(0.5, 0.5)
            _kc.AnchorPoint = Vector2.new(0.5, 0.5)
            _ka.InputBegan:Connect(
                function(_kd)
                    if _kd.UserInputType == Enum.UserInputType.MouseButton1 or _kd.UserInputType == Enum.UserInputType.Touch then
                        _kb = true
                        if _bQ.TouchEnabled then
                            _ka.Size = UDim2.new(
                                0.15000003, 85, 0.15000003, 85
                            )
                        end
                    end
                end
            )
            _ka.InputEnded:Connect(
                function(_ke)
                    if _ke.UserInputType == Enum.UserInputType.MouseButton1 or _ke.UserInputType == Enum.UserInputType.Touch then
                        _kb = false
                        _ka.Size = UDim2.new(
                            0.075000003, 0, 0.075000003, 0
                        )
                    end
                end
            )
            _bM:Track(
                _bQ.InputChanged:Connect(
                    function(_kf)
                        if _kb and (_kf.UserInputType == Enum.UserInputType.MouseMovement or _kf.UserInputType == Enum.UserInputType.Touch) and _dc.Toggle then
                            local _kg = _kf.Position;
                            local _kh = (_kg.X - _de.AbsolutePosition.X)
                            local _ki = (_kg.Y - _de.AbsolutePosition.Y)
                            if _kh < 390 then
                                _kh = 390
                            end
                            if _ki < 240 then
                                _ki = 240
                            end
                            local _kj = UDim2.new(0, _kh, 0, _ki)
                            local _kk = UDim2.fromOffset(
                                -(_de.AbsoluteSize.X - _kh) / 2,
                                -(_de.AbsoluteSize.Y - _ki) / 2
                            );
                            _bS:Create(_de, TweenInfo.new(0.05), {Size = _kj,}):Play();
                            _dc.Config.Scale = _kj
                        end;
                    end
                )
            );
        end;
        local _kl = nil
        local _km = 0.2
        local _kn = nil
        local _ko = nil
        local function _kp(_kq)
            local _kr = _kq.Position - _kn
            local _ks = UDim2.new(
                _ko.X.Scale, math.max(_ko.X.Offset + _kr.X, -10), _ko.Y.Scale,
                _ko.Y.Offset + _kr.Y
            )
            game:GetService("TweenService"):Create(_de, TweenInfo.new(_km), {Position = _ks}):Play()
        end
        _dh.InputBegan:Connect(
            function(_kt)
                if (_kt.UserInputType == Enum.UserInputType.MouseButton1 or _kt.UserInputType == Enum.UserInputType.Touch) then
                    _kl = true
                    _kn = _kt.Position
                    _ko = _de.Position
                    _kt.Changed:Connect(
                        function()
                            if _kt.UserInputState == Enum.UserInputState.End then
                                _kl = false
                            end
                        end
                    )
                end
            end
        )
        _bM:Track(
            _bQ.InputChanged:Connect(
                function(_ku)
                    if _ku.UserInputType == Enum.UserInputType.MouseMovement or _ku.UserInputType == Enum.UserInputType.Touch then
                        if _kl then
                            _kp(_ku)
                        end
                    end
                end
            )
        )
        return _dc;
    end;
    local _kv = {
        Registry = {}, Values = {}, Auto = false, Dirty = false, DirtyAt = 0,
        Loading = false, CurrentApplyKey = nil, ApplyCallbackSeen = {}, Folder = "Apex",
    }
    _bM.SaveManager = _kv
    local _kw = game:GetService("HttpService")
    local function _kx(_ky)
        if typeof(_ky) == "EnumItem" then
            return {__enum = _ky.EnumType.Name, name = _ky.Name}
        end
        return _ky
    end
    local function _kz(_kA)
        if type(_kA) == "table" and _kA.__enum then
            local _kB, _kC = pcall(
                function()
                    return Enum[_kA.__enum][_kA.name]
                end
            )
            return _kB and _kC or nil
        end
        return _kA
    end
    local function _kD()
        return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
    end
    local function _kE(_kF)
        if type(isfolder) == "function" then
            local _kG, _kH = pcall(isfolder, _kF)
            if _kG and _kH then
                return true
            end
        end
        if type(makefolder) ~= "function" then
            return false
        end
        pcall(makefolder, _kF)
        if type(isfolder) == "function" then
            local _kI, _kJ = pcall(isfolder, _kF)
            return _kI and _kJ == true
        end
        return true
    end
    local function _kK()
        if not _kD() then
            return false
        end
        if not _kE(_kv.Folder) then
            return false
        end
        if not _kE(_kv.Folder .. "/sets") then
            return false
        end
        return true
    end
    local function _kL(_kM, _kN)
        if not _kD() then
            return false, "readfile/writefile/isfile are unavailable"
        end
        local _kO = false
        local _kP = nil
        local _kQ, _kR = pcall(isfile, _kM)
        if _kQ and _kR then
            _kO = true
            local _kS, _kT = pcall(readfile, _kM)
            if _kS and type(_kT) == "string" then
                _kP = _kT
            end
        end
        local _kU, _kV = pcall(writefile, _kM, _kN)
        local _kW, _kX = pcall(readfile, _kM)
        if _kU and _kW and _kX == _kN then
            return true
        end
        if _kO and _kP == nil then
            return false, "overwrite failed and the existing file could not be backed up: " .. tostring(_kV or _kX)
        end
        if _kO and type(delfile) == "function" then
            local _kY, _kZ = pcall(delfile, _kM)
            if _kY then
                local _la, _lb = pcall(writefile, _kM, _kN)
                local _lc, _ld = pcall(readfile, _kM)
                if _la and _lc and _ld == _kN then
                    return true
                end
                pcall(
                    function()
                        local _le = false
                        pcall(
                            function()
                                _le = isfile(_kM)
                            end
                        )
                        if _le then
                            pcall(delfile, _kM)
                        end
                        writefile(_kM, _kP)
                    end
                )
                return false, "could not recreate the file after removing the old copy: " .. tostring(_lb or _ld or _kZ)
            end
            return false, "executor could not remove the old file for overwrite: " .. tostring(_kZ)
        end
        return false, tostring(_kV or _kX or "file contents did not match after write")
    end
    local function _lf(_lg)
        local _lh = tostring(_lg or ""):gsub("[%c\\/:%*%?\"<>|]", ""):gsub("^%s+", ""):gsub(
            "%s+$", ""
        )
        return _lh:sub(1, 48)
    end
    function _kv:Wrap(_li, _lj)
        local _lk = {}
        for _ll, _lm in ipairs({"AddToggle", "AddSlider", "AddDropdown", "AddKeybind"}) do
            local _ln = _li[_lm]
            if type(_ln) == "function" then
                _li[_lm] = function(_lo, _lp)
                    if _lp.NoSave then
                        return _ln(_lo, _lp)
                    end
                    local _lq = _lj .. "/" .. tostring(_lp.Name)
                    _lk[_lq] = (_lk[_lq] or 0) + 1
                    local _lr = _lk[_lq] > 1 and (_lq .. "#" .. _lk[_lq]) or _lq
                    _kv.Values[_lr] = _lp.Default
                    local _ls = _lp.Callback
                    _lp.Callback = function(_lt, ...)
                        if _kv.Loading then
                            if _kv.CurrentApplyKey == _lr then
                                _kv.ApplyCallbackSeen[_lr] = true
                            end
                        else
                            _kv.Values[_lr] = _lt
                            _kv.Dirty = true
                            _kv.DirtyAt = os.clock()
                        end
                        if _ls then
                            return _ls(_lt, ...)
                        end
                    end
                    local _lu = _ln(_lo, _lp)
                    _kv.Registry[_lr] = {Widget = _lu, Callback = _ls}
                    return _lu
                end
            end
        end
    end
    function _kv:Snapshot()
        local _lv = {}
        for _lw, _lx in pairs(self.Values) do
            if _lx ~= nil then
                _lv[_lw] = _kx(_lx)
            end
        end
        return _lv
    end
    function _kv:Apply(_ly)
        local _lz = 0
        self.Loading = true
        for _lA, _lB in pairs(_ly) do
            local _lC = self.Registry[_lA]
            if _lC then
                local _lD = _kz(_lB)
                if _lD ~= nil then
                    self.Values[_lA] = _lD
                    self.CurrentApplyKey = _lA
                    self.ApplyCallbackSeen[_lA] = false
                    if _lC.Widget and type(_lC.Widget.SetValue) == "function" then
                        pcall(_lC.Widget.SetValue, _lC.Widget, _lD)
                    end
                    if not self.ApplyCallbackSeen[_lA] and _lC.Callback then
                        pcall(_lC.Callback, _lD)
                    end
                    self.CurrentApplyKey = nil
                    _lz += 1
                end
            end
        end
        self.CurrentApplyKey = nil
        self.Loading = false
        self.Dirty = false
        return _lz
    end
    function _kv:WriteFile(_lE, _lF)
        if not _kK() then
            return false, "file functions or folder support are unavailable"
        end
        local _lG, _lH = pcall(
            function()
                return _kw:JSONEncode({version = 2, values = _lF})
            end
        )
        if not _lG or type(_lH) ~= "string" then
            return false, "could not encode the save data: " .. tostring(_lH)
        end
        local _lI, _lJ = _kL(_lE, _lH)
        if not _lI then
            return false, _lJ
        end
        return true
    end
    function _kv:ReadFile(_lK)
        if not _kD() then
            return nil
        end
        local _lL, _lM = pcall(
            function()
                if not isfile(_lK) then
                    return nil
                end
                return _kw:JSONDecode(readfile(_lK))
            end
        )
        return _lL and type(_lM) == "table" and type(_lM.values) == "table" and _lM.values or nil
    end
    function _kv:SaveSet(_lN)
        _lN = _lf(_lN)
        if _lN == "" then
            return false, "", "empty name"
        end
        local _lO = self.Folder .. "/sets/" .. _lN .. ".json"
        local _lP, _lQ = self:WriteFile(_lO, self:Snapshot())
        if _lP then
            local _lR = true
            pcall(
                function()
                    _lR = isfile(_lO)
                end
            )
            if not _lR then
                _lP, _lQ = false, "file was not created"
            end
        end
        return _lP, _lN, _lQ
    end
    function _kv:Exists(_lS)
        _lS = _lf(_lS)
        local _lT = false
        pcall(
            function()
                _lT = isfile(self.Folder .. "/sets/" .. _lS .. ".json")
            end
        )
        return _lT
    end
    function _kv:LoadSet(_lU)
        _lU = _lf(_lU)
        local _lV = self:ReadFile(self.Folder .. "/sets/" .. _lU .. ".json")
        if not _lV then
            return nil
        end
        return self:Apply(_lV)
    end
    function _kv:DeleteSet(_lW)
        _lW = _lf(_lW)
        local _lX = self.Folder .. "/sets/" .. _lW .. ".json"
        if _kD() and type(delfile) == "function" then
            local _lY = false
            pcall(
                function()
                    _lY = isfile(_lX)
                end
            )
            if _lY then
                return pcall(delfile, _lX)
            end
        end
        return false
    end
    function _kv:ListSets()
        local _lZ = {}
        local _ma = _kD() and type(listfiles) == "function" and type(isfolder) == "function"
        local _mb = false
        if _ma then
            pcall(
                function()
                    _mb = isfolder(self.Folder .. "/sets")
                end
            )
        end
        if _ma and _mb then
            local _mc, _md = pcall(listfiles, self.Folder .. "/sets")
            for _me, _mf in ipairs(_mc and _md or {}) do
                local _mg = tostring(_mf):match("([^/\\]+)%.json$")
                if _mg then
                    table.insert(_lZ, _mg)
                end
            end
        end
        table.sort(
            _lZ,
            function(_mh, _mi)
                return _mh:lower() < _mi:lower()
            end
        )
        return _lZ
    end
    function _kv:SetAuto(_mj)
        local _mk = _mj and true or false
        if not _kK() then
            self.Auto = false
            return false, "This executor does not provide working file/folder functions."
        end
        if not _mk and self.Auto and self.Dirty then
            local _ml, _mm = self:WriteFile(self.Folder .. "/auto.json", self:Snapshot())
            if not _ml then
                return false, tostring(_mm or "Could not save the latest settings.")
            end
            self.Dirty = false
        end
        local _mn, _mo = _kL(self.Folder .. "/auto_enabled.txt", _mk and "1" or "0")
        if not _mn then
            return false, tostring(_mo or "Could not write the Auto Save setting.")
        end
        self.Auto = _mk
        if self.Auto then
            self.Dirty = true
            self.DirtyAt = os.clock() - 3
        end
        return true
    end
    function _kv:Boot()
        if not _kK() then
            self.Auto = false
            return false
        end
        local _mp = false
        pcall(
            function()
                _mp = isfile(self.Folder .. "/auto_enabled.txt") and readfile(self.Folder .. "/auto_enabled.txt") == "1"
            end
        )
        self.Auto = _mp
        if _mp then
            local _mq = self:ReadFile(self.Folder .. "/auto.json")
            if _mq then
                self:Apply(_mq)
            end
        end
        if self.AutoToggle and type(self.AutoToggle.SetValue) == "function" then
            pcall(self.AutoToggle.SetValue, self.AutoToggle, self.Auto)
        end
        return true
    end
    task.spawn(
        function()
            while task.wait(0.5) do
                if _kv.Auto and _kv.Dirty and os.clock() - _kv.DirtyAt >= 0.75 then
                    local _mr = _kv:WriteFile(_kv.Folder .. "/auto.json", _kv:Snapshot())
                    if _mr then
                        _kv.Dirty = false
                        _kv.LastSaveAt = os.clock()
                    else
                        _kv.DirtyAt = os.clock()
                        if not _kv.SaveWarningShown then
                            _kv.SaveWarningShown = true
                            warn("[Apex] Auto Save could not write its file; it will retry.")
                        end
                    end
                end
            end
        end
    )
    local _ms = _bM.new
    function _bM.new(_mt)
        local _mu = _ms(_mt)
        local _mv = _mu.AddTab
        _mu.AddTab = function(_mw, _mx)
            local _my = _mv(_mw, _mx)
            local _mz = _my.AddSection
            _my.AddSection = function(_mA, _mB)
                local _mC = _mz(_mA, _mB)
                _kv:Wrap(_mC, tostring(_mx.Name) .. "/" .. tostring(_mB.Name))
                return _mC
            end
            return _my
        end
        return _mu
    end;
    function _bM:CreateNotifier()
        local _mD = Instance.new("ScreenGui")
        local _mE = Instance.new("Frame")
        local _mF = Instance.new("UIListLayout")
        _mD.Name = _bM:RandomString()
        _mD.Parent = _bU
        _mD.ResetOnSpawn = false
        _mD.IgnoreGuiInset = true
        _mD.ZIndexBehavior = Enum.ZIndexBehavior.Global
        _bM:ConfigureScreenGui(_mD)
        table.insert(_bM.Guis, _mD)
        _bM.ProtectGui(_mD)
        _mE.Name = _bM:RandomString()
        _mE.Parent = _mD
        _mE.AnchorPoint = Vector2.new(1, 1)
        _mE.BackgroundTransparency = 1
        _mE.BorderSizePixel = 0
        _mE.Position = UDim2.new(1, -12, 1, -12)
        _mE.Size = UDim2.new(0, 320, 1, -24)
        _mE.ZIndex = 100
        _mF.Parent = _mE
        _mF.HorizontalAlignment = Enum.HorizontalAlignment.Right
        _mF.SortOrder = Enum.SortOrder.LayoutOrder
        _mF.VerticalAlignment = Enum.VerticalAlignment.Bottom
        _mF.Padding = UDim.new(0, 7)
        local function _mG(_mH, ...)
            if type(_mH) == "function" then
                local _mI, _mJ = pcall(_mH, ...)
                if not _mI then
                    warn("[Apex] Notification callback failed: " .. tostring(_mJ))
                end
            end
        end
        local function _mK(_mL)
            if type(_mL) == "table" then
                local _mM = table.clone(_mL)
                if _mM.Mode == nil and _mM.Type == nil and _mM.Kind == nil then
                    if _mM.YesNo == true then
                        _mM.Mode = "Confirm"
                    elseif _mM.Persistent == true or _mM.UntilOK == true then
                        _mM.Mode = "Sticky"
                    else
                        _mM.Mode = "Timed"
                    end
                end
                return _mM
            end
            return {Mode = "Timed", Duration = tonumber(_mL) or 5,}
        end
        local function _mN(_mO, _mP, _mQ, _mR, _mS, _mT)
            local _mU = Instance.new("TextButton")
            _mU.Name = _mP .. "Button"
            _mU.Parent = _mO
            _mU.Position = _mQ
            _mU.Size = _mR
            _mU.BackgroundColor3 = _mS
            _mU.BorderSizePixel = 0
            _mU.AutoButtonColor = true
            _mU.Font = Enum.Font.GothamBold
            _mU.Text = _mP
            _mU.TextColor3 = Color3.fromRGB(248, 248, 255)
            _mU.TextSize = 12
            _mU.ZIndex = 105
            local _mV = Instance.new("UICorner")
            _mV.CornerRadius = UDim.new(0, 7)
            _mV.Parent = _mU
            _mU.Activated:Connect(_mT)
            return _mU
        end
        local _mW = {}
        function _mW.new(_mX, _mY, _mZ)
            local _na = _mK(_mZ)
            local _nb = string.lower(tostring(_na.Mode or _na.Type or _na.Kind or "timed"))
            local _nc = _nb:gsub("[%s_%-]", "")
            local _nd = _nc == "confirm" or _nc == "yesno" or _nc == "yes/no"
            local _ne = _nc == "sticky" or _nc == "persistent" or _nc == "untilok" or _nc == "untilokay"
            local _nf = tostring(_mX or "Apex")
            local _ng = tostring(_mY or "")
            local _nh = tonumber(_na.Duration or _na.Seconds or _na.AutoCloseAfter)
            local _ni = _bW:GetTextSize(
                _ng, 12, Enum.Font.GothamMedium,
                Vector2.new(270, 1000)
            )
            local _nj = math.clamp(_ni.Y, 18, 84)
            local _nk = (_nd or _ne) and 30 or 0
            local _nl = 12 + 22 + 6 + _nj + (_nk > 0 and 9 + _nk or 0) + 12
            local _nm = math.max(64, _nl)
            local _nn = Instance.new("Frame")
            _nn.Name = _bM:RandomString()
            _nn.Parent = _mE
            _nn.BackgroundColor3 = _bM.Theme.WindowBackgroundColor
            _nn.BackgroundTransparency = 0.06
            _nn.BorderSizePixel = 0
            _nn.Size = UDim2.new(0, 300, 0, 0)
            _nn.ClipsDescendants = true
            _nn.ZIndex = 101
            local _no = Instance.new("UICorner")
            _no.CornerRadius = UDim.new(0, 9)
            _no.Parent = _nn
            local _np = Instance.new("UIStroke")
            _np.Color = _bM.Theme.Hightlight
            _np.Transparency = 0.48
            _np.Thickness = 1
            _np.Parent = _nn
            local _nq = Instance.new("Frame")
            _nq.Name = "AccentBar"
            _nq.Parent = _nn
            _nq.BackgroundColor3 = _bM.Theme.Hightlight
            _nq.BorderSizePixel = 0
            _nq.Size = UDim2.new(0, 3, 1, -18)
            _nq.Position = UDim2.new(0, 0, 0, 9)
            _nq.ZIndex = 102
            local _nr = Instance.new("UICorner")
            _nr.CornerRadius = UDim.new(1, 0)
            _nr.Parent = _nq
            local _ns = Instance.new("TextLabel")
            _ns.Name = "Header"
            _ns.Parent = _nn
            _ns.BackgroundTransparency = 1
            _ns.BorderSizePixel = 0
            _ns.Position = UDim2.fromOffset(12, 8)
            _ns.Size = UDim2.new(1, -50, 0, 22)
            _ns.Font = Enum.Font.GothamBold
            _ns.Text = _nf
            _ns.TextColor3 = _bM.Theme.HeadText or Color3.fromRGB(
                245, 246, 255
            )
            _ns.TextSize = 13
            _ns.TextTruncate = Enum.TextTruncate.AtEnd
            _ns.TextXAlignment = Enum.TextXAlignment.Left
            _ns.ZIndex = 103
            local _nt = Instance.new("TextLabel")
            _nt.Name = "Body"
            _nt.Parent = _nn
            _nt.BackgroundTransparency = 1
            _nt.BorderSizePixel = 0
            _nt.Position = UDim2.fromOffset(12, 33)
            _nt.Size = UDim2.new(1, -24, 0, _nj)
            _nt.Font = Enum.Font.GothamMedium
            _nt.Text = _ng
            _nt.TextColor3 = Color3.fromRGB(214, 219, 235)
            _nt.TextSize = 12
            _nt.TextTransparency = 0.12
            _nt.TextWrapped = true
            _nt.TextXAlignment = Enum.TextXAlignment.Left
            _nt.TextYAlignment = Enum.TextYAlignment.Top
            _nt.ZIndex = 103
            local _nu = false
            local function _nv(_nw)
                if _nu then
                    return
                end
                _nu = true
                if not _nn.Parent then
                    return
                end
                local _nx = _bS:Create(
                    _nn, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                    {
                        Size = UDim2.new(0, 0, 0, _nm),
                        BackgroundTransparency = 1,
                    }
                )
                _nx:Play()
                task.delay(
                    0.23,
                    function()
                        if _nn and _nn.Parent then
                            _nn:Destroy()
                        end
                    end
                )
            end
            local _ny = Instance.new("TextButton")
            _ny.Name = "CloseButton"
            _ny.Parent = _nn
            _ny.BackgroundTransparency = 1
            _ny.BorderSizePixel = 0
            _ny.Position = UDim2.new(1, -30, 0, 6)
            _ny.Size = UDim2.fromOffset(22, 22)
            _ny.Font = Enum.Font.GothamBold
            _ny.Text = "\195\151"
            _ny.TextColor3 = Color3.fromRGB(166, 174, 196)
            _ny.TextSize = 19
            _ny.ZIndex = 106
            _ny.Activated:Connect(
                function()
                    if _nu then
                        return
                    end
                    _nv("x")
                    _mG(_na.OnClose, "x")
                end
            )
            if _nd or _ne then
                local _nz = 33 + _nj + 9
                local _nA = Instance.new("Frame")
                _nA.Name = "ActionRow"
                _nA.Parent = _nn
                _nA.BackgroundTransparency = 1
                _nA.BorderSizePixel = 0
                _nA.Position = UDim2.new(0, 12, 0, _nz)
                _nA.Size = UDim2.new(1, -24, 0, 30)
                _nA.ZIndex = 104
                if _nd then
                    local _nB = _mN(
                        _nA, tostring(_na.YesText or "YES"),
                        UDim2.new(0, 0, 0, 0),
                        UDim2.new(0.5, -4, 1, 0),
                        Color3.fromRGB(104, 83, 184),
                        function()
                            if _nu then
                                return
                            end
                            _nv("yes")
                            _mG(_na.OnYes or _na.OnAccept, true)
                        end
                    )
                    _nB.Name = "YesButton"
                    local _nC = _mN(
                        _nA, tostring(_na.NoText or "NO"),
                        UDim2.new(0.5, 4, 0, 0),
                        UDim2.new(0.5, -4, 1, 0),
                        Color3.fromRGB(54, 60, 78),
                        function()
                            if _nu then
                                return
                            end
                            _nv("no")
                            _mG(_na.OnNo or _na.OnDecline, false)
                        end
                    )
                    _nC.Name = "NoButton"
                else
                    _mN(
                        _nA, tostring(_na.OKText or "OK"),
                        UDim2.new(1, -86, 0, 0),
                        UDim2.fromOffset(86, 30),
                        Color3.fromRGB(104, 83, 184),
                        function()
                            if _nu then
                                return
                            end
                            _nv("ok")
                            _mG(_na.OnOK or _na.OnAccept, true)
                        end
                    ).Name = "OKButton"
                end
            end
            _bS:Create(
                _nn, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                {Size = UDim2.new(0, 300, 0, _nm)}
            ):Play()
            if not _ne and (not _nd or _nh and _nh > 0) then
                local _nD = math.max(0.1, _nh or 5)
                task.delay(
                    _nD,
                    function()
                        if not _nu then
                            _nv("timeout")
                            _mG(_na.OnTimeout, _nD)
                        end
                    end
                )
            end
            return _nn
        end
        function _mW.timed(_nE, _nF, _nG, _nH)
            return _mW.new(_nE, _nF, {Mode = "Timed", Duration = _nG, OnTimeout = _nH,})
        end
        function _mW.sticky(_nI, _nJ, _nK)
            return _mW.new(_nI, _nJ, {Mode = "Sticky", OnOK = _nK,})
        end
        function _mW.confirm(_nL, _nM, _nN, _nO)
            return _mW.new(_nL, _nM, {Mode = "Confirm", OnYes = _nN, OnNo = _nO,})
        end
        _mW.untilok = _mW.sticky
        _mW.yesno = _mW.confirm
        _mW.auto = _mW.timed
        return _mW
    end;
    function _bM:Unload()
        for _nP, _nQ in next, _bM.Cleanups do
            pcall(_nQ);
        end;
        table.clear(_bM.Cleanups);
        for _nR, _nS in next, _bM.Connections do
            pcall(
                function()
                    _nS:Disconnect();
                end
            )
        end;
        table.clear(_bM.Connections);
        for _nT, _nU in next, _bM.Guis do
            pcall(
                function()
                    _nU:Destroy();
                end
            )
        end;
        table.clear(_bM.Guis);
    end;
end
local _nV = _bM:CreateNotifier()
if not _bL then
    _bK.Close()
    _nV.new("Apex", "Your executor was not supported.", 10)
    return
end
local _nW = {
    CurrentCamera = nil, ServerStatsItem = nil, SwordAPI = nil, swordInstancesInstance = nil,
    swordInstances = nil, SwordController = nil, Replion = nil, Runtime = nil,
}
local _nX = {ParryFunction = nil, ParryRemote = nil, ParryIndex = 0.500,}
local function _nY()
    local _nZ = {ParryFunction = nil, ParryRemote = nil,}
    for _oa, _ob in pairs(getgc(true)) do
        if type(_ob) == "function" and islclosure(_ob) then
            local _oc = debug.getupvalues(_ob)
            if #_oc == 9 and (typeof(_oc[1]) == "Instance" and typeof(
                _oc[5]
            ) == "table" and typeof(_oc[8]) == "string") then
                _nZ.ParryFunction = _ob
            end
        elseif type(_ob) == "table" then
            local _od, _oe = rawget(_ob, 2), rawget(_ob, 3)
            if not _nZ.ParryRemote and type(_od) == "function" and type(_oe) == "string" and type(
                rawget(_ob, 0)
            ) == "table" then
                if string.len(_oe) >= 36 and string.sub(
                    _oe, 9, 9
                ) == "-" then
                    local _of = _bN.Packages
                    local _og = "RE/" .. _od(string.gsub(_oe, "-", ""), _oe)
                    local _oh = _of._Index["sleitnick_net@0.1.0"].net:FindFirstChild(_og)
                    _nZ.ParryRemote = _oh
                end
            end
        end
        if _nZ.ParryFunction and _nZ.ParryRemote then
            break
        end
    end
    return _nZ
end
_nV.new("Apex", "Attempting to fetch game data", 5)
local _oi = _nY()
_nX.ParryFunction = _oi.ParryFunction
_nX.ParryRemote = _oi.ParryRemote
if _nX.ParryFunction and _nX.ParryRemote then
    _nV.new("Apex", "Successfully fetched game data.", 5)
else
    _nV.new("Apex", "Failed to fetch game data, please check developer console.", 5)
end
print(string.format("[Apex]:[DEBUG]\nParryFunction: %s\nParryRemote: %s", tostring(_nX.ParryFunction), tostring(_nX.ParryRemote)))
_nV.new("Apex", "Attempting to load main script.", 5)
_nW.CurrentCamera = _bV.CurrentCamera
_nW.ServerStatsItem = _bP.Network.ServerStatsItem
_nW.SwordAPI = _bN.Shared.SwordAPI
_nW.swordInstancesInstance = _bN.Shared.ReplicatedInstances.Swords
_nW.DebugFlags = require(_bN.Shared.DebugFlags)
_nW.ThreadSafeTargetingHelper = require(_bN.Shared.ThreadSafeTargetingHelper)
do
    local _oj = (getthreadidentity and getthreadidentity()) or 2
    if setthreadidentity then
        setthreadidentity(2)
    end
    _nW.swordInstances = require(_nW.swordInstancesInstance)
    if setthreadidentity then
        setthreadidentity(_oj)
    end
end
_nW.SwordController = nil
_nW.Runtime = _bV:WaitForChild("Runtime")
do
    for _ok, _ol in pairs(getconnections(_bN.Remotes.FireSwordInfo.OnClientEvent)) do
        if _ol.Function and islclosure(_ol.Function) then
            local _om = debug.getupvalues(_ol.Function)
            if #_om == 1 and type(_om[1]) == "table" then
                _nW.SwordController = _om[1]
                break
            end
        end
    end
end
local _on = {
    Player = {LocalPlayer = _bO.LocalPlayer, Character = nil, Humanoid = nil,}, Connections = {},
    Balls = _bV:WaitForChild("Balls"), Parry = {},
    Global = {
        LastInput = nil, AutoParryParried = false, Parries = 0,
        SuccessParries = 0, TornadoTime = 0, LerpRadians = 0,
        lastParryTime = 0, AutoParryCurrentAccuracy = 0,
        AutoSpamParryCurrentAccuracy = 0, AutoSpamBallSpeed = 0,
        TelekinesisActive = false, TelekinesisOwner = nil,
    },
    Config = {
        AutoParry = {Enabled = false, AntiCurveEnabled = true, AnimationFix = false},
        LobbyAutoParry = {Enabled = false, AntiCurveEnabled = true, AnimationFix = false},
        AutoSpamParry = {
            Enabled = false, Keybind = nil, DetectionMode = "Speed", AnimationFix = false,
            Spamming = false, Threshold = 3, CPS = 60, NetworkSafe = true,
            SendLimitKbps = 800, FastBallBoostMax = 18,
            FastBallSpamThreshold = 500
        },
        Tools = {
            AntiLag = false, AutoAbility = false, TelekinesisDetection = true, FOV = false,
            FOVValue = 90, OpenSelectMode = false, FakeAdminAP = false
        },
        ManualSpamParry = {
            Spamming = false, DelayMs = 10, SendsPerBurst = 8,
            SendIntervalMs = 10, NetworkSafe = true, SendLimitKbps = 800,
            UI = false, Keybind = nil, AnimationFix = false
        },
        TriggerBot = {
            Enabled = false, UI = false, Keybind = nil, AnimationFix = false,
            InfinityDetection = false
        }, BallStats = {Enabled = false}, ClientStats = {Enabled = false},
        Animation = {
            GrabParry = nil, AnimationCache = {}, AnimationDelay = 1,
            SpamAnimationParries = 0, AnimationSpammingMode = false,
        },
        ParrySettings = {
            Detections = {
                InfinityBall = {Enabled = false, Flag = false},
                DeathSlashBall = {Enabled = false, Flag = false},
                TimeHole = {Enabled = false, Flag = false},
                SlashesofFury = {Enabled = false, Flag = false, Count = 0},
                Tornado = {Enabled = false}, Phantom = {Enabled = false},
                GuardianDragon = {Enabled = false},
                Staff = {
                    Enabled = false, Kick = false, MinRank = 10,
                    GroupId = 12836673
                }
            }, SpeedDivisorMultiplier = 1.1, AutoParryAccuracy = 80,
            AutoParryAutoAccuracy = false, ParryMethod = "Blatant",
            SlashesofFuryDetectionMaxParryCount = 36,
            SlashesofFuryDetectionParryDelay = 0.03, ParryCurveDirection = "Camera",
            FastBallProtection = false, LobbyAutoParryAccuracy = 80,
            LobbySpeedDivisorMultiplier = 1.1, VisualiserParries = 0, SafeMode = true
        }
    }
}
local _oo = false
local _op = {
    VisualisersEnabled = false, VisualiserService = {}, HitEffectEnabled = false,
    HitEffectService = {BallEffects = {}}, VisualParts = {}
}
function _op.VisualiserService:ClearAll()
    for _oq, _or in pairs(_op.VisualParts) do
        if _or and _or.Parent then
            _or:Destroy()
        end
    end
    _op.VisualParts = {}
end
local _os = {
    Enabled = false,
    Targets = {
        SwordModel = {Enabled = false, ModelName = ""},
        SwordAnimation = {Enabled = false, AnimationName = ""},
        SwordFX = {Enabled = false, FXName = ""}
    },
    System = {
        SlashName = "SlashEffect", parrySuccessAllConnection = nil, parrySuccessClientConnection = nil,
        playParryFunc = nil, lastOtherParryTimestamp = 0, OriginalEquipSwordTo = nil,
        functions = {}
    }
}
local _ot = {NoRenderEnabled = false, HideServerRendering = false}
do
    local _ou = {}
    _bM.Apex = _ou
    local _ov = _bO.LocalPlayer
    local _ow = game:GetService("HttpService")
    local _ox = _bQ
    local _oy = Vector2.new
    local _oz = {
        Name = "APEX", Folder = "Apex", OldFolder = "InvisReborn", LoadstringUrl = "https://raw.githubusercontent.com/foreverspacexc-blip/INVISHUB/refs/heads/main/BladeBall_InvisHub",
        GameIdFallback = 4777817887, MainPlaceId = 13772394625,
        DefaultWindow = Vector2.new(700, 560),
        MinWindow = Vector2.new(400, 300),
        Accent = Color3.fromRGB(161, 128, 255),
        Surface = Color3.fromRGB(10, 12, 20),
        Row = Color3.fromRGB(19, 23, 35),
        Hover = Color3.fromRGB(34, 41, 58),
        Text = Color3.fromRGB(244, 246, 255),
        SubText = Color3.fromRGB(151, 161, 187),
        Good = Color3.fromRGB(110, 231, 160),
        Bad = Color3.fromRGB(255, 107, 129),
    }
    _ou.Cfg = _oz
    local function _oA(_oB, _oC, _oD, _oE, _oF)
        local _oG = _bS:Create(
            _oB, TweenInfo.new(_oC, _oE or Enum.EasingStyle.Quint, _oF or Enum.EasingDirection.Out),
            _oD
        )
        _oG:Play()
        return _oG
    end
    local function _oH(_oI)
        table.insert(_bM.Cleanups, _oI)
    end
    local function _oJ()
        return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
    end
    local function _oK(_oL)
        if type(makefolder) ~= "function" then
            return
        end
        local _oM = false
        if type(isfolder) == "function" then
            pcall(
                function()
                    _oM = isfolder(_oL)
                end
            )
        end
        if not _oM then
            pcall(makefolder, _oL)
        end
    end
    local function _oN(_oO)
        if not _oJ() then
            return nil
        end
        local _oP, _oQ = pcall(
            function()
                if isfile(_oO) then
                    return readfile(_oO)
                end
                return nil
            end
        )
        return _oP and _oQ or nil
    end
    local function _oR(_oS, _oT)
        if not _oJ() then
            return false, "file functions are unavailable"
        end
        local _oU, _oV = pcall(writefile, _oS, _oT)
        if not _oU then
            return false, tostring(_oV)
        end
        local _oW = true
        pcall(
            function()
                _oW = isfile(_oS)
            end
        )
        if not _oW then
            return false, "file was not created"
        end
        return true
    end
    local function _oX(_oY, _oZ)
        pcall(
            function()
                _nV.new(_oz.Name, _oY, _oZ or 4)
            end
        )
    end
    local function _pa()
        local _pb = _bV.CurrentCamera
        return _pb and _pb.ViewportSize or _oy(1280, 720)
    end
    local function _pc(_pd)
        return _pd.UserInputType == Enum.UserInputType.MouseButton1 or _pd.UserInputType == Enum.UserInputType.Touch
    end
    local function _pe(_pf)
        if _pf.UserInputType == Enum.UserInputType.Touch then
            return _oy(_pf.Position.X, _pf.Position.Y)
        end
        return _ox:GetMouseLocation()
    end
    local function _pg(_ph, _pi, _pj)
        local _pk = Instance.new(_ph)
        for _pl, _pm in pairs(_pi or {}) do
            _pk[_pl] = _pm
        end
        _pk.Parent = _pj
        return _pk
    end
    local function _pn(_po, _pp)
        return _pg("UICorner", {CornerRadius = UDim.new(0, _pp)}, _po)
    end
    local function _pq(_pr, _ps)
        local _pt = Instance.new("ScreenGui")
        _pt.Name = _pr
        _pt.ResetOnSpawn = false
        _pt.IgnoreGuiInset = true
        _pt.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _pt.DisplayOrder = _ps or 2147483647
        pcall(
            function()
                _pt.AutoLocalize = false
            end
        )
        pcall(_bM.ProtectGui, _pt)
        local _pu = pcall(
            function()
                _pt.Parent = _bU
            end
        )
        if not _pu or _pt.Parent == nil then
            _pt.Parent = _ov:WaitForChild("PlayerGui")
        end
        table.insert(_bM.Guis, _pt)
        return _pt
    end
    local _pv = {}
    local function _pw(_px, _py)
        local _pz = _pg(
            "UIStroke",
            {
                Color = Color3.new(1, 1, 1),
                Thickness = _py or 1.6, Transparency = 0.15,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }, _px
        )
        local _pA = _pg(
            "UIGradient",
            {
                Color = ColorSequence.new(
                    {
                        ColorSequenceKeypoint.new(0, _oz.Accent),
                        ColorSequenceKeypoint.new(
                            0.35, Color3.fromRGB(110, 205, 255)
                        ),
                        ColorSequenceKeypoint.new(
                            0.7, Color3.fromRGB(255, 140, 200)
                        ), ColorSequenceKeypoint.new(1, _oz.Accent),
                    }
                ),
            }, _pz
        )
        _pv[_pA] = true
        return _pz
    end
    _bM:Track(
        _bR.RenderStepped:Connect(
            function(_pB)
                for _pC in pairs(_pv) do
                    if _pC.Parent then
                        _pC.Rotation = (_pC.Rotation + _pB * 70) % 360
                    else
                        _pv[_pC] = nil
                    end
                end
            end
        )
    )
    local function _pD(_pE)
        local _pF = _pg("UIScale", {Scale = 0.88}, _pE)
        _oA(_pF, 0.38, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    end
    local function _pG(_pH)
        _pH.ClipsDescendants = true
        _pH.AutoButtonColor = false
        _pH:SetAttribute("Base", _pH.BackgroundColor3)
        local _pI = _pg("UIScale", {Scale = 1}, _pH)
        _pH.MouseEnter:Connect(
            function()
                _oA(
                    _pH, 0.12,
                    {
                        BackgroundColor3 = _pH:GetAttribute("Base"):Lerp(
                            Color3.new(1, 1, 1), 0.12
                        )
                    }
                )
            end
        )
        _pH.MouseLeave:Connect(
            function()
                _oA(_pH, 0.18, {BackgroundColor3 = _pH:GetAttribute("Base")})
                _oA(_pI, 0.12, {Scale = 1})
            end
        )
        _pH.InputBegan:Connect(
            function(_pJ)
                if not _pc(_pJ) then
                    return
                end
                _oA(_pI, 0.08, {Scale = 0.97})
                local _pK = _pe(_pJ) - _pH.AbsolutePosition
                local _pL = math.max(_pH.AbsoluteSize.X, _pH.AbsoluteSize.Y) * 2.4
                local _pM = _pg(
                    "Frame",
                    {
                        AnchorPoint = _oy(0.5, 0.5), Position = UDim2.fromOffset(_pK.X, _pK.Y),
                        Size = UDim2.fromOffset(0, 0),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                        BackgroundTransparency = 0.78, BorderSizePixel = 0,
                        Active = false, ZIndex = _pH.ZIndex + 1,
                    }, _pH
                )
                _pn(_pM, 999)
                _oA(
                    _pM, 0.5,
                    {Size = UDim2.fromOffset(_pL, _pL), BackgroundTransparency = 1}
                )
                task.delay(
                    0.55,
                    function()
                        _pM:Destroy()
                    end
                )
            end
        )
        _pH.InputEnded:Connect(
            function(_pN)
                if _pc(_pN) then
                    _oA(_pI, 0.12, {Scale = 1})
                end
            end
        )
    end
    local function _pO(_pP, _pQ)
        _pP:SetAttribute("Base", _pQ)
        _oA(_pP, 0.15, {BackgroundColor3 = _pQ})
    end
    local function _pR(_pS, _pT, _pU)
        _pU = _pU or {}
        local _pV = _pg(
            "TextButton",
            {
                Text = _pT, Font = Enum.Font.GothamBold, TextSize = 13,
                TextColor3 = _oz.Text, BackgroundColor3 = _pU.Color or _oz.Row,
                BorderSizePixel = 0,
                Size = _pU.Size or UDim2.new(
                    1, 0, 0, 34
                ), Position = _pU.Position or UDim2.new(),
                AnchorPoint = _pU.AnchorPoint or _oy(0, 0),
                ZIndex = _pU.ZIndex or 2,
                LayoutOrder = _pU.LayoutOrder or 0,
            }, _pS
        )
        _pn(_pV, 8)
        _pG(_pV)
        return _pV
    end
    local function _pW(_pX, _pY, _pZ)
        _pY.InputBegan:Connect(
            function(_qa)
                if not _pc(_qa) then
                    return
                end
                local _qb = _pe(_qa)
                local _qc = _pX.Position
                local _qd = false
                local _qe, _qf
                _qe = _ox.InputChanged:Connect(
                    function(_qg)
                        if _qg.UserInputType == Enum.UserInputType.MouseMovement or _qg == _qa then
                            local _qh = _pe(_qg) - _qb
                            if _qh.Magnitude > 4 then
                                _qd = true
                            end
                            if _qd then
                                _pX.Position = UDim2.new(
                                    _qc.X.Scale, _qc.X.Offset + _qh.X, _qc.Y.Scale,
                                    _qc.Y.Offset + _qh.Y
                                )
                            end
                        end
                    end
                )
                _qf = _ox.InputEnded:Connect(
                    function(_qi)
                        if _qi == _qa or (_qa.UserInputType == Enum.UserInputType.MouseButton1 and _qi.UserInputType == Enum.UserInputType.MouseButton1) then
                            _qe:Disconnect()
                            _qf:Disconnect()
                            if _qd then
                                local _qj = _pa()
                                local _qk, _ql = _pX.AbsolutePosition, _pX.AbsoluteSize
                                local _qm = math.clamp(
                                    _qk.X, -_ql.X + 40, _qj.X - 40
                                )
                                local _qn = math.clamp(_qk.Y, 0, _qj.Y - 40)
                                if _qm ~= _qk.X or _qn ~= _qk.Y then
                                    local _qo = _pX.Position
                                    _pX.Position = UDim2.new(
                                        _qo.X.Scale, _qo.X.Offset + (_qm - _qk.X), _qo.Y.Scale,
                                        _qo.Y.Offset + (_qn - _qk.Y)
                                    )
                                end
                            elseif _pZ then
                                _pZ()
                            end
                        end
                    end
                )
            end
        )
    end
    function _ou.GetDevice()
        local _qp, _qq, _qr, _qs =
            _ox.TouchEnabled, _ox.KeyboardEnabled, _ox.MouseEnabled, _ox.GamepadEnabled
        local _qt = {}
        if _qp and not (_qq and _qr) then
            _qt.Kind = "phone"
            _qt.Label = "Phone / Tablet"
            _qt.Controls = "Touch: thumbstick moves, the fly pad gives UP / DOWN"
            _qt.IconName = "smartphone"
        elseif not _qp and not _qq and not _qr and _qs then
            _qt.Kind = "controller"
            _qt.Label = "Controller"
            _qt.Controls = "Gamepad: left stick moves, fly UP / DOWN on the fly pad"
            _qt.IconName = "gauge"
        else
            _qt.Kind = "computer"
            _qt.Label = "Computer"
            _qt.Controls = "Keyboard + mouse: WASD, Space = up, Left Ctrl = down"
            _qt.IconName = "monitor"
        end
        _qt.Icon = _bM.Lucide["lucide-" .. _qt.IconName]
        _qt.Viewport = _pa()
        return _qt
    end
    function _ou.BuildDeviceSection(_qu)
        local _qv = _ou.GetDevice()
        local _qw = _qu:AddSection({Name = "Device", Icon = _qv.IconName})
        _qw:AddLabel(
            string.format("%s  |  %s  |  screen %.0f x %.0f", _qv.Label, _qv.Controls, _qv.Viewport.X, _qv.Viewport.Y),
            _qv.Label
        )
        return _qw
    end
    local _qx = {
        Hover = {}, Bound = {}, Watched = {}, Conns = {}, Shapes = {}, Enabled = _ox.MouseEnabled,
        Started = false, Hidden = false, Current = nil, Locked = nil,
    }
    _ou.Cursor = _qx
    local _qy = {
        ns = 5, ew = 5, nwse = 5, nesw = 5,
        ibeam = 3, hand = 2
    }
    local _qz = {
        ibeam = {
            {_oy(16, 7), _oy(16, 25)},
            {_oy(11, 7), _oy(21, 7)},
            {_oy(11, 25), _oy(21, 25)}
        },
        ns = {
            {_oy(16, 6), _oy(16, 26)},
            {_oy(16, 6), _oy(11, 11)},
            {_oy(16, 6), _oy(21, 11)},
            {_oy(16, 26), _oy(11, 21)},
            {_oy(16, 26), _oy(21, 21)}
        },
        ew = {
            {_oy(6, 16), _oy(26, 16)},
            {_oy(6, 16), _oy(11, 11)},
            {_oy(6, 16), _oy(11, 21)},
            {_oy(26, 16), _oy(21, 11)},
            {_oy(26, 16), _oy(21, 21)}
        },
        nwse = {
            {_oy(8, 8), _oy(24, 24)},
            {_oy(8, 8), _oy(8, 15)},
            {_oy(8, 8), _oy(15, 8)},
            {_oy(24, 24), _oy(24, 17)},
            {_oy(24, 24), _oy(17, 24)}
        },
        nesw = {
            {_oy(24, 8), _oy(8, 24)},
            {_oy(24, 8), _oy(24, 15)},
            {_oy(24, 8), _oy(17, 8)},
            {_oy(8, 24), _oy(8, 17)},
            {_oy(8, 24), _oy(15, 24)}
        },
    }
    local function _qA(_qB, _qC, _qD, _qE, _qF, _qG)
        local _qH = _qD - _qC
        local _qI = _qH.Magnitude
        if _qI < 0.5 then
            return
        end
        local _qJ = (_qC + _qD) / 2
        _pg(
            "Frame",
            {
                AnchorPoint = _oy(0.5, 0.5), Position = UDim2.fromOffset(_qJ.X, _qJ.Y),
                Size = UDim2.fromOffset(_qE, _qI + _qE),
                Rotation = math.deg(math.atan2(_qH.X, -_qH.Y)), BackgroundColor3 = _qF,
                BorderSizePixel = 0, Active = false, ZIndex = _qG,
            }, _qB
        )
    end
    function _qx.Build()
        if _qx.Gui then
            return
        end
        local _qK = _pq("ApexCursor", 2147483647)
        local _qL = _pg(
            "Frame",
            {
                Name = "Holder", BackgroundTransparency = 1,
                Size = UDim2.fromOffset(32, 32), Visible = false,
                Active = false,
            }, _qK
        )
        for _qM, _qN in pairs(_qz) do
            local _qO = _pg(
                "Frame",
                {
                    Name = _qM, BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1), Visible = false,
                    Active = false
                }, _qL
            )
            for _qP, _qQ in ipairs(_qN) do
                _qA(
                    _qO, _qQ[1], _qQ[2], 5,
                    Color3.new(0, 0, 0), 1
                )
            end
            for _qR, _qS in ipairs(_qN) do
                _qA(
                    _qO, _qS[1], _qS[2], 2.5,
                    Color3.new(1, 1, 1), 2
                )
            end
            _qx.Shapes[_qM] = {Frame = _qO, Hot = _oy(16, 16)}
        end
        local _qT = _pg(
            "Frame",
            {
                Name = "hand", BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1), Visible = false,
                Active = false
            }, _qL
        )
        local _qU = _pg(
            "Frame",
            {
                Position = UDim2.fromOffset(5, 14),
                Size = UDim2.fromOffset(19, 13),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0, Active = false, ZIndex = 1,
            }, _qT
        )
        _pn(_qU, 5)
        _pg(
            "UIStroke",
            {Color = Color3.new(0, 0, 0), Thickness = 1.5}, _qU
        )
        local _qV = _pg(
            "Frame",
            {
                Position = UDim2.fromOffset(9, 3),
                Size = UDim2.fromOffset(5, 15),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0, Active = false, ZIndex = 2,
            }, _qT
        )
        _pn(_qV, 3)
        _pg(
            "UIStroke",
            {Color = Color3.new(0, 0, 0), Thickness = 1.5}, _qV
        )
        _qx.Shapes.hand = {Frame = _qT, Hot = _oy(11, 3)}
        _qx.Gui, _qx.Holder = _qK, _qL
    end
    local function _qW(_qX)
        local _qY = _qX
        while _qY and _qY ~= game do
            if _qY:IsA("GuiObject") then
                if not _qY.Visible then
                    return false
                end
            elseif _qY:IsA("ScreenGui") then
                return _qY.Enabled
            end
            _qY = _qY.Parent
        end
        return _qX.Parent ~= nil
    end
    local function _qZ()
        if _qx.Locked then
            return _qx.Locked
        end
        local _ra, _rb = nil, 0
        for _rc, _rd in pairs(_qx.Hover) do
            if _qW(_rc) then
                local _re = _qy[_rd] or 1
                if _re > _rb then
                    _ra, _rb = _rd, _re
                end
            else
                _qx.Hover[_rc] = nil
            end
        end
        return _ra
    end
    local function _rf(_rg)
        if _rg == _qx.Current then
            return
        end
        _qx.Current = _rg
        for _rh, _ri in pairs(_qx.Shapes) do
            _ri.Frame.Visible = (_rh == _rg)
        end
        if _rg then
            if not _qx.Hidden then
                _qx.Hidden = true
                _qx.SavedIcon = _ox.MouseIconEnabled
                _ox.MouseIconEnabled = false
            end
            _qx.Holder.Visible = true
        else
            _qx.Holder.Visible = false
            if _qx.Hidden then
                _qx.Hidden = false
                _ox.MouseIconEnabled = (_qx.SavedIcon ~= false)
            end
        end
    end
    function _qx.Bind(_rj, _rk)
        if _qx.Bound[_rj] then
            return
        end
        _qx.Bound[_rj] = true
        local _rl = _rj.MouseEnter:Connect(
            function()
                _qx.Hover[_rj] = _rk
            end
        )
        local _rm = _rj.MouseLeave:Connect(
            function()
                _qx.Hover[_rj] = nil
            end
        )
        local _rn
        _rn = _rj.Destroying:Connect(
            function()
                _qx.Hover[_rj] = nil
                _qx.Bound[_rj] = nil
                _rl:Disconnect()
                _rm:Disconnect()
                _rn:Disconnect()
            end
        )
        table.insert(_qx.Conns, _rl)
        table.insert(_qx.Conns, _rm)
    end
    local function _ro(_rp)
        if not _rp.Parent or _rp:GetAttribute("ApexNoCursor") then
            return
        end
        if _rp:IsA("TextBox") then
            _qx.Bind(_rp, "ibeam")
        elseif _rp:IsA("TextButton") or _rp:IsA("ImageButton") then
            _qx.Bind(_rp, "hand")
        end
    end
    function _qx.Watch(_rq)
        if not _qx.Started or _qx.Watched[_rq] then
            return
        end
        _qx.Watched[_rq] = true
        for _rr, _rs in ipairs(_rq:GetDescendants()) do
            _ro(_rs)
        end
        table.insert(
            _qx.Conns,
            _rq.DescendantAdded:Connect(
                function(_rt)
                    task.defer(_ro, _rt)
                end
            )
        )
    end
    function _qx.Start()
        if _qx.Started or not _qx.Enabled then
            return
        end
        _qx.Build()
        _qx.Started = true
        _qx.Conn = _bR.RenderStepped:Connect(
            function()
                local _ru = _qZ()
                _rf(_ru)
                if _ru then
                    local _rv = _ox:GetMouseLocation()
                    local _rw = _qx.Shapes[_ru].Hot
                    _qx.Holder.Position = UDim2.fromOffset(_rv.X - _rw.X, _rv.Y - _rw.Y)
                end
            end
        )
        _bM:Track(_qx.Conn)
        _oH(
            function()
                _qx.Stop()
            end
        )
    end
    function _qx.Stop()
        if _qx.Conn then
            _qx.Conn:Disconnect()
            _qx.Conn = nil
        end
        for _rx, _ry in ipairs(_qx.Conns) do
            pcall(
                function()
                    _ry:Disconnect()
                end
            )
        end
        table.clear(_qx.Conns)
        table.clear(_qx.Hover)
        table.clear(_qx.Bound)
        table.clear(_qx.Watched)
        _qx.Locked = nil
        if _qx.Holder then
            _rf(nil)
        end
        if _qx.Gui then
            _qx.Gui:Destroy()
            _qx.Gui, _qx.Holder = nil, nil
            table.clear(_qx.Shapes)
        end
        _qx.Started = false
        _qx.Current = nil
    end
    function _qx.SetEnabled(_rz)
        _qx.Enabled = _rz and _ox.MouseEnabled or false
        if _qx.Enabled then
            _qx.Start()
            local _rA = _ou.GetXexroGui()
            if _rA then
                _qx.Watch(_rA)
            end
            for _rB, _rC in ipairs({_ou.ConfigGui, _ou.FlyPadGui, _ou.OrbGui}) do
                if _rC and _rC.Parent then
                    _qx.Watch(_rC)
                end
            end
        else
            _qx.Stop()
        end
    end
    local _rD, _rE, _rF = 12, 16, 6
    local _rG = {
        {
            name = "E", dx = 1, dy = 0, kind = "ew",
            anchor = _oy(1, 0),
            pos = UDim2.new(1, 0, 0, _rD),
            size = UDim2.new(0, _rF, 1, -(_rD + _rE))
        },
        {
            name = "W", dx = -1, dy = 0, kind = "ew",
            anchor = _oy(0, 0),
            pos = UDim2.new(0, 0, 0, _rD),
            size = UDim2.new(0, _rF, 1, -(_rD + _rE))
        },
        {
            name = "N", dx = 0, dy = -1, kind = "ns",
            anchor = _oy(0, 0),
            pos = UDim2.new(0, _rD, 0, 0),
            size = UDim2.new(1, -(2 * _rD), 0, 4)
        },
        {
            name = "S", dx = 0, dy = 1, kind = "ns",
            anchor = _oy(0, 1),
            pos = UDim2.new(0, _rE, 1, 0),
            size = UDim2.new(1, -(2 * _rE), 0, _rF)
        },
        {
            name = "NE", dx = 1, dy = -1, kind = "nesw",
            anchor = _oy(1, 0),
            pos = UDim2.new(1, 0, 0, 0),
            size = UDim2.fromOffset(_rD, _rD)
        },
        {
            name = "NW", dx = -1, dy = -1, kind = "nwse",
            anchor = _oy(0, 0),
            pos = UDim2.new(0, 0, 0, 0),
            size = UDim2.fromOffset(_rD, _rD)
        },
        {
            name = "SE", dx = 1, dy = 1, kind = "nwse",
            anchor = _oy(1, 1),
            pos = UDim2.new(1, 0, 1, 0),
            size = UDim2.fromOffset(_rE, _rE)
        },
        {
            name = "SW", dx = -1, dy = 1, kind = "nesw",
            anchor = _oy(0, 1),
            pos = UDim2.new(0, 0, 1, 0),
            size = UDim2.fromOffset(_rE, _rE)
        },
    }
    function _ou.MakeResizable(_rH, _rI)
        _rI = _rI or {}
        local _rJ = _rI.MinSize or _oz.MinWindow
        local _rK, _rL, _rM = {}, {}, {}
        local _rN = nil
        for _rO, _rP in ipairs(_rH:GetChildren()) do
            if _rP:IsA("UIAspectRatioConstraint") then
                table.insert(_rM, {obj = _rP, prop = "Enabled", old = _rP.Enabled})
                _rP.Enabled = false
            elseif _rP:IsA("UISizeConstraint") then
                table.insert(_rM, {obj = _rP, prop = "MinSize", old = _rP.MinSize})
                table.insert(_rM, {obj = _rP, prop = "MaxSize", old = _rP.MaxSize})
                _rP.MinSize = _rJ
                _rP.MaxSize = _oy(100000, 100000)
            end
        end
        local function _rQ(_rR)
            local _rS = _rN
            if not _rS then
                return
            end
            local _rT = _rR - _rS.start
            local _rU = _pa()
            local _rV = (_rI.MaxSize and _rI.MaxSize.X) or (_rU.X - 8)
            local _rW = (_rI.MaxSize and _rI.MaxSize.Y) or (_rU.Y - 8)
            local _rX = math.clamp(_rS.absSize.X + _rT.X * _rS.def.dx, _rJ.X, math.max(_rJ.X, _rV))
            local _rY = math.clamp(_rS.absSize.Y + _rT.Y * _rS.def.dy, _rJ.Y, math.max(_rJ.Y, _rW))
            local _rZ, _sa = _rX - _rS.absSize.X, _rY - _rS.absSize.Y
            local _sb, _sc = _rH.AnchorPoint.X, _rH.AnchorPoint.Y
            local _sd = _rS.def.dx == 1 and _sb * _rZ or (_rS.def.dx == -1 and (_sb - 1) * _rZ or 0)
            local _se = _rS.def.dy == 1 and _sc * _sa or (_rS.def.dy == -1 and (_sc - 1) * _sa or 0)
            _rH.Size = UDim2.fromOffset(_rX / _rS.sfx, _rY / _rS.sfy)
            _rH.Position = UDim2.new(
                _rS.pos.X.Scale, _rS.pos.X.Offset + _sd / _rS.sfx, _rS.pos.Y.Scale,
                _rS.pos.Y.Offset + _se / _rS.sfy
            )
        end
        local function _sf(_sg, _sh, _si)
            local _sj = _rH.AbsoluteSize
            local _sk = _rH.Size
            local _sl = (_sk.X.Scale == 0 and _sk.X.Offset > 0) and _sj.X / _sk.X.Offset or 1
            local _sm = (_sk.Y.Scale == 0 and _sk.Y.Offset > 0) and _sj.Y / _sk.Y.Offset or 1
            if _sl <= 0 then
                _sl = 1
            end
            if _sm <= 0 then
                _sm = 1
            end
            _rN = {
                handle = _sh, def = _sg, input = _si, start = _pe(_si), absSize = _sj,
                pos = _rH.Position, sfx = _sl, sfy = _sm
            }
            _qx.Locked = _sg.kind
            _oA(_sh, 0.08, {BackgroundTransparency = 0.3})
            local _sn, _so
            _sn = _ox.InputChanged:Connect(
                function(_sp)
                    if _rN and (_sp.UserInputType == Enum.UserInputType.MouseMovement or _sp == _rN.input) then
                        _rQ(_pe(_sp))
                    end
                end
            )
            _so = _ox.InputEnded:Connect(
                function(_sq)
                    if _rN and (_sq == _rN.input or (_rN.input.UserInputType == Enum.UserInputType.MouseButton1 and _sq.UserInputType == Enum.UserInputType.MouseButton1)) then
                        _sn:Disconnect()
                        _so:Disconnect()
                        local _sr = _rN.handle
                        _rN = nil
                        _qx.Locked = nil
                        _oA(_sr, 0.2, {BackgroundTransparency = 1})
                        if _rI.OnResizeEnd then
                            pcall(_rI.OnResizeEnd, _rH.AbsoluteSize)
                        end
                    end
                end
            )
        end
        for _ss, _st in ipairs(_rG) do
            local _su = _pg(
                "TextButton",
                {
                    Name = "ApexResize" .. _st.name, Text = "", AutoButtonColor = false,
                    BackgroundColor3 = _oz.Accent, BackgroundTransparency = 1,
                    BorderSizePixel = 0, AnchorPoint = _st.anchor, Position = _st.pos,
                    Size = _st.size, ZIndex = 1000, Active = true,
                }, nil
            )
            _su:SetAttribute("ApexNoCursor", true)
            _su.Parent = _rH
            _qx.Bind(_su, _st.kind)
            table.insert(_rK, _su)
            table.insert(
                _rL,
                _su.MouseEnter:Connect(
                    function()
                        _oA(_su, 0.12, {BackgroundTransparency = 0.55})
                    end
                )
            )
            table.insert(
                _rL,
                _su.MouseLeave:Connect(
                    function()
                        if not (_rN and _rN.handle == _su) then
                            _oA(_su, 0.18, {BackgroundTransparency = 1})
                        end
                    end
                )
            )
            table.insert(
                _rL,
                _su.InputBegan:Connect(
                    function(_sv)
                        if _pc(_sv) and not _rN then
                            _sf(_st, _su, _sv)
                        end
                    end
                )
            )
        end
        local _sw = _pg(
            "Frame",
            {
                Name = "ApexGrip", BackgroundTransparency = 1,
                AnchorPoint = _oy(1, 1),
                Position = UDim2.new(1, -3, 1, -3),
                Size = UDim2.fromOffset(12, 12), Active = false,
                ZIndex = 999,
            }, nil
        )
        _sw:SetAttribute("ApexNoCursor", true)
        for _sx, _sy in ipairs(
            {
                _oy(10, 10), _oy(5, 10),
                _oy(10, 5)
            }
        ) do
            local _sz = _pg(
                "Frame",
                {
                    Position = UDim2.fromOffset(_sy.X - 1, _sy.Y - 1),
                    Size = UDim2.fromOffset(2, 2),
                    BackgroundColor3 = _oz.SubText, BackgroundTransparency = 0.35,
                    BorderSizePixel = 0, Active = false, ZIndex = 999,
                }, _sw
            )
            _pn(_sz, 1)
        end
        _sw.Parent = _rH
        local function _sA()
            local _sB = _pa()
            local _sC = _rH.AbsoluteSize
            local _sD = _rH.Size
            local _sE = (_sD.X.Scale == 0 and _sD.X.Offset > 0) and _sC.X / _sD.X.Offset or 1
            local _sF = (_sD.Y.Scale == 0 and _sD.Y.Offset > 0) and _sC.Y / _sD.Y.Offset or 1
            local _sG, _sH =
                math.min(_sC.X, _sB.X - 8), math.min(_sC.Y, _sB.Y - 8)
            if _sG ~= _sC.X or _sH ~= _sC.Y then
                _rH.Size = UDim2.fromOffset(_sG / math.max(_sE, 0.01), _sH / math.max(_sF, 0.01))
            end
        end
        local _sI = _bV.CurrentCamera
        if _sI then
            table.insert(_rL, _sI:GetPropertyChangedSignal("ViewportSize"):Connect(_sA))
        end
        local _sJ = {}
        function _sJ.Destroy()
            for _sK, _sL in ipairs(_rL) do
                pcall(
                    function()
                        _sL:Disconnect()
                    end
                )
            end
            for _sM, _sN in ipairs(_rK) do
                pcall(
                    function()
                        _sN:Destroy()
                    end
                )
            end
            pcall(
                function()
                    _sw:Destroy()
                end
            )
            for _sO, _sP in ipairs(_rM) do
                pcall(
                    function()
                        _sP.obj[_sP.prop] = _sP.old
                    end
                )
            end
            _qx.Locked = nil
        end
        _sJ.Fit = _sA
        return _sJ
    end
    function _ou.GetXexroGui()
        if _ou.XexroGui and _ou.XexroGui.Parent then
            return _ou.XexroGui
        end
        local _sQ = _ov:FindFirstChildOfClass("PlayerGui")
        for _sR, _sS in ipairs({_bU, _sQ}) do
            if _sS then
                local _sT = _sS:FindFirstChild("XexroUI", true)
                if _sT and _sT:IsA("ScreenGui") then
                    _ou.XexroGui = _sT
                    return _sT
                end
            end
        end
        return nil
    end
    function _ou.ToggleWindow()
        local _sU = _ou.GetXexroGui()
        if _sU then
            _sU.Enabled = not _sU.Enabled
        else
            _oX("Window not found (native UI uses its own key).", 3)
        end
    end
    local function _sV()
        return _oz.Folder .. "/window_" .. _ou.GetDevice().Kind .. ".txt"
    end
    local function _sW(_sX, _sY)
        local _sZ, _ta
        for _tb, _tc in ipairs(_sX:GetDescendants()) do
            if _tc:IsA("Frame") or _tc:IsA("CanvasGroup") then
                local _td = _tc.Size
                if _td.X.Scale == 0 and _td.Y.Scale == 0 and math.abs(
                    _td.X.Offset - _sY.X
                ) < 1 and math.abs(_td.Y.Offset - _sY.Y) < 1 then
                    local _te, _tf = 0, _tc
                    while _tf and _tf ~= _sX do
                        _te += 1
                        _tf = _tf.Parent
                    end
                    if not _ta or _te < _ta then
                        _sZ, _ta = _tc, _te
                    end
                end
            end
        end
        if _sZ then
            return _sZ, "exact"
        end
        local _tg
        for _th, _ti in ipairs(_sX:GetDescendants()) do
            if _ti:IsA("Frame") or _ti:IsA("CanvasGroup") then
                local _tj = _ti.AbsoluteSize
                local _tk = math.abs(_tj.X - _sY.X) + math.abs(_tj.Y - _sY.Y)
                if _tk < (_sY.X + _sY.Y) * 0.2 and (not _tg or _tk < _tg) then
                    _sZ, _tg = _ti, _tk
                end
            end
        end
        return _sZ, _sZ and "approximate" or nil
    end
    local function _tl(_tm)
        local _tn = {}
        for _to, _tp in ipairs(_tm:GetDescendants()) do
            if _tp:IsA("GuiObject") and not _tp:GetAttribute("ApexNoCursor") then
                _tn[_tp] = _tp.AbsoluteSize
            end
        end
        return _tn
    end
    function _ou.SaveWindowSize(_tq)
        _oK(_oz.Folder)
        local _tr = _tq.AbsoluteSize
        _oR(_sV(), string.format("%d,%d", _tr.X, _tr.Y))
    end
    function _ou.ResetWindowSize()
        local _ts = _ou.MainFrame
        if not _ts or not _ts.Parent then
            _oX("Window frame not attached.", 3)
            return
        end
        local _tt = _pa()
        local _tu = math.min(_oz.DefaultWindow.X, _tt.X - 24)
        local _tv = math.min(_oz.DefaultWindow.Y, _tt.Y - 24)
        _oA(_ts, 0.25, {Size = UDim2.fromOffset(_tu, _tv)})
        task.delay(
            0.3,
            function()
                _ou.SaveWindowSize(_ts)
            end
        )
        _oX("Window size reset.", 3)
    end
    function _ou.AttachWindow()
        task.spawn(
            function()
                _qx.Start()
                local _tw
                for _tx = 1, 100 do
                    _tw = _ou.GetXexroGui()
                    if _tw then
                        break
                    end
                    task.wait(0.1)
                end
                if not _tw then
                    return
                end
                _qx.Watch(_tw)
                local _ty, _tz = _sW(_tw, _oz.DefaultWindow)
                if not _ty then
                    warn("[Apex] main window frame not found; resize is unavailable")
                    _oX("Resize unavailable: window frame not found.", 5)
                    return
                end
                local _tA, _tB = _ty.AbsoluteSize, 0
                for _tC = 1, 60 do
                    task.wait(0.1)
                    local _tD = _ty.AbsoluteSize
                    if (_tD - _tA).Magnitude < 0.5 then
                        _tB += 1
                        if _tB >= 4 then
                            break
                        end
                    else
                        _tB = 0
                    end
                    _tA = _tD
                end
                local _tE = _tl(_ty)
                local _tF = _ty.Size
                _ty.Size = _tF + UDim2.fromOffset(48, 32)
                _bR.RenderStepped:Wait()
                _bR.RenderStepped:Wait()
                local _tG = 0
                for _tH, _tI in pairs(_tE) do
                    if _tH.Parent and (_tH.AbsoluteSize - _tI).Magnitude > 1 then
                        _tG += 1
                    end
                end
                _ty.Size = _tF
                _bR.RenderStepped:Wait()
                if _tG < 4 then
                    warn(string.format("[Apex] reflow probe failed (%d children followed, frame match: %s); resize disabled", _tG, tostring(_tz)))
                    _oX("Resize unavailable: this UI skin does not reflow.", 6)
                    return
                end
                _ou.MainFrame = _ty
                local _tJ = _oN(_sV())
                local _tK, _tL = tostring(_tJ or ""):match("^(%d+),(%d+)$")
                local _tM = _pa()
                local _tN = tonumber(_tK) or math.min(_oz.DefaultWindow.X, _tM.X - 24)
                local _tO = tonumber(_tL) or math.min(_oz.DefaultWindow.Y, _tM.Y - 24)
                _tN = math.clamp(
                    _tN, _oz.MinWindow.X, math.max(_oz.MinWindow.X, _tM.X - 8)
                )
                _tO = math.clamp(
                    _tO, _oz.MinWindow.Y, math.max(_oz.MinWindow.Y, _tM.Y - 8)
                )
                _ty.Size = UDim2.fromOffset(_tN, _tO)
                _ou.Resizer = _ou.MakeResizable(
                    _ty,
                    {
                        MinSize = _oz.MinWindow,
                        OnResizeEnd = function()
                            _ou.SaveWindowSize(_ty)
                        end,
                    }
                )
                _oH(
                    function()
                        if _ou.Resizer then
                            _ou.Resizer.Destroy()
                            _ou.Resizer = nil
                        end
                    end
                )
            end
        )
    end
    function _ou.BuildOrb()
        if _ou.OrbGui then
            return
        end
        local _tP = _ou.GetDevice()
        local _tQ = _pq("ApexOrb", 2147483646)
        _ou.OrbGui = _tQ
        local _tR = _pg(
            "ImageButton",
            {
                Name = "Orb", AutoButtonColor = false, Image = "",
                BackgroundColor3 = _oz.Surface, BorderSizePixel = 0,
                Size = UDim2.fromOffset(48, 48),
                Position = UDim2.new(0, 14, 0.5, -24),
                Visible = _tP.Kind ~= "computer",
            }, _tQ
        )
        _pn(_tR, 24)
        _pw(_tR)
        local _tS = _pg("UIScale", {Scale = 1}, _tR)
        _pg(
            "ImageLabel",
            {
                BackgroundTransparency = 1, AnchorPoint = _oy(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(24, 24), Image = _tP.Icon or "",
                ImageColor3 = _oz.Accent, Active = false,
            }, _tR
        )
        _pW(
            _tR, _tR,
            function()
                _ou.ToggleWindow()
            end
        )
        _ou.Orb = _tR
        task.spawn(
            function()
                while _tR.Parent do
                    _oA(_tS, 1.2, {Scale = 1.07}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                    task.wait(1.2)
                    if not _tR.Parent then
                        break
                    end
                    _oA(
                        _tS, 1.2, {Scale = 1}, Enum.EasingStyle.Sine,
                        Enum.EasingDirection.InOut
                    )
                    task.wait(1.2)
                end
            end
        )
        _qx.Watch(_tQ)
    end
    function _ou.SetOrbVisible(_tT)
        if _ou.Orb then
            _ou.Orb.Visible = _tT and true or false
        end
    end
    local function _tU(_tV)
        local _tW = tostring(_tV or ""):gsub("[%c\\/:%*%?\"<>|]", ""):gsub("^%s+", ""):gsub(
            "%s+$", ""
        )
        return _tW:sub(1, 48)
    end
    _ou.CleanSetName = _tU
    function _ou.OpenConfigManager()
        local _tX = _bM.SaveManager
        if _ou.ConfigGui and _ou.ConfigGui.Parent then
            _ou.ConfigGui.Enabled = true
            if _ou.RefreshConfigList then
                _ou.RefreshConfigList()
            end
            return
        end
        local _tY = _pq("ApexConfig", 2147483645)
        _ou.ConfigGui = _tY
        local _tZ = _pa()
        local _ua = _pg(
            "Frame",
            {
                Name = "Window", AnchorPoint = _oy(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(
                    math.min(440, _tZ.X - 24),
                    math.min(470, _tZ.Y - 24)
                ), BackgroundColor3 = _oz.Surface, BorderSizePixel = 0, Active = true,
            }, _tY
        )
        _pn(_ua, 12)
        _pw(_ua)
        _pD(_ua)
        local _ub = _pg(
            "TextButton",
            {
                Name = "Bar", Text = "", AutoButtonColor = false,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -48, 0, 44),
            }, _ua
        )
        _pg(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(14, 12),
                Size = UDim2.fromOffset(20, 20),
                Image = _bM.Lucide["lucide-save"] or "", ImageColor3 = _oz.Accent, Active = false,
            }, _ub
        )
        _pg(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(42, 0),
                Size = UDim2.new(1, -42, 1, 0),
                Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = _oz.Text,
                TextXAlignment = Enum.TextXAlignment.Left, Text = "APEX  /  CONFIG MANAGER", Active = false,
            }, _ub
        )
        _pW(_ua, _ub)
        local _uc = _pR(
            _ua, "X",
            {
                Size = UDim2.fromOffset(32, 32),
                Position = UDim2.new(1, -40, 0, 6),
                Color = _oz.Row
            }
        )
        _uc.Activated:Connect(
            function()
                _tY.Enabled = false
            end
        )
        local _ud = _pg(
            "Frame",
            {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(14, 52),
                Size = UDim2.new(1, -28, 1, -64)
            }, _ua
        )
        local _ue = _pg(
            "TextBox",
            {
                Name = "SetName", PlaceholderText = "set name (any language)", Text = "",
                ClearTextOnFocus = false, Font = Enum.Font.Gotham, TextSize = 14,
                TextColor3 = _oz.Text, PlaceholderColor3 = _oz.SubText, BackgroundColor3 = _oz.Row,
                BorderSizePixel = 0,
                Size = UDim2.new(1, -128, 0, 36),
                TextXAlignment = Enum.TextXAlignment.Left,
            }, _ud
        )
        _pn(_ue, 8)
        _pg(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            }, _ue
        )
        local _uf = _pR(
            _ud, "Save new",
            {
                Size = UDim2.fromOffset(120, 36),
                Position = UDim2.new(1, 0, 0, 0),
                AnchorPoint = _oy(1, 0), Color = _oz.Accent
            }
        )
        _pg(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(0, 44),
                Size = UDim2.new(1, 0, 0, 20),
                Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = _oz.SubText,
                TextXAlignment = Enum.TextXAlignment.Left,
                Text = "Saved sets (manual saves, folder " .. _oz.Folder .. "/sets). Tap a set to select it.",
            }, _ud
        )
        local _ug = _pg(
            "ScrollingFrame",
            {
                Name = "List", Position = UDim2.fromOffset(0, 68),
                Size = UDim2.new(
                    1, 0, 1, -188
                ), BackgroundColor3 = _oz.Row, BackgroundTransparency = 0.35,
                BorderSizePixel = 0, ScrollBarThickness = 4,
                CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
            }, _ud
        )
        _pn(_ug, 8)
        _pg(
            "UIListLayout",
            {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder},
            _ug
        )
        _pg(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, 4),
                PaddingBottom = UDim.new(0, 4),
                PaddingLeft = UDim.new(0, 4),
                PaddingRight = UDim.new(0, 8)
            }, _ug
        )
        local _uh = _pg(
            "Frame",
            {
                BackgroundTransparency = 1,
                AnchorPoint = _oy(0, 1),
                Position = UDim2.new(0, 0, 1, -78),
                Size = UDim2.new(1, 0, 0, 36),
            }, _ud
        )
        _pg(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, 8),
                SortOrder = Enum.SortOrder.LayoutOrder
            }, _uh
        )
        local _ui = _pR(
            _uh, "Load",
            {
                Size = UDim2.new(0.25, -6, 1, 0),
                Color = _oz.Accent, LayoutOrder = 1
            }
        )
        local _uj = _pR(
            _uh, "Overwrite",
            {
                Size = UDim2.new(0.25, -6, 1, 0),
                LayoutOrder = 2
            }
        )
        local _uk = _pR(
            _uh, "Delete",
            {
                Size = UDim2.new(0.25, -6, 1, 0),
                LayoutOrder = 3
            }
        )
        local _ul = _pR(
            _uh, "Refresh",
            {Size = UDim2.new(0.25, -6, 1, 0), LayoutOrder = 4}
        )
        local _um = _pg(
            "Frame",
            {
                BackgroundColor3 = _oz.Row, BorderSizePixel = 0,
                AnchorPoint = _oy(0, 1),
                Position = UDim2.new(0, 0, 1, -24),
                Size = UDim2.new(1, 0, 0, 44),
            }, _ud
        )
        _pn(_um, 8)
        _pg(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(10, 0),
                Size = UDim2.new(1, -110, 1, 0),
                Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = _oz.Text,
                TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
                Text = "Auto Save keeps its own slot (" .. _oz.Folder .. "/auto.json). It never touches your named sets.",
            }, _um
        )
        local _un = _pR(
            _um, "OFF",
            {
                Size = UDim2.fromOffset(86, 30),
                Position = UDim2.new(1, -8, 0.5, 0),
                AnchorPoint = _oy(1, 0.5), Color = _oz.Hover
            }
        )
        local _uo = _pg(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                AnchorPoint = _oy(0, 1),
                Position = UDim2.new(0, 0, 1, 0),
                Size = UDim2.new(1, 0, 0, 20),
                Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = _oz.SubText,
                TextXAlignment = Enum.TextXAlignment.Left, Text = "Ready.",
            }, _ud
        )
        local _up = nil
        local function _uq(_ur, _us)
            _uo.Text = _ur
            _uo.TextColor3 = _us == nil and _oz.SubText or (_us and _oz.Good or _oz.Bad)
        end
        local function _ut()
            _un.Text = _tX.Auto and "ON" or "OFF"
            _pO(_un, _tX.Auto and _oz.Good or _oz.Hover)
            _un.TextColor3 = _tX.Auto and Color3.fromRGB(8, 20, 14) or _oz.Text
        end
        local function _uu()
            for _uv, _uw in ipairs(_ug:GetChildren()) do
                if _uw:IsA("GuiObject") then
                    _uw:Destroy()
                end
            end
            local _ux = _tX:ListSets()
            if #_ux == 0 then
                _pg(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(
                            1, 0, 0, 40
                        ), Font = Enum.Font.Gotham, TextSize = 13,
                        TextColor3 = _oz.SubText, Text = "No saved sets yet.",
                    }, _ug
                )
                _up = nil
            end
            local _uy = false
            for _uz, _uA in ipairs(_ux) do
                if _uA == _up then
                    _uy = true
                end
                local _uB = _pR(
                    _ug, _uA,
                    {
                        Size = UDim2.new(
                            1, 0, 0, 34
                        ), LayoutOrder = _uz, Color = (_uA == _up) and _oz.Accent or _oz.Row
                    }
                )
                _uB.TextXAlignment = Enum.TextXAlignment.Left
                _pg("UIPadding", {PaddingLeft = UDim.new(0, 12)}, _uB)
                _uB.Activated:Connect(
                    function()
                        _up = _uA
                        _uq("Selected: " .. _uA)
                        _uu()
                    end
                )
            end
            if _up and not _uy then
                _up = nil
            end
            _qx.Watch(_tY)
        end
        _ou.RefreshConfigList = _uu
        local function _uC(_uD, _uE, _uF)
            local _uG = false
            _uD.Activated:Connect(
                function()
                    if not _uG then
                        _uG = true
                        _uD.Text = "Confirm?"
                        task.delay(
                            3,
                            function()
                                if _uG then
                                    _uG = false
                                    _uD.Text = _uE
                                end
                            end
                        )
                        return
                    end
                    _uG = false
                    _uD.Text = _uE
                    _uF()
                end
            )
        end
        _uf.Activated:Connect(
            function()
                local _uH = _tU(_ue.Text)
                if _uH == "" then
                    _uq("Type a name first.", false)
                    return
                end
                if _tX:Exists(_uH) then
                    _uq("'" .. _uH .. "' already exists. Select it and press Overwrite.", false)
                    return
                end
                local _uI, _uJ, _uK = _tX:SaveSet(_uH)
                if _uI then
                    _up = _uJ
                    _ue.Text = ""
                    _uq("Saved set '" .. _uJ .. "'.", true)
                    _uu()
                else
                    _uq("Could not save: " .. tostring(_uK), false)
                end
            end
        )
        _ui.Activated:Connect(
            function()
                if not _up then
                    _uq("Select a set first.", false)
                    return
                end
                local _uL = _tX:LoadSet(_up)
                if _uL then
                    _uq(string.format("Loaded '%s' (%d settings applied).", _up, _uL), true)
                    _ut()
                else
                    _uq("Could not read '" .. _up .. "'.", false)
                end
            end
        )
        _uC(
            _uj, "Overwrite",
            function()
                if not _up then
                    _uq("Select a set first.", false)
                    return
                end
                local _uM, _uN, _uO = _tX:SaveSet(_up)
                _uq(_uM and ("Overwrote '" .. _uN .. "'.") or ("Could not save: " .. tostring(_uO)), _uM)
            end
        )
        _uC(
            _uk, "Delete",
            function()
                if not _up then
                    _uq("Select a set first.", false)
                    return
                end
                local _uP = _tX:DeleteSet(_up)
                _uq(_uP and ("Deleted '" .. _up .. "'.") or "Could not delete (executor has no delfile?).", _uP)
                if _uP then
                    _up = nil
                    _uu()
                end
            end
        )
        _ul.Activated:Connect(
            function()
                _uu()
                _uq("List refreshed.")
            end
        )
        _un.Activated:Connect(
            function()
                local _uQ, _uR = _tX:SetAuto(not _tX.Auto)
                if _uQ then
                    _uq(_tX.Auto and "Auto Save ON (separate slot)." or "Auto Save OFF.", true)
                else
                    _uq("Auto Save unavailable: " .. tostring(_uR), false)
                end
                if _tX.AutoToggle and type(_tX.AutoToggle.SetValue) == "function" then
                    _ou.SyncAuto = true
                    pcall(_tX.AutoToggle.SetValue, _tX.AutoToggle, _tX.Auto)
                    _ou.SyncAuto = false
                end
                _ut()
            end
        )
        local _uS = _ou.MakeResizable(_ua, {MinSize = _oy(340, 380)})
        _oH(
            function()
                _uS.Destroy()
            end
        )
        _ut()
        _uu()
        _qx.Watch(_tY)
    end
    function _ou.MigrateOldSaves()
        if not _oJ() or type(listfiles) ~= "function" then
            return
        end
        pcall(
            function()
                local _uT = _oz.OldFolder .. "/sets"
                if type(isfolder) == "function" and not isfolder(_uT) then
                    return
                end
                _oK(_oz.Folder)
                _oK(_oz.Folder .. "/sets")
                local _uU = 0
                for _uV, _uW in ipairs(listfiles(_uT)) do
                    local _uX = tostring(_uW):match("([^/\\]+)%.json$")
                    if _uX then
                        local _uY = _oz.Folder .. "/sets/" .. _uX .. ".json"
                        if not isfile(_uY) then
                            local _uZ = readfile(_uW)
                            if _oR(_uY, _uZ) then
                                _uU += 1
                            end
                        end
                    end
                end
                for _va, _vb in ipairs({"auto.json", "auto_enabled.txt", "unlockall.json"}) do
                    local _vc, _vd =
                        _oz.OldFolder .. "/" .. _vb, _oz.Folder .. "/" .. _vb
                    if isfile(_vc) and not isfile(_vd) then
                        _oR(_vd, readfile(_vc))
                    end
                end
                if _uU > 0 then
                    _oX(string.format("Imported %d saved set(s) from the old folder.", _uU), 5)
                end
            end
        )
    end
    local _ve = {
        Speed = {Enabled = false, Value = 50},
        Jump = {Enabled = false, Value = 100},
        Fly = {
            Enabled = false, Speed = 80, Key = Enum.KeyCode.G, Up = false, Down = false,
            PadEnabled = _ox.TouchEnabled and not _ox.MouseEnabled
        }, OrigSpeed = setmetatable({}, {__mode = "k"}),
        OrigJump = setmetatable({}, {__mode = "k"}), Syncing = false,
    }
    _ou.Move = _ve
    local function _vf()
        local _vg = _ov.Character
        if not _vg then
            return nil
        end
        local _vh = _vg:FindFirstChildOfClass("Humanoid")
        local _vi = _vg:FindFirstChild("HumanoidRootPart")
        if not _vh or not _vi or _vh.Health <= 0 then
            return nil
        end
        return _vg, _vh, _vi
    end
    local _vj = nil
    local function _vk()
        if _vj == nil then
            _vj = false
            pcall(
                function()
                    local _vl = require(
                        _ov:WaitForChild("PlayerScripts", 3):WaitForChild(
                            "PlayerModule", 3
                        )
                    )
                    _vj = _vl:GetControls()
                end
            )
        end
        if _vj then
            local _vm, _vn = pcall(
                function()
                    return _vj:GetMoveVector()
                end
            )
            if _vm and typeof(_vn) == "Vector3" then
                return _vn
            end
        end
        return nil
    end
    local _vo, _vp
    local function _vq()
        if _vo then
            _vo:Destroy()
            _vo = nil
        end
        if _vp then
            _vp:Destroy()
            _vp = nil
        end
        local _vr, _vs = _vf()
        if _vs then
            pcall(
                function()
                    _vs.PlatformStand = false
                end
            )
        end
    end
    local function _vt(_vu, _vv)
        _vq()
        _vo = Instance.new("BodyVelocity")
        _vo.Name = _ow:GenerateGUID(false)
        _vo.MaxForce = Vector3.new(1e9, 1e9, 1e9)
        _vo.Velocity = Vector3.zero
        _vo.Parent = _vu
        _vp = Instance.new("BodyGyro")
        _vp.Name = _ow:GenerateGUID(false)
        _vp.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
        _vp.P = 9e4
        _vp.CFrame = _vu.CFrame
        _vp.Parent = _vu
        _vv.PlatformStand = true
    end
    local function _vw(_vx)
        local _vy, _vz, _vA = _vf()
        if _vz then
            if _ve.Speed.Enabled then
                if _ve.OrigSpeed[_vz] == nil then
                    _ve.OrigSpeed[_vz] = _vz.WalkSpeed
                end
                if _vz.WalkSpeed ~= _ve.Speed.Value then
                    _vz.WalkSpeed = _ve.Speed.Value
                end
            elseif _ve.OrigSpeed[_vz] ~= nil then
                _vz.WalkSpeed = _ve.OrigSpeed[_vz]
                _ve.OrigSpeed[_vz] = nil
            end
            if _ve.Jump.Enabled then
                if _ve.OrigJump[_vz] == nil then
                    _ve.OrigJump[_vz] = {Power = _vz.JumpPower, UsePower = _vz.UseJumpPower}
                end
                if not _vz.UseJumpPower then
                    _vz.UseJumpPower = true
                end
                if _vz.JumpPower ~= _ve.Jump.Value then
                    _vz.JumpPower = _ve.Jump.Value
                end
            elseif _ve.OrigJump[_vz] ~= nil then
                _vz.UseJumpPower = _ve.OrigJump[_vz].UsePower
                _vz.JumpPower = _ve.OrigJump[_vz].Power
                _ve.OrigJump[_vz] = nil
            end
        end
        if _ve.Fly.Enabled and _vz and _vA then
            if not _vo or _vo.Parent ~= _vA then
                _vt(_vA, _vz)
            end
            local _vB = _bV.CurrentCamera
            if _vB then
                local _vC = _vk()
                local _vD
                if _vC then
                    _vD = _vB.CFrame:VectorToWorldSpace(Vector3.new(_vC.X, 0, _vC.Z))
                else
                    _vD = _vz.MoveDirection
                end
                local _vE = _ox:GetFocusedTextBox() ~= nil
                local _vF = 0
                if _ve.Fly.Up or (not _vE and _ox:IsKeyDown(Enum.KeyCode.Space)) then
                    _vF += 1
                end
                if _ve.Fly.Down or (not _vE and _ox:IsKeyDown(Enum.KeyCode.LeftControl)) then
                    _vF -= 1
                end
                local _vG = _vD + Vector3.new(0, _vF, 0)
                if _vG.Magnitude > 1 then
                    _vG = _vG.Unit
                end
                _vG = _vG * _ve.Fly.Speed
                local _vH = 1 - math.exp(-_vx * 14)
                _vo.Velocity = _vo.Velocity:Lerp(_vG, _vH)
                local _vI = _vB.CFrame.LookVector
                local _vJ = Vector3.new(_vI.X, 0, _vI.Z)
                if _vJ.Magnitude > 0.05 then
                    _vp.CFrame = CFrame.lookAt(_vA.Position, _vA.Position + _vJ)
                end
            end
        elseif _vo then
            _vq()
        end
    end
    function _ve.RefreshPad()
        local _vK = _ou.FlyPad
        if not _vK then
            return
        end
        _vK.Frame.Visible = _ve.Fly.PadEnabled
        _vK.Toggle.Text = _ve.Fly.Enabled and "FLY ON" or "FLY"
        _pO(_vK.Toggle, _ve.Fly.Enabled and _oz.Good or _oz.Row)
        _vK.Toggle.TextColor3 = _ve.Fly.Enabled and Color3.fromRGB(
            8, 20, 14
        ) or _oz.Text
        local _vL = _ve.Fly.Enabled and 0 or 0.55
        _vK.Up.BackgroundTransparency = _vL
        _vK.Down.BackgroundTransparency = _vL
    end
    function _ve.SetFly(_vM, _vN)
        _ve.Fly.Enabled = _vM and true or false
        if not _ve.Fly.Enabled then
            _ve.Fly.Up, _ve.Fly.Down = false, false
            _vq()
        end
        if not _vN and _ve.FlyWidget and type(_ve.FlyWidget.SetValue) == "function" then
            _ve.Syncing = true
            pcall(_ve.FlyWidget.SetValue, _ve.FlyWidget, _ve.Fly.Enabled)
            _ve.Syncing = false
        end
        _ve.RefreshPad()
    end
    function _ve.SetPadEnabled(_vO)
        _ve.Fly.PadEnabled = _vO and true or false
        _ve.RefreshPad()
    end
    function _ou.BuildFlyPad()
        if _ou.FlyPad then
            return
        end
        local _vP = _pq("ApexFlyPad", 2147483644)
        _ou.FlyPadGui = _vP
        local _vQ = _pg(
            "Frame",
            {
                Name = "Pad", BackgroundColor3 = _oz.Surface, BorderSizePixel = 0,
                AnchorPoint = _oy(1, 0.5),
                Position = UDim2.new(1, -12, 0.5, 0),
                Size = UDim2.fromOffset(68, 214), Visible = false,
                Active = true,
            }, _vP
        )
        _pn(_vQ, 14)
        _pw(_vQ)
        local _vR = _pg(
            "TextButton",
            {
                Name = "Grip", Text = "", AutoButtonColor = false,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 20)
            }, _vQ
        )
        _pg(
            "Frame",
            {
                AnchorPoint = _oy(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(26, 3),
                BackgroundColor3 = _oz.SubText, BackgroundTransparency = 0.4,
                BorderSizePixel = 0, Active = false,
            }, _vR
        )
        _pW(_vQ, _vR)
        local function _vS(_vT, _vU, _vV)
            local _vW = _pR(
                _vQ, "",
                {
                    Size = UDim2.fromOffset(52, 52),
                    Position = UDim2.new(0.5, 0, 0, _vT),
                    AnchorPoint = _oy(0.5, 0), Color = _oz.Row
                }
            )
            local _vX = _bM.Lucide[_vU]
            if _vX then
                _pg(
                    "ImageLabel",
                    {
                        BackgroundTransparency = 1, AnchorPoint = _oy(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromOffset(26, 26), Image = _vX,
                        ImageColor3 = _oz.Text, Active = false, ZIndex = 3,
                    }, _vW
                )
            else
                _vW.Text = _vV
            end
            return _vW
        end
        local _vY = _vS(24, "lucide-chevron-up", "UP")
        local _vZ = _pR(
            _vQ, "FLY",
            {
                Size = UDim2.fromOffset(52, 40),
                Position = UDim2.new(0.5, 0, 0, 82),
                AnchorPoint = _oy(0.5, 0), Color = _oz.Row
            }
        )
        local _wa = _vS(128, "lucide-chevron-down", "DOWN")
        local _wb, _wc
        _vY.InputBegan:Connect(
            function(_wd)
                if _pc(_wd) and _ve.Fly.Enabled then
                    _wb = _wd
                    _ve.Fly.Up = true
                end
            end
        )
        _wa.InputBegan:Connect(
            function(_we)
                if _pc(_we) and _ve.Fly.Enabled then
                    _wc = _we
                    _ve.Fly.Down = true
                end
            end
        )
        _bM:Track(
            _ox.InputEnded:Connect(
                function(_wf)
                    if _wb and (_wf == _wb or (_wb.UserInputType == Enum.UserInputType.MouseButton1 and _wf.UserInputType == Enum.UserInputType.MouseButton1)) then
                        _wb = nil
                        _ve.Fly.Up = false
                    end
                    if _wc and (_wf == _wc or (_wc.UserInputType == Enum.UserInputType.MouseButton1 and _wf.UserInputType == Enum.UserInputType.MouseButton1)) then
                        _wc = nil
                        _ve.Fly.Down = false
                    end
                end
            )
        )
        _vZ.Activated:Connect(
            function()
                _ve.SetFly(not _ve.Fly.Enabled)
            end
        )
        _ou.FlyPad = {Frame = _vQ, Up = _vY, Down = _wa, Toggle = _vZ}
        _ve.RefreshPad()
        _qx.Watch(_vP)
    end
    function _ve.Start()
        if _ve.Started then
            return
        end
        _ve.Started = true
        _bM:Track(
            _bR.Heartbeat:Connect(
                function(_wg)
                    local _wh, _wi = pcall(_vw, _wg)
                    if not _wh and not _ve.WarnedStep then
                        _ve.WarnedStep = true
                        warn("[Apex] movement step error: " .. tostring(_wi))
                    end
                end
            )
        )
        _bM:Track(
            _ox.InputBegan:Connect(
                function(_wj, _wk)
                    if _wk or _bM.KeybindCaptureActive then
                        return
                    end
                    if _wj.UserInputType == Enum.UserInputType.Keyboard and _ve.Fly.Key ~= Enum.KeyCode.Unknown and _wj.KeyCode == _ve.Fly.Key then
                        _ve.SetFly(not _ve.Fly.Enabled)
                    end
                end
            )
        )
        _oH(
            function()
                _vq()
                for _wl, _wm in pairs(_ve.OrigSpeed) do
                    pcall(
                        function()
                            _wl.WalkSpeed = _wm
                        end
                    )
                end
                for _wn, _wo in pairs(_ve.OrigJump) do
                    pcall(
                        function()
                            _wn.UseJumpPower = _wo.UsePower
                            _wn.JumpPower = _wo.Power
                        end
                    )
                end
                table.clear(_ve.OrigSpeed)
                table.clear(_ve.OrigJump)
            end
        )
    end
    function _ou.BuildMovementTab(_wp)
        local _wq = _ou.GetDevice()
        local _wr = _wp:AddSection({Name = "Speed", Icon = "gauge"})
        _wr:AddToggle(
            {
                Name = "Speed Boost", Default = false,
                Callback = function(_ws)
                    _ve.Speed.Enabled = _ws and true or false
                end,
            }
        )
        _wr:AddSlider(
            {
                Name = "Walk Speed", Min = 16, Max = 300, Round = 0,
                Default = _ve.Speed.Value,
                Callback = function(_wt)
                    _ve.Speed.Value = math.clamp(
                        tonumber(_wt) or 16, 0, 1000
                    )
                end,
            }
        )
        local _wu = _wp:AddSection({Name = "Jump", Icon = "arrow-up"})
        _wu:AddToggle(
            {
                Name = "Jump Boost", Default = false,
                Callback = function(_wv)
                    _ve.Jump.Enabled = _wv and true or false
                end,
            }
        )
        _wu:AddSlider(
            {
                Name = "Jump Power", Min = 50, Max = 500, Round = 0,
                Default = _ve.Jump.Value,
                Callback = function(_ww)
                    _ve.Jump.Value = math.clamp(
                        tonumber(_ww) or 50, 0, 2000
                    )
                end,
            }
        )
        local _wx = _wp:AddSection({Name = "Fly", Icon = "plane"})
        _ve.FlyWidget = _wx:AddToggle(
            {
                Name = "Fly", Default = false,
                Callback = function(_wy)
                    if _ve.Syncing then
                        return
                    end
                    _ve.SetFly(_wy, true)
                end,
            }
        )
        _wx:AddSlider(
            {
                Name = "Fly Speed", Min = 10, Max = 300, Round = 0,
                Default = _ve.Fly.Speed,
                Callback = function(_wz)
                    _ve.Fly.Speed = math.clamp(
                        tonumber(_wz) or 10, 1, 1000
                    )
                end,
            }
        )
        _wx:AddKeybind(
            {
                Name = "Fly Keybind", Default = _ve.Fly.Key,
                Callback = function(_wA)
                    _ve.Fly.Key = _wA or Enum.KeyCode.Unknown
                end,
            }
        )
        _wx:AddToggle(
            {
                Name = "Fly Pad Buttons", Default = _ve.Fly.PadEnabled,
                Callback = function(_wB)
                    _ve.SetPadEnabled(_wB)
                end,
            }
        )
        _wx:AddLabel(_wq.Kind == "phone" and "Thumbstick flies along the camera direction (look up + push forward = climb). Hold UP / DOWN on the fly pad for straight vertical moves." or "WASD flies along the camera direction. Space = up, Left Ctrl = down. The keybind above toggles fly.", "How to fly")
    end
    local _wC = {}
    _ou.AutoExec = _wC
    local _wD = _oz.Folder .. "/autoexec_enabled.txt"
    local _wE = _oz.Folder .. "/bladeball_gameid.txt"
    local _wF = _oz.Folder .. "/autoexec_bootstrap.lua"
    local _wG = "../autoexec/Apex_AutoExec.lua"
    function _wC.InBladeBall()
        if game.PlaceId == _oz.MainPlaceId then
            return true
        end
        return _bN:FindFirstChild("ServerInfo") ~= nil and _bN:FindFirstChild("Controllers") ~= nil
    end
    function _wC.GameId()
        local _wH = tonumber(_oN(_wE) or "")
        if _wH and _wH > 0 then
            return _wH, "learned in Blade Ball"
        end
        return _oz.GameIdFallback, "fallback, unverified"
    end
    function _wC.Learn()
        if game.GameId and game.GameId > 0 and _wC.InBladeBall() then
            _oK(_oz.Folder)
            _oR(_wE, string.format("%.0f", game.GameId))
            return game.GameId
        end
        return nil
    end
    function _wC.Bootstrap()
        local _wI = _wC.GameId()
        return string.format("-- Apex auto execute (generated). Runs only inside Blade Ball (GameId %.0f).\nif game.GameId ~= %.0f then return end\nif not game:IsLoaded() then game.Loaded:Wait() end\nlocal g = getgenv()\nif g.ApexAutoExecJob == game.JobId then return end\ng.ApexAutoExecJob = game.JobId\nloadstring(game:HttpGet(%q))()\n", _wI, _wI, _oz.LoadstringUrl)
    end
    function _wC.Enabled()
        return _oN(_wD) == "1"
    end
    function _wC.Apply(_wJ)
        if not _oJ() then
            return false, "file functions are unavailable"
        end
        _oK(_oz.Folder)
        local _wK, _wL = _oR(_wD, _wJ and "1" or "0")
        if not _wK then
            return false, _wL
        end
        if not _wJ then
            pcall(
                function()
                    if type(delfile) == "function" then
                        if isfile(_wG) then
                            delfile(_wG)
                        end
                        if isfile(_wF) then
                            delfile(_wF)
                        end
                    end
                end
            )
            return true, "off"
        end
        _wC.Learn()
        local _wM = _wC.Bootstrap()
        _oR(_wF, _wM)
        local _wN = {}
        local _wO = queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport)
        if type(_wO) == "function" and pcall(_wO, _wM) then
            table.insert(_wN, "queue_on_teleport")
        end
        if (_oR(_wG, _wM)) then
            table.insert(_wN, "executor autoexec folder")
        end
        if #_wN == 0 then
            return true, "bootstrap saved to " .. _wF .. " (copy it into your executor's autoexec folder)"
        end
        return true, table.concat(_wN, " + ")
    end
    function _wC.OnLoad()
        if _wC.Enabled() then
            _wC.Apply(true)
        end
    end
    function _wC.Copy()
        local _wP = setclipboard or toclipboard or (syn and syn.write_clipboard) or (Clipboard and Clipboard.set)
        if type(_wP) ~= "function" then
            return false
        end
        return (pcall(_wP, "loadstring(game:HttpGet(\"" .. _oz.LoadstringUrl .. "\"))()"))
    end
    function _ou.BuildAutoExecSection(_wQ)
        local _wR, _wS = _wC.GameId()
        _wQ:AddToggle(
            {
                Name = "Auto Execute (Blade Ball)", NoSave = true, Default = _wC.Enabled(),
                Callback = function(_wT)
                    local _wU, _wV = _wC.Apply(_wT)
                    if _wU then
                        _oX(_wT and ("Auto execute ON via " .. _wV) or "Auto execute OFF.", 6)
                    else
                        _oX("Auto execute failed: " .. tostring(_wV), 6)
                    end
                end,
            }
        )
        _wQ:AddButton(
            {
                Name = "Copy Loadstring",
                Callback = function()
                    _oX(_wC.Copy() and "Loadstring copied." or "Clipboard is not available in this executor.", 3)
                end,
            }
        )
        _wQ:AddLabel(string.format("Runs the loadstring only when game.GameId matches (GameId %.0f, %s; PlaceId is not used). queue_on_teleport covers teleports; a fresh rejoin needs the executor's autoexec folder.", _wR, _wS), "Auto Execute")
    end
    function _ou.BuildConfigSection(_wW)
        local _wX = _bM.SaveManager
        _wX.AutoToggle = _wW:AddToggle(
            {
                Name = "Auto Save", NoSave = true, Default = false,
                Callback = function(_wY)
                    if _ou.SyncAuto then
                        return
                    end
                    local _wZ, _xa = _wX:SetAuto(_wY)
                    if not _wZ then
                        _oX("Auto Save unavailable: " .. tostring(_xa), 5)
                        if _wX.AutoToggle and type(_wX.AutoToggle.SetValue) == "function" then
                            local _xb = _wX.Auto
                            task.defer(
                                function()
                                    _ou.SyncAuto = true
                                    pcall(_wX.AutoToggle.SetValue, _wX.AutoToggle, _xb)
                                    _ou.SyncAuto = false
                                end
                            )
                        end
                    else
                        _oX(_wY and "Auto Save enabled (own slot, separate from named sets)." or "Auto Save disabled.", 3)
                    end
                end,
            }
        )
        _wW:AddButton(
            {
                Name = "Open Config Manager (named saves)",
                Callback = function()
                    _ou.OpenConfigManager()
                end,
            }
        )
        _wW:AddLabel("Named sets live in " .. _oz.Folder .. "/sets. Auto Save writes only " .. _oz.Folder .. "/auto.json.", "Saves")
    end
    function _ou.BuildWindowSection(_xc)
        _xc:AddToggle(
            {
                Name = "Apex Orb", NoSave = true, Default = _ou.GetDevice().Kind ~= "computer",
                Callback = function(_xd)
                    _ou.SetOrbVisible(_xd)
                end,
            }
        )
        if _ox.MouseEnabled then
            _xc:AddToggle(
                {
                    Name = "Custom Cursors", Default = true,
                    Callback = function(_xe)
                        _qx.SetEnabled(_xe)
                    end,
                }
            )
        end
        _xc:AddButton(
            {
                Name = "Reset Window Size",
                Callback = function()
                    _ou.ResetWindowSize()
                end,
            }
        )
        _xc:AddLabel("Drag any edge or corner of the window to resize it (mouse or touch). Size is remembered per device.", "Window")
    end
    function _ou.Init()
        if _ou.Started then
            return
        end
        _ou.Started = true
        _qx.Start()
        _ou.BuildOrb()
        _ou.BuildFlyPad()
        _ve.Start()
        _ve.RefreshPad()
        _wC.OnLoad()
    end
end
do
    local _xf = _bM.Apex
    local _xg = game:GetService("Lighting")
    local _xh = Vector3.new
    local _xi = Color3.fromRGB(255, 200, 90)
    local _xj = {
        Active = nil, Precip = 1, Boost = 1, Syncing = false, Widgets = {}
    }
    _xf.Shader = _xj
    local _xk = {
        SnowDusk = {
            Label = "Snow Dusk", Precip = "snow", Clock = 18.3, Brightness = 1.4,
            Ambient = Color3.fromRGB(55, 70, 125),
            Outdoor = Color3.fromRGB(70, 90, 150),
            ShiftTop = Color3.fromRGB(70, 100, 200),
            ShiftBottom = Color3.fromRGB(40, 50, 110),
            Fog = Color3.fromRGB(55, 75, 140),
            FogStart = 80, FogEnd = 900, Exposure = 0.2,
            Atmo = {
                Color = Color3.fromRGB(70, 100, 190),
                Decay = Color3.fromRGB(25, 40, 100),
                Density = 0.35, Haze = 1.6, Glare = 0, Offset = 0.1
            }, Saturation = 0.35, Contrast = 0.12,
            Tint = Color3.fromRGB(235, 240, 255),
            Bloom = {Intensity = 0.5, Size = 28, Threshold = 1.0}, Lights = "yellow",
        },
        RainNight = {
            Label = "Rain Night", Precip = "rain", Clock = 0, Brightness = 0.6,
            Ambient = Color3.fromRGB(22, 26, 40),
            Outdoor = Color3.fromRGB(28, 32, 48),
            ShiftTop = Color3.fromRGB(0, 0, 0),
            ShiftBottom = Color3.fromRGB(0, 0, 0),
            Fog = Color3.fromRGB(8, 10, 14),
            FogStart = 40, FogEnd = 650, Exposure = 0,
            Atmo = {
                Color = Color3.fromRGB(14, 16, 22),
                Decay = Color3.fromRGB(4, 5, 8), Density = 0.4,
                Haze = 2.2, Glare = 0, Offset = 0
            }, Saturation = 0.4, Contrast = 0.15,
            Tint = Color3.fromRGB(255, 250, 235),
            Bloom = {Intensity = 0.7, Size = 30, Threshold = 0.9}, Lights = "yellow",
        },
        NightVivid = {
            Label = "Night Vivid", Precip = nil, Clock = 0.5, Brightness = 1.0,
            Ambient = Color3.fromRGB(40, 48, 85),
            Outdoor = Color3.fromRGB(48, 58, 100),
            ShiftTop = Color3.fromRGB(0, 0, 0),
            ShiftBottom = Color3.fromRGB(0, 0, 0),
            Fog = Color3.fromRGB(20, 26, 50),
            FogStart = 120, FogEnd = 1200, Exposure = 0.15,
            Atmo = {
                Color = Color3.fromRGB(35, 45, 90),
                Decay = Color3.fromRGB(10, 14, 36), Density = 0.25,
                Haze = 1.2, Glare = 0, Offset = 0
            }, Saturation = 0.45, Contrast = 0.15,
            Tint = Color3.fromRGB(245, 245, 255),
            Bloom = {Intensity = 0.6, Size = 30, Threshold = 0.95}, Lights = "boost",
            LightBoost = 1.8,
        },
    }
    _xj.Presets = _xk
    local _xl = {"SnowDusk", "RainNight", "NightVivid"}
    local _xm = {
        "ClockTime", "Brightness", "Ambient", "OutdoorAmbient", "ColorShift_Top", "ColorShift_Bottom", "FogColor",
        "FogStart", "FogEnd", "ExposureCompensation",
    }
    local _xn, _xo, _xp = nil, nil, nil
    local _xq = {}
    local _xr = setmetatable({}, {__mode = "k"})
    local _xs = {}
    local _xt = false
    local _xu, _xv = nil, {}
    local _xw = 0
    local function _xx(_xy)
        return _xy:IsA("PointLight") or _xy:IsA("SpotLight") or _xy:IsA("SurfaceLight")
    end
    local function _xz(_xA, _xB)
        if not _xr[_xA] then
            _xr[_xA] = {Color = _xA.Color, Brightness = _xA.Brightness}
        end
        if _xB.Lights == "yellow" then
            _xA.Color = _xi
        elseif _xB.Lights == "boost" then
            _xA.Brightness = _xr[_xA].Brightness * _xB.LightBoost
        end
    end
    local function _xC()
        for _xD, _xE in pairs(_xr) do
            pcall(
                function()
                    _xD.Color = _xE.Color
                    _xD.Brightness = _xE.Brightness
                end
            )
        end
        table.clear(_xr)
    end
    local function _xF(_xG, _xH)
        task.spawn(
            function()
                local _xI = _bV:GetDescendants()
                for _xJ, _xK in ipairs(_xI) do
                    if _xw ~= _xH then
                        return
                    end
                    if _xx(_xK) then
                        pcall(_xz, _xK, _xG)
                    end
                    if _xJ % 2000 == 0 then
                        task.wait()
                    end
                end
            end
        )
    end
    local function _xL(_xM, _xN)
        local _xO = _xq[_xN]
        if _xO and _xO.Parent then
            return _xO
        end
        _xO = Instance.new(_xM)
        _xO.Name = _xN
        _xO.Parent = _xg
        _xq[_xN] = _xO
        return _xO
    end
    local function _xP(_xQ)
        _xt = true
        local _xR = _xg
        _xR.ClockTime = _xQ.Clock
        _xR.Brightness = _xQ.Brightness
        _xR.Ambient = _xQ.Ambient
        _xR.OutdoorAmbient = _xQ.Outdoor
        _xR.ColorShift_Top = _xQ.ShiftTop
        _xR.ColorShift_Bottom = _xQ.ShiftBottom
        _xR.FogColor = _xQ.Fog
        _xR.FogStart = _xQ.FogStart
        _xR.FogEnd = _xQ.FogEnd
        _xR.ExposureCompensation = _xQ.Exposure
        local _xS = _xR:FindFirstChildOfClass("Atmosphere")
        if _xS and _xS ~= _xp then
            if not _xo then
                _xo = {
                    obj = _xS, Color = _xS.Color, Decay = _xS.Decay, Density = _xS.Density,
                    Haze = _xS.Haze, Glare = _xS.Glare, Offset = _xS.Offset,
                }
            end
        elseif not _xS then
            _xp = Instance.new("Atmosphere")
            _xp.Name = "ApexShaderAtmosphere"
            _xp.Parent = _xR
            _xS = _xp
        end
        local _xT = _xQ.Atmo
        _xS.Color, _xS.Decay, _xS.Density, _xS.Haze, _xS.Glare, _xS.Offset =
            _xT.Color, _xT.Decay, _xT.Density, _xT.Haze, _xT.Glare, _xT.Offset
        local _xU = _xL("ColorCorrectionEffect", "ApexShaderCC")
        _xU.Saturation = _xQ.Saturation * _xj.Boost
        _xU.Contrast = _xQ.Contrast * _xj.Boost
        _xU.TintColor = _xQ.Tint
        _xU.Enabled = true
        local _xV = _xL("BloomEffect", "ApexShaderBloom")
        _xV.Intensity, _xV.Size, _xV.Threshold =
            _xQ.Bloom.Intensity, _xQ.Bloom.Size, _xQ.Bloom.Threshold
        _xV.Enabled = true
        _xt = false
    end
    local function _xW(_xX, _xY)
        local _xZ = Instance.new("ParticleEmitter")
        _xZ.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        _xZ.EmissionDirection = Enum.NormalId.Bottom
        _xZ.LockedToPart = false
        _xZ.Parent = _xX
        for _ya, _yb in pairs(_xY) do
            _xZ[_ya] = _yb
        end
        return _xZ
    end
    local function _yc(_yd)
        local _ye = _bV.CurrentCamera
        if not _ye then
            return
        end
        if _xu then
            _xu:Destroy()
        end
        table.clear(_xv)
        _xu = Instance.new("Part")
        _xu.Name = "ApexPrecip"
        _xu.Anchored, _xu.CanCollide, _xu.CanQuery, _xu.CanTouch = true, false, false, false
        _xu.Transparency = 1
        _xu.Size = _xh(90, 1, 90)
        _xu.Parent = _ye
        if _yd == "snow" then
            _xv.Snow = {
                base = 260,
                em = _xW(
                    _xu,
                    {
                        Rate = 260,
                        Lifetime = NumberRange.new(6, 8),
                        Speed = NumberRange.new(6, 11),
                        SpreadAngle = Vector2.new(25, 25),
                        Size = NumberSequence.new(0.35), Transparency = NumberSequence.new(0.15),
                        LightEmission = 0.35,
                        Acceleration = _xh(4, -1, 2),
                        RotSpeed = NumberRange.new(-60, 60),
                        Rotation = NumberRange.new(0, 360),
                    }
                )
            }
        elseif _yd == "rain" then
            _xv.Drops = {
                base = 500,
                em = _xW(
                    _xu,
                    {
                        Rate = 500, Lifetime = NumberRange.new(1.4, 1.8),
                        Speed = NumberRange.new(30, 48),
                        SpreadAngle = Vector2.new(3, 3),
                        Size = NumberSequence.new(0.1), Transparency = NumberSequence.new(0.35),
                        LightEmission = 0.2,
                        Acceleration = _xh(-6, -20, 0),
                    }
                )
            }
            _xv.Streaks = {
                base = 900,
                em = _xW(
                    _xu,
                    {
                        Rate = 900, Lifetime = NumberRange.new(0.7, 0.9),
                        Speed = NumberRange.new(95, 130),
                        SpreadAngle = Vector2.new(2, 2),
                        Size = NumberSequence.new(0.35), Squash = NumberSequence.new(2),
                        Transparency = NumberSequence.new(0.45), LightEmission = 0.3,
                        Orientation = Enum.ParticleOrientation.VelocityParallel,
                        Acceleration = _xh(-10, -40, 0),
                    }
                )
            }
        end
    end
    local function _yf()
        for _yg, _yh in pairs(_xv) do
            _yh.em.Rate = _yh.base * _xj.Precip
        end
    end
    function _xj.Stop()
        _xw += 1
        _xj.Active = nil
        for _yi, _yj in ipairs(_xs) do
            pcall(
                function()
                    _yj:Disconnect()
                end
            )
        end
        table.clear(_xs)
        if _xn then
            _xt = true
            for _yk, _yl in ipairs(_xm) do
                pcall(
                    function()
                        _xg[_yl] = _xn[_yl]
                    end
                )
            end
            _xt = false
            _xn = nil
        end
        if _xo then
            local _ym = _xo
            pcall(
                function()
                    _ym.obj.Color, _ym.obj.Decay, _ym.obj.Density, _ym.obj.Haze, _ym.obj.Glare, _ym.obj.Offset =
                        _ym.Color, _ym.Decay, _ym.Density, _ym.Haze, _ym.Glare, _ym.Offset
                end
            )
            _xo = nil
        end
        if _xp then
            _xp:Destroy()
            _xp = nil
        end
        for _yn, _yo in pairs(_xq) do
            pcall(
                function()
                    _yo:Destroy()
                end
            )
            _xq[_yn] = nil
        end
        _xC()
        if _xu then
            _xu:Destroy()
            _xu = nil
        end
        table.clear(_xv)
    end
    function _xj.Start(_yp)
        local _yq = _xk[_yp]
        if not _yq then
            return
        end
        if not _xn then
            _xn = {}
            for _yr, _ys in ipairs(_xm) do
                _xn[_ys] = _xg[_ys]
            end
        else
            _xC()
        end
        _xw += 1
        local _yt = _xw
        _xj.Active = _yp
        if _xf.DisableAntiLag then
            pcall(_xf.DisableAntiLag)
        end
        _xP(_yq)
        _yc(_yq.Precip)
        _yf()
        _xF(_yq, _yt)
        for _yu, _yv in ipairs(_xs) do
            pcall(
                function()
                    _yv:Disconnect()
                end
            )
        end
        table.clear(_xs)
        for _yw, _yx in ipairs({"ClockTime", "Brightness", "Ambient", "OutdoorAmbient"}) do
            table.insert(
                _xs,
                _xg:GetPropertyChangedSignal(_yx):Connect(
                    function()
                        if _xt or _xj.Active ~= _yp then
                            return
                        end
                        _xt = true
                        pcall(
                            function()
                                _xg.ClockTime = _yq.Clock
                                _xg.Brightness = _yq.Brightness
                                _xg.Ambient = _yq.Ambient
                                _xg.OutdoorAmbient = _yq.Outdoor
                            end
                        )
                        _xt = false
                    end
                )
            )
        end
        table.insert(
            _xs,
            _bV.DescendantAdded:Connect(
                function(_yy)
                    if _xj.Active == _yp and _xx(_yy) then
                        task.defer(
                            function()
                                pcall(_xz, _yy, _yq)
                            end
                        )
                    end
                end
            )
        )
        table.insert(
            _xs,
            _bR.RenderStepped:Connect(
                function()
                    local _yz = _bV.CurrentCamera
                    if not _yz or _xj.Active ~= _yp then
                        return
                    end
                    if _yq.Precip and (not _xu or not _xu.Parent or _xu.Parent ~= _yz) then
                        _yc(_yq.Precip)
                        _yf()
                    end
                    if _xu then
                        _xu.CFrame = CFrame.new(
                            _yz.CFrame.Position + _xh(0, 40, 0)
                        )
                    end
                end
            )
        )
    end
    function _xj.Retune()
        if not _xj.Active then
            return
        end
        local _yA = _xk[_xj.Active]
        _xt = true
        local _yB = _xq.ApexShaderCC
        if _yB and _yB.Parent then
            _yB.Saturation = _yA.Saturation * _xj.Boost
            _yB.Contrast = _yA.Contrast * _xj.Boost
        end
        _xt = false
        _yf()
    end
    function _xj.Select(_yC, _yD)
        if _xj.Syncing then
            return
        end
        if _yD then
            _xj.Start(_yC)
            _xj.Syncing = true
            for _yE, _yF in ipairs(_xl) do
                local _yG = _xj.Widgets[_yF]
                if _yF ~= _yC and _yG and type(_yG.SetValue) == "function" then
                    pcall(_yG.SetValue, _yG, false)
                end
            end
            _xj.Syncing = false
        elseif _xj.Active == _yC then
            _xj.Stop()
        end
    end
    table.insert(
        _bM.Cleanups,
        function()
            _xj.Stop()
        end
    )
    function _xf.BuildShaderTab(_yH)
        local _yI = _yH:AddSection({Name = "Presets", Icon = "cloud-snow"})
        for _yJ, _yK in ipairs(_xl) do
            _xj.Widgets[_yK] = _yI:AddToggle(
                {
                    Name = _xk[_yK].Label, Default = false,
                    Callback = function(_yL)
                        _xj.Select(_yK, _yL and true or false)
                    end,
                }
            )
        end
        _yI:AddLabel("One preset at a time. Everything is client-side and restored when you switch it off or unload.", "Shader")
        local _yM = _yH:AddSection({Name = "Tuning", Icon = "gauge"})
        _yM:AddSlider(
            {
                Name = "Precipitation", Min = 0, Max = 200, Round = 0,
                Default = 100,
                Callback = function(_yN)
                    _xj.Precip = math.clamp(
                        (tonumber(_yN) or 100) / 100, 0,
                        2
                    )
                    _xj.Retune()
                end,
            }
        )
        _yM:AddSlider(
            {
                Name = "Color Boost", Min = 0, Max = 200, Round = 0,
                Default = 100,
                Callback = function(_yO)
                    _xj.Boost = math.clamp(
                        (tonumber(_yO) or 100) / 100, 0,
                        2
                    )
                    _xj.Retune()
                end,
            }
        )
    end
end
local function _yP()
    local _Af, _Ag = pcall(
        function()
            local _yQ = assert(loadstring(game:HttpGet("https://raw.githubusercontent.com/kuy8909/Xexro/refs/heads/main/XexroUI.bundle.lua")))()
            local _yR = assert(_bM.SaveManager, "SaveManager was not initialized")
            _yQ:AddTheme(
                "Apex Midnight",
                {
                    Accent = Color3.fromRGB(161, 128, 255),
                    Text = Color3.fromRGB(244, 246, 255),
                    SubText = Color3.fromRGB(151, 161, 187),
                    Surface = Color3.fromRGB(10, 12, 20),
                    Row = Color3.fromRGB(19, 23, 35),
                    Hover = Color3.fromRGB(34, 41, 58),
                }
            )
            local _yS = _yQ:CreateWindow(
                {
                    Title = "APEX", SubTitle = "BLADE BALL  /  PRECISION CONTROL", Icon = "swords", Theme = "Apex Midnight",
                    Accent = Color3.fromRGB(161, 128, 255),
                    Size = Vector2.new(700, 560), PlaceName = "BLADE BALL",
                    Acrylic = true, Transparent = true, Draggable = true,
                    MinimizeKey = Enum.KeyCode.RightControl,
                }
            )
            local function _yT(_yU)
                if _yU and _yU.Name == "XexroUI" then
                    _bM:ConfigureScreenGui(_yU)
                end
            end
            local function _yV(_yW)
                if not _yW then
                    return
                end
                for _yX, _yY in ipairs(_yW:GetDescendants()) do
                    if _yY.Name == "XexroUI" then
                        _yT(_yY)
                    end
                end
                local _za = _yW.DescendantAdded:Connect(
                    function(_yZ)
                        if _yZ.Name == "XexroUI" then
                            _yT(_yZ)
                        end
                    end
                )
                _bM:Track(_za)
            end
            _yV(_bU)
            pcall(
                function()
                    _bM.Apex.AttachWindow()
                end
            )
            local _zb = _bO.LocalPlayer and _bO.LocalPlayer:FindFirstChildOfClass("PlayerGui")
            _yV(_zb)
            local function _zc(_zd)
                _zd = _zd or {}
                local _ze = tonumber(_zd.Round or _zd.Rounding)
                local _zf = _zd.EnterOnly == true or (_zd.FireOnEnter == true and _zd.FireOnLostFocus ~= true)
                return {
                    Title = _zd.Title or _zd.Name or "Setting", Description = _zd.Description,
                    Icon = _zd.Icon, IconColor = _zd.IconColor, Id = _zd.Id, Default = _zd.Default,
                    Min = _zd.Min, Max = _zd.Max, Rounding = _ze,
                    Step = _zd.Step or (_ze and (10 ^ -_ze) or nil), Values = _zd.Values,
                    Multi = _zd.Multi, Placeholder = _zd.Placeholder, Numeric = _zd.Numeric == true,
                    EnterOnly = _zf, Mode = _zd.Mode, Callback = _zd.Callback,
                    ChangedCallback = _zd.ChangedCallback,
                }
            end
            local _zg = {}
            local function _zh()
                local _zi = false
                for _zj = #_zg, 1, -1 do
                    local _zk = _zg[_zj]
                    if not _zk or not _zk.Parent then
                        table.remove(_zg, _zj)
                    elseif _zk.Text == "Press a key" then
                        _zi = true
                    end
                end
                _bM.KeybindCaptureActive = _zi
            end
            local function _zl(_zm, _zn, _zo)
                local _zp = {}
                function _zp:AddSection(_zq)
                    assert(_zn, "Sections can only be added to tabs")
                    _zq = _zq or {}
                    local _zr = tostring(_zq.Name or _zq.Title or "Section")
                    local _zs = _zm:AddSection(
                        {Title = _zq.Title or _zq.Name or "Section", Icon = _zq.Icon, Description = _zq.Description,}
                    )
                    local _zt = _zl(_zs, false)
                    _yR:Wrap(_zt, tostring(_zo or "Tab") .. "/" .. _zr)
                    return _zt
                end
                function _zp:AddToggle(_zu)
                    return _zm:AddToggle(_zc(_zu))
                end
                function _zp:AddSlider(_zv)
                    return _zm:AddSlider(_zc(_zv))
                end
                function _zp:AddKeybind(_zw)
                    _zw = _zw or {}
                    local _zx = _zc(_zw)
                    local _zy = _zx.Callback
                    local _zz
                    _zx.Callback = nil
                    _zx.ChangedCallback = function(_zA)
                        if _zA == Enum.KeyCode.Backspace or _zA == Enum.KeyCode.Delete then
                            _zA = Enum.KeyCode.Unknown
                            if _zz and type(_zz.SetValue) == "function" then
                                pcall(_zz.SetValue, _zz, _zA)
                            end
                        end
                        if _zy then
                            _zy(_zA)
                        end
                    end
                    local _zB = _bO.LocalPlayer and _bO.LocalPlayer:FindFirstChildOfClass("PlayerGui")
                    local _zC = _zB and _zB:FindFirstChild("XexroUI")
                    local _zD = {}
                    if _zC then
                        for _zE, _zF in ipairs(_zC:GetDescendants()) do
                            _zD[_zF] = true
                        end
                    end
                    _zz = _zm:AddKeybind(_zx)
                    _zC = _zB and _zB:FindFirstChild("XexroUI")
                    if _zC then
                        for _zG, _zH in ipairs(_zC:GetDescendants()) do
                            if not _zD[_zH] and _zH:IsA("TextButton") then
                                local _zI = _zH
                                table.insert(_zg, _zI)
                                local _zJ = _zI:GetPropertyChangedSignal("Text"):Connect(
                                    function()
                                        if _zI.Parent and _zI.Text == "Press a key" then
                                            _bM.KeybindCaptureActive = true
                                        else
                                            task.defer(_zh)
                                        end
                                    end
                                )
                                _bM:Track(_zJ)
                                local _zK = _zI.Destroying:Connect(
                                    function()
                                        task.defer(_zh)
                                    end
                                )
                                _bM:Track(_zK)
                                table.insert(
                                    _bM.Cleanups,
                                    function()
                                        for _zL = #_zg, 1, -1 do
                                            if _zg[_zL] == _zI then
                                                table.remove(_zg, _zL)
                                            end
                                        end
                                        _zh()
                                    end
                                )
                                break
                            end
                        end
                    end
                    return _zz
                end
                function _zp:AddDropdown(_zM)
                    return _zm:AddDropdown(_zc(_zM))
                end
                function _zp:AddInput(_zN)
                    return _zm:AddInput(_zc(_zN))
                end
                function _zp:AddButton(_zO)
                    _zO = _zO or {}
                    local _zP = _zc(_zO)
                    _zP.Callback = _zP.Callback or function() end
                    _zP.Icon = _zP.Icon or "hand"
                    _zP.IconColor = _zP.IconColor or Color3.fromRGB(
                        161, 128, 255
                    )
                    local _zQ = _zm:AddButton(_zP)
                    if typeof(_zQ) == "Instance" and _zQ:IsA("GuiObject") then
                        local _zR
                        pcall(
                            function()
                                _zR = _yQ:GetIcon("hand")
                            end
                        )
                        if _zR then
                            local _zS = Instance.new("ImageLabel")
                            _zS.Name = "InvisFingerWatermark"
                            _zS.BackgroundTransparency = 1
                            _zS.BorderSizePixel = 0
                            _zS.Image = _zR
                            _zS.ImageColor3 = Color3.fromRGB(
                                161, 128, 255
                            )
                            _zS.ImageTransparency = 0.84
                            _zS.AnchorPoint = Vector2.new(1, 0.5)
                            _zS.Position = UDim2.new(
                                1, -9, 0.5, 0
                            )
                            _zS.Size = UDim2.fromOffset(42, 42)
                            _zS.ZIndex = _zQ.ZIndex + 1
                            _zS.Active = false
                            _zS.Parent = _zQ
                            for _zT, _zU in ipairs(_zQ:GetChildren()) do
                                if _zU:IsA("TextLabel") then
                                    _zU.ZIndex = _zQ.ZIndex + 2
                                    _zU.Size = UDim2.new(
                                        _zU.Size.X.Scale, _zU.Size.X.Offset - 28,
                                        _zU.Size.Y.Scale, _zU.Size.Y.Offset
                                    )
                                end
                            end
                        end
                    end
                    return _zQ
                end
                function _zp:AddDivider()
                    return _zm:AddDivider()
                end
                function _zp:AddLabel(_zV, _zW)
                    local _zX = _zm:AddParagraph(
                        {Title = _zW or "Info", Content = tostring(_zV or ""),}
                    )
                    return {
                        SetValue = function(_zY, _zZ)
                            if _zX and _zX.Parent then
                                _zX.Text = tostring(_zZ or "")
                            end
                        end,
                    }
                end
                return _zp
            end
            local _Aa = {}
            function _Aa:AddLabel(_Ab)
                return nil
            end
            function _Aa:AddTab(_Ac)
                _Ac = _Ac or {}
                local _Ad = tostring(_Ac.Name or _Ac.Title or "Tab")
                local _Ae = _yS:AddTab(
                    {Title = _Ac.Title or _Ac.Name or "Tab", Icon = _Ac.Icon,}
                )
                return _zl(_Ae, true, _Ad)
            end
            function _Aa:Destroy()
                if _yS and type(_yS.Destroy) == "function" then
                    _yS:Destroy()
                end
            end
            return _Aa
        end
    )
    if _Af and _Ag then
        return _Ag
    end
    warn("[Apex] Xexro UI could not load; using the built-in UI. " .. tostring(_Ag))
    return _bM.new(
        {
            Name = "APEX", SubTitle = "BLADE BALL  /  PRECISION CONTROL", Keybind = Enum.KeyCode.LeftControl,
            Scale = UDim2.new(0, 700, 0, 540),
            Resizable = true, Shadow = true, Acrylic = false, ShowProfile = false
        }
    )
end
local _Ah = {
    Window = _yP(), AutoParryToggle = nil, AutoSpamParryToggle = nil, ManualSpamParryToggle = nil,
    SpamLoopRPSLabel = nil, SpamAccumulatorLabel = nil, TriggerBotToggle = nil,
    BallStats = {
        ScreenGui = nil, Handler = nil, SpeedValue = nil, PeakSpeedValue = nil,
        PeakSpeed = 0,
    }, TriggerBotUI = {ScreenGui = nil, Handler = nil, ToggleButton = nil,},
    SpamUI = {ScreenGui = nil, Handler = nil, SpamButton = nil,},
    StatsUI = {
        ScreenGui = nil, Handler = nil, States = {FPS = nil, PING = nil, CPU = nil, MEMORY = nil}
    }
}
local _DN = (function()
    local _Ai = game:GetService("HttpService")
    local _Aj = {
        Enabled = true, TargetName = "English (Original)", TargetCode = "en", SourceCode = "en",
        Cache = {}, SkipTexts = {}, Queue = {}, Pending = {},
        Originals = setmetatable({}, {__mode = "k"}),
        ExpectedText = setmetatable({}, {__mode = "k"}),
        OriginalPlaceholders = setmetatable({}, {__mode = "k"}),
        ExpectedPlaceholders = setmetatable({}, {__mode = "k"}),
        Tracked = setmetatable({}, {__mode = "k"}), Connections = {},
        Roots = setmetatable({}, {__mode = "k"}),
        ExcludedRoots = setmetatable({}, {__mode = "k"}),
        DebounceTokens = setmetatable({}, {__mode = "k"}),
        ChangeBursts = setmetatable({}, {__mode = "k"}),
        VolatileObjects = setmetatable({}, {__mode = "k"}), StableTextDelay = 0.35,
        RequestInterval = 0.22, WorkerRunning = false, Generation = 0,
        StatusLabel = nil, LastError = nil, SkippedLong = 0,
        RequestsSent = 0, QuotaBlocked = false, RequestBlocked = false,
        CacheFile = "Apex_MyMemoryCache.json", HealthStatusLabel = nil, HealthStatus = "UNKNOWN",
        LastHealthCheck = nil, HealthCheckInProgress = false, StatusMonitorRunning = false,
        HealthCheckInterval = 600,
    }
    _Aj.Languages = {
        ["English (Original)"] = "en", ["\224\185\132\224\184\151\224\184\162 (Thai)"] = "th", ["Portugu\195\170s (Brazil)"] = "pt-BR",
        ["Espa\195\177ol (Spanish)"] = "es", ["\208\160\209\131\209\129\209\129\208\186\208\184\208\185 (Russian)"] = "ru", ["Bahasa Indonesia"] = "id",
        ["Ti\225\186\191ng Vi\225\187\135t"] = "vi", ["Fran\195\167ais (French)"] = "fr", ["Deutsch (German)"] = "de",
        ["\230\151\165\230\156\172\232\170\158 (Japanese)"] = "ja", ["\237\149\156\234\181\173\236\150\180 (Korean)"] = "ko", ["\231\174\128\228\189\147\228\184\173\230\150\135 (Chinese)"] = "zh-CN",
        ["\231\185\129\233\171\148\228\184\173\230\150\135 (Traditional Chinese)"] = "zh-TW", ["T\195\188rk\195\167e (Turkish)"] = "tr", ["\216\167\217\132\216\185\216\177\216\168\217\138\216\169 (Arabic)"] = "ar",
    }
    local function _Ak()
        if type(readfile) ~= "function" then
            return
        end
        local _Al, _Am = pcall(readfile, _Aj.CacheFile)
        if not _Al or type(_Am) ~= "string" or _Am == "" then
            return
        end
        local _An, _Ao = pcall(
            function()
                return _Ai:JSONDecode(_Am)
            end
        )
        if _An and type(_Ao) == "table" then
            for _Ap, _Aq in pairs(_Ao) do
                if type(_Ap) == "string" and type(_Aq) == "string" then
                    _Aj.Cache[_Ap] = _Aq
                end
            end
        end
    end
    local function _Ar()
        if type(writefile) ~= "function" then
            return
        end
        pcall(
            function()
                writefile(_Aj.CacheFile, _Ai:JSONEncode(_Aj.Cache))
            end
        )
    end
    local function _As(_At)
        if _Aj.StatusLabel and type(_Aj.StatusLabel.SetValue) == "function" then
            local _Au = "Status: " .. tostring(_At)
            _Aj.SkipTexts[_Au] = (_Aj.SkipTexts[_Au] or 0) + 1
            pcall(_Aj.StatusLabel.SetValue, _Aj.StatusLabel, _Au)
        end
    end
    local function _Av(_Aw)
        _Aw = tostring(_Aw or "")
        _Aw = _Aw:gsub(
            "&#(%d+);",
            function(_Ax)
                local _Ay = tonumber(_Ax)
                if _Ay and _Ay >= 0 and _Ay <= 1114111 then
                    local _Az, _AA = pcall(utf8.char, _Ay)
                    if _Az then
                        return _AA
                    end
                end
                return "&#" .. _Ax .. ";"
            end
        )
        _Aw = _Aw:gsub(
            "&#x([%da-fA-F]+);",
            function(_AB)
                local _AC = tonumber(_AB, 16)
                if _AC and _AC >= 0 and _AC <= 1114111 then
                    local _AD, _AE = pcall(utf8.char, _AC)
                    if _AD then
                        return _AE
                    end
                end
                return "&#x" .. _AB .. ";"
            end
        )
        _Aw = _Aw:gsub("&quot;", "\""):gsub("&apos;", "'"):gsub(
            "&#39;", "'"
        ):gsub("&lt;", "<"):gsub("&gt;", ">"):gsub("&amp;", "&")
        return _Aw
    end
    local function _AF()
        local _AG, _AH = pcall(
            function()
                return os.date("%H:%M:%S")
            end
        )
        return _AG and tostring(_AH) or "time unavailable"
    end
    local function _AI(_AJ, _AK)
        _Aj.HealthStatus = tostring(_AJ or "UNKNOWN")
        _Aj.LastHealthCheck = os.time()
        local _AL = "Today's MyMemory: " .. _Aj.HealthStatus .. " | Checked: " .. _AF()
        if _AK and _AK ~= "" then
            _AL = _AL .. " | " .. tostring(_AK)
        end
        if _Aj.HealthStatusLabel and type(_Aj.HealthStatusLabel.SetValue) == "function" then
            _Aj.SkipTexts[_AL] = (_Aj.SkipTexts[_AL] or 0) + 1
            pcall(_Aj.HealthStatusLabel.SetValue, _Aj.HealthStatusLabel, _AL)
        end
    end
    local function _AM(_AN)
        local _AO = string.lower(tostring(_AN or ""))
        return _AO:find("quota", 1, true) ~= nil or _AO:find(
            "limit", 1, true
        ) ~= nil or _AO:find("exceed", 1, true) ~= nil or _AO:find(
            "daily", 1, true
        ) ~= nil
    end
    local function _AP()
        if _Aj.HealthCheckInProgress then
            return
        end
        _Aj.HealthCheckInProgress = true
        _AI("CHECKING", "Live API probe in progress")
        task.spawn(
            function()
                local _AQ = _Aj.TargetCode ~= "en" and _Aj.TargetCode or "th"
                local _AR = _Ai:UrlEncode("I")
                local _AS = _Ai:UrlEncode("en|" .. _AQ)
                local _AT = "https://api.mymemory.translated.net/get?q=" .. _AR .. "&langpair=" .. _AS .. "&mt=1"
                local _AV, _AW = pcall(
                    function()
                        local _AU = game:HttpGet(_AT)
                        return _Ai:JSONDecode(_AU)
                    end
                )
                _Aj.HealthCheckInProgress = false
                if not _AV or type(_AW) ~= "table" then
                    local _AX = tostring(_AW or "No valid response from MyMemory")
                    if _AM(_AX) then
                        _Aj.QuotaBlocked = true
                        _Aj.RequestBlocked = true
                        _Aj.LastError = _AX
                        _AI("DAILY LIMIT REACHED", "Translation paused until quota resets")
                    else
                        _AI("CONNECTION ERROR", _AX:sub(1, 90))
                    end
                    return
                end
                local _AY = tonumber(_AW.responseStatus)
                local _AZ = tostring(_AW.responseDetails or "")
                if _AW.quotaFinished == true or _AM(_AZ) then
                    _Aj.QuotaBlocked = true
                    _Aj.RequestBlocked = true
                    _Aj.LastError = _AZ ~= "" and _AZ or "MyMemory daily quota reached"
                    _AI("DAILY LIMIT REACHED", "Translation unavailable until quota resets")
                elseif _AY == 200 then
                    _Aj.QuotaBlocked = false
                    _Aj.RequestBlocked = false
                    _Aj.LastError = nil
                    _AI("AVAILABLE", "API responding; remaining quota is not exposed")
                else
                    local _Ba = _AZ ~= "" and _AZ or ("HTTP/API status " .. tostring(_AY))
                    _Aj.RequestBlocked = true
                    _Aj.LastError = _Ba
                    _AI("SERVICE ERROR", _Ba:sub(1, 90))
                end
            end
        )
    end
    local function _Bb(_Bc, _Bd)
        if type(_Bc) ~= "string" or _Bc == "" then
            return _Bc
        end
        if #_Bc > 500 then
            error("Text exceeds MyMemory's 500-byte request limit.")
        end
        if _Bd == "en" then
            return _Bc
        end
        local _Be = _Ai:UrlEncode(_Bc)
        local _Bf = _Ai:UrlEncode(_Aj.SourceCode .. "|" .. _Bd)
        local _Bg = "https://api.mymemory.translated.net/get?q=" .. _Be .. "&langpair=" .. _Bf .. "&mt=1"
        local _Bh = game:HttpGet(_Bg)
        local _Bi = _Ai:JSONDecode(_Bh)
        if type(_Bi) ~= "table" then
            error("MyMemory returned an invalid response.")
        end
        if _Bi.quotaFinished == true then
            _AI("DAILY LIMIT REACHED", "Translation unavailable until quota resets")
            error("MyMemory daily free quota has been reached.")
        end
        if tonumber(_Bi.responseStatus) ~= 200 then
            local _Bj = tostring(_Bi.responseDetails or "MyMemory translation request failed.")
            if _AM(_Bj) then
                _Aj.QuotaBlocked = true
                _AI("DAILY LIMIT REACHED", "Translation unavailable until quota resets")
            else
                _AI("SERVICE ERROR", _Bj:sub(1, 90))
            end
            error(_Bj)
        end
        _AI("AVAILABLE", "Last translation request succeeded")
        local _Bk = _Bi.responseData and _Bi.responseData.translatedText
        if type(_Bk) ~= "string" or _Bk == "" then
            error("MyMemory did not return translated text.")
        end
        return _Av(_Bk)
    end
    local function _Bl(_Bm)
        if not _Bm then
            return false
        end
        local _Bn = _Bm
        local _Bo = 0
        while _Bn and _Bo < 64 do
            if _Aj.ExcludedRoots[_Bn] then
                return true
            end
            _Bn = _Bn.Parent
            _Bo += 1
        end
        return false
    end
    local function _Bp(_Bq)
        if type(_Bq) ~= "string" or _Bq == "" then
            return false
        end
        local _Br = string.upper(_Bq)
        local _Bs = _Bq:find("%d") ~= nil
        if not _Bs then
            return false
        end
        if _Br:match("%f[%a]FPS%f[%A]") or _Br:match("%f[%a]PING%f[%A]") or _Br:match("%f[%a]LATENCY%f[%A]") or _Br:match(
            "%f[%a]CPS%f[%A]"
        ) or _Br:match("%f[%a]STUDS%f[%A]") or _Br:find("KM/H", 1, true) or _Br:match(
            "%f[%a]MS%f[%A]"
        ) or _Br:match("%f[%a]COOLDOWN%f[%A]") or _Br:match("%f[%a]DISTANCE%f[%A]") or _Br:match("%f[%a]VELOCITY%f[%A]") or _Br:find(
            "SPEED:", 1, true
        ) or _Br:find("TIME:", 1, true) or _Br:find(
            "COUNT:", 1, true
        ) then
            return true
        end
        if _Bq:match("^%s*[%+%-]?%d+%.?%d*%s*[%a%%]*%s*$") then
            return true
        end
        if _Bq:match("^%s*%d+:%d%d:?%d*%s*$") then
            return true
        end
        if _Bq:match("^%s*%d+%s*/%s*%d+%s*$") then
            return true
        end
        if _Bq:match("^%s*[%+%-]?%d+%.?%d*%%%s*$") then
            return true
        end
        return false
    end
    local function _Bt(_Bu, _Bv)
        if not _Bu then
            return false
        end
        local _Bw = _Aj.ChangeBursts[_Bu]
        if not _Bw then
            _Bw = {}
            _Aj.ChangeBursts[_Bu] = _Bw
        end
        local _Bx = _Bw[_Bv]
        if not _Bx then
            _Bx = {}
            _Bw[_Bv] = _Bx
        end
        local _By = os.clock()
        for _Bz = #_Bx, 1, -1 do
            if _By - _Bx[_Bz] > 4 then
                table.remove(_Bx, _Bz)
            end
        end
        table.insert(_Bx, _By)
        if #_Bx >= 5 then
            _Aj.VolatileObjects[_Bu] = true
            return true
        end
        return _Aj.VolatileObjects[_Bu] == true
    end
    local function _BA(_BB, _BC, _BD)
        if _BC and (_Bl(_BC) or _Aj.VolatileObjects[_BC]) then
            return false
        end
        if type(_BB) ~= "string" or _BB == "" then
            return false
        end
        if _Bp(_BB) then
            return false
        end
        local _BE = _Aj.SkipTexts[_BB]
        if _BE then
            if _BE <= 1 then
                _Aj.SkipTexts[_BB] = nil
            else
                _Aj.SkipTexts[_BB] = _BE - 1
            end
            return false
        end
        if _BB == "APEX" or _BB == "\195\151" or _BB == "X" then
            return false
        end
        if #_BB > 500 then
            _Aj.SkippedLong += 1
            return false
        end
        if not _BB:find("%a") then
            return false
        end
        if _BB:match("^rbxassetid://") then
            return false
        end
        return true
    end
    local function _BF(_BG, _BH, _BI, _BJ)
        if not _BG or not _BG.Parent then
            return
        end
        if _Aj.Originals[_BG] ~= _BH then
            return
        end
        if _Aj.TargetCode ~= _BJ or not _Aj.Enabled then
            return
        end
        if _BG.Text == _BI then
            return
        end
        _Aj.ExpectedText[_BG] = _BI
        pcall(
            function()
                _BG.Text = _BI
            end
        )
    end
    local function _BK(_BL, _BM, _BN, _BO)
        if not _BL or not _BL.Parent then
            return
        end
        if _Aj.OriginalPlaceholders[_BL] ~= _BM then
            return
        end
        if _Aj.TargetCode ~= _BO or not _Aj.Enabled then
            return
        end
        if _BL.PlaceholderText == _BN then
            return
        end
        _Aj.ExpectedPlaceholders[_BL] = _BN
        pcall(
            function()
                _BL.PlaceholderText = _BN
            end
        )
    end
    local function _BP(_BQ, _BR, _BS, _BT, _BU)
        if _BR then
            for _BV, _BW in ipairs(_BQ.Targets) do
                if _BW.Object == _BR and _BW.Property == (_BU or "Text") then
                    return
                end
            end
        end
        table.insert(
            _BQ.Targets, {Object = _BR, Source = _BS, Property = _BU or "Text", Callback = _BT,}
        )
    end
    local function _BX()
        if _Aj.WorkerRunning then
            return
        end
        _Aj.WorkerRunning = true
        task.spawn(
            function()
                while #_Aj.Queue > 0 do
                    local _BY = table.remove(_Aj.Queue, 1)
                    if _BY and _Aj.Pending[_BY.Key] == _BY then
                        _Aj.Pending[_BY.Key] = nil
                    end
                    if _BY and _BY.Generation == _Aj.Generation and _BY.Language == _Aj.TargetCode and (_Aj.Enabled or _BY.AllowWhenDisabled) then
                        local _BZ
                        local _Ca, _Cb = pcall(_Bb, _BY.Source, _BY.Language)
                        if _Ca then
                            _BZ = _Cb
                            _Aj.Cache[_BY.Key] = _BZ
                            _Aj.LastError = nil
                            local _Cc = _BY.Generation == _Aj.Generation and _BY.Language == _Aj.TargetCode and (_Aj.Enabled or _BY.AllowWhenDisabled)
                            if _Cc then
                                for _Cd, _Ce in ipairs(_BY.Targets) do
                                    if _Ce.Object then
                                        if _Ce.Property == "PlaceholderText" then
                                            _BK(_Ce.Object, _Ce.Source, _BZ, _BY.Language)
                                        else
                                            _BF(_Ce.Object, _Ce.Source, _BZ, _BY.Language)
                                        end
                                    elseif type(_Ce.Callback) == "function" then
                                        pcall(_Ce.Callback, _BZ, nil)
                                    end
                                end
                            end
                        else
                            _Aj.LastError = tostring(_Cb)
                            _Aj.RequestBlocked = true
                            local _Cf = string.lower(_Aj.LastError)
                            if _AM(_Aj.LastError) then
                                _Aj.QuotaBlocked = true
                                _AI("DAILY LIMIT REACHED", "Translation unavailable until quota resets")
                            elseif not _Aj.LastError:find("Text exceeds MyMemory's 500-byte request limit.", 1, true) then
                                _AI("CONNECTION / SERVICE ERROR", _Aj.LastError:sub(1, 90))
                            end
                            table.clear(_Aj.Queue)
                            _Aj.Pending = {}
                            local _Cg = _BY.Generation == _Aj.Generation and _BY.Language == _Aj.TargetCode and (_Aj.Enabled or _BY.AllowWhenDisabled)
                            if _Cg then
                                for _Ch, _Ci in ipairs(_BY.Targets) do
                                    if type(_Ci.Callback) == "function" then
                                        pcall(_Ci.Callback, nil, _Aj.LastError)
                                    end
                                end
                            end
                            warn("[Apex Translation] " .. _Aj.LastError)
                        end
                        _Aj.RequestsSent += 1
                        if _Aj.RequestsSent % 5 == 0 then
                            _Ar()
                        end
                    end
                    _As(
                        string.format(
                            "%s | queued: %d | cached: %d", _Aj.TargetName, #_Aj.Queue,
                            (function()
                                local _Cj = 0;
                                for _Ck in pairs(_Aj.Cache) do
                                    _Cj += 1
                                end;
                                return _Cj
                            end)()
                        )
                    )
                    if #_Aj.Queue > 0 then
                        task.wait(_Aj.RequestInterval)
                    end
                end
                _Aj.WorkerRunning = false
                _Ar()
                if #_Aj.Queue > 0 then
                    _BX()
                elseif _Aj.LastError then
                    _As("Error: " .. _Aj.LastError)
                else
                    _As(_Aj.TargetName .. " | translation queue complete")
                end
            end
        )
    end
    local function _Cl(_Cm)
        if not _Cm then
            return false
        end
        local _Cn = _Cm
        local _Co = 0
        while _Cn and _Co < 64 do
            if _Cn:IsA("GuiObject") and not _Cn.Visible then
                return false
            end
            if _Cn:IsA("ScreenGui") and not _Cn.Enabled then
                return false
            end
            _Cn = _Cn.Parent
            _Co += 1
        end
        return true
    end
    local function _Cp(_Cq, _Cr, _Cs, _Ct, _Cu)
        if _Aj.QuotaBlocked then
            local _Cv = "MyMemory daily free quota has been reached. Try again after the quota resets."
            if type(_Ct) == "function" then
                _Ct(nil, _Cv)
            end
            _As("Daily free quota reached; try again after reset")
            return
        end
        if _Aj.RequestBlocked then
            local _Cw = _Aj.LastError or "Translation paused after a request error. Press Refresh to retry."
            if type(_Ct) == "function" then
                _Ct(nil, _Cw)
            end
            return
        end
        if _Cr == "en" then
            if type(_Ct) == "function" then
                _Ct(_Cq, nil)
            end
            return
        end
        if not _BA(_Cq, _Cs, _Cu) then
            if type(_Ct) == "function" then
                _Ct(nil, #tostring(_Cq or "") > 500 and "Text exceeds 500 bytes." or "Nothing to translate.")
            end
            return
        end
        local _Cx = _Cr .. "\000" .. _Cq
        local _Cy = _Aj.Cache[_Cx]
        if _Cy then
            if _Cs then
                if _Cu == "PlaceholderText" then
                    _BK(_Cs, _Cq, _Cy, _Cr)
                else
                    _BF(_Cs, _Cq, _Cy, _Cr)
                end
            end
            if type(_Ct) == "function" then
                _Ct(_Cy, nil)
            end
            return
        end
        local _Cz = _Aj.Pending[_Cx]
        if _Cz then
            _BP(_Cz, _Cs, _Cq, _Ct, _Cu)
            return
        end
        local _CA = {
            Key = _Cx, Source = _Cq, Language = _Cr, Generation = _Aj.Generation,
            AllowWhenDisabled = _Cs == nil and type(_Ct) == "function", Targets = {},
        }
        _BP(_CA, _Cs, _Cq, _Ct, _Cu)
        _Aj.Pending[_Cx] = _CA
        if _Cs and _Cl(_Cs) then
            local _CB = 1
            for _CC, _CD in ipairs(_Aj.Queue) do
                local _CE = _CD.Targets and _CD.Targets[1]
                if not _CE or not _CE.Object or not _Cl(_CE.Object) then
                    _CB = _CC
                    break
                end
                _CB = _CC + 1
            end
            table.insert(_Aj.Queue, _CB, _CA)
        else
            table.insert(_Aj.Queue, _CA)
        end
        _As("Translating " .. _Aj.TargetName .. " | queued: " .. #_Aj.Queue)
        _BX()
    end
    local function _CF(_CG, _CH, _CI, _CJ)
        if not _CG or not _CG.Parent or _Bl(_CG) then
            return
        end
        if not _BA(_CH, _CG, _CJ) then
            return
        end
        local _CK = _CJ or "Text"
        local _CL = _CI .. "\000" .. _CH
        local _CM = _Aj.Cache[_CL]
        if _CM then
            if _CK == "PlaceholderText" then
                _BK(_CG, _CH, _CM, _CI)
            else
                _BF(_CG, _CH, _CM, _CI)
            end
            return
        end
        local _CN = _Aj.DebounceTokens[_CG]
        if not _CN then
            _CN = {}
            _Aj.DebounceTokens[_CG] = _CN
        end
        _CN[_CK] = (_CN[_CK] or 0) + 1
        local _CO = _CN[_CK]
        local _CP = _Aj.Generation
        task.delay(
            _Aj.StableTextDelay,
            function()
                if not _CG or not _CG.Parent or _Bl(_CG) then
                    return
                end
                local _CQ = _Aj.DebounceTokens[_CG]
                if not _CQ or _CQ[_CK] ~= _CO then
                    return
                end
                if _CP ~= _Aj.Generation or not _Aj.Enabled or _Aj.TargetCode ~= _CI then
                    return
                end
                local _CR
                local _CS = pcall(
                    function()
                        _CR = _CG[_CK]
                    end
                )
                if not _CS or _CR ~= _CH then
                    return
                end
                _Cp(_CR, _CI, _CG, nil, _CK)
            end
        )
    end
    local function _CT(_CU)
        if not _CU then
            return
        end
        local _CV = _CU:IsA("TextLabel")
        local _CW = _CU:IsA("TextButton")
        local _CX = _CU:IsA("TextBox")
        if not _CV and not _CW and not _CX then
            return
        end
        if _Aj.Tracked[_CU] then
            return
        end
        _Aj.Tracked[_CU] = true
        if _CX then
            _Aj.OriginalPlaceholders[_CU] = _CU.PlaceholderText
            table.insert(
                _Aj.Connections,
                _CU:GetPropertyChangedSignal("PlaceholderText"):Connect(
                    function()
                        local _CY = _CU.PlaceholderText
                        if _Aj.ExpectedPlaceholders[_CU] ~= nil and _CY == _Aj.ExpectedPlaceholders[_CU] then
                            _Aj.ExpectedPlaceholders[_CU] = nil
                            return
                        end
                        _Aj.OriginalPlaceholders[_CU] = _CY
                        local _CZ = _Bt(_CU, "PlaceholderText")
                        if not _CZ and _Aj.Enabled and _Aj.TargetCode ~= "en" then
                            _CF(_CU, _CY, _Aj.TargetCode, "PlaceholderText")
                        end
                    end
                )
            )
            if _Aj.Enabled and _Aj.TargetCode ~= "en" then
                _CF(_CU, _CU.PlaceholderText, _Aj.TargetCode, "PlaceholderText")
            end
            return
        end
        _Aj.Originals[_CU] = _CU.Text
        table.insert(
            _Aj.Connections,
            _CU:GetPropertyChangedSignal("Text"):Connect(
                function()
                    local _Da = _CU.Text
                    if _Aj.ExpectedText[_CU] ~= nil and _Da == _Aj.ExpectedText[_CU] then
                        _Aj.ExpectedText[_CU] = nil
                        return
                    end
                    _Aj.Originals[_CU] = _Da
                    local _Db = _Bt(_CU, "Text")
                    if not _Db and _Aj.Enabled and _Aj.TargetCode ~= "en" then
                        _CF(_CU, _Da, _Aj.TargetCode, "Text")
                    end
                end
            )
        )
        if _Aj.Enabled and _Aj.TargetCode ~= "en" then
            _CF(_CU, _CU.Text, _Aj.TargetCode, "Text")
        end
    end
    local function _Dc(_Dd)
        if not _Dd or typeof(_Dd) ~= "Instance" or _Aj.Roots[_Dd] then
            return
        end
        _Aj.Roots[_Dd] = true
        for _De, _Df in ipairs(_Dd:GetDescendants()) do
            _CT(_Df)
        end
        table.insert(_Aj.Connections, _Dd.DescendantAdded:Connect(_CT))
    end
    local function _Dg()
        for _Dh, _Di in pairs(_Aj.Originals) do
            if _Dh and _Dh.Parent and type(_Di) == "string" and _Dh.Text ~= _Di then
                _Aj.ExpectedText[_Dh] = _Di
                pcall(
                    function()
                        _Dh.Text = _Di
                    end
                )
            end
        end
        for _Dj, _Dk in pairs(_Aj.OriginalPlaceholders) do
            if _Dj and _Dj.Parent and type(_Dk) == "string" and _Dj.PlaceholderText ~= _Dk then
                _Aj.ExpectedPlaceholders[_Dj] = _Dk
                pcall(
                    function()
                        _Dj.PlaceholderText = _Dk
                    end
                )
            end
        end
    end
    function _Aj:ExcludeTab(_Dl)
        if type(_Dl) ~= "table" then
            return false
        end
        local _Dm = false
        if typeof(_Dl.Frame) == "Instance" then
            self.ExcludedRoots[_Dl.Frame] = true
            _Dm = true
        end
        if typeof(_Dl.Button) == "Instance" then
            self.ExcludedRoots[_Dl.Button] = true
            _Dm = true
        end
        return _Dm
    end
    function _Aj:SetHealthStatusLabel(_Dn)
        self.HealthStatusLabel = _Dn
        _AI("CHECKING", "Waiting for live API check")
    end
    function _Aj:CheckAvailability()
        if self.HealthCheckInProgress then
            _AI("CHECKING", "A status check is already running")
            return
        end
        _AP()
    end
    function _Aj:StartStatusMonitor()
        if self.StatusMonitorRunning then
            return
        end
        self.StatusMonitorRunning = true
        _AP()
        task.spawn(
            function()
                while self.StatusMonitorRunning do
                    task.wait(self.HealthCheckInterval)
                    if self.StatusMonitorRunning then
                        _AP()
                    end
                end
            end
        )
    end
    function _Aj:SetStatusLabel(_Do)
        self.StatusLabel = _Do
        _As("English (original). Select a target language.")
    end
    function _Aj:SetLanguage(_Dp)
        local _Dq = self.Languages[tostring(_Dp)]
        if not _Dq then
            for _Dr, _Ds in pairs(self.Languages) do
                if _Ds == tostring(_Dp) then
                    _Dp, _Dq = _Dr, _Ds
                    break
                end
            end
        end
        if not _Dq then
            return false
        end
        self.TargetName = _Dp
        self.TargetCode = _Dq
        if not self.QuotaBlocked then
            self.RequestBlocked = false
            self.LastError = nil
        end
        self.Generation += 1
        table.clear(self.Queue)
        self.Pending = {}
        _Dg()
        if self.Enabled and _Dq ~= "en" then
            self:Refresh()
        else
            _As("English (original)")
        end
        return true
    end
    function _Aj:SetEnabled(_Dt)
        self.Enabled = _Dt == true
        self.Generation += 1
        table.clear(self.Queue)
        self.Pending = {}
        if not self.Enabled then
            _Dg()
            _As("Auto Translate disabled")
        elseif self.TargetCode ~= "en" then
            self:Refresh()
        else
            _As("Enabled | choose a target language")
        end
    end
    function _Aj:Refresh()
        if self.QuotaBlocked then
            _As("Daily free quota reached; try again after reset")
            return
        end
        if not self.Enabled then
            _As("Auto Translate is disabled")
            return
        end
        if self.TargetCode == "en" then
            _Dg()
            _As("English (original)")
            return
        end
        self.RequestBlocked = false
        self.LastError = nil
        self.Generation += 1
        table.clear(self.Queue)
        self.Pending = {}
        local _Du = 0
        for _Dv, _Dw in pairs(self.Originals) do
            if _Dv and _Dv.Parent and not _Bl(_Dv) then
                _CF(_Dv, _Dw, self.TargetCode, "Text")
                _Du += 1
            end
        end
        for _Dx, _Dy in pairs(self.OriginalPlaceholders) do
            if _Dx and _Dx.Parent and not _Bl(_Dx) then
                _CF(_Dx, _Dy, self.TargetCode, "PlaceholderText")
                _Du += 1
            end
        end
        _As(string.format("%s | scanning %d text items", self.TargetName, _Du))
    end
    function _Aj:TranslateTest(_Dz)
        _Dz = tostring(_Dz or "")
        if _Dz == "" then
            if _nV then
                _nV.new("MyMemory", "Enter some text to test first.", 4)
            end
            return
        end
        if self.TargetCode == "en" then
            if _nV then
                _nV.new("MyMemory", "Choose a target language first.", 4)
            end
            return
        end
        _Cp(
            _Dz, self.TargetCode, nil,
            function(_DA, _DB)
                if _DB then
                    if _nV then
                        _nV.new("MyMemory", "Translation failed: " .. tostring(_DB), 6)
                    end
                else
                    local _DC = "Translation result: " .. tostring(_DA)
                    self.SkipTexts[_DC] = (self.SkipTexts[_DC] or 0) + 1
                    if _nV then
                        _nV.new("MyMemory: " .. self.TargetName, _DC, 8)
                    end
                end
            end
        )
    end
    function _Aj:Start()
        local _DD = 0
        local _DE = _bO.LocalPlayer and _bO.LocalPlayer:FindFirstChildOfClass("PlayerGui")
        if _DE then
            _Dc(_DE:FindFirstChild("XexroUI"))
        end
        _Dc(_bU:FindFirstChild("XexroUI"))
        for _DF, _DG in ipairs(_bM.Guis or {}) do
            if _DG and _DG.Parent then
                _Dc(_DG)
            end
        end
        local _DH = {
            _Ah.SpamUI and _Ah.SpamUI.ScreenGui, _Ah.TriggerBotUI and _Ah.TriggerBotUI.ScreenGui,
            _Ah.BallStats and _Ah.BallStats.ScreenGui, _Ah.StatsUI and _Ah.StatsUI.ScreenGui,
        }
        for _DI, _DJ in ipairs(_DH) do
            if _DJ and _DJ.Parent then
                _Dc(_DJ)
            end
        end
        for _DK in pairs(self.Roots) do
            _DD += 1
        end
        _As(string.format("Ready | %d GUI layers | no API token required", _DD))
        self:StartStatusMonitor()
    end
    function _Aj:ClearCache()
        table.clear(self.Cache)
        _Ar()
        _As("Translation cache cleared")
    end
    function _Aj:Stop()
        self.Generation += 1
        self.StatusMonitorRunning = false
        _Ar()
        table.clear(self.Queue)
        self.Pending = {}
        self.Enabled = false
        for _DL, _DM in ipairs(self.Connections) do
            pcall(
                function()
                    _DM:Disconnect()
                end
            )
        end
        table.clear(self.Connections)
    end
    _Ak()
    return _Aj
end)()
local _DO = {
    Spamming = {Speed = 0, LastRepeat = 0, RepeatedAmount = 0,}
}
local _DP = {}
local _DQ = {}
local _DR = {}
local _DS = {}
local _DT = {Rate = 180, FEMode = false, Cache = {}}
local _DU = nil
local _DV = nil
local _DW = nil
local function _DX()
    return _on.Player.LocalPlayer.Character
end
local function _DY()
    local _DZ = _DX()
    return _DZ and _DZ:FindFirstChildOfClass("Humanoid")
end
local function _Ea(_Eb, _Ec)
    local _Ed = _Ec or _Eb:GetAttribute("StopFadeTime")
    _Eb:Stop(_Ed)
end
local function _Ee(_Ef)
    local _Eg = _Ef:GetAttribute("PlayFadeTime")
    local _Eh = _Ef:GetAttribute("PlayWeight")
    local _Ei = _Ef:GetAttribute("PlaySpeed")
    _Ef:Play(_Eg, _Eh, _Ei)
end
local function _Ej(_Ek)
    local _El = _DX()
    if not _El then
        return nil
    end
    if not _Ek then
        return _nW.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
    end
    if _DT.Cache[_Ek] then
        return _DT.Cache[_Ek]
    end
    local _Em, _En = pcall(
        function()
            return _bN.Shared.ReplicatedInstances.Swords.GetSword:Invoke(_Ek)
        end
    )
    if not _Em or not _En or type(_En) ~= "table" then
        _DT.Cache[_Ek] = _nW.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
        return _DT.Cache[_Ek]
    end
    if not _En.AnimationType or type(_En.AnimationType) ~= "string" then
        _DT.Cache[_Ek] = _nW.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
        return _DT.Cache[_Ek]
    end
    local _Eo = _nW.SwordAPI.Collection
    for _Ep, _Eq in pairs(_Eo:GetChildren()) do
        if _Eq.Name == _En.AnimationType then
            local _Er = _Eq:FindFirstChild("GrabParry") or _Eq:FindFirstChild("Grab")
            if _Er then
                _DT.Cache[_Ek] = _Er
                return _Er
            end
        end
    end
    _DT.Cache[_Ek] = _nW.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
    return _DT.Cache[_Ek]
end
local _Es = 0
local _Et = false
local function _Eu()
    local _Ev = true
    local _Ew = _on.Player.LocalPlayer
    local _Ex = _DX()
    if not _Ex then
        _Ev = false
    end
    if _Ex:GetAttribute("Stunned") then
        _Ev = false
    end
    local _Ey = _Ew:GetAttribute("LobbyTraining") and (_Ex.Parent == workspace.Dead and true or false)
    if _Ex.Parent ~= _bV.Alive and not (_nW.DebugFlags.LobbyParry or (_Ew:GetAttribute("LobbyParry") or _Ey)) then
        _Ev = false
    end
    if _Ex:GetAttribute("DoNotParry") or _Ex:GetAttribute("ChargingAdrenaline") and _Ew.Upgrades["Qi-Charge"].Value < 2 then
        _Ev = false
    end
    if _Ew:GetAttribute("LobbyParry") and _Ew:GetAttribute("InLobbyParryCooldown") then
        _Ev = false
    end
    local _Ez = _on.Config.ParrySettings.SafeMode
    local _EA = (_Ev and _Ez) or not _Ez
    if not _EA then
        return
    end
    local _EB = _DY()
    if not _EB then
        return
    end
    local _EC = nil
    if _os.Enabled and _os.Targets.SwordAnimation.Enabled and _os.Targets.SwordAnimation.AnimationName ~= "" then
        _EC = _os.Targets.SwordAnimation.AnimationName
    else
        local _ED = _DX()
        if not _ED then
            return
        end
        _EC = _ED:GetAttribute("CurrentlyEquippedSword")
    end
    local _EE = _Ej(_EC)
    if not _EE then
        _EE = _nW.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
        if not _EE then
            return
        end
    end
    for _EF, _EG in pairs(_EB.Animator:GetPlayingAnimationTracks()) do
        if _EG.Name == "GrabParry" or _EG.Name == "Grab" then
            if not _on.Config.Animation.AnimationSpammingMode and not _DT.FEMode then
                _EG.TimePosition = 0
            end
            _Ea(_EG)
        elseif _EG.Name == "SuccessParry" or _EG.Name == "Success" then
            if _on.Config.Animation.AnimationSpammingMode and not _DT.FEMode then
                _EG.TimePosition = 0
            end
            _Ea(_EG)
        end
    end
    _on.Config.Animation.GrabParry = _EB.Animator:LoadAnimation(_EE)
    _Ee(_on.Config.Animation.GrabParry)
end
local _EH = 0
local function _EI()
    if os.clock() - _EH >= (1 / _DT.Rate) then
        _EH = os.clock()
        if ((os.clock() - _Es) >= 0.1) or _Et or _on.Config.Animation.AnimationSpammingMode then
            _Es = os.clock()
            _Et = false
            _Eu()
        end
    end
end
_bM:Track(
    _bQ.InputBegan:Connect(
        function(_EJ, _EK)
            _on.Global.LastInput = _EJ.UserInputType
        end
    )
)
do
    _os.System.functions.setSword = function()
        pcall(
            function()
                debug.setupvalue(_os.System.OriginalEquipSwordTo, 3, false)
            end
        )
        if _os.Targets.SwordModel.Enabled and _os.Targets.SwordModel.ModelName ~= "" then
            _nW.swordInstances:EquipSwordTo(_DX(), _os.Targets.SwordModel.ModelName)
        end
        if _os.Targets.SwordAnimation.Enabled and _os.Targets.SwordAnimation.AnimationName ~= "" and _nW.SwordController then
            _nW.SwordController:SetSword(_os.Targets.SwordAnimation.AnimationName)
        end
    end
    _os.System.functions.getSlashName = function(_EL)
        local _EM = _nW.swordInstances:GetSword(_EL)
        return (_EM and _EM.SlashName) or "SlashEffect"
    end
    _os.System.functions.updateSword = function()
        if _os.Targets.SwordFX.Enabled and _os.Targets.SwordFX.FXName ~= "" then
            _os.System.SlashName = _os.System.functions.getSlashName(_os.Targets.SwordFX.FXName)
        end
        _os.System.functions.setSword()
    end
end
local function _EN(_EO, _EP)
    local _EQ = {}
    local _ER
    local _ES = _bQ.TouchEnabled and not _bQ.MouseEnabled
    local _ET = _on.Global.LastInput and (_on.Global.LastInput == Enum.UserInputType.MouseButton1 or _on.Global.LastInput == Enum.UserInputType.MouseButton2 or _on.Global.LastInput == Enum.UserInputType.Keyboard)
    if _ET and not _ES then
        local _EU = _bQ:GetMouseLocation()
        _ER = {_EU.X, _EU.Y}
    else
        local _EV = _nW.CurrentCamera.ViewportSize
        _ER = {_EV.X / 2, _EV.Y / 2}
    end
    if _EP then
        for _EW, _EX in workspace.Dead:GetChildren() do
            local _EY = _bO:GetPlayerFromCharacter(_EX)
            if _EY and (_EY:GetAttribute("LobbyTraining") and _EX.PrimaryPart) then
                _EQ[_EX.Name] = _nW.CurrentCamera:WorldToScreenPoint(_EX.PrimaryPart.Position)
            end
        end
        for _EZ, _Fa in _bT:GetTagged("LobbyTrainingTarget") do
            _EQ[_Fa.Name] = _nW.CurrentCamera:WorldToScreenPoint(_Fa.Position)
        end
    else
        local _Fb = _bV:GetAttribute("CurrentlySelectedMode")
        if _Fb == "Hovergoal" or _Fb == "Soccer" then
            local _Fc
            if _nW.ThreadSafeTargetingHelper.GetPlayerTeam(_on.Player.LocalPlayer) == 1 then
                _Fc = 2
            else
                _Fc = 1
            end
            for _Fd, _Fe in _bT:GetTagged("HovergoalGoal") do
                if _Fe.Name == ("Goal%*"):format((tostring(_Fc))) then
                    _EQ[_Fe.Name] = _nW.CurrentCamera:WorldToScreenPoint(_Fe.Target.Position)
                    break
                end
            end
            for _Ff, _Fg in _bV.Alive:GetChildren() do
                if _Fg.PrimaryPart and _Fg:GetAttribute("IsTheRisingZombie") then
                    _EQ[_Fg.Name] = _nW.CurrentCamera:WorldToScreenPoint(_Fg.PrimaryPart.Position)
                end
            end
        else
            for _Fh, _Fi in _bV.Alive:GetChildren() do
                if _Fi.PrimaryPart then
                    _EQ[_Fi.Name] = _nW.CurrentCamera:WorldToScreenPoint(_Fi.PrimaryPart.Position)
                end
            end
        end
    end
    if _EO == "Camera" then
        return {_nW.CurrentCamera.CFrame, _EQ, _ER}
    elseif _EO == "Straight" then
        local _Fj = nil
        local _Fk = math.huge
        local _Fl = Vector2.new(_ER[1], _ER[2])
        if _EP then
            for _Fm, _Fn in workspace.Dead:GetChildren() do
                local _Fo = _bO:GetPlayerFromCharacter(_Fn)
                if _Fo and (_Fo:GetAttribute("LobbyTraining") and _Fn:FindFirstChild("HumanoidRootPart")) then
                    local _Fp, _Fq = _nW.CurrentCamera:WorldToScreenPoint(_Fn.PrimaryPart.Position)
                    if _Fq then
                        local _Fr = Vector2.new(_Fp.X, _Fp.Y)
                        local _Fs = (_Fl - _Fr).Magnitude
                        if _Fs < _Fk then
                            _Fk = _Fs
                            _Fj = _Fn
                        end
                    end
                end
            end
            for _Ft, _Fu in _bT:GetTagged("LobbyTrainingTarget") do
                local _Fv, _Fw = _nW.CurrentCamera:WorldToScreenPoint(_Fu.Position)
                if _Fw then
                    local _Fx = Vector2.new(_Fv.X, _Fv.Y)
                    local _Fy = (_Fl - _Fx).Magnitude
                    if _Fy < _Fk then
                        _Fk = _Fy
                        _Fj = _Fu
                    end
                end
            end
        else
            local _Fz = _bV:GetAttribute("CurrentlySelectedMode")
            if _Fz == "Hovergoal" or _Fz == "Soccer" then
                local _FA
                if _nW.ThreadSafeTargetingHelper.GetPlayerTeam(_on.Player.LocalPlayer) == 1 then
                    _FA = 2
                else
                    _FA = 1
                end
                for _FB, _FC in _bT:GetTagged("HovergoalGoal") do
                    if _FC.Name == ("Goal%*"):format((tostring(_FA))) then
                        local _FD, _FE = _nW.CurrentCamera:WorldToScreenPoint(_FC.Target.Position)
                        if _FE then
                            local _FF = Vector2.new(_FD.X, _FD.Y)
                            local _FG = (_Fl - _FF).Magnitude
                            if _FG < _Fk then
                                _Fk = _FG
                                _Fj = _FC.Target
                            end
                        end
                        break
                    end
                end
                for _FH, _FI in _bV.Alive:GetChildren() do
                    if _FI.PrimaryPart and _FI:GetAttribute("IsTheRisingZombie") then
                        local _FJ, _FK = _nW.CurrentCamera:WorldToScreenPoint(
                            _FI.PrimaryPart.Position
                        )
                        if _FK then
                            local _FL = Vector2.new(_FJ.X, _FJ.Y)
                            local _FM = (_Fl - _FL).Magnitude
                            if _FM < _Fk then
                                _Fk = _FM
                                _Fj = _FI
                            end
                        end
                    end
                end
            else
                for _FN, _FO in _bV.Alive:GetChildren() do
                    if _FO.PrimaryPart then
                        local _FP, _FQ = _nW.CurrentCamera:WorldToScreenPoint(
                            _FO.PrimaryPart.Position
                        )
                        if _FQ then
                            local _FR = Vector2.new(_FP.X, _FP.Y)
                            local _FS = (_Fl - _FR).Magnitude
                            if _FS < _Fk then
                                _Fk = _FS
                                _Fj = _FO
                            end
                        end
                    end
                end
            end
        end
        if _Fj and _Fj.PrimaryPart then
            return {CFrame.new(_DX().PrimaryPart.Position, _Fj.PrimaryPart.Position), _EQ, _ER}
        else
            return {_nW.CurrentCamera.CFrame, _EQ, _ER}
        end
    elseif _EO == "Up" then
        local _FT = _nW.CurrentCamera.CFrame.UpVector * 1e9
        return {
            CFrame.new(_nW.CurrentCamera.CFrame.Position, _nW.CurrentCamera.CFrame.Position + _FT),
            _EQ, _ER
        }
    elseif _EO == "Down" then
        local _FU = _nW.CurrentCamera.CFrame.UpVector * -1e9
        return {
            CFrame.new(_nW.CurrentCamera.CFrame.Position, _nW.CurrentCamera.CFrame.Position + _FU),
            _EQ, _ER
        }
    elseif _EO == "Left" then
        local _FV = _nW.CurrentCamera.CFrame.RightVector * -1e9
        return {
            CFrame.new(_nW.CurrentCamera.CFrame.Position, _nW.CurrentCamera.CFrame.Position + _FV),
            _EQ, _ER
        }
    elseif _EO == "Right" then
        local _FW = _nW.CurrentCamera.CFrame.RightVector * 1e9
        return {
            CFrame.new(_nW.CurrentCamera.CFrame.Position, _nW.CurrentCamera.CFrame.Position + _FW),
            _EQ, _ER
        }
    elseif _EO == "Backward" then
        local _FX = _nW.CurrentCamera.CFrame.LookVector * -1e9
        return {
            CFrame.new(_nW.CurrentCamera.CFrame.Position, _nW.CurrentCamera.CFrame.Position + _FX),
            _EQ, _ER
        }
    elseif _EO == "Random" then
        local _FY = Vector3.new(
            math.random(-1e9, 1e9), math.random(-1e9, 1e9), math.random(-1e9, 1e9)
        )
        return {
            CFrame.new(_nW.CurrentCamera.CFrame.Position, _nW.CurrentCamera.CFrame.Position + _FY),
            _EQ, _ER
        }
    elseif _EO == "Accelerate" then
        local _FZ = _nW.CurrentCamera.CFrame.LookVector * 10 + Vector3.new(
            0, 7, 0
        )
        return {
            CFrame.new(_nW.CurrentCamera.CFrame.Position, _nW.CurrentCamera.CFrame.Position + _FZ),
            _EQ, _ER
        }
    elseif _EO == "Decelerate" then
        local _Ga = Vector3.new(0, -1, 0) * 1e9
        return {
            CFrame.new(_nW.CurrentCamera.CFrame.Position, _nW.CurrentCamera.CFrame.Position + _Ga),
            _EQ, _ER
        }
    else
        return {_nW.CurrentCamera.CFrame, _EQ, _ER}
    end
end
local _Gb = 0.01
local _Gc = {Default = 0, AutoSpam = 0, ManualSpam = 0,}
local _Gd = false
local _Ge = nil
local _Gf = false
local function _Gg()
    local function _Gh(_Gi)
        if type(_Gi) ~= "table" then
            return _Gi, nil
        end
        local _Gj = rawget(_Gi, 4)
        if _Gj ~= nil then
            return _Gj, 4
        end
        for _Gk, _Gl in pairs(_Gi) do
            if _Gl ~= nil then
                return _Gl, _Gk
            end
        end
        return nil, 4
    end
    local function _Gm(_Gn)
        if typeof(_Gn) == "buffer" then
            return true
        end
        if buffer and buffer.len then
            local _Go, _Gp = pcall(buffer.len, _Gn)
            return _Go and type(_Gp) == "number"
        end
        return false
    end
    local function _Gq(_Gr)
        if type(_Gr) ~= "function" then
            return {}
        end
        local _Gs, _Gt = pcall(debug.getupvalues, _Gr)
        if _Gs and type(_Gt) == "table" then
            return _Gt
        end
        return {}
    end
    local function _Gu(_Gv)
        if type(_Gv) ~= "table" then
            return false
        end
        local _Gw = _Gh(rawget(_Gv, 1))
        local _Gx = _Gh(rawget(_Gv, 3))
        local _Gy = _Gh(rawget(_Gv, 4))
        local _Gz = _Gh(rawget(_Gv, 13))
        return type(_Gw) == "number" and type(rawget(_Gv, 2)) == "function" and _Gm(
            _Gx
        ) and _Gm(_Gy) and type(rawget(_Gv, 5)) == "function" and type(
            rawget(_Gv, 6)
        ) == "function" and type(rawget(_Gv, 7)) == "function" and type(
            rawget(_Gv, 8)
        ) == "function" and type(rawget(_Gv, 9)) == "function" and typeof(_Gz) == "Instance" and _Gz:IsA("RemoteEvent")
    end
    local function _GA(_GB)
        if type(_GB) ~= "function" then
            return nil
        end
        local _GC = _Gq(_GB)
        if _Gu(_GC[31]) then
            return _GC[31]
        end
        for _GD, _GE in pairs(_GC) do
            if _Gu(_GE) then
                return _GE
            end
        end
        return nil
    end
    local function _GF(_GG)
        local _GH = _Gq(_GG)
        local _GI = _GH[31]
        if type(_GI) == "table" and type(rawget(_GI, 5)) == "function" then
            local _GJ = _GA(rawget(_GI, 5))
            if _GJ then
                return _GJ
            end
        end
        for _GK, _GL in pairs(_GH) do
            if type(_GL) == "table" and type(rawget(_GL, 5)) == "function" then
                local _GM = _GA(rawget(_GL, 5))
                if _GM then
                    return _GM
                end
            end
        end
        return nil
    end
    local _GN = _bN:WaitForChild("Controllers", 10)
    local _GO = _GN and _GN:WaitForChild("SwordsController \012", 10)
    local _GP = _GO and _GO:WaitForChild("PRY", 10)
    assert(_GP, "PRY ModuleScript was not found")
    local _GQ = require(_GP)
    local _GR = _GF(_GQ)
    assert(_GR, "PRY protocol table not resolved (structure may have changed)")
    local _GS, _GT, _GU, _GV =
        rawget(_GR, 1), rawget(_GR, 2), rawget(_GR, 3),
        rawget(_GR, 4)
    local _GW, _GX, _GY =
        rawget(_GR, 5), rawget(_GR, 6), rawget(_GR, 7)
    local _GZ, _Ha, _Hb =
        rawget(_GR, 8), rawget(_GR, 9), rawget(_GR, 10)
    local _Hc = _Gh(rawget(_GR, 13))
    assert(typeof(_Hc) == "Instance" and _Hc:IsA("RemoteEvent"), "PRY remote not resolved")
    local _Hd = require(_bN.Packages.Replion).Client:WaitReplion("Data")
    local _He = require(_bN.ServerInfo)
    local _Hf = require(_bN.Shared.UniverseIds)
    local _Hg = {1.5, 1.25, 1, 0.75, 0.625}
    local _Hh, _Hi = 0, 1.5
    return function(_Hj, _Hk, _Hl)
        local _Hm, _Hn = _Gh(_GS);
        _Hn = _Hn or 4
        local _Ho, _Hp = _Gh(_GU);
        _Hp = _Hp or 4
        local _Hq, _Hr = _Gh(_GV);
        _Hr = _Hr or 4
        local _Hs = os.clock()
        if _Hs - _Hh > 0.1 then
            local _Ht = _Hd:Get("TotalStats.Kills") or 0
            local _Hu = _Hg[(_Hd:Get("timesParried") or 0) + 1] or 0.5
            local _Hv = not _He.isDungeonsMatchServer() and game.PlaceId ~= _Hf.RankedMatches.PlaceId and game.PlaceId ~= _Hf.RankedMatchesNoAbility.PlaceId and not _He.isMedalServer(
            ) and not _He.isClanWarServer() and not _He.isTournamentMatchServer() and require(
                _bN.Common.Utils
            ).FFlag.GetInstantFFlag("NoobParryEnabled", true)
            if _Hv then
                _Hu = _Ht < 20 and _Hu * _Ht / 20 or _Hu
            end
            _Hh, _Hi = _Hs, _Hu
        end
        local _Hw = _Hi
        local _Hx = {_Hw, _Hj, _Hk, _Hl, false}
        local _Hy = _GT(_Ho, _Hq)
        local _Hz = (tonumber(rawget(_GS, _Hn)) or 0) + 1
        local _HA = math.floor(workspace:GetServerTimeNow() * 100)
        local _HB = _GW(table.unpack(_Hx, 1, 5))
        local _HC = _GZ(_Hz, _HA, "OK", _HB)
        local _HD = _GX(_GY(_Hy, _HC))
        local _HE = _Ha(32)
        local _HF = _GT(_Hy, _HE)
        local _HG = table.pack(pcall(_Hb, _Hz, _HA, _HD, _HB))
        local _HH, _HI
        if _HG[1] then
            local _HJ = _HG.n - 1
            _HI = 0
            for _HK = _HJ, 1, -1 do
                if _HG[_HK + 1] ~= nil then
                    _HI = _HK
                    break
                end
            end
            _HH = {}
            for _HL = 1, _HI do
                _HH[_HL] = _HG[_HL + 1]
            end
        end
        if not _HH or _HI == 0 then
            _HH, _HI = {_Hz, _HD, _HB, _HA}, 4
        end
        local _HM = {}
        for _HN = 1, _HI do
            _HM[_HN] = _HH[_HN]
        end
        for _HO = 1, 5 do
            _HM[_HI + _HO] = _Hx[_HO]
        end
        _Hc:FireServer(table.unpack(_HM, 1, _HI + 5))
        rawset(_GS, _Hn, _Hz)
        rawset(_GU, _Hp, _HF)
        rawset(_GV, _Hr, _HE)
        return true
    end
end
task.spawn(
    function()
        local _HP, _HQ = pcall(_Gg)
        if _HP and type(_HQ) == "function" then
            _Ge = _HQ
            _Gf = true
            print("[Apex] PRY protocol resolved (seq/MAC/rotating keys)")
        else
            warn("[Apex] PRY protocol resolution failed: " .. tostring(_HQ))
        end
    end
)
local _HR
local function _HS(_HT, _HU, _HV)
    if type(_HR) == "function" and _HR() then
        return false
    end
    local _HW = _HT
    if type(_HW) ~= "table" or typeof(_HW[1]) ~= "CFrame" or type(
        _HW[2]
    ) ~= "table" or type(_HW[3]) ~= "table" then
        warn("[Apex] ParryData is invalid; send skipped")
        return false
    end
    if not _Ge then
        if not _Gf then
            warn("[Apex] PRY sender is not ready yet")
        end
        return false
    end
    local _HX = (_HV == "AutoSpam" or _HV == "ManualSpam") and _HV or "Default"
    local _HY = os.clock()
    local _HZ = _Gc[_HX] or 0
    if not _HU and _HY - _HZ < _Gb then
        return false
    end
    if _Gd then
        return false
    end
    _Gd = true
    _Gc[_HX] = _HY
    local _Ia, _Ib = pcall(_Ge, _HW[1], _HW[2], _HW[3])
    _Gd = false
    if not _Ia then
        warn("[Apex] PRY send failed: " .. tostring(_Ib))
    end
    return _Ia
end
local _Id = function(_Ic)
    _HS(_Ic)
end
local function _Ie()
    local _If = true
    local _Ig = _on.Player.LocalPlayer
    local _Ih = _DX()
    local _Ii = false
    if _Ih then
        if _Ih:GetAttribute("Stunned") then
            _If = false
        end
        _Ii = _Ig:GetAttribute("LobbyTraining") and (_Ih.Parent == workspace.Dead and true or false)
        if _Ih.Parent ~= _bV.Alive and not (_nW.DebugFlags.LobbyParry or (_Ig:GetAttribute(
            "LobbyParry"
        ) or _Ii)) then
            _If = false
        end
        if _Ih:GetAttribute("DoNotParry") or _Ih:GetAttribute("ChargingAdrenaline") and _Ig.Upgrades["Qi-Charge"].Value < 2 then
            _If = false
        end
    else
        _If = false
    end
    if _Ig:GetAttribute("LobbyParry") and _Ig:GetAttribute("InLobbyParryCooldown") then
        _If = false
    end
    local _Ij = _on.Config.ParrySettings.SafeMode
    local _Ik = (_If and _Ij) or not _Ij
    if not _Ik then
        return nil
    end
    return _EN(_on.Config.ParrySettings.ParryCurveDirection, _Ii)
end
local function _Il()
    if _on.Global.Parries <= 7 then
        _on.Global.Parries += 1
        task.delay(
            0.5,
            function()
                if _on.Global.Parries > 0 then
                    _on.Global.Parries -= 1
                end
            end
        )
    end
end
local _Ip = function()
    if _HR() then
        return false
    end
    local _Im = _on.Config.ParrySettings.ParryMethod
    if _Im == "Blatant" then
        local _In = _Ie()
        if _In then
            _Id(_In)
        end
    elseif _Im == "Legit" then
        local _Io = _on.Player.LocalPlayer.PlayerGui.Hotbar.Block
        firesignal(_Io.Activated)
    end
    _Il()
end
local _IB = function(_Iq)
    if _HR() then
        return 0
    end
    _Iq = math.clamp(math.floor(tonumber(_Iq) or 0), 0, 18)
    if _Iq <= 0 then
        return 0
    end
    local _Ir = _on.Config.ParrySettings.ParryMethod
    local _Is = 0
    if _Ir == "Legit" then
        local _It, _Iu = pcall(
            function()
                return _on.Player.LocalPlayer.PlayerGui.Hotbar.Block
            end
        )
        if not _It or not _Iu then
            return 0
        end
        for _Iv = 1, math.min(_Iq, 3) do
            local _Iw = pcall(firesignal, _Iu.Activated)
            if not _Iw then
                break
            end
            _Is += 1
            _Il()
        end
        return _Is
    end
    for _Ix = 1, _Iq do
        local _Iz, _IA = pcall(
            function()
                local _Iy = _Ie()
                if not _Iy then
                    return false
                end
                return _HS(_Iy, true, "AutoSpam")
            end
        )
        if not _Iz or not _IA then
            break
        end
        _Is += 1
        _Il()
    end
    return _Is
end
local function _IC()
    local _ID = {}
    for _IE, _IF in pairs(_on.Balls:GetChildren()) do
        if _IF:GetAttribute("realBall") then
            table.insert(_ID, _IF)
        end
    end
    return _ID
end
local function _IG()
    local _IH = {}
    for _II, _IJ in pairs(_bV:WaitForChild("TrainingBalls"):GetChildren()) do
        if _IJ:GetAttribute("realBall") then
            table.insert(_IH, _IJ)
        end
    end
    return _IH
end
local function _IK(_IL, _IM, _IN)
    return _IL + (_IM - _IL) * _IN
end
local _IO = {Data = {}, LastParry = 0, TrackedBall = nil, RealPosition = nil,}
do
    local _IP = _bN:FindFirstChild("Packages")
    local _IQ = _IP and _IP:FindFirstChild("_Index")
    local _IR = _IQ and _IQ:FindFirstChild("sleitnick_net@0.1.0")
    local _IS = _IR and _IR:FindFirstChild("net")
    if _IS then
        for _IT, _IU in ipairs(_IS:GetChildren()) do
            if _IU:IsA("UnreliableRemoteEvent") and _IU.Name ~= "URE/ReplicateBallPosition" then
                _bM:Track(
                    _IU.OnClientEvent:Connect(
                        function(_IV, _IW)
                            if not _IV or typeof(_IV) ~= "Instance" or not _IV.Parent then
                                if _IV == _IO.TrackedBall then
                                    _IO.TrackedBall = nil
                                    _IO.RealPosition = nil
                                end
                                return
                            end
                            if typeof(_IW) == "Vector3" then
                                _IO.TrackedBall = _IV
                                _IO.RealPosition = _IW
                            end
                        end
                    )
                )
            end
        end
    end
end
local function _IX(_IY)
    if _IY == _IO.TrackedBall and _IO.RealPosition then
        return _IO.RealPosition
    end
    return _IY.Position
end
local function _IZ()
    local _Ja, _Jb = pcall(
        function()
            return _bP.Network.ServerStatsItem["Data Ping"]:GetValue()
        end
    )
    return _Ja and _Jb or _on.Player.LocalPlayer:GetNetworkPing() * 1000
end
local function _Jc()
    local _Jd = _bV:FindFirstChild("Alive")
    if not _Jd then
        return nil
    end
    for _Je, _Jf in ipairs(_Jd:GetChildren()) do
        if _Jf.Name:find("ENCRYPTED CLONE", 1, true) then
            return _Jf
        end
    end
    return nil
end
local function _Jg(_Jh)
    local _Ji = _IO.Data[_Jh]
    if _Ji then
        return _Ji
    end
    local _Jj = _on.Player.LocalPlayer.Name
    local _Jk = {
        Curving = 0, Lerp_Radians = 0, Last_Warping = 0,
        Dot = 0, Flips = 0, Flip_Time = 0,
        Backward_Dot = 0, Backward_Flips = 0,
        Backward_Flip_Time = 0, Returned = false, Target_Count = 0,
    }
    _IO.Data[_Jh] = _Jk
    local function _Jl()
        local _Jm = _Jh:GetAttribute("from")
        local _Jn = _Jc()
        local _Jo = _Jn and _Jn.Name
        if _Jm == _Jj and _Jk.First_Hit then
            _Jk.Returned = true
        elseif _Jm and _Jm ~= "" and _Jm ~= _Jj and _Jm ~= _Jo then
            _Jk.First_Hit = _Jk.First_Hit or _Jm
            _Jk.Returned = false
        end
    end
    _bM:Track(_Jh:GetAttributeChangedSignal("from"):Connect(_Jl))
    _bM:Track(
        _Jh:GetAttributeChangedSignal("target"):Connect(
            function()
                _on.Global.AutoParryParried = false
                _Jk.Target_Count += 1
            end
        )
    )
    _bM:Track(
        _Jh.AncestryChanged:Connect(
            function(_Jp, _Jq)
                if _Jq == nil then
                    _IO.Data[_Jh] = nil
                end
            end
        )
    )
    _Jl()
    return _Jk
end
local function _Jr()
    local _Js = _on.Player.LocalPlayer.Name
    for _Jt, _Ju in ipairs(_IC()) do
        if _Ju:GetAttribute("target") == _Js then
            return _Ju
        end
    end
end
local function _Jv(_Jw)
    _Jw = _Jw or _Jr()
    local _Jx = _on.Player.LocalPlayer
    local _Jy = _Jx.Character
    local _Jz = _Jy and _Jy.PrimaryPart
    if not _Jw or not _Jz or _Jw:GetAttribute("target") ~= _Jx.Name then
        return false
    end
    local _JA = _Jw:FindFirstChild("zoomies")
    if not _JA then
        return false
    end
    local _JB = _JA.VectorVelocity
    local _JC = _IX(_Jw)
    local _JD = _Jz.Position - _JC
    local _JE = _JB.Magnitude
    local _JF = _JD.Magnitude
    if _JE < 0.001 or _JF < 0.001 then
        return false
    end
    local _JG = _Jg(_Jw)
    local _JH = _JB.Unit
    local _JI = _JD.Unit
    local _JJ = _JI:Dot(_JH)
    local _JK = math.min(_JE / 100, 40)
    local _JL = _JH - _JB
    local _JM = _JL.Magnitude > 0.001 and math.clamp(
        _JJ - _JI:Dot(_JL.Unit), -1, 1
    ) or _JJ
    local _JN = _IZ()
    local _JO = 0.5 - _JN / 1000
    local _JP = 20 * math.max(_JJ, 0)
    local _JQ = math.max(0, _JF / _JE - _JN / 1000)
    local _JR = 15 - math.min(_JF / 1000, 15) + _JP + _JK
    local _JS = _Jz:FindFirstChild("SingularityCape")
    local _JT = math.rad(math.asin(math.clamp(_JJ, -1, 1)))
    local _JU = os.clock()
    if not _JS and math.sign(_JJ) ~= math.sign(_JG.Dot) then
        if _JU - _JG.Flip_Time < 0.2 then
            _JG.Flips += 1
        else
            _JG.Flips = 0
        end
        _JG.Flip_Time = _JU
    end
    _JG.Dot = _JJ
    _JG.Lerp_Radians = _JG.Lerp_Radians + (_JT - _JG.Lerp_Radians) * 0.8
    if _JE > 100 and _JQ > _JN / 10 then
        _JR = math.max(_JR - 15, 15)
    end
    if _JG.Flips >= 5 then
        return false
    end
    if _JJ < 0 then
        return true
    end
    if _JF < _JR then
        return false
    end
    if _JM < _JO then
        return true
    end
    if _JG.Lerp_Radians < 0.018 then
        _JG.Last_Warping = tick()
    end
    if tick() - _JG.Last_Warping < _JQ / 1.5 then
        return true
    end
    if _JF > _JR and tick() - _JG.Curving < _JQ / 1.5 then
        return true
    end
    return _JJ < _JO
end
local function _JV(_JW)
    if game.PlaceId == 15264892126 then
        return false
    end
    local _JX = _bV:FindFirstChild("Alive")
    local _JY = _JX and #_JX:GetChildren() or 0
    if game.PlaceId == 13772394625 and _JY > 2 then
        return false
    end
    if not _bV:FindFirstChild("ShowdownActive") then
        return false
    end
    _JW = _JW or _Jr()
    local _JZ = _on.Player.LocalPlayer
    local _Ka = _JZ.Character
    local _Kb = _Ka and _Ka.PrimaryPart
    if not _JW or not _Kb or _JW:GetAttribute("target") ~= _JZ.Name then
        return false
    end
    local _Kc = _JW:FindFirstChild("zoomies")
    if not _Kc then
        return false
    end
    local _Kd = _IX(_JW)
    local _Ke = _Kc.VectorVelocity
    local _Kf = _Kb.Position - _Kd
    local _Kg = _Kf.Magnitude
    if _Kg < 0.001 or _Ke.Magnitude < 0.001 then
        return false
    end
    local _Kh = _Jg(_JW)
    local _Ki = _Kf.Unit:Dot(_Ke.Unit)
    local _Kj = os.clock()
    if math.sign(_Ki) ~= math.sign(_Kh.Backward_Dot) then
        if _Kj - _Kh.Backward_Flip_Time < 0.2 then
            _Kh.Backward_Flips += 1
        else
            _Kh.Backward_Flips = 0
        end
        _Kh.Backward_Flip_Time = _Kj
    end
    _Kh.Backward_Dot = _Ki
    local _Kk = _JW:GetAttribute("from")
    local _Kl = _Jc()
    local _Km = _Kl and _Kl.Name
    if _Km and _Kh.First_Hit and _Kh.First_Hit ~= _Km and _Kk == _Km and not _Kh.Returned and game.PlaceId == 15234596844 and _JY > 2 then
        return false
    end
    _Jv(_JW)
    local _Kn = _bV.CurrentCamera
    local _Ko = _Kn and _Kn.CFrame.LookVector or Vector3.zero
    local _Kp = Vector3.new(_Ko.X, 0, _Ko.Z)
    if _Kp.Magnitude > 0 and _Kp.Unit:Dot((_Kd - _Kb.Position).Unit) >= 0 and _Ki >= 0 then
        return false
    end
    local _Kq = (_Kf + _Ke * 0.15).Magnitude
    return (game.PlaceId == 15234596844 or _JY == 2) and _Kj - _IO.LastParry > 0.5 and _Kq > _Kg + 15.5 and _Kh.Backward_Flips < 6
end
_bM:Track(
    _bN.Remotes.ParrySuccessAll.OnClientEvent:Connect(
        function(_Kr, _Ks)
            local _Kt = _on.Player.LocalPlayer.Character
            local _Ku = _Kt and _Kt.PrimaryPart
            if not _Ku then
                return
            end
            for _Kv, _Kw in ipairs(_IC()) do
                local _Kx = _Kw:FindFirstChild("zoomies")
                if not _Kx then
                    continue
                end
                local _Ky = _Kx.VectorVelocity.Magnitude
                local _Kz = (_Ku.Position - _IX(_Kw)).Magnitude
                if _Ky < 0.001 or _Kz < 0.001 then
                    continue
                end
                local _KA = (_Ku.Position - _IX(_Kw)).Unit:Dot(_Kx.VectorVelocity.Unit)
                local _KB = _IZ()
                local _KC = math.min(_Ky / 100, 40)
                local _KD = _Kz / _Ky - _KB / 1000
                local _KE = _Ky > 100
                local _KF = 40 * math.max(_KA, 0)
                local _KG = 15 - math.min(_Kz / 1000, 15) + _KF + _KC
                if _KE and _KD > _KB / 10 then
                    _KG = math.max(_KG - 15, 15)
                end
                if _Ks ~= _Ku and _Kz > _KG then
                    _Jg(_Kw).Curving = tick()
                end
            end
        end
    )
)
local _KH = {
    Phantom = false, PhantomEvent = false, Dragon = false, DragonEpoch = 0,
    DragonPos = nil, DragonVel = nil, Fury = false, FuryBursting = false,
    TornadoTime = 0, DragonBalls = setmetatable({}, {__mode = "k"}),
    Staff = {Connection = nil, Detected = {}, RankCache = {}},
}
local function _KI()
    return _on.Config.ParrySettings.Detections
end
local function _KJ()
    _on.Global.AutoParryParried = false
end
local function _KK(_KL)
    local _KM = _KH.DragonBalls[_KL]
    if not _KM then
        _KM = {}
        _KH.DragonBalls[_KL] = _KM
    end
    return _KM
end
local function _KN()
    if _KH.FuryBursting then
        return
    end
    _KH.FuryBursting = true
    task.spawn(
        function()
            local _KO = _on.Config.ParrySettings
            local _KP, _KQ, _KR = 0, 0, os.clock()
            while _KH.Fury and _KO.Detections.SlashesofFury.Enabled and _KP < math.clamp(
                math.floor(_KO.SlashesofFuryDetectionMaxParryCount), 1, 100
            ) do
                local _KS = os.clock()
                _KQ += _KS - _KR
                _KR = _KS
                local _KT = math.clamp(_KO.SlashesofFuryDetectionParryDelay, 0.001, 0.25)
                local _KU = math.min(math.floor(_KQ / _KT), 8, 100 - _KP)
                if _KU > 0 then
                    _KQ -= _KU * _KT
                    for _KV = 1, _KU do
                        pcall(_Ip)
                        _KP += 1
                    end
                end
                _bR.Heartbeat:Wait()
            end
            _KH.FuryBursting = false
        end
    )
end
local function _KW(_KX)
    if not _KX then
        return
    end
    local _KY = _on.Player.LocalPlayer
    _bM:Track(
        _KX:GetAttributeChangedSignal("AbilityActive"):Connect(
            function()
                _KH.Fury = _KY:GetAttribute("CurrentlyEquippedAbility") == "Slashes of Fury" and _KX:GetAttribute(
                    "AbilityActive"
                ) == true
            end
        )
    )
    _bM:Track(
        _KX:GetAttributeChangedSignal("FuryCatch"):Connect(
            function()
                if _KX:GetAttribute("FuryCatch") == nil then
                    return
                end
                if _KI().SlashesofFury.Enabled and _KH.Fury then
                    _KN()
                end
            end
        )
    )
end
do
    local _KZ = _on.Player.LocalPlayer
    _KW(_KZ.Character)
    _bM:Track(
        _KZ.CharacterAdded:Connect(
            function(_La)
                _KH.Fury = false
                _KH.Phantom = false
                local _Lb = _bV:FindFirstChild("Runtime")
                _KH.Dragon = _Lb ~= nil and _Lb:FindFirstChild("GUARDIAN_DRAGON") ~= nil
                task.wait(0.1)
                _KW(_La)
            end
        )
    )
    local _Lc = _bN:FindFirstChild("Remotes")
    local _Ld = _Lc and _Lc:FindFirstChild("Phantom")
    if _Ld then
        _bM:Track(
            _Ld.OnClientEvent:Connect(
                function(_Le, _Lf)
                    if typeof(_Lf) == "Instance" and _Lf.Name == _KZ.Name then
                        _KH.PhantomEvent = true
                        task.delay(
                            0.35,
                            function()
                                _KH.PhantomEvent = false
                            end
                        )
                    end
                end
            )
        )
    end
    task.spawn(
        function()
            local _Lg = _bV:FindFirstChild("Runtime") or _bV:WaitForChild(
                "Runtime", 10
            )
            if not _Lg then
                return
            end
            local function _Lh(_Li)
                if not _Li or _Li.Name ~= "GUARDIAN_DRAGON" then
                    return
                end
                _KH.Dragon = false
                local _Lj = 0
                for _Lk, _Ll in ipairs(_IC()) do
                    local _Lm = _Ll.Parent and _Ll:FindFirstChild("zoomies")
                    if _Lm then
                        _Lj = math.max(_Lj, _Lm.VectorVelocity.Magnitude)
                    end
                end
                local _Ln = _Lj < 136 and 0.67 or 0.37
                task.delay(
                    _Ln,
                    function()
                        if _Li.Parent == _Lg then
                            _KH.Dragon = true
                            _KH.DragonEpoch += 1
                        end
                    end
                )
                _bM:Track(
                    _Li.AncestryChanged:Connect(
                        function(_Lo, _Lp)
                            if _Lp == nil then
                                _KH.Dragon = _Lg:FindFirstChild("GUARDIAN_DRAGON") ~= nil
                                if not _KH.Dragon and _KI().GuardianDragon.Enabled then
                                    _KJ()
                                end
                            end
                        end
                    )
                )
            end
            local function _Lq(_Lr)
                if _Lr:IsA("BasePart") then
                    return _Lr.Position
                end
                if _Lr:IsA("Model") then
                    local _Ls, _Lt = pcall(_Lr.GetPivot, _Lr)
                    if _Ls and _Lt then
                        return _Lt.Position
                    end
                end
                local _Lu = _Lr:FindFirstChildWhichIsA("BasePart", true)
                return _Lu and _Lu.Position
            end
            local _Lv = _Lg:FindFirstChild("GUARDIAN_DRAGON") ~= nil
            local _Lw, _Lx = nil, 0
            _bM:Track(
                _bR.Heartbeat:Connect(
                    function()
                        local _Ly = _Lg:FindFirstChild("GUARDIAN_DRAGON")
                        local _Lz = os.clock()
                        if _Ly then
                            local _LA = _Lq(_Ly)
                            if _LA then
                                if _Lw and _Lz > _Lx then
                                    local _LB = (_LA - _Lw) / (_Lz - _Lx)
                                    _KH.DragonVel = _KH.DragonVel and _KH.DragonVel:Lerp(_LB, 0.5) or _LB
                                end
                                _Lw, _Lx = _LA, _Lz
                                _KH.DragonPos = _LA
                            end
                            if _KH.Dragon and _KI().GuardianDragon.Enabled then
                                local _LC = false
                                for _LD, _LE in ipairs(_IC()) do
                                    local _LF = _KK(_LE)
                                    local _LG = tostring(_LE:GetAttribute("target") or "")
                                    if _LF.Epoch ~= _KH.DragonEpoch then
                                        _LF.Epoch, _LF.Target, _LF.Released =
                                            _KH.DragonEpoch, _LG, false
                                    elseif not _LF.Released and _LG ~= _LF.Target then
                                        _LF.Released = true
                                        _LC = true
                                    end
                                end
                                if _LC then
                                    _KJ()
                                end
                            end
                        else
                            _KH.DragonPos, _KH.DragonVel = nil, nil
                            _Lw = nil
                            if _Lv then
                                _KH.Dragon = false
                                if _KI().GuardianDragon.Enabled then
                                    _KJ()
                                end
                            end
                        end
                        _Lv = _Ly ~= nil
                    end
                )
            )
            local _LH = _Lg:FindFirstChild("GUARDIAN_DRAGON")
            if _LH then
                _Lh(_LH)
            end
            _bM:Track(_Lg.ChildAdded:Connect(_Lh))
            local function _LI(_LJ)
                if not _LJ or (_LJ.Name ~= "maxTransmission" and _LJ.Name ~= "transmissionpart") then
                    return
                end
                local _LK = _LJ:FindFirstChildWhichIsA("WeldConstraint")
                if not _LK then
                    return
                end
                local _LL = _on.Player.LocalPlayer.Character
                local _LM = _LL and _LL.PrimaryPart
                if _LM and _LK.Part1 == _LM then
                    _KH.Phantom = true
                    _bM:Track(
                        _LJ.AncestryChanged:Connect(
                            function(_LN, _LO)
                                if _LO == nil then
                                    _KH.Phantom = false
                                end
                            end
                        )
                    )
                end
            end
            for _LP, _LQ in ipairs(_Lg:GetChildren()) do
                _LI(_LQ)
            end
            _bM:Track(_Lg.ChildAdded:Connect(_LI))
        end
    )
end
local function _LR(_LS)
    if not _LS or not _LS.Parent then
        return false
    end
    if _LS:FindFirstChild("AeroDynamicSlashVFX") then
        pcall(
            function()
                _LS.AeroDynamicSlashVFX:Destroy()
            end
        )
        _KH.TornadoTime = os.clock()
    end
    local _LT = _bV:FindFirstChild("Runtime")
    local _LU = _LT and _LT:FindFirstChild("Tornado")
    if _LU then
        local _LV = _LU:GetAttribute("TornadoTime") or 1
        if os.clock() - _KH.TornadoTime < _LV + 0.314159 then
            return true
        end
    end
    return false
end
local function _LW(_LX)
    local _LY, _LZ = _KH.DragonPos, _KH.DragonVel
    if not _LY or not _LZ or _LZ.Magnitude < 1 then
        return nil
    end
    local _Ma = _LZ.Unit
    local _Mb, _Mc = nil, 0.85
    for _Md, _Me in ipairs(_LX) do
        if _Me and _Me.Parent then
            local _Mf = _IX(_Me) - _LY
            local _Mg = _Mf.Magnitude
            if _Mg > 1e-3 then
                local _Mh = _Ma:Dot(_Mf / _Mg)
                if _Mh >= _Mc then
                    _Mb, _Mc = _Me, _Mh
                end
            end
        end
    end
    return _Mb
end
local function _Mi(_Mj, _Mk, _Ml, _Mm)
    if not (_KI().GuardianDragon.Enabled and _KH.Dragon) then
        return false
    end
    local _Mn = _Mj and _KK(_Mj)
    if _Mn and _Mn.Released and _Mn.Epoch == _KH.DragonEpoch then
        return false
    end
    if _Mk and _Ml and _Mk > _Ml then
        return false
    end
    _Mm = _Mm or _IC()
    if #_Mm >= 2 then
        local _Mo = _LW(_Mm)
        if _Mo and _Mo:GetAttribute("target") ~= _on.Player.LocalPlayer.Name then
            return false
        end
    end
    return true
end
local function _Mp(_Mq, _Mr, _Ms, _Mt)
    local _Mu = _KI()
    if _Mu.Tornado.Enabled and _LR(_Mq) then
        return true
    end
    if _Mu.Phantom.Enabled and (_KH.Phantom or _KH.PhantomEvent) then
        return true
    end
    if _Mu.SlashesofFury.Enabled and _KH.Fury then
        return true
    end
    if _Mi(_Mq, _Mr, _Ms * 1.3, _Mt) then
        return true
    end
    return false
end
local function _Mv(_Mw)
    local _Mx = _KH.Staff.RankCache[_Mw.UserId]
    if _Mx ~= nil then
        return _Mx
    end
    local _My = _KI().Staff
    local _Mz, _MA = pcall(
        function()
            return _Mw:GetRankInGroup(_My.GroupId)
        end
    )
    if _Mz and type(_MA) == "number" then
        _KH.Staff.RankCache[_Mw.UserId] = _MA
        return _MA
    end
    return 0
end
local function _MB(_MC)
    local _MD = _on.Player.LocalPlayer
    if not _MC or _MC == _MD or _KH.Staff.Detected[_MC.UserId] then
        return
    end
    task.spawn(
        function()
            local _ME = _KI().Staff
            local _MF = _Mv(_MC)
            if _MF < _ME.MinRank or _KH.Staff.Detected[_MC.UserId] then
                return
            end
            _KH.Staff.Detected[_MC.UserId] = true
            if _ME.Kick then
                _nV.new(
                    "Apex", "Staff detected: " .. _MC.Name .. " (rank " .. _MF .. "). Leaving.",
                    8
                )
                task.wait(0.2)
                _MD:Kick("\n[Apex]\nStaff member in session: " .. _MC.Name)
            else
                _nV.new(
                    "Apex", "STAFF DETECTED: " .. _MC.Name .. " (rank " .. _MF .. ")",
                    8
                )
            end
        end
    )
end
local function _MG()
    local _MH = _KI().Staff
    if _MH.Enabled then
        if not _KH.Staff.Connection then
            _KH.Staff.Connection = _bO.PlayerAdded:Connect(_MB)
            _bM:Track(_KH.Staff.Connection)
        end
        for _MI, _MJ in ipairs(_bO:GetPlayers()) do
            _MB(_MJ)
        end
    else
        if _KH.Staff.Connection then
            _KH.Staff.Connection:Disconnect()
            _KH.Staff.Connection = nil
        end
        table.clear(_KH.Staff.Detected)
    end
end
local function _MK()
    local _ML = nil
    local _MM = math.huge
    local _MN = _DX()
    if not _MN or not _MN.PrimaryPart then
        return nil
    end
    for _MO, _MP in ipairs(_bV.Alive:GetChildren()) do
        if _MP ~= _MN and _MP.PrimaryPart then
            local _MQ = (_MN.PrimaryPart.Position - _MP.PrimaryPart.Position).Magnitude
            if _MQ < _MM then
                _MM = _MQ
                _ML = _MP
            end
        end
    end
    return _ML, _MM
end
local _MR = nil
local _MS = nil
getgenv().ApexParryDebug = getgenv().ApexParryDebug or getgenv().InvisParryDebug
local _MT = {
    Cfg = {
        MaxLeadStuds = 60, PingJitterWeight = 1, RearmTimeout = 1.0,
        SignalParry = true, AlignMin = 0.93, TurnAwayStep = 0.02, ContactStuds = 6,
        MarginSec = 0.04, RiseY = 0.55, RiseHeight = 6, DiveMult = 1.2,
        FeetRadius = 33, FeetDepth = 30, StaleAfter = 0.25,
    }, FrameEma = 1 / 60, FrameLast = 1 / 60,
    PingEma = nil, Jitter = 0, States = setmetatable({}, {__mode = "k"}),
}
local _MU = {
    ManualValue = _on.Config.ParrySettings.AutoParryAccuracy, CurrentFPS = 0,
    CurrentRecommended = _on.Config.ParrySettings.AutoParryAccuracy,
    LastStatusUpdate = 0, AppliedCalibration = false,
}
local function _MV(_MW)
    _MW = math.max(tonumber(_MW) or 0, 0)
    return math.clamp(71 + (_MW * 0.1), 1, 100)
end
local function _MX(_MY)
    local _MZ = _on.Config.ParrySettings
    local _Na = math.max(_MT.FrameEma, _MT.FrameLast, 1 / 240)
    local _Nb = math.floor((1 / _Na) + 0.5)
    local _Nc = math.floor(_MV(_Nb) + 0.5)
    _MU.CurrentFPS = _Nb
    _MU.CurrentRecommended = _Nc
    if _MZ.AutoParryAutoAccuracy then
        _MZ.AutoParryAccuracy = _Nc
        _MU.AppliedCalibration = true
    elseif _MU.AppliedCalibration then
        _MZ.AutoParryAccuracy = _MU.ManualValue
        _MU.AppliedCalibration = false
    end
    if _MS and _MY - _MU.LastStatusUpdate >= 0.5 then
        _MU.LastStatusUpdate = _MY
        local _Nd
        if not _MZ.AutoParryAutoAccuracy then
            _Nd = string.format("UPD | FPS: %d | Auto Accuracy: OFF | Manual: %d%%", _Nb, math.floor(_MU.ManualValue + 0.5))
        else
            _Nd = string.format("UPD | FPS: %d | Recommended Accuracy: %d%%", _Nb, _Nc)
        end
        pcall(
            function()
                _MS:SetValue(_Nd)
            end
        )
    end
end
do
    local _Ne = 0
    _bM:Track(
        _bR.Heartbeat:Connect(
            function(_Nf)
                _Nf = math.clamp(_Nf, 1 / 240, 0.25)
                _MT.FrameLast = _Nf
                _MT.FrameEma += (_Nf - _MT.FrameEma) * 0.1
                local _Ng = os.clock()
                if _Ng >= _Ne then
                    _Ne = _Ng + 0.1
                    local _Nh = _IZ()
                    if type(_Nh) == "number" and _Nh > 0 and _Nh < 5000 then
                        if _MT.PingEma == nil then
                            _MT.PingEma = _Nh
                        else
                            _MT.Jitter += (math.abs(_Nh - _MT.PingEma) - _MT.Jitter) * 0.2
                            _MT.PingEma += (_Nh - _MT.PingEma) * 0.2
                        end
                    end
                end
                _MX(_Ng)
            end
        )
    )
end
function _MT.Latency()
    local _Ni = math.max(_MT.FrameEma, _MT.FrameLast)
    local _Nj = (_MT.PingEma or 0) + _MT.Jitter * _MT.Cfg.PingJitterWeight
    return _Nj / 1000 + _Ni, _Nj, _Ni
end
local _Nk = {
    Cfg = {
        SmoothTau = 0.045, TurnTau = 0.08, TurnWindow = 0.05, MinDt = 0.004, StaleAfter = 0.35,
        RedirectAngle = 1.1, AlignEnter = 0.93, AlignExit = 0.955, TurnEnter = 2.4, TurnExit = 1.4,
        TurnAlignGate = 0.985, WarpAngle = 0.016, EnterConfirm = 0.03, ExitConfirm = 0.06,
        MinHold = 0.08, MaxHold = 1.5, CoolDown = 0.2, PingRelief = 0.75,
    }, States = setmetatable({}, {__mode = "k"}),
}
function _Nk.Update(_Nl, _Nm, _Nn, _No, _Np, _Nq)
    local _Nr = _Nk.Cfg
    local _Ns = _No.Magnitude
    local _Nt = _Nm - _Nn
    local _Nu = _Nt.Magnitude
    if _Ns < 1 or _Nu < 0.001 then
        return false, "slow", nil
    end
    local _Nv = _Nt / _Nu
    local _Nw = _No / _Ns
    local _Nx = _Nw:Dot(_Nv)
    local _Ny = _Nk.States[_Nl]
    if not _Ny or _Np - _Ny.T > _Nr.StaleAfter then
        _Ny = {
            T = _Np, Dir = _Nw, Turn = 0, RefDir = _Nw, RefT = _Np, Held = false,
            Reason = "", HeldAt = 0, CoolUntil = 0, EnterSince = nil,
            ExitSince = nil,
        }
        _Nk.States[_Nl] = _Ny
    else
        local _Nz = _Np - _Ny.T
        if _Nz < _Nr.MinDt then
            return _Ny.Held, _Ny.Reason, _Ny
        end
        _Ny.T = _Np
        local _NA = math.acos(math.clamp(_Ny.Dir:Dot(_Nw), -1, 1))
        if _NA > _Nr.RedirectAngle then
            _Ny.Dir, _Ny.Turn, _Ny.RefDir, _Ny.RefT = _Nw, 0, _Nw, _Np
            _Ny.Held, _Ny.Reason, _Ny.EnterSince, _Ny.ExitSince = false, "", nil, nil
        else
            local _NB = 1 - math.exp(-_Nz / _Nr.SmoothTau)
            local _NC = _Ny.Dir:Lerp(_Nw, _NB)
            local _ND = _NC.Magnitude
            _Ny.Dir = _ND > 1e-4 and (_NC / _ND) or _Nw
            local _NE = _Np - _Ny.RefT
            if _NE >= _Nr.TurnWindow then
                local _NF = math.acos(
                    math.clamp(_Ny.RefDir:Dot(_Ny.Dir), -1, 1)
                ) / _NE
                _Ny.Turn = _Ny.Turn + (_NF - _Ny.Turn) * (1 - math.exp(
                    -_NE / _Nr.TurnTau
                ))
                _Ny.RefDir, _Ny.RefT = _Ny.Dir, _Np
            end
        end
    end
    local _NG = _Ny.Dir:Dot(_Nv)
    if _NG ~= _NG or _Ny.Turn ~= _Ny.Turn then
        _Nk.States[_Nl] = nil
        return false, "nan", nil
    end
    local _NH = math.clamp(
        (_Nq or 0) / 1000 * _Nr.PingRelief, 0, 0.08
    )
    local _NI, _NJ = _Nr.AlignEnter - _NH, _Nr.AlignExit - _NH
    local _NK = math.asin(math.clamp(_Nx, -1, 1)) < _Nr.WarpAngle
    local _NL = (_NK and "warp") or (_NG < _NI and "align") or (_Ny.Turn > _Nr.TurnEnter and _NG < _Nr.TurnAlignGate and "turn") or nil
    local _NM = (not _NK) and _NG > _NJ and _Ny.Turn < _Nr.TurnExit
    if not _Ny.Held then
        if _NL and (_NK or _Np >= _Ny.CoolUntil) then
            _Ny.EnterSince = _Ny.EnterSince or _Np
            if _NK or _Np - _Ny.EnterSince >= _Nr.EnterConfirm then
                _Ny.Held, _Ny.Reason, _Ny.HeldAt, _Ny.ExitSince, _Ny.EnterSince =
                    true, _NL, _Np, nil, nil
            end
        else
            _Ny.EnterSince = nil
        end
    else
        if _NL then
            _Ny.Reason = _NL
        end
        if _Np - _Ny.HeldAt >= _Nr.MaxHold then
            _Ny.Held, _Ny.Reason, _Ny.ExitSince, _Ny.CoolUntil = false, "", nil, _Np + _Nr.CoolDown
        elseif _NM and _Np - _Ny.HeldAt >= _Nr.MinHold then
            _Ny.ExitSince = _Ny.ExitSince or _Np
            if _Np - _Ny.ExitSince >= _Nr.ExitConfirm then
                _Ny.Held, _Ny.Reason, _Ny.ExitSince = false, "", nil
            end
        else
            _Ny.ExitSince = nil
        end
    end
    return _Ny.Held, _Ny.Reason, _Ny
end
local function _NN(_NO, _NP, _NQ, _NR, _NS, _NT, _NU, _NV)
    return (_Nk.Update(_NO, _NP, _NQ, _NR, _NV, _NU))
end
local function _NW(_NX, _NY, _NZ)
    local _Oa = math.clamp(tonumber(_NZ) or 100, 1, 100)
    local _Ob = 0.7 + (_Oa - 1) * (0.9 / 99)
    local _Oc = (2.4 + math.min(math.max(_NX - 9.5, 0), 650) * 0.002) * _Ob
    return math.clamp(_NY / 100, 5, 17) + math.max(_NX / _Oc, 9.5)
end
local function _Od(_Oe, _Of, _Og, _Oh, _Oi, _Oj, _Ok)
    local _Ol = math.clamp(tonumber(_Oj) or 100, 0, 100)
    if _Of < 3 then
        return 12, 12
    end
    local _Om
    local _On
    local _Oo
    if _Of >= 3 and _Of <= 100 then
        local _Op = _Ol / 100
        local _Oq = math.clamp(
            (_Of - 3) / 97, 0, 1
        )
        local _Or = _Oe.ContactStuds + (33 - _Oe.ContactStuds) * _Oq * _Op
        local _Os = math.max(_Og, 0) * (_Oh / 1000 + _Oi + _Oe.MarginSec) * _Op
        _Om = math.min(33, _Or + _Os)
        _On = 33
        _Oo = _Oe.ContactStuds
    else
        local _Ot = math.clamp(_Ol, 1, 100)
        local _Ou = _NW(_Of, _Oh, _Ot)
        local _Ov = _Oe.ContactStuds + math.max(_Og, 0) * (_Oh / 1000 + _Oi + _Oe.MarginSec)
        local _Ow = (_Ot - 1) / 99
        _Om = _Ou + (math.min(_Ov, _Ou) - _Ou) * _Ow
        _On = _Ou
    end
    if _Ok then
        _Om = math.min(_On, _Om * _Oe.DiveMult)
    end
    if _Oo then
        return math.clamp(_Om, _Oo, _On), _On
    end
    return math.min(_Om, _On), _On
end
function _MT.Evaluate(_Ox, _Oy, _Oz, _OA, _OB, _OC, _OD, _OE, _OF, _OG, _OH)
    local _OI = _MT.States
    if not _Oy then
        _OI[_Ox] = nil
        _Nk.States[_Ox] = nil
        return nil
    end
    local _OJ = _MT.Cfg
    local _OK = _OI[_Ox]
    if not _OK or _OC - _OK.LastSeen > _OJ.StaleAfter then
        _OK = {LastSeen = _OC, Out = {}}
        _OI[_Ox] = _OK
    end
    _OK.LastSeen = _OC
    local _OL = _OK.Out
    local _OM = _OG or (_Oz - _OA)
    local _ON = _OE or _OM.Magnitude
    local _OO = _OF or _OB.Magnitude
    if _ON < 0.001 then
        return nil
    end
    local _OP = _OM / _ON
    local _OQ = _OO > 0.001 and (_OB / _OO) or Vector3.zero
    local _OR = _OB:Dot(_OP)
    local _OS = _OO > 0.001 and (_OR / _OO) or 0
    local _OT = _OK.Velocity and (_OB - _OK.Velocity)
    if not _OT or _OT:Dot(_OT) > 0.0001 then
        _OK.TurningAway = _OK.Align ~= nil and _OS < _OK.Align - _OJ.TurnAwayStep
        if _OK.TurningAway then
            _OK.TurnAwayAt = _OC
        end
        _OK.Velocity, _OK.Align = _OB, _OS
    end
    local _OU = _OA.Y - _Oz.Y
    local _OV = _OQ.Y > _OJ.RiseY and _OU > _OJ.RiseHeight
    local _OW = _OQ.Y < -_OJ.RiseY and _OU > _OJ.RiseHeight
    if _OV then
        _OK.Rose, _OK.Dived = true, false
    elseif _OW then
        _OK.Rose, _OK.Dived = true, true
    elseif _OK.Rose and _OQ.Y < 0 then
        _OK.Dived = true
    end
    local _OX = _Oz.Y - _OA.Y
    local _OY = _OM.X * _OM.X + _OM.Z * _OM.Z
    local _OZ = _OX > 1 and _OX <= _OJ.FeetDepth
    if _OZ then
        _OK.Rose, _OK.Dived = false, false
    end
    _OL.Closing, _OL.Align, _OL.Dived = math.max(_OR, 0), _OS, _OK.Dived == true
    _OL.UnderFeet = _OZ and _OY <= _OJ.FeetRadius * _OJ.FeetRadius
    if _OH == nil then
        _OH = _on.Config.AutoParry.AntiCurveEnabled == true
    end
    local _Pa, _Pb = false, nil
    if _OO >= 3 and _OH then
        _Pa, _Pb = _Nk.Update(_Ox, _Oz, _OA, _OB, _OC, _OD or 0)
    end
    local _Pc = _OV and "rising" or ""
    _OL.RusoCurved = _Pa
    local _Pd = _OK.TurnAwayAt ~= nil and _OC - _OK.TurnAwayAt <= 0.18 and _OS < 0.995
    _OL.CurveSuspect = _Pa or _Pd
    _OL.Hold = _Pa or _Pc ~= ""
    _OL.Reason = _Pa and ("Apex curve: " .. tostring(_Pb)) or _Pc
    return _OL
end
_HR = (function()
    local _Pe = {
        Owner = nil, OwnerName = nil, StartedAt = 0, ExpiresAt = 0,
        LastPoll = 0, CachedActive = false, LastNoticeState = false,
        LastNoticeOwner = nil,
    }
    local function _Pf(_Pg, _Ph)
        if not _Pg or _Pg.Parent ~= _bO then
            return false, nil, nil
        end
        local _Pi = _Pg.Character
        local _Pj = tostring(
            _Pg:GetAttribute("CurrentlyEquippedAbility") or (_Pi and _Pi:GetAttribute("CurrentlyEquippedAbility")) or ""
        )
        local _Pk = tonumber(_Pg:GetAttribute("AbilityDuration")) or tonumber(
            _Pi and _Pi:GetAttribute("AbilityDuration")
        )
        local _Pl = tonumber(_Pg:GetAttribute("AbilityDurationStart")) or tonumber(
            _Pi and _Pi:GetAttribute("AbilityDurationStart")
        )
        if _Pj == "Telekinesis" and _Pk and _Pk > 0 and _Pl then
            local _Pm = _Pl + math.clamp(_Pk, 0.1, 12) + 0.30
            if _Ph >= _Pl - 0.75 and _Ph <= _Pm then
                return true, _Pl, _Pm
            end
        end
        local _Pn = _Pi and _Pi:FindFirstChildOfClass("Humanoid")
        local _Po = _Pn and _Pn:FindFirstChildOfClass("Animator")
        if _Po then
            local _Pp, _Pq = pcall(
                function()
                    return _Po:GetPlayingAnimationTracks()
                end
            )
            if _Pp and type(_Pq) == "table" then
                for _Pr, _Ps in ipairs(_Pq) do
                    local _Pt = tostring(_Ps.Name or ""):lower()
                    local _Pu = ""
                    pcall(
                        function()
                            _Pu = tostring(_Ps.Animation and _Ps.Animation.Name or ""):lower()
                        end
                    )
                    if _Ps.IsPlaying and (_Pt == "telekinesis" or _Pu == "telekinesis") then
                        return true, _Ph, _Ph + 0.35
                    end
                end
            end
        end
        for _Pv, _Pw in ipairs({_Pg, _Pi}) do
            if _Pw then
                for _Px, _Py in ipairs({"TelekinesisActive", "IsTelekinesisActive", "UsingTelekinesis"}) do
                    local _Pz, _PA = pcall(
                        function()
                            return _Pw:GetAttribute(_Py)
                        end
                    )
                    if _Pz and _PA == true then
                        return true, _Ph, _Ph + 0.35
                    end
                end
            end
        end
        return false, nil, nil
    end
    return function(_PB)
        local _PC = _on.Config.Tools
        if not _PC or _PC.TelekinesisDetection == false then
            _Pe.Owner = nil
            _Pe.OwnerName = nil
            _Pe.StartedAt = 0
            _Pe.ExpiresAt = 0
            _Pe.CachedActive = false
            _Pe.LastNoticeState = false
            _Pe.LastNoticeOwner = nil
            _on.Global.TelekinesisActive = false
            _on.Global.TelekinesisOwner = nil
            return false
        end
        local _PD = os.clock()
        if not _PB and _PD - _Pe.LastPoll < 0.045 then
            return _Pe.CachedActive
        end
        _Pe.LastPoll = _PD
        local _PE = _bV:GetServerTimeNow()
        local _PF = false
        local _PG = _Pe.Owner
        if _PG and _PG.Parent == _bO and _PE <= _Pe.ExpiresAt then
            local _PH, _PI, _PJ = _Pf(_PG, _PE)
            if _PH then
                _Pe.StartedAt = _PI or _Pe.StartedAt
                _Pe.ExpiresAt = math.max(_Pe.ExpiresAt, _PJ or 0)
            end
            _PF = _PE <= _Pe.ExpiresAt
        else
            _Pe.Owner = nil
            _Pe.OwnerName = nil
            _Pe.StartedAt = 0
            _Pe.ExpiresAt = 0
        end
        if not _PF then
            local _PK, _PL, _PM = nil, math.huge, nil
            for _PN, _PO in ipairs(_bO:GetPlayers()) do
                local _PP, _PQ, _PR = _Pf(_PO, _PE)
                if _PP then
                    local _PS = _PQ or _PE
                    if _PS < _PL then
                        _PK, _PL, _PM = _PO, _PS, _PR
                    end
                end
            end
            if _PK then
                _Pe.Owner = _PK
                _Pe.OwnerName = _PK.Name
                _Pe.StartedAt = _PL
                _Pe.ExpiresAt = _PM or (_PE + 0.35)
                _PF = true
            end
        end
        _Pe.CachedActive = _PF
        _on.Global.TelekinesisActive = _PF
        _on.Global.TelekinesisOwner = _PF and _Pe.OwnerName or nil
        if _PF and (not _Pe.LastNoticeState or _Pe.LastNoticeOwner ~= _Pe.OwnerName) then
            pcall(
                function()
                    _nV.new(
                        "Apex",
                        "Telekinesis detected" .. (_Pe.OwnerName and (" from " .. _Pe.OwnerName) or "") .. ". Parry automation paused.", 3
                    )
                end
            )
        elseif not _PF and _Pe.LastNoticeState then
            pcall(
                function()
                    _nV.new("Apex", "Telekinesis window ended. Automation resumed.", 3)
                end
            )
        end
        _Pe.LastNoticeState = _PF
        _Pe.LastNoticeOwner = _PF and _Pe.OwnerName or nil
        return _PF
    end
end)()
local function _PT()
    local _PU = _on.Global
    local _PV = _PU.AutoAbilityParryBlock
    if not _PV then
        return false
    end
    local _PW = _PV.Ball
    local _PX = not _PW or not _PW.Parent or _PW:GetAttribute("target") ~= _PV.Target
    local _PY = os.clock() - (_PV.StartedAt or 0) > 1.5
    if _PX or _PY then
        _PU.AutoAbilityParryBlock = nil
        return false
    end
    return true
end
function _MT.Active()
    local _PZ = _on.Config
    if _HR() or _PT() then
        return false
    end
    if not _PZ.AutoParry.Enabled or _PZ.TriggerBot.Enabled then
        return false
    end
    return not (_PZ.AutoSpamParry.Spamming or _PZ.ManualSpamParry.Spamming)
end
function _MT.TrackUnTargeted(_Qa, _Qb, _Qc, _Qd, _Qe, _Qf, _Qg)
    local _Qh = _MT.Cfg
    local _Qi = _MT.States[_Qa]
    if not _Qi or _Qe - (_Qi.LastSeen or 0) > _Qh.StaleAfter then
        _Qi = {LastSeen = _Qe, Out = {}, SampleCount = 0}
        _MT.States[_Qa] = _Qi
    end
    local _Qj = _Qb - _Qc
    local _Qk = _Qj.Magnitude
    if _Qk < 0.001 then
        _Qi.LastSeen = _Qe
        _Qi.SampleCount = (_Qi.SampleCount or 0) + 1
        return
    end
    local _Ql = _Qd.Magnitude
    local _Qm = _Qj / _Qk
    local _Qn = _Qd:Dot(_Qm)
    local _Qo = _Ql > 0.001 and (_Qn / _Ql) or 0
    local _Qp = _Qi.Velocity and (_Qd - _Qi.Velocity)
    if not _Qp or _Qp:Dot(_Qp) > 0.0001 then
        _Qi.TurningAway = _Qi.Align ~= nil and _Qo < _Qi.Align - _Qh.TurnAwayStep
        if _Qi.TurningAway then
            _Qi.TurnAwayAt = _Qe
        end
        _Qi.Velocity, _Qi.Align = _Qd, _Qo
    end
    local _Qq = _Ql > 0.001 and (_Qd / _Ql) or Vector3.zero
    local _Qr = _Qc.Y - _Qb.Y
    local _Qs = _Qq.Y > _Qh.RiseY and _Qr > _Qh.RiseHeight
    local _Qt = _Qq.Y < -_Qh.RiseY and _Qr > _Qh.RiseHeight
    if _Qs then
        _Qi.Rose, _Qi.Dived = true, false
    elseif _Qt then
        _Qi.Rose, _Qi.Dived = true, true
    elseif _Qi.Rose and _Qq.Y < 0 then
        _Qi.Dived = true
    end
    local _Qu = _Qb.Y - _Qc.Y
    if _Qu > 1 and _Qu <= _Qh.FeetDepth then
        _Qi.Rose, _Qi.Dived = false, false
    end
    if _Ql >= 3 and _Qg then
        _NN(_Qa, _Qb, _Qc, _Qd, _Qk, _Ql, _Qf or 0, _Qe, _Qj, _Qm, _Qq)
    end
    _Qi.LastSeen = _Qe
    _Qi.SampleCount = (_Qi.SampleCount or 0) + 1
end
function _MT.Step(_Qv, _Qw, _Qx)
    local _Qy = _on
    local _Qz = _Qy.Global
    local _QA = _Qy.Config
    local _QB = _MT.Cfg
    if _HR() or _PT() then
        _Qz.AutoParryCurrentAccuracy = 0
        return
    end
    local _QC = _Qv:FindFirstChild("zoomies")
    if not _QC then
        return
    end
    local _QD = _Qy.Parry[_Qv]
    if not _QD then
        return
    end
    do
        local _QE = _MT.States[_Qv]
        if _QE then
            _QE.LastStepAt = os.clock()
        end
    end
    local _QF = _Qx and _Qx.Character or _DX()
    local _QG = _Qx and _Qx.Root or (_QF and _QF.PrimaryPart)
    if not _QG then
        return
    end
    local _QH = _Qx and _Qx.Now or os.clock()
    local _QI = _Qv:GetAttribute("target")
    local _QJ = _QC.VectorVelocity
    local _QK = _Qx and _Qx.RootPos or _QG.Position
    local _QL = _IX(_Qv)
    local _QM = _QK - _QL
    local _QN = _QM.Magnitude
    local _QO = _QJ.Magnitude
    local _QP = _Qx and _Qx.PlayerName or tostring(_Qy.Player.LocalPlayer)
    local _QQ = _QI == _QP
    local _QR = _QA.ParrySettings.AutoParryAccuracy
    local _QS = _Qx and _Qx.AntiCurveEnabled
    if _QS == nil then
        _QS = _QA.AutoParry.AntiCurveEnabled == true
    end
    local _QT, _QU
    if _Qx then
        _QT = _Qx.PingMs or 0
        _QU = _Qx.Frame or _MT.FrameLast
    else
        local _QV, _QW, _QX = _MT.Latency()
        _QT, _QU = _QW, _QX
    end
    if not _QQ then
        _MT.TrackUnTargeted(_Qv, _QK, _QL, _QJ, _QH, _QT, _QS)
        return
    end
    local _QY = _MT.Evaluate(_Qv, true, _QK, _QL, _QJ, _QH, _QT, _QN, _QO, _QM, _QS)
    local _QZ = _QY and _QY.Closing or _QO
    local _Ra, _Rb = _Od(_QB, _QO, _QZ, _QT, _QU, _QR, _QY and _QY.Dived)
    _Qz.AutoParryCurrentAccuracy = _Ra
    if _QQ and _MR then
        _MR:SetValue(
            string.format(
                "Accuracy: %d%% | Effective range: %.1f studs",
                math.floor(
                    math.clamp(tonumber(_QR) or 0, 0, 100) + 0.5
                ), _Ra
            )
        )
    end
    if _Qz.AutoParryParried then
        if _QH - (_Qz.ParriedAt or 0) < _QB.RearmTimeout then
            return
        end
        _Qz.AutoParryParried = false
        if getgenv().ApexParryDebug then
            print(string.format("[Apex parry] re-armed by timeout (%.0f ms)", (_QH - (_Qz.ParriedAt or _QH)) * 1000))
        end
    end
    if _Qv:FindFirstChild("ComboCounter") then
        return
    end
    if _QG:FindFirstChild("SingularityCape") then
        return
    end
    if _QA.ParrySettings.Detections.InfinityBall.Enabled and _QA.ParrySettings.Detections.InfinityBall.Flag then
        return
    end
    if _QA.ParrySettings.Detections.DeathSlashBall.Enabled and _QA.ParrySettings.Detections.DeathSlashBall.Flag then
        return
    end
    if _QA.ParrySettings.Detections.TimeHole.Enabled and _QA.ParrySettings.Detections.TimeHole.Flag then
        return
    end
    if _Mp(_Qv, _QN, _Ra, _Qx and _Qx.Balls) then
        return
    end
    if getgenv().CooldownProtection then
        local _Rc, _Rd = pcall(
            function()
                return _Qy.Player.LocalPlayer.PlayerGui.Hotbar.Block.UIGradient
            end
        )
        if _Rc and _Rd and _Rd.Offset.Y < 0.4 then
            _bN.Remotes.AbilityButtonPress:Fire()
        end
    end
    if not (_QQ and _QY) then
        return
    end
    local _Re = _QA.AutoParry.AntiCurveEnabled == true
    local _Rf = _QM.X * _QM.X + _QM.Z * _QM.Z
    local _Rg = _QY.UnderFeet == true
    local _Rh = _Rg and _Rf <= _Ra * _Ra or (not _Rg and _QN <= _Ra)
    local _Ri = _QN <= 14.5
    if _Ri then
        _Rh = true
    elseif _Re and _QO >= 3 and _QY.Hold and not _Rg then
        local _Rj = _QB.ContactStuds + _QY.Closing * (_QT / 1000 + _QU + _QB.MarginSec)
        local _Rk = (_QO >= 3 and _QO <= 100) and _Ra or _Rb
        _Rh = _QN <= math.min(_Rj, _Rk)
    end
    if _Rh then
        local _Rl = _QH - _QD.LastParry
        if _Rl > 0.25 and _QA.AutoParry.AnimationFix and _QA.ParrySettings.ParryMethod ~= "Legit" then
            _Eu()
        end
        if getgenv().ApexParryDebug then
            print(
                string.format(
                    "[Apex parry] dist=%.1f radius=%.1f virex=%.1f speed=%.0f align=%.3f hold=%s feet=%s dived=%s ping=%.0f frame=%.1fms", _QN, _Ra, _Rb, _QO, _QY.Align, _QY.Reason, tostring(_QY.UnderFeet),
                    tostring(_QY.Dived), _QT, _QU * 1000
                )
            )
        end
        _Ip()
        _QD.LastParry = _QH
        _IO.LastParry = os.clock()
        _Qz.AutoParryParried = true
        _Qz.ParriedAt = _QH
    end
end
function _MT.OnVelocityChanged(_Rm)
    local _Rn = os.clock()
    local _Ro = _MT.States[_Rm]
    if _Ro and _Ro.LastStepAt and _Rn - _Ro.LastStepAt < 0.002 then
        return
    end
    if _Rm:GetAttribute("target") ~= tostring(_on.Player.LocalPlayer) or not _MT.Active() then
        return
    end
    local _Rp = _DX()
    local _Rq = _Rp and _Rp.PrimaryPart
    if not _Rq then
        return
    end
    local _Rr, _Rs, _Rt = _MT.Latency()
    _MT.Step(
        _Rm, true,
        {
            Character = _Rp, Root = _Rq, RootPos = _Rq.Position, Now = _Rn, PingMs = _Rs,
            Frame = _Rt, PlayerName = tostring(_on.Player.LocalPlayer),
            AntiCurveEnabled = _on.Config.AutoParry.AntiCurveEnabled == true,
        }
    )
end
function _MT.HookVelocity(_Ru)
    local _Rv = _Ru:FindFirstChild("zoomies")
    if not _Rv then
        return nil
    end
    local _Rw, _Rx = pcall(
        function()
            return _Rv:GetPropertyChangedSignal("VectorVelocity"):Connect(
                function()
                    _MT.OnVelocityChanged(_Ru)
                end
            )
        end
    )
    return _Rw and _Rx or nil
end
function _MT.OnTargetChanged(_Ry)
    local _Rz = _on.Global
    local _RA = _on.Player.LocalPlayer
    local _RB = tostring(_RA)
    local _RC = os.clock()
    if _Rz.AutoParryParried and getgenv().ApexParryDebug then
        print(string.format("[Apex parry] re-armed by target change after %.0f ms", (_RC - (_Rz.ParriedAt or _RC)) * 1000))
    end
    _Rz.AutoParryParried = false
    if not _MT.Cfg.SignalParry or _Ry:GetAttribute("target") ~= _RB or not _MT.Active() then
        return
    end
    local _RD = _DX()
    local _RE = _RD and _RD.PrimaryPart
    if not _RE then
        return
    end
    local _RF = _on.Config.AutoParry.AntiCurveEnabled == true
    local _RG, _RH, _RI = _MT.Latency()
    local _RJ = _MT.States[_Ry]
    if not _RJ or _RC - (_RJ.LastSeen or 0) > _MT.Cfg.StaleAfter then
        local _RK = _Ry:FindFirstChild("zoomies")
        if not _RK then
            return
        end
        _MT.TrackUnTargeted(_Ry, _RE.Position, _IX(_Ry), _RK.VectorVelocity, _RC, _RH, _RF)
    end
    local _RL = {
        Character = _RD, Root = _RE, RootPos = _RE.Position, Now = _RC, PingMs = _RH, Frame = _RI,
        PlayerName = _RB, AntiCurveEnabled = _RF,
    }
    _MT.Step(_Ry, true, _RL)
end
local function _RM()
    local _RN = _HR()
    local _RO = _DX()
    local _RP = _RO and _RO.PrimaryPart
    if not _RP then
        return
    end
    local _RQ = _on.Config.AutoSpamParry.Spamming or _on.Config.ManualSpamParry.Spamming
    do
        local _RR = _IC()
        local _RS = _on.Config.AutoParry.Enabled and not _RQ and not _on.Config.TriggerBot.Enabled and not _RN and not _PT(
        )
        local _RT
        if _RS then
            local _RU, _RV, _RW = _MT.Latency()
            _RT = {
                Character = _RO, Root = _RP, RootPos = _RP.Position, Now = os.clock(), PingMs = _RV,
                Frame = _RW, Balls = _RR, PlayerName = tostring(_on.Player.LocalPlayer),
                AntiCurveEnabled = _on.Config.AutoParry.AntiCurveEnabled == true,
            }
        end
        if _RS then
            for _RX, _RY in ipairs(_RR) do
                if _RY and _RY.Parent then
                    if not _on.Parry[_RY] then
                        _on.Parry[_RY] = {
                            lastVelUnit = nil, velHistory = {}, lerp_radians = 0,
                            last_warping = 0, curving = tick(),
                            LastParry = 0, LobbyParried = false,
                            LobbyLastParry = os.clock(),
                            TargetConn = _RY:GetAttributeChangedSignal("target"):Connect(
                                function()
                                    _MT.OnTargetChanged(_RY)
                                end
                            ), VelConn = _MT.HookVelocity(_RY)
                        }
                    end
                    _MT.Step(_RY, false, _RT)
                end
            end
        else
            _on.Global.AutoParryCurrentAccuracy = 0
        end
        if _on.Config.LobbyAutoParry.Enabled and not _RN then
            local _RZ = _IG()
            for _Sa, _Sb in pairs(_RZ) do
                if not _Sb then
                    return
                end
                if not _on.Parry[_Sb] then
                    _on.Parry[_Sb] = {
                        lastVelUnit = nil, velHistory = {}, lerp_radians = 0,
                        last_warping = 0, curving = tick(), LastParry = os.clock(),
                        LobbyParried = false, LobbyLastParry = os.clock(),
                        TargetConn = _Sb:GetAttributeChangedSignal("target"):Connect(
                            function()
                                _on.Parry[_Sb].LobbyParried = false
                            end
                        )
                    }
                end
                local _Sc = _Sb:FindFirstChild("zoomies")
                if not _Sc then
                    return
                end
                if _on.Parry[_Sb].LobbyParried then
                    return
                end
                local _Sd = _Sb:GetAttribute("target")
                local _Se = _Sc.VectorVelocity
                local _Sf = (_DX().PrimaryPart.Position - _IX(_Sb)).Magnitude
                local _Sg = _bP.Network.ServerStatsItem["Data Ping"]:GetValue()
                local _Sh = math.clamp(_Sg / 100, 5, 17)
                local _Si = _Se.Magnitude
                local _Sj = math.min(math.max(_Si - 9.5, 0), 650)
                local _Sk = 2.4 + _Sj * 0.002
                local _Sl = _Sk * _on.Config.ParrySettings.LobbySpeedDivisorMultiplier
                local _Sm = _Sh + math.max(_Si / _Sl, 9.5)
                local _Sn = false
                local _So = _Sn and _on.Config.LobbyAutoParry.AntiCurveEnabled
                if _Sd == tostring(_on.Player.LocalPlayer) and _Sf <= _Sm and not _So then
                    local _Sp = os.clock()
                    local _Sq = _Sp - (_on.Parry[_Sb].LobbyLastParry)
                    if _Sq > 0.25 and _on.Config.LobbyAutoParry.AnimationFix and _on.Config.ParrySettings.ParryMethod ~= "Legit" then
                        _Eu()
                    end
                    _Ip()
                    _on.Parry[_Sb].LobbyLastParry = _Sp
                    _on.Parry[_Sb].LobbyParried = true
                end
                local _Sr = tick()
                repeat
                    task.wait(0)
                until (tick() - _Sr) >= 1 or not _on.Parry[_Sb].LobbyParried
                _on.Parry[_Sb].LobbyParried = false
            end
        end
        local _Ss = _on.Config.AutoSpamParry
        if _Ss.Enabled and not _RN then
            local _St = false
            local _Su = 0
            local _Sv = 0
            local _Sw = _MK()
            local _Sx = _DX() and _DX().PrimaryPart
            local _Sy = tonumber(_nW.ServerStatsItem["Data Ping"]:GetValue()) or 0
            local _Sz = _Sy / 500
            if _Sx and _Sw and _Sw.PrimaryPart then
                local _SA = _Sx.Position
                local _SB = _Sw.PrimaryPart.Position
                for _SC, _SD in ipairs(_RR) do
                    local _SE = _SD and _SD:FindFirstChild("zoomies")
                    if _SE then
                        local _SF = _SE.VectorVelocity.Magnitude
                        local _SG = 30.3
                        if _Sy <= 0 or _Sy >= 130 then
                            if _Sy <= 131 or _Sy >= 160 then
                                if _Sy <= 161 or _Sy >= 225 then
                                    if _Sy > 226 and _Sy < 500 then
                                        _SG = math.clamp(
                                            math.floor(math.max(_SF / 4 + _Sz, 32.5)),
                                            32.5, 80
                                        )
                                    end
                                else
                                    _SG = math.clamp(
                                        math.floor(math.max(_SF / 4.25 + _Sz, 29.5)), 29.5,
                                        70
                                    )
                                end
                            else
                                _SG = math.clamp(
                                    math.floor(math.max(_SF / 4.65 + _Sz, 27.25)), 27.25,
                                    70
                                )
                            end
                        else
                            _SG = math.clamp(
                                math.floor(math.max(_SF / 5 + _Sz, 26)),
                                26, 70
                            )
                        end
                        local _SH = (_SA - _SD.Position).Magnitude
                        local _SI = (_SA - _SB).Magnitude
                        local _SJ = false
                        if _Ss.DetectionMode == "Speed" then
                            _SJ = _on.Global.Parries > 1
                        elseif _Ss.DetectionMode == "Distance" then
                            _SJ = true
                        end
                        _Sv = math.max(_Sv, _SG * 1.5)
                        if _SH <= _SG * 1.5 and _SI <= _SG and _SJ then
                            _St = true
                            _Su = math.max(_Su, _SF)
                        end
                    end
                end
            end
            _Ss.Spamming = _St
            _on.Global.AutoSpamParryCurrentAccuracy = _Sv
            _on.Global.AutoSpamBallSpeed = _Su
        else
            _Ss.Spamming = false
            _on.Global.AutoSpamParryCurrentAccuracy = 0
            _on.Global.AutoSpamBallSpeed = 0
        end
        if _on.Config.TriggerBot.Enabled and not _RQ and not _RN then
            for _SK, _SL in pairs(_RR) do
                if not _SL then
                    continue
                end
                _SL:GetAttributeChangedSignal("target"):Once(
                    function()
                        _oo = false
                    end
                )
                if _oo then
                    continue
                end
                local _SM = _SL:GetAttribute("target")
                local _SN = _on.Player.LocalPlayer.Character.PrimaryPart:FindFirstChild("SingularityCape")
                if _SN then
                    continue
                end
                if _on.Config.TriggerBot.InfinityDetection and _on.Config.ParrySettings.Detections.InfinityBall.Flag then
                    continue
                end
                if _SM == tostring(_on.Player.LocalPlayer) then
                    if _on.Config.TriggerBot.AnimationFix then
                        _Eu()
                    end
                    _Ip()
                    _oo = true
                end
                local _SO = tick()
                repeat
                    _bR.PreSimulation:Wait()
                until (tick() - _SO) >= 1 or not _oo
                _oo = false
            end
        end
        if #_RR <= 0 then
            _on.Global.AutoSpamParryCurrentAccuracy = 0
        end
    end
end
_bM:Track(
    _on.Balls.ChildRemoved:Connect(
        function(_SP)
            if _on.Parry[_SP] then
                local _SQ = _on.Parry[_SP]
                if _SQ.TargetConn then
                    pcall(
                        function()
                            _SQ.TargetConn:Disconnect()
                        end
                    )
                end
                if _SQ.VelConn then
                    pcall(
                        function()
                            _SQ.VelConn:Disconnect()
                        end
                    )
                end
                _on.Parry[_SP] = nil
            end
            if _op.HitEffectService.BallEffects[_SP] then
                local _SR = _op.HitEffectService.BallEffects[_SP]
                if _SR and _SR.Parent then
                    _SR:Destroy()
                end
                _op.HitEffectService.BallEffects[_SP] = nil
            end
            _on.Global.Parries = 0
            _on.Config.Animation.SpamAnimationParries = 0
            _on.Config.AutoSpamParry.Spamming = false
            _Ah.BallStats.PeakSpeed = 0
        end
    )
)
_bM:Track(
    _bV:WaitForChild("TrainingBalls").ChildRemoved:Connect(
        function(_SS)
            if _on.Parry[_SS] then
                local _ST = _on.Parry[_SS]
                if _ST.TargetConn then
                    pcall(
                        function()
                            _ST.TargetConn:Disconnect()
                        end
                    )
                end
                if _ST.VelConn then
                    pcall(
                        function()
                            _ST.VelConn:Disconnect()
                        end
                    )
                end
                _on.Parry[_SS] = nil
            end
            if _op.HitEffectService.BallEffects[_SS] then
                local _SU = _op.HitEffectService.BallEffects[_SS]
                if _SU and _SU.Parent then
                    _SU:Destroy()
                end
                _op.HitEffectService.BallEffects[_SS] = nil
            end
        end
    )
)
local function _SV(_SW, _SX, _SY)
    local _SZ = nil
    local _Ta = nil
    local _Tb = nil
    local function _Tc(_Td)
        local _Te = _Td.Position - _Ta
        local _Tf = UDim2.new(_Tb.X.Scale, _Tb.X.Offset + _Te.X, _Tb.Y.Scale, _Tb.Y.Offset + _Te.Y)
        _bS:Create(_SX, TweenInfo.new(_SY), {Position = _Tf}):Play()
    end
    _SW.InputBegan:Connect(
        function(_Tg)
            if (_Tg.UserInputType == Enum.UserInputType.MouseButton1 or _Tg.UserInputType == Enum.UserInputType.Touch) then
                _SZ = true
                _Ta = _Tg.Position
                _Tb = _SX.Position
                _Tg.Changed:Connect(
                    function()
                        if _Tg.UserInputState == Enum.UserInputState.End then
                            _SZ = false
                        end
                    end
                )
            end
        end
    )
    _bM:Track(
        _bQ.InputChanged:Connect(
            function(_Th)
                if _Th.UserInputType == Enum.UserInputType.MouseMovement or _Th.UserInputType == Enum.UserInputType.Touch then
                    if _SZ then
                        _Tc(_Th)
                    end
                end
            end
        )
    )
end
function _op.VisualiserService:Enabled(_Ti)
    if _Ti then
        for _Tj, _Tk in pairs(_op.VisualParts) do
            _Tk.Transparency = 0
        end
    else
        for _Tl, _Tm in pairs(_op.VisualParts) do
            _Tm.Transparency = 1
        end
    end
end
function _op.VisualiserService:SetColor(_Tn)
    for _To, _Tp in pairs(_op.VisualParts) do
        _bS:Create(_Tp, TweenInfo.new(0.2), {Color = _Tn}):Play()
    end
end
function _op.VisualiserService:Update(_Tq, _Tr, _Ts)
    local _Tt = _op.VisualParts[_Tq]
    if _Tt and not _Tt.Parent then
        _Tt = nil
        _op.VisualParts[_Tq] = nil
    end
    if not _Tt then
        local _Tu = Instance.new("Part")
        _Tu.Name = "VisualPart"
        _Tu.Anchored = true
        _Tu.CanCollide = false
        _Tu.CastShadow = false
        _Tu.Shape = Enum.PartType.Ball
        _Tu.Transparency = _op.VisualisersEnabled and 0 or 1
        _Tu.Material = Enum.Material.ForceField
        _Tu.Color = Color3.fromRGB(255, 255, 255)
        _Tu.Size = Vector3.new(_Ts, _Ts, _Ts)
        _Tu.Parent = _bV
        _op.VisualParts[_Tq] = _Tu
        _Tt = _Tu
    end
    _Tt.Position = _Tr
    if _Tt.Parent ~= _bV then
        _Tt.Parent = _bV
    end
    _bS:Create(_Tt, TweenInfo.new(0.2), {Size = Vector3.new(_Ts, _Ts, _Ts)}):Play()
end
function _op.HitEffectService:Emit(_Tv, _Tw)
    if not _op.HitEffectService.BallEffects[_Tv] then
        local _Tx = Instance.new("Attachment")
        local _Ty = Instance.new("ParticleEmitter")
        _Tx.Name = "HitEffect"
        _Tx.Parent = _Tv
        _Ty.Enabled = false
        _Ty.RotSpeed = NumberRange.new(250)
        _Ty.VelocitySpread = -360
        _Ty.Texture = "rbxassetid://8084911316"
        _Ty.ZOffset = 1
        _Ty.LightEmission = 1
        _Ty.Rotation = NumberRange.new(-360, 360)
        _Ty.Transparency = NumberSequence.new(
            {
                NumberSequenceKeypoint.new(0, 1, 0),
                NumberSequenceKeypoint.new(0.25, 0, 0),
                NumberSequenceKeypoint.new(0.75, 0, 0),
                NumberSequenceKeypoint.new(1, 1, 0)
            }
        )
        _Ty.Name = "Arcs"
        _Ty.Lifetime = NumberRange.new(1)
        _Ty.Speed = NumberRange.new(math.random(1, 3))
        _Ty.SpreadAngle = Vector2.new(-360, 360)
        _Ty.Rate = 0
        _Ty.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
        _Ty.Size = NumberSequence.new(
            {
                NumberSequenceKeypoint.new(0, 10, 0),
                NumberSequenceKeypoint.new(1, 10, 0)
            }
        )
        _Ty.Parent = _Tx
        _op.HitEffectService.BallEffects[_Tv] = _Tx
    end
    local _Tz = _op.HitEffectService.BallEffects[_Tv].Arcs
    _Tz:Emit(1)
end
local _Ua = (function()
    local _TA, _TB, _TC = {}, {}, false
    local function _TD(_TE, _TF, _TG)
        if not _TA[_TE] then
            _TA[_TE] = {}
        end
        if _TA[_TE][_TF] == nil then
            _TA[_TE][_TF] = _TE[_TF]
        end
        pcall(
            function()
                _TE[_TF] = _TG
            end
        )
    end
    local function _TH()
        for _TI, _TJ in ipairs(_TB) do
            pcall(
                function()
                    _TJ:Disconnect()
                end
            )
        end
        table.clear(_TB)
        for _TK, _TL in pairs(_TA) do
            pcall(
                function()
                    for _TM, _TN in pairs(_TL) do
                        _TK[_TM] = _TN
                    end
                end
            )
        end
        table.clear(_TA)
        _TC = false
    end
    local _TO = {
        BloomEffect = true, BlurEffect = true, DepthOfFieldEffect = true, SunRaysEffect = true
    }
    local function _TP(_TQ)
        if not _TC then
            return
        end
        local _TR = _TQ.ClassName
        if _TR == "Atmosphere" then
            _TD(_TQ, "Density", 0)
            _TD(_TQ, "Haze", 0)
            _TD(_TQ, "Glare", 0)
        elseif _TR == "Clouds" then
            _TD(_TQ, "Enabled", false)
        elseif _TO[_TR] then
            if not (_TA[_TQ] and _TA[_TQ].Enabled ~= nil) then
                _TD(_TQ, "Enabled", false)
                table.insert(
                    _TB,
                    _TQ:GetPropertyChangedSignal("Enabled"):Connect(
                        function()
                            if _TC and _TQ.Enabled then
                                pcall(
                                    function()
                                        _TQ.Enabled = false
                                    end
                                )
                            end
                        end
                    )
                )
            end
        end
    end
    local function _TS(_TT)
        if not _TT then
            return
        end
        for _TU, _TV in ipairs(_TT:GetDescendants()) do
            _TP(_TV)
        end
        table.insert(_TB, _TT.DescendantAdded:Connect(_TP))
    end
    local function _TW()
        if not _TC then
            return
        end
        local _TX = game:GetService("Lighting")
        local _TY = _bV.Terrain
        _TD(settings().Rendering, "QualityLevel", Enum.QualityLevel.Level01)
        _TD(_TX, "GlobalShadows", false)
        _TD(_TX, "EnvironmentDiffuseScale", 0)
        _TD(_TX, "EnvironmentSpecularScale", 0)
        _TD(_TY, "WaterWaveSize", 0)
        _TD(_TY, "WaterWaveSpeed", 0)
        _TD(_TY, "WaterReflectance", 0)
        _TS(_TX)
        _TS(_TY)
        _TS(_bV.CurrentCamera)
    end
    local function _TZ()
        _TH()
        _TC = true
        _TW()
        table.insert(
            _TB,
            _bV:GetPropertyChangedSignal("CurrentCamera"):Connect(
                function()
                    if _TC then
                        _TS(_bV.CurrentCamera)
                    end
                end
            )
        )
        table.insert(
            _TB,
            _on.Player.LocalPlayer.CharacterAdded:Connect(
                function()
                    if not _TC then
                        return
                    end
                    task.delay(
                        0.3,
                        function()
                            if _TC then
                                table.clear(_TA)
                                _TW()
                            end
                        end
                    )
                end
            )
        )
        task.spawn(
            function()
                while _TC do
                    task.wait(10)
                    if _TC then
                        _TW()
                    end
                end
            end
        )
    end
    return {Enable = _TZ, Restore = _TH}
end)()
table.insert(
    _bM.Cleanups,
    function()
        _Ua.Restore()
    end
)
local _Wp = (function()
    local _Ub = {
        LastWalkAttempt = 0, LastClashAttempt = 0,
        LastBallAttempt = setmetatable({}, {__mode = "k"}), NextUseAt = {},
        SharedAbilities = nil, Random = Random.new(),
    }
    local _Uc = {
        ["Wind Clock"] = "Wind Cloak", ["Wind Cloak"] = "Wind Cloak", ["Doppelg\195\164nger"] = "Doppelganger",
        ["Titan Blade"] = "Titan",
    }
    local _Ud = {
        ["Absolute Confidence"] = true, ["Aerodynamic Slash"] = true, ["Blade Trap"] = true, ["Blink"] = true,
        ["Bounty"] = true, ["Bunny Leap"] = true, ["Calming Deflection"] = true, ["Chieftain's Totem"] = true,
        ["Continuity Zero"] = true, ["Dash"] = true, ["Death Slash"] = true, ["Displace"] = true,
        ["Doppelganger"] = true, ["Dragon Spirit"] = true, ["Dribble"] = true, ["Encrypted Clone"] = true,
        ["Event Horizon"] = true, ["Flash Counter"] = true, ["Force"] = true, ["Forcefield"] = true,
        ["Fracture"] = true, ["Freeze"] = true, ["Freeze Trap"] = true, ["Gale's Edge"] = true,
        ["Golden Ball"] = true, ["Guardian Angel"] = true, ["Hell Hook"] = true, ["Infinity"] = true,
        ["Invisibility"] = true, ["Luck"] = true, ["Martyrdom"] = true, ["Misfortune"] = true,
        ["Necromancer"] = true, ["Ninja Dash"] = true, ["Phantom"] = true, ["Phase Bypass"] = true,
        ["Platform"] = true, ["Pull"] = true, ["Pulse"] = true, ["Qi-Charge"] = true,
        ["Quad Jump"] = true, ["Quantum Arena"] = true, ["Quasar"] = true, ["Raging Deflection"] = true,
        ["Rapture"] = true, ["Reaper"] = true, ["Scopophobia"] = true, ["Serpent Shadow Clone"] = true,
        ["Shadow Step"] = true, ["Singularity"] = true, ["Slash of Duality"] = true, ["Slashes of Fury"] = true,
        ["Super Jump"] = true, ["Swap"] = true, ["Tact"] = true, ["Telekinesis"] = true,
        ["Thunder Dash"] = true, ["Time Hole"] = true, ["Titan"] = true, ["Tsunami"] = true,
        ["Virus"] = true, ["Waypoint"] = true, ["Wind Cloak"] = true, ["Zeus' Storm"] = true,
    }
    local _Ue = {
        ["Quad Jump"] = true, ["Reaper"] = true, ["Tact"] = true, ["Martyrdom"] = true,
        ["Luck"] = true, ["Guardian Angel"] = true, ["Misfortune"] = true, ["Golden Ball"] = true,
    }
    local _Uf = {["Qi-Charge"] = true, ["Waypoint"] = true, ["Bounty"] = true,}
    local _Ug = {
        ["Dash"] = "Move", ["Thunder Dash"] = "Move", ["Blink"] = "Move",
        ["Shadow Step"] = "Move", ["Wind Cloak"] = "Move", ["Phase Bypass"] = "Move",
        ["Super Jump"] = "Move", ["Bunny Leap"] = "Enemy45", ["Raging Deflection"] = "Reactive",
        ["Rapture"] = "Reactive", ["Calming Deflection"] = "Reactive", ["Aerodynamic Slash"] = "Reactive",
        ["Fracture"] = "Reactive", ["Death Slash"] = "Reactive", ["Flash Counter"] = "Reactive",
        ["Forcefield"] = "Reactive", ["Invisibility"] = "Reactive", ["Freeze"] = "Reactive",
        ["Slash of Duality"] = "Reactive", ["Infinity"] = "Reactive", ["Gale's Edge"] = "Reactive",
        ["Telekinesis"] = "BallNear", ["Singularity"] = "BallNear", ["Continuity Zero"] = "BallNear",
        ["Blade Trap"] = "BallNear", ["Displace"] = "BallOther", ["Pull"] = "BallOther",
        ["Tsunami"] = "BallOther", ["Dragon Spirit"] = "BallOther", ["Dribble"] = "BallOther",
        ["Slashes of Fury"] = "BallControl", ["Swap"] = "Enemy120", ["Force"] = "Enemy45",
        ["Encrypted Clone"] = "EncryptedClone", ["Quasar"] = "Enemy120", ["Doppelganger"] = "EnemyAny",
        ["Serpent Shadow Clone"] = "EnemyAny", ["Necromancer"] = "EnemyAny", ["Hell Hook"] = "Enemy80",
        ["Phantom"] = "Enemy80", ["Virus"] = "Enemy70", ["Time Hole"] = "Enemy70",
        ["Pulse"] = "Enemy70", ["Freeze Trap"] = "Enemy32", ["Chieftain's Totem"] = "Enemy70",
        ["Zeus' Storm"] = "Enemy70", ["Event Horizon"] = "Enemy70", ["Quantum Arena"] = "Enemy60",
        ["Scopophobia"] = "Enemy45", ["Ninja Dash"] = "NinjaDash", ["Titan"] = "Titan",
        ["Platform"] = "Air", ["Absolute Confidence"] = "BallOther",
    }
    local function _Uh(_Ui)
        _Ui = tostring(_Ui or "")
        return _Uc[_Ui] or _Ui
    end
    local function _Uj()
        if type(_Ub.SharedAbilities) == "table" then
            return _Ub.SharedAbilities
        end
        local _Uk = _bN:FindFirstChild("Shared")
        local _Ul = _Uk and _Uk:FindFirstChild("Abilities")
        if _Ul and _Ul:IsA("ModuleScript") then
            local _Um, _Un = pcall(require, _Ul)
            if _Um and type(_Un) == "table" then
                _Ub.SharedAbilities = _Un
                return _Un
            end
        end
        return nil
    end
    local function _Uo(_Up)
        if _Up == "Blink" then
            return 0.8
        end
        local _Uq = _Uj()
        if _Uq and type(_Uq.getAbilityCooldown) == "function" then
            local _Ur, _Us = pcall(_Uq.getAbilityCooldown, _on.Player.LocalPlayer, _Up)
            if _Ur and type(_Us) == "number" and _Us >= 0 then
                return math.clamp(_Us, 0, 180)
            end
        end
        return 0.8
    end
    local function _Ut(_Uu, _Uv)
        local _Uw = {"Clashing", "IsClashing", "InClash", "ClashActive", "InStandoff", "IsInClash"}
        for _Ux, _Uy in ipairs({_Uu, _Uv, _bV}) do
            if _Uy then
                for _Uz, _UA in ipairs(_Uw) do
                    local _UB, _UC = pcall(
                        function()
                            return _Uy:GetAttribute(_UA)
                        end
                    )
                    if _UB and _UC == true then
                        return true
                    end
                end
            end
        end
        local _UD = _Uu:FindFirstChildOfClass("PlayerGui")
        if _UD then
            local _UE = _UD:FindFirstChild("Clash", true) or _UD:FindFirstChild("Clashing", true) or _UD:FindFirstChild(
                "Standoff", true
            )
            if _UE and _UE:IsA("GuiObject") and _UE.Visible then
                return true
            end
        end
        return false
    end
    local function _UF(_UG, _UH)
        local _UI = {
            HasEnemy = false, HasVisibleEnemy = false, NearEnemy = false,
            ClosestDistance = math.huge, VisibleClosestDistance = math.huge,
            VisibleEnemyCount = 0,
        }
        local _UJ = _bV:FindFirstChild("Alive")
        if not _UJ then
            return _UI
        end
        local _UK = _bV.CurrentCamera
        local _UL = _nW.ThreadSafeTargetingHelper
        for _UM, _UN in ipairs(_UJ:GetChildren()) do
            if _UN ~= _UG and not _UN:GetAttribute("Dead") and not _UN:GetAttribute("Invisible") and not _UN:GetAttribute(
                "DoNotTarget"
            ) and not _UN:GetAttribute("IsEncryptedClone") and not _UN:GetAttribute("IsDoppelganger") and not _UN:GetAttribute(
                "IsBoss"
            ) then
                local _UO = _UN:FindFirstChild("HumanoidRootPart")
                local _UP = _UN:FindFirstChildOfClass("Humanoid")
                if _UO and (not _UP or _UP.Health > 0) then
                    local _UQ = true
                    if _UL and type(_UL.AreCharactersEnemies) == "function" then
                        local _UR, _US = pcall(_UL.AreCharactersEnemies, _UG, _UN)
                        if _UR then
                            _UQ = _US == true
                        end
                    end
                    if _UQ then
                        _UI.HasEnemy = true
                        local _UT = _UH and (_UH.Position - _UO.Position).Magnitude or math.huge
                        _UI.ClosestDistance = math.min(_UI.ClosestDistance, _UT)
                        if _UT <= 45 then
                            _UI.NearEnemy = true
                        end
                        if _UK then
                            local _UU, _UV = _UK:WorldToViewportPoint(_UO.Position)
                            if _UV and _UU.Z > 0 then
                                _UI.HasVisibleEnemy = true
                                _UI.VisibleEnemyCount += 1
                                _UI.VisibleClosestDistance = math.min(
                                    _UI.VisibleClosestDistance, _UT
                                )
                            end
                        end
                    end
                end
            end
        end
        return _UI
    end
    local function _UW(_UX)
        local _UY = _bV:FindFirstChild("Alive")
        if not _UY then
            return false
        end
        for _UZ, _Va in ipairs(_UY:GetChildren()) do
            if _Va:GetAttribute("IsEncryptedClone") and _Va:GetAttribute("EncryptedCloneOwner") == _UX.Name then
                return true
            end
        end
        return false
    end
    local function _Vb(_Vc)
        if not _Vc or not _UW(_Vc) then
            return false
        end
        local _Vd = _Vc:FindFirstChild("Upgrades")
        local _Ve = _Vd and _Vd:FindFirstChild("Encrypted Clone")
        return _Ve ~= nil and (tonumber(_Ve.Value) or 0) >= 1
    end
    local function _Vf(_Vg, _Vh)
        local _Vi = {
            AnyBall = false, TargetingPlayer = false, IncomingTime = nil, IncomingBall = nil,
            IncomingBallDistance = math.huge, NearBall = false, VeryNearBall = false,
            TargetingOther = false, ClosestDistance = math.huge, ClosestOtherDistance = math.huge,
            ControlBallDistance = math.huge, OtherBall = nil, ControlBall = nil,
        }
        if not _Vh then
            return _Vi
        end
        for _Vj, _Vk in ipairs(_IC()) do
            if _Vk and _Vk.Parent then
                _Vi.AnyBall = true
                local _Vl = _Vk.Position
                pcall(
                    function()
                        _Vl = _IX(_Vk)
                    end
                )
                local _Vm = _Vh.Position - _Vl
                local _Vn = _Vm.Magnitude
                _Vi.ClosestDistance = math.min(_Vi.ClosestDistance, _Vn)
                if _Vn <= 70 then
                    _Vi.NearBall = true
                end
                if _Vn <= 38 then
                    _Vi.VeryNearBall = true
                end
                if _Vn < _Vi.ControlBallDistance then
                    _Vi.ControlBallDistance = _Vn
                    _Vi.ControlBall = _Vk
                end
                local _Vo = _Vk:GetAttribute("target")
                if _Vo == _Vg.Name then
                    _Vi.TargetingPlayer = true
                    local _Vp = _Vk:FindFirstChild("zoomies")
                    local _Vq = _Vp and _Vp.VectorVelocity or _Vk.AssemblyLinearVelocity
                    if typeof(_Vq) == "Vector3" and _Vq.Magnitude > 1 and _Vn > 0.01 then
                        local _Vr = _Vq:Dot(_Vm.Unit)
                        if _Vr > 1 then
                            local _Vs = math.max(0, (_Vn - 3) / _Vr)
                            if not _Vi.IncomingTime or _Vs < _Vi.IncomingTime then
                                _Vi.IncomingTime = _Vs
                                _Vi.IncomingBall = _Vk
                                _Vi.IncomingBallDistance = _Vn
                            end
                        end
                    end
                elseif _Vo ~= nil and _Vo ~= "" then
                    _Vi.TargetingOther = true
                    if _Vn < _Vi.ClosestOtherDistance then
                        _Vi.ClosestOtherDistance = _Vn
                        _Vi.OtherBall = _Vk
                    end
                end
            end
        end
        return _Vi
    end
    local function _Vt(_Vu)
        local _Vv = _Vu and _Vu:FindFirstChild("ready")
        local _Vw = _Vv and _Vv:FindFirstChild("counts")
        if _Vw and _Vw:IsA("TextLabel") then
            local _Vx = tonumber(_Vw.Text)
            if _Vx then
                return _Vx > 0
            end
        end
        return true
    end
    local function _Vy(_Vz)
        local _VA = _Vz and _Vz:FindFirstChild("ready")
        local _VB = _VA and _VA:FindFirstChild("counts")
        if _VB and _VB:IsA("TextLabel") then
            local _VC = tonumber(_VB.Text)
            if _VC then
                return _VC > 0
            end
        end
        return true
    end
    local function _VD(_VE, _VF, _VG)
        if _Ue[_VE] or _Uf[_VE] then
            return false
        end
        if not _Ud[_VE] then
            return false
        end
        if _VE == "Blink" and not _Vy(_VG) then
            return false
        end
        local _VH = _Ug[_VE]
        if not _VH then
            return false
        end
        if _VH == "Move" then
            return _VF.Moving
        elseif _VH == "Reactive" then
            local _VI = _VF.Balls.IncomingTime
            return _VI ~= nil and _VI >= 0.22 and _VI <= 1.15
        elseif _VH == "BallNear" then
            if _VE == "Blade Trap" then
                return _VF.Balls.AnyBall and _VF.Balls.NearBall
            end
            return _VF.Balls.AnyBall and _VF.Balls.NearBall
        elseif _VH == "BallOther" then
            if _VE == "Tsunami" then
                return _Vt(_VG) and _VF.Balls.TargetingOther and _VF.Balls.ClosestOtherDistance <= 70
            end
            if _VE == "Absolute Confidence" then
                return _VF.Balls.AnyBall and _VF.Balls.TargetingOther
            end
            return _VF.Balls.TargetingOther and _VF.Balls.ClosestOtherDistance <= 90
        elseif _VH == "BallControl" then
            return _VF.Balls.AnyBall and (_VF.Balls.TargetingOther or _VF.Balls.IncomingTime ~= nil) and _VF.Balls.ClosestDistance <= 90
        elseif _VH == "EnemyAny" then
            return _VF.Enemies.HasVisibleEnemy
        elseif _VH == "Enemy120" then
            return _VF.Enemies.HasVisibleEnemy and _VF.Enemies.VisibleClosestDistance <= 120
        elseif _VH == "Enemy80" then
            return _VF.Enemies.HasVisibleEnemy and _VF.Enemies.VisibleClosestDistance <= 80
        elseif _VH == "Enemy70" then
            return _VF.Enemies.HasVisibleEnemy and _VF.Enemies.VisibleClosestDistance <= 70
        elseif _VH == "Enemy60" then
            return _VF.Enemies.HasVisibleEnemy and _VF.Enemies.VisibleClosestDistance <= 60
        elseif _VH == "Enemy45" then
            return _VF.Enemies.HasVisibleEnemy and _VF.Enemies.VisibleClosestDistance <= 45
        elseif _VH == "Enemy32" then
            return _VF.Enemies.HasVisibleEnemy and _VF.Enemies.VisibleClosestDistance <= 32
        elseif _VH == "EncryptedClone" then
            if _Vb(_VF.Player) then
                local _VJ = _VF.Balls.IncomingTime
                return _VJ ~= nil and _VJ >= 0.22 and _VJ <= 1.15
            end
            return _VF.Enemies.HasVisibleEnemy and _VF.Enemies.VisibleClosestDistance <= 120 and not _UW(
                _VF.Player
            )
        elseif _VH == "NinjaDash" then
            return _VF.Balls.IncomingBall ~= nil and _VF.Balls.IncomingBallDistance <= 38 and _VF.Balls.IncomingTime ~= nil and _VF.Balls.IncomingTime <= 1.6
        elseif _VH == "Titan" then
            local _VK = _VF.Balls.IncomingTime
            return _VF.Clashing or (_VK ~= nil and _VK >= 0.22 and _VK <= 1.8)
        elseif _VH == "Air" then
            return _VF.InAir
        end
        return false
    end
    local function _VL(_VM, _VN, _VO, _VP)
        local _VQ = _bN:FindFirstChild("Remotes")
        local _VR = _VQ and _VQ:FindFirstChild("AbilityButtonPress")
        if not _VR or not _VR:IsA("BindableEvent") then
            return false
        end
        local _VS = pcall(
            function()
                _VR:Fire()
            end
        )
        if not _VS then
            return false
        end
        if _Ug[_VM] == "Reactive" and _VP and _VP.Parent then
            local _VT = _on.Global
            local _VU = {
                Ball = _VP, Target = _VP:GetAttribute("target"), StartedAt = _VN, Ability = _VM,
            }
            _VT.AutoAbilityParryBlock = _VU
            _VP:GetAttributeChangedSignal("target"):Once(
                function()
                    if _VT.AutoAbilityParryBlock == _VU then
                        _VT.AutoAbilityParryBlock = nil
                    end
                end
            )
        end
        local _VV = _Uo(_VM)
        if _VM == "Encrypted Clone" and _VO then
            _VV = 1.0
        end
        _Ub.NextUseAt[_VM] = _VN + math.max(0.65, _VV)
        if _VM == "Death Slash" then
            task.delay(
                2.432,
                function()
                    pcall(
                        function()
                            _bN.Remotes:WaitForChild("DeathSlashShootActivation"):FireServer(true)
                        end
                    )
                end
            )
        end
        return true
    end
    local function _VW()
        if _HR() then
            return false
        end
        local _VX = _on.Player.LocalPlayer
        local _VY = _VX and _VX.Character
        local _VZ = _bV:FindFirstChild("Alive")
        if not _VX or not _VY or _VY.Parent ~= _VZ then
            return false
        end
        local _Wa = _VX:FindFirstChildOfClass("PlayerGui")
        local _Wb = _Wa and _Wa:FindFirstChild("Hotbar")
        local _Wc = _Wb and _Wb:FindFirstChild("Ability")
        if not _Wc then
            return false
        end
        local _Wd = _Wc:FindFirstChild("Red")
        if _Wd and _Wd:IsA("GuiObject") and _Wd.Visible then
            return false
        end
        local _We = _Uh(_VX:GetAttribute("CurrentlyEquippedAbility"))
        if _We == "" or not _Ud[_We] then
            return false
        end
        if _Ue[_We] or _Uf[_We] then
            return false
        end
        local _Wf = _We == "Encrypted Clone" and _Vb(_VX)
        local _Wg = os.clock()
        if not _Wf and _Wg < (_Ub.NextUseAt[_We] or 0) then
            return false
        end
        local _Wh = _VY:FindFirstChildOfClass("Humanoid")
        local _Wi = _VY:FindFirstChild("HumanoidRootPart")
        if not _Wh or not _Wi then
            return false
        end
        local _Wj = {
            Player = _VX, Moving = _Wh.MoveDirection.Magnitude > 0.08,
            InAir = _Wh.FloorMaterial == Enum.Material.Air, Enemies = _UF(_VY, _Wi),
            Balls = _Vf(_VX, _Wi), Clashing = _Ut(_VX, _VY),
        }
        if not _VD(_We, _Wj, _Wc) then
            return false
        end
        local _Wk = _Ug[_We]
        local _Wl = false
        if _Wk == "Titan" then
            if _Wg - _Ub.LastClashAttempt >= 1.25 then
                _Ub.LastClashAttempt = _Wg
                _Wl = _Ub.Random:NextInteger(1, 100) <= 40
            end
        elseif _Wk == "Reactive" or _Wk == "NinjaDash" or (_Wk == "EncryptedClone" and _Wf) then
            local _Wm = _Wj.Balls.IncomingBall
            if _Wm and not _Ub.LastBallAttempt[_Wm] then
                _Ub.LastBallAttempt[_Wm] = true
                _Wl = _Ub.Random:NextInteger(1, 100) <= 40
            end
        elseif _Wk == "BallNear" or _Wk == "BallOther" or _Wk == "BallControl" then
            local _Wn = (_Wk == "BallOther" and _Wj.Balls.OtherBall) or _Wj.Balls.ControlBall or _Wj.Balls.IncomingBall
            if _Wn and not _Ub.LastBallAttempt[_Wn] then
                _Ub.LastBallAttempt[_Wn] = true
                _Wl = _Ub.Random:NextInteger(1, 100) <= 40
            end
        elseif _Wk == "Move" or _Wk == "Air" or (_Wk and _Wk:sub(
            1, 5
        ) == "Enemy") or (_Wk == "EncryptedClone" and not _Wf) then
            if _Wg - _Ub.LastWalkAttempt >= 0.85 then
                _Ub.LastWalkAttempt = _Wg
                _Wl = _Ub.Random:NextInteger(1, 100) <= 40
            end
        end
        if not _Wl then
            return false
        end
        local _Wo = _Wk == "Reactive" and _Wj.Balls.IncomingBall or nil
        return _VL(_We, _Wg, _Wf, _Wo)
    end
    return {
        Try = _VW,
        Reset = function()
            _Ub.LastWalkAttempt = 0
            _Ub.LastClashAttempt = 0
            table.clear(_Ub.NextUseAt)
            table.clear(_Ub.LastBallAttempt)
        end,
    }
end)()
do
    local _Wq = nil
    local _Wr = 0
    _bM:Track(
        _bR.RenderStepped:Connect(
            function()
                local _Ws = _on.Config.Tools
                local _Wt = _bV.CurrentCamera
                if _Ws.FOV and _Wt then
                    _Wq = _Wq or _Wt.FieldOfView
                    _Wt.FieldOfView = _Ws.FOVValue
                elseif _Wq and _Wt then
                    _Wt.FieldOfView = _Wq
                    _Wq = nil
                end
                if _Ws.AutoAbility then
                    local _Wu = os.clock()
                    if _Wu >= _Wr then
                        _Wr = _Wu + 0.1
                        _Wp.Try()
                    end
                end
            end
        )
    )
end
local _Wv = {
    OpenSelectMode = false, FakeAdminAP = false,
    GradientOriginals = setmetatable({}, {__mode = "k"}), PlayerGuiConnections = {},
}
local function _Ww()
    local _Wx = _on.Player.LocalPlayer
    return _Wx and (_Wx:FindFirstChildOfClass("PlayerGui") or _Wx:FindFirstChild("PlayerGui"))
end
local function _Wy()
    local _Wz = _Ww()
    if not _Wz then
        return false
    end
    local _WA = _Wz:FindFirstChild("ServerSelection")
    if not _WA then
        return false
    end
    local _WB = pcall(
        function()
            _WA.Enabled = _Wv.OpenSelectMode
        end
    )
    if not _WB then
        pcall(
            function()
                _WA.Visible = _Wv.OpenSelectMode
            end
        )
    end
    return true
end
local function _WC()
    local _WD = _Ww()
    local _WE = _WD and _WD:FindFirstChild("Hotbar")
    local _WF = _WE and _WE:FindFirstChild("Block")
    return _WF and _WF:FindFirstChild("UIGradient")
end
local function _WG()
    local _WH = _WC()
    if not _WH then
        return false
    end
    if _Wv.FakeAdminAP then
        if not _Wv.GradientOriginals[_WH] then
            local _WI, _WJ = pcall(
                function()
                    return _WH.Visible
                end
            )
            if _WI then
                _Wv.GradientOriginals[_WH] = {Property = "Visible", Value = _WJ}
            else
                local _WK, _WL = pcall(
                    function()
                        return _WH.Enabled
                    end
                )
                if _WK then
                    _Wv.GradientOriginals[_WH] = {Property = "Enabled", Value = _WL}
                end
            end
        end
        local _WM = _Wv.GradientOriginals[_WH]
        if _WM then
            pcall(
                function()
                    _WH[_WM.Property] = false
                end
            )
        else
            pcall(
                function()
                    _WH.Visible = false
                end
            )
        end
    else
        local _WN = _Wv.GradientOriginals[_WH]
        if _WN then
            pcall(
                function()
                    _WH[_WN.Property] = _WN.Value
                end
            )
            _Wv.GradientOriginals[_WH] = nil
        end
    end
    return true
end
local function _WO(_WP)
    _Wv.OpenSelectMode = _WP == true
    _on.Config.Tools.OpenSelectMode = _Wv.OpenSelectMode
    local _WQ = _Wy()
    if not _WQ then
        task.spawn(
            function()
                local _WR = _Ww()
                if _WR then
                    _WR:WaitForChild("ServerSelection", 5)
                    _Wy()
                end
            end
        )
    end
end
local function _WS(_WT)
    _Wv.FakeAdminAP = _WT == true
    _on.Config.Tools.FakeAdminAP = _Wv.FakeAdminAP
    local _WU = _WG()
    if not _WU and _Wv.FakeAdminAP then
        task.spawn(
            function()
                local _WV = _Ww()
                local _WW = _WV and _WV:WaitForChild("Hotbar", 5)
                local _WX = _WW and _WW:WaitForChild("Block", 5)
                if _WX then
                    _WX:WaitForChild("UIGradient", 5)
                    _WG()
                end
            end
        )
    end
end
local function _WY()
    local _WZ = _Ww()
    if not _WZ or _Wv.WatchersBound then
        return
    end
    _Wv.WatchersBound = true
    local _Xb = _WZ.ChildAdded:Connect(
        function(_Xa)
            if _Xa.Name == "ServerSelection" then
                task.defer(_Wy)
            elseif _Xa.Name == "Hotbar" then
                task.defer(_WG)
            end
        end
    )
    local _Xd = _WZ.DescendantAdded:Connect(
        function(_Xc)
            if _Xc.Name == "UIGradient" and _Xc.Parent and _Xc.Parent.Name == "Block" then
                task.defer(_WG)
            end
        end
    )
    table.insert(_Wv.PlayerGuiConnections, _Xb)
    table.insert(_Wv.PlayerGuiConnections, _Xd)
    _bM:Track(_Xb)
    _bM:Track(_Xd)
end
_bM:Track(
    _bO.LocalPlayer.CharacterAdded:Connect(
        function()
            task.delay(
                0.5,
                function()
                    _Wy()
                    _WG()
                end
            )
        end
    )
)
task.defer(_WY)
table.insert(
    _bM.Cleanups,
    function()
        _Wv.OpenSelectMode = false
        _Wv.FakeAdminAP = false
        _Wy()
        _WG()
        for _Xe, _Xf in ipairs(_Wv.PlayerGuiConnections) do
            pcall(
                function()
                    _Xf:Disconnect()
                end
            )
        end
        table.clear(_Wv.PlayerGuiConnections)
    end
)
local function _Xg()
    _nV.new("Apex", "Rejoining current server...", 3)
    task.wait(0.5)
    local _Xh = game:GetService("TeleportService")
    local _Xi, _Xj = pcall(
        function()
            _Xh:TeleportToPlaceInstance(game.PlaceId, game.JobId, _on.Player.LocalPlayer)
        end
    )
    if not _Xi then
        _nV.new("Apex", "Rejoin failed: " .. tostring(_Xj), 4)
    end
end
local function _Xk()
    _nV.new("Apex", "Searching for a public server...", 4)
    local _Xl = game:GetService("TeleportService")
    local _Xm = game:GetService("HttpService")
    local _Xu = pcall(
        function()
            local _Xn = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
            local _Xo = _Xm:JSONDecode(game:HttpGet(_Xn))
            local _Xp = {}
            for _Xq, _Xr in ipairs(_Xo and _Xo.data or {}) do
                if _Xr.id ~= game.JobId and _Xr.playing < _Xr.maxPlayers and _Xr.playing > 0 then
                    table.insert(_Xp, _Xr.id)
                end
            end
            if #_Xp == 0 then
                for _Xs, _Xt in ipairs(_Xo and _Xo.data or {}) do
                    if _Xt.id ~= game.JobId and _Xt.playing < _Xt.maxPlayers then
                        table.insert(_Xp, _Xt.id)
                    end
                end
            end
            if #_Xp == 0 then
                _nV.new("Apex", "Server hop failed: no free server found.", 4)
                return
            end
            _Xl:TeleportToPlaceInstance(
                game.PlaceId, _Xp[math.random(1, #_Xp)], _on.Player.LocalPlayer
            )
        end
    )
    if not _Xu then
        _nV.new("Apex", "Server hop error.", 4)
    end
end
function _DP:Visible(_Xv)
    _Ah.SpamUI.ScreenGui.Enabled = _Xv
end
function _DP:SetColor(_Xw)
    if _Xw then
        local _Xx = _bM.Theme.Hightlight
        local _Xy = _bS:Create(_Ah.SpamUI.SpamButton, TweenInfo.new(0.2), {BackgroundColor3 = _Xx})
        local _Xz = _bS:Create(_Ah.SpamUI.SpamButton.UIStroke, TweenInfo.new(0.2), {Color = _Xx})
        _Xy:Play()
        _Xz:Play()
        _Ah.SpamUI.SpamButton.Text = "SPAMMING"
    else
        local _XA = Color3.new(
            152 / 255, 152 / 255,
            152 / 255
        )
        local _XB = _bS:Create(_Ah.SpamUI.SpamButton, TweenInfo.new(0.2), {BackgroundColor3 = _XA})
        local _XC = _bS:Create(_Ah.SpamUI.SpamButton.UIStroke, TweenInfo.new(0.2), {Color = _XA})
        _XB:Play()
        _XC:Play()
        _Ah.SpamUI.SpamButton.Text = "SPAM"
    end
end
local function _XD()
    local _XE = _on.Balls
    if not _XE then
        return nil
    end
    for _XF, _XG in ipairs(_XE:GetChildren()) do
        if _XG:IsA("BasePart") and (_XG:GetAttribute("realBall") or _XG:GetAttribute("target") or _XG.Name:find(
            "Ball"
        )) then
            return _XG
        end
    end
    return nil
end
local _XH = nil
local _XI = 0
local function _XJ()
    local _XK = _on.Config.ManualSpamParry
    local _XL = math.clamp(
        math.floor((tonumber(_XK.SendIntervalMs) or 10) + 0.5), 10,
        30
    )
    local _XM = math.max(_Gb, _XL / 1000)
    local _XN = _XM
    if not _XK.NetworkSafe then
        return math.clamp(_XN, _Gb, 0.030)
    end
    local _XO, _XP = pcall(
        function()
            return _bP.Network.ServerStatsItem["Data Ping"]:GetValue()
        end
    )
    if _XO and type(_XP) == "number" then
        if _XP >= 350 then
            _XN = math.max(_XN, 0.030)
        elseif _XP >= 250 then
            _XN = math.max(_XN, 0.022)
        elseif _XP >= 160 then
            _XN = math.max(_XN, 0.016)
        end
    end
    local _XQ, _XR = pcall(
        function()
            return _bP.Network.ServerStatsItem["Data Send Kbps"]:GetValue()
        end
    )
    if _XQ and type(_XR) == "number" then
        local _XS = tonumber(_XK.SendLimitKbps) or 800
        if _XR >= _XS * 2 then
            _XN = math.max(_XN, 0.030)
        elseif _XR >= _XS * 1.5 then
            _XN = math.max(_XN, 0.020)
        elseif _XR >= _XS then
            _XN = math.max(_XN, 0.015)
        end
    end
    return math.clamp(_XN, _XM, 0.030)
end
local function _XT(_XU)
    if _HR() then
        return 0
    end
    local _XV = _XD()
    if not _XV or not _XV.Parent then
        return 0
    end
    local _XW = 0
    local _XX = _on.Config.ParrySettings.ParryMethod
    local _XY = _on.Config.ManualSpamParry
    local _XZ = math.clamp(
        math.floor((tonumber(_XY.SendsPerBurst) or 8) + 0.5), 1,
        8
    )
    for _Ya = 1, _XZ do
        if _XU ~= _XI or not _XY.Spamming then
            break
        end
        if not _XV.Parent then
            break
        end
        task.wait(_XJ())
        if _XU ~= _XI or not _XY.Spamming then
            break
        end
        if _HR() then
            break
        end
        local _Yb = false
        if _XX == "Legit" then
            local _Yd = pcall(
                function()
                    local _Yc = _on.Player.LocalPlayer.PlayerGui.Hotbar.Block
                    firesignal(_Yc.Activated)
                end
            )
            _Yb = _Yd
        else
            local _Ye, _Yf = pcall(_Ie)
            if _Ye and _Yf then
                _Yb = _HS(_Yf, false, "ManualSpam")
            end
        end
        if _Yb then
            _XW += 1
            _Il()
        end
    end
    return _XW
end
local function _Yg(_Yh, _Yi)
    local _Yj = _on.Config.ManualSpamParry
    _Yh = _Yh == true
    if _Yj.Spamming == _Yh then
        if _Yi and _Ah.ManualSpamParryToggle and type(_Ah.ManualSpamParryToggle.SetValue) == "function" then
            pcall(_Ah.ManualSpamParryToggle.SetValue, _Ah.ManualSpamParryToggle, _Yh)
        end
        return
    end
    _XI += 1
    local _Yk = _XI
    _Yj.Spamming = _Yh
    _DP:SetColor(_Yh)
    if _Yi and _Ah.ManualSpamParryToggle and type(_Ah.ManualSpamParryToggle.SetValue) == "function" then
        pcall(_Ah.ManualSpamParryToggle.SetValue, _Ah.ManualSpamParryToggle, _Yh)
    end
    if not _Yh then
        _XH = nil
        return
    end
    _XH = task.spawn(
        function()
            while _Yk == _XI and _Yj.Spamming do
                local _Yl = math.clamp(
                    math.floor((tonumber(_Yj.DelayMs) or 10) + 0.5), 1,
                    10
                )
                local _Ym = _XT(_Yk)
                if _Ym > 0 and _Yj.AnimationFix and _on.Config.ParrySettings.ParryMethod ~= "Legit" then
                    pcall(_EI)
                end
                task.wait(_Yl / 1000)
            end
            if _Yk == _XI then
                _XH = nil
            end
        end
    )
end
local function _Yn(_Yo, _Yp)
    _Yo = _Yo == true
    local _Yq = _on.Config.AutoSpamParry
    _Yq.Enabled = _Yo
    if not _Yo then
        _Yq.Spamming = false
        _on.Global.AutoSpamParryCurrentAccuracy = 0
        _on.Global.AutoSpamBallSpeed = 0
    end
    if _Yp and _Ah.AutoSpamParryToggle and type(_Ah.AutoSpamParryToggle.SetValue) == "function" then
        pcall(_Ah.AutoSpamParryToggle.SetValue, _Ah.AutoSpamParryToggle, _Yo)
    end
end
function _DQ:Visible(_Yr)
    _Ah.TriggerBotUI.ScreenGui.Enabled = _Yr
end
function _DQ:SetColor(_Ys)
    if _Ys then
        local _Yt = _bM.Theme.Hightlight
        local _Yu = _bS:Create(
            _Ah.TriggerBotUI.TriggerButton, TweenInfo.new(0.2), {BackgroundColor3 = _Yt}
        )
        local _Yv = _bS:Create(
            _Ah.TriggerBotUI.TriggerButton.UIStroke, TweenInfo.new(0.2), {Color = _Yt}
        )
        _Yu:Play()
        _Yv:Play()
        _Ah.TriggerBotUI.TriggerButton.Text = "TB ACTIVE"
    else
        local _Yw = Color3.new(
            152 / 255, 152 / 255,
            152 / 255
        )
        local _Yx = _bS:Create(
            _Ah.TriggerBotUI.TriggerButton, TweenInfo.new(0.2), {BackgroundColor3 = _Yw}
        )
        local _Yy = _bS:Create(
            _Ah.TriggerBotUI.TriggerButton.UIStroke, TweenInfo.new(0.2), {Color = _Yw}
        )
        _Yx:Play()
        _Yy:Play()
        _Ah.TriggerBotUI.TriggerButton.Text = "TRIGGER BOT"
    end
end
function _DR:Visible(_Yz)
    if _Ah.BallStats.ScreenGui then
        _Ah.BallStats.ScreenGui.Enabled = _Yz
    end
end
function _DS:Visible(_YA)
    if _Ah.StatsUI.ScreenGui then
        _Ah.StatsUI.ScreenGui.Enabled = _YA
    end
end
local _YB = getthreadidentity and getthreadidentity() or nil
local _byU, _byV = pcall(
    function()
        local _YC = function()
            return 0
        end
        local _YD = 6620
        local _YE, _YF = nil, nil
        local _YG = _bO.LocalPlayer
        local _YH = _bO
        local _YI = _bR
        local _YJ = _bN
        local _YK = cloneref(game:GetService("ContentProvider"))
        local _YL = cloneref(game:GetService("GuiService"))
        local _YM = debug.getupvalues or getupvalues
        local _YN = debug.setupvalue or setupvalue
        local _YO = debug.getinfo or getinfo
        local _YP = getgenv()
        local _YQ = _YG:WaitForChild("PlayerGui")
        local _YR = cloneref(game:GetService("CoreGui"))
        local _YS = cloneref(game:GetService("TweenService"))
        local _YT = workspace:FindFirstChild("Alive") or workspace:WaitForChild(
            "Alive", 10
        )
        local _YU = workspace.CurrentCamera
        local _YV = true
        local _YW
        local _YX = {}
        local _YY, _YZ = "Apex", "Apex/unlockall.json"
        pcall(
            function()
                if isfile and isfile(_YZ) then
                    local _Za = game:GetService("HttpService"):JSONDecode(readfile(_YZ))
                    if type(_Za) == "table" then
                        _YX = _Za
                    end
                end
            end
        )
        local _Zb = function()
            pcall(
                function()
                    if writefile then
                        if makefolder and not isfolder(_YY) then
                            makefolder(_YY)
                        end
                        writefile(_YZ, game:GetService("HttpService"):JSONEncode(_YX))
                    end
                end
            )
        end
        local _Zc = {}
        local _Zd = {
            Loaded = true, Connections = {}, ESPLabels = {}, ESPConnections = {},
            AbilityActive = {}, AbilityCooldowns = {}, AbilityUses = {}
        }
        local _Ze = {}
        local _Zf = {toggles = {}, textboxes = {}}
        local _Zi = {
            Notify = function(_Zg, _Zh)
                _nV.new("Apex", tostring(_Zh.Title), _Zh.Duration or 3)
            end,
        }
        local _Zj
        local _Zn = setmetatable(
            {},
            {
                __index = function(_Zk, _Zl)
                    return function(_Zm, ...)
                        _Zj = _Zj or require(_YJ.Packages.Replion).Client:WaitReplion("Data")
                        return _Zj[_Zl](_Zj, ...)
                    end
                end,
            }
        )
        local _Zo
        _Zo = function(_Zp, _Zq)
            if typeof(_Zp) == "RBXScriptConnection" then
                _Zp:Disconnect()
            elseif type(_Zp) == "thread" and coroutine.status(_Zp) ~= "dead" then
                task.cancel(_Zp)
            else
                if type(_Zp) == "table" then
                    _Zq = _Zq or {}
                    if _Zq[_Zp] then
                        return
                    end
                    _Zq[_Zp] = true
                    for _Zr, _Zs in pairs(_Zp) do
                        _Zo(_Zs, _Zq)
                    end
                end
            end
        end
        local _Zt
        _Zt = function(_Zu, ...)
            if type(_Zu) == "function" then
                local _Zv = getthreadidentity()
                local _Zw = table.pack(...)
                pcall(_Zu, table.unpack(_Zw, 1, _Zw.n))
                setthreadidentity(_Zv)
            end
        end
        local function _Zx(_Zy)
            for _Zz, _ZA in pairs(_Zy) do
                if _Zc[_Zz] == nil then
                    _Zc[_Zz] = _ZA
                end
            end
        end
        local function _ZB(_ZC)
            local _ZD = _Zd.Connections[_ZC]
            if _ZD then
                _Zo(_ZD)
                _Zd.Connections[_ZC] = nil
            end
        end
        _Ze.Animation = {SwordAPI = require(_YJ.Shared.SwordAPI)}
        do
            local _ZE = require(_YJ.Controllers.AnimationController)
            local _ZF = {}
            local function _ZG(_ZH)
                local _ZI = _ZF[_ZH]
                if not _ZI then
                    local _ZJ = _Ze.UnlockAll and _Ze.UnlockAll.SwordData
                    _ZI = _ZJ and _ZJ[_ZH] or _YJ.Shared.ReplicatedInstances.Swords.GetSword:Invoke(
                        _ZH
                    )
                    _ZF[_ZH] = _ZI
                end
                return _ZI
            end
            local function _ZK(_ZL, _ZM)
                _ZL = _ZL or _YG.Character
                local _ZN = _ZL and (_ZL:FindFirstChildOfClass("Humanoid") or _ZL:WaitForChild(
                    "Humanoid", 5
                ))
                local _ZO = _ZN and (_ZN:FindFirstChildOfClass("Animator") or _ZN:WaitForChild(
                    "Animator", 5
                ))
                if not _ZO or _ZL ~= _YG.Character then
                    return
                end
                _ZM = _ZM or _YG:GetAttribute("CurrentlyEquippedSword")
                local _ZP = _ZM and _ZG(_ZM)
                if not _ZP or _ZL ~= _YG.Character then
                    return
                end
                local _ZQ = _Ze.Animation.SwordAPI:GetAnimations(
                    _ZL, {"Parry", "GrabParry"}, _ZP.AnimationType, _ZP.SwordType
                )
                pcall(_YK.PreloadAsync, _YK, _ZQ)
                if _ZL ~= _YG.Character then
                    return
                end
                for _ZR, _ZS in pairs(_ZQ) do
                    _ZE:LoadAnimation(_ZO, _ZS, true)
                end
            end
            _Ze.Animation.PreloadSword = function(_ZT)
                task.spawn(_ZK, _YG.Character, _ZT)
            end
            _Ze.Animation.Reset = function() end
        end
        _Zx({UnlockAllEnabled = false})
        if type(_YX.UnlockAll) == "table" then
            _Zc.UnlockAllSword = type(_YX.UnlockAll.Sword) == "string" and _YX.UnlockAll.Sword or ""
            _Zc.UnlockAllExplosion = type(_YX.UnlockAll.Explosion) == "string" and _YX.UnlockAll.Explosion or ""
            _Zc.UnlockAllEmotes = type(_YX.UnlockAll.Emotes) == "table" and _YX.UnlockAll.Emotes or {
            }
            _Zc.UnlockAllAccessory = _YX.UnlockAll.Accessory == true
            _Zc.UnlockAllFinishers = type(_YX.UnlockAll.Finishers) == "table" and _YX.UnlockAll.Finishers or {
            }
            _Zc.UnlockAllFavorites = type(_YX.UnlockAll.Favorites) == "table" and _YX.UnlockAll.Favorites or {
                Sword = {}, Explosion = {}, Emote = {}
            }
        end
        do
            local _ZU = {
                Run = 0, Types = {"Sword", "Explosion"}, Connections = {},
                Originals = {}, SavedEquipped = {}, Defaults = {}, SwordData = {}, Clones = {},
                Favorites = {Sword = {}, Explosion = {}, Emote = {}},
                Deleted = {Sword = {}, Explosion = {}, Emote = {}}, ShopState = {},
                ShopChanges = {}, ShopItems = {Sword = {}, Explosion = {}},
                ShopFields = {
                    {"ItemsMatching", "ItemsMatching"}, {"InDeleteMulti", "InDeleteMulti"}, {"Owns", "OwnsItem"},
                    {"Section", "Section"}, {"ForceHide", "ForceHide"},
                }, ShopActive = false, FavoriteStates = {}, DefaultFavorites = {}, EmoteItems = {},
                EmoteItemsList = {}, EmoteDisplays = {}, EmoteItemKeys = {},
                EmoteBuildIndex = 1, EmoteBuildToken = 0,
                EmoteBuilding = false, EmotesReady = false, EmoteCatalogLoaded = false,
                ButtonConnections = {}, CardConnections = {}, EquippedEmotes = {}, Finishers = {},
                DefaultFinishers = {}, Overlays = {}, MultiDelete = {Sword = {}, Explosion = {}},
                MultiDeleteCards = {},
            }
            _Ze.UnlockAll = _ZU
            _ZU.Add = function(_ZV)
                if _ZV then
                    table.insert(_ZU.Connections, _ZV)
                end
                return _ZV
            end
            local function _ZW(_ZX, _ZY, _ZZ)
                local _baa = _ZU.Originals[_ZX]
                if _baa then
                    _ZY[_ZZ or _ZX] = _baa
                    _ZU.Originals[_ZX] = nil
                end
            end
            _ZU.GetCharacter = function()
                local _bab = _YG.Character
                local _bac = _bab and _bab:FindFirstChildOfClass("Humanoid")
                if _bab and _bab.Parent and (not _bac or _bac.Health > 0) then
                    return _bab
                end
            end
            _ZU.Load = function()
                if _ZU.EmotesFolder then
                    return true
                end
                local _bad = _YJ.Controllers
                local _bae = _YJ.Shared
                local _baf = require(_YJ.Packages.Replion)
                _ZU.InventoryClient = require(_bae.Inventory).Client
                _ZU.InventoryShared = require(_bae.Inventory.Shared)
                _ZU.InventoryController = require(_bad.Trading.InventoryController)
                _ZU.InventoryReplion = _baf.Client:GetReplion("Inventory")
                _ZU.DataReplion = _baf.Client:GetReplion("Data")
                _ZU.Shop = require(_bad.UI.ShopController)
                _ZU.ShopAPI = require(_bad.UI.ShopControllerAPI)
                _ZU.TradeInfo = require(_bae.Trading.TradeInfo)
                _ZU.Swords = require(_bae.ReplicatedInstances.Swords)
                _ZU.SwordFX = require(_bae.ReplicatedInstances.SwordFX)
                _ZU.EmoteWheel = require(_bad.EmoteWheelController)
                _ZU.EmoteController = require(_bad.EmoteController)
                _ZU.DeletePrompt = require(_bad.DeleteItemPromptController)
                _ZU.FinishersController = require(_bad.FinishersController)
                _ZU.VFX = require(_bad.VFXController)
                _ZU.EmotesShared = require(_bae.EmotesShared)
                _ZU.ItemInfo = require(_bae.ItemInfo)
                _ZU.AwakenData = require(_bae.SecretAwakenData)
                _ZU.AwakenBase = {}
                for _bag, _bah in pairs(_ZU.AwakenData) do
                    if type(_bah) == "table" and _bah.Awakened then
                        _ZU.AwakenBase[_bah.Awakened.Value] = _bag
                    end
                end
                _ZU.Trove = require(_YJ.Packages.Trove)
                _ZU.EmotesFolder = _YJ.Misc.Emotes
                return true
            end
            _ZU.ShopReady = function()
                local _bai = _ZU.Shop._virtualItems
                if not _bai then
                    return false
                end
                local _baj = _ZU.Shop._loadInventoryPage
                if _baj then
                    for _bak, _bal in pairs(_ZU.Types) do
                        if _bai[_bal] and not next(_bai[_bal]) then
                            _baj(_bal)
                        end
                    end
                end
                local _bam = _ZU.Shop._inventoryPages
                local _ban = _bam and _bam.Sword
                _bam = _bam and _bam.Explosion
                return _bai.Sword and next(_bai.Sword) ~= nil and _bai.Explosion and next(
                    _bai.Explosion
                ) ~= nil and _ban and _ban.BatchDepth == 0 and _bam and _bam.BatchDepth == 0
            end
            _ZU.Save = function()
                _YX.UnlockAll = _YX.UnlockAll or {}
                _YX.UnlockAll.Sword = _ZU.AwakenBase[_ZU.Sword] or _ZU.Sword
                _YX.UnlockAll.Explosion = _ZU.Explosion
                local _bao = {}
                for _bap, _baq in pairs(_ZU.EquippedEmotes) do
                    _bao[tostring(_bap)] = _baq
                end
                _YX.UnlockAll.Emotes = _bao
                _YX.UnlockAll.Accessory = _ZU.Accessory == true
                _YX.UnlockAll.Finishers = table.clone(_ZU.Finishers)
                _YX.UnlockAll.Favorites = {
                    Sword = table.clone(_ZU.Favorites.Sword),
                    Explosion = table.clone(_ZU.Favorites.Explosion),
                    Emote = table.clone(_ZU.Favorites.Emote),
                }
                _Zc.UnlockAllSword = _YX.UnlockAll.Sword or ""
                _Zc.UnlockAllExplosion = _ZU.Explosion or ""
                _Zc.UnlockAllEmotes = _YX.UnlockAll.Emotes
                _Zc.UnlockAllAccessory = _YX.UnlockAll.Accessory
                _Zc.UnlockAllFinishers = _YX.UnlockAll.Finishers
                _Zc.UnlockAllFavorites = _YX.UnlockAll.Favorites
                _Zb()
            end
            _ZU.LoadFavorites = function()
                for _bar, _bas in pairs({"Sword", "Explosion", "Emote"}) do
                    table.clear(_ZU.Favorites[_bas])
                    local _bat = type(_Zc.UnlockAllFavorites) == "table" and _Zc.UnlockAllFavorites[_bas]
                    if type(_bat) == "table" then
                        for _bau, _bav in pairs(_bat) do
                            if _bav == true then
                                _ZU.Favorites[_bas][_bau] = true
                            end
                        end
                    end
                end
            end
            _ZU.ApplyFavorites = function()
                for _baw, _bax in pairs(_ZU.Favorites) do
                    for _bay in pairs(_bax) do
                        _ZU.SetFavorite(_baw, _bay, true, false)
                    end
                end
            end
            _ZU.GetFavoriteState = function(_baz, _baA)
                local _baB = _baz .. "\000" .. tostring(_baA)
                local _baC = _ZU.FavoriteStates[_baB]
                if _baC then
                    return _baC
                end
                local _baD = _ZU.InventoryController:GetFavoriteState(_baz, _baA)
                if _baD then
                    _ZU.FavoriteStates[_baB] = _baD
                    _ZU.DefaultFavorites[_baB] = _baD:Get() == true
                end
                return _baD
            end
            _ZU.GetShopFavorites = function()
                if _ZU.ShopFavorites then
                    return _ZU.ShopFavorites
                end
                local _baE = _ZU.Shop._inventoryPages and _ZU.Shop._inventoryPages.Sword
                local _baF = _baE and _YM and _YM(_baE.MarkDirty)
                _baF = _baF and _baF[2]
                local _baG = _baF and _YM(_baF)
                _baG = _baG and _baG[4]
                _baG = _baG and _YM(_baG) or {}
                for _baH, _baI in pairs(_baG) do
                    if type(_baI) == "table" and type(_baI.Sword) == "table" and type(
                        _baI.Explosion
                    ) == "table" then
                        _ZU.ShopFavorites = _baI
                        return _baI
                    end
                end
            end
            _ZU.SetFavorite = function(_baJ, _baK, _baL, _baM)
                if not _ZU.Favorites[_baJ] then
                    return
                end
                _ZU.Favorites[_baJ][_baK] = _baL and true or nil
                local _baN = _ZU.GetFavoriteState(_baJ, _baK)
                local _baO = _baJ ~= "Emote" and _ZU.GetShopFavorites()
                if _baO and _baO[_baJ] then
                    _baO[_baJ][_baK] = _baL and true or nil
                    local _baP = _ZU.Shop._inventoryPages and _ZU.Shop._inventoryPages[_baJ]
                    if _baP and _baP.MarkDirty then
                        _baP.MarkDirty(nil, true, true)
                    end
                end
                if _baN then
                    _baN:Set(_baL == true)
                end
                local _baQ = _ZU.ConsoleItems and _ZU.ConsoleItems[_baJ] and _ZU.ConsoleItems[_baJ][_baK]
                if _baQ then
                    _baQ.Data.IsFavorited:Set(_baL == true)
                end
                if _baM ~= false then
                    _ZU.Save()
                end
            end
            _ZU.ToggleFavorite = function(_baR, _baS)
                _ZU.SetFavorite(_baR, _baS, not _ZU.Favorites[_baR][_baS])
            end
            _ZU.RestoreFavorites = function()
                local _baT = _ZU.GetShopFavorites()
                for _baU, _baV in pairs(_ZU.FavoriteStates) do
                    local _baW = _ZU.DefaultFavorites[_baU] == true
                    local _baX = string.find(_baU, "\000", 1, true)
                    local _baY = _baX and string.sub(_baU, 1, _baX - 1)
                    _baX = _baX and string.sub(_baU, _baX + 1)
                    if _baT and _baT[_baY] and _baX then
                        _baT[_baY][_baX] = _baW and true or nil
                    end
                    _baV:Set(_baW)
                end
                for _baZ, _bba in pairs(_ZU.Types) do
                    local _bbb = _ZU.Shop._inventoryPages and _ZU.Shop._inventoryPages[_bba]
                    if _bbb then
                        _bbb.MarkDirty(nil, true, true)
                    end
                end
                table.clear(_ZU.FavoriteStates)
                table.clear(_ZU.DefaultFavorites)
            end
            _ZU.GetShopState = function(_bbc, _bbd)
                local _bbe = _bbc and _bbc[_bbd];
                if type(_bbe) == "table" and type(_bbe.Get) == "function" then
                    return _bbe:Get();
                end;
                return _bbe;
            end
            _ZU.ApplyShopState = function(_bbf, _bbg, _bbh)
                local _bbi = _bbf and _bbf[_bbg];
                if type(_bbi) == "table" and type(_bbi.Set) == "function" then
                    _bbi:Set(_bbh);
                elseif _bbf then
                    _bbf[_bbg] = _bbh;
                end;
            end
            _ZU.SetShopState = function(_bbj, _bbk)
                if not _bbj then
                    return
                end
                local _bbl = _ZU.ShopState[_bbj]
                if not _bbl then
                    return
                end
                local _bbm = _ZU.ShopChanges[_bbj]
                local _bbn = false
                for _bbo, _bbp in pairs(_ZU.ShopFields) do
                    local _bbq = _bbp[1]
                    local _bbr = _bbp[2]
                    local _bbs = _bbk[_bbq]
                    if _bbs ~= nil then
                        local _bbt = _ZU.GetShopState(_bbj, _bbr)
                        if _bbt ~= _bbs then
                            _ZU.ApplyShopState(_bbj, _bbr, _bbs)
                            _bbm = _bbm or {}
                            if _bbm[_bbq] == nil then
                                _bbm[_bbq] = _bbt
                            elseif _bbm[_bbq] == _bbs then
                                _bbm[_bbq] = nil
                            end
                            _bbn = true
                        end
                        _bbl[_bbq] = _bbs
                    end
                end
                if _bbm then
                    _ZU.ShopChanges[_bbj] = next(_bbm) and _bbm or nil
                end
                local _bbu = _ZU.Shop._inventoryPages and _ZU.Shop._inventoryPages[_bbj.Type]
                if _bbn and _bbu and _bbu.MarkDirty and _bbu.BatchDepth == 0 then
                    _bbu.MarkDirty(_bbj, false, true)
                end
                if _bbn and _ZU.ConsoleItems then
                    _ZU.SyncConsoleItem(_bbj)
                end
            end
            _ZU.IsUnlockItem = function(_bbv)
                local _bbw = "table"
                local _bbx = type(_bbv) == _bbw
                if _bbx then
                    _bbx = tostring(_bbv.Id or ""):match("^UnlockAll:") ~= nil
                end
                return _bbx
            end
            _ZU.GetOwnedItem = function(_bby, _bbz)
                local _bbA = _ZU.InventoryClient:FindItems(_bby, _bbz)
                local _bbB = type(_bbA) == "table" and _bbA[1]
                local _bbC = _bbB and _ZU.InventoryClient:GetItem(_bby, _bbB)
                if _bbC and not _ZU.IsUnlockItem(_bbC) then
                    local _bbD = table.clone(_bbC)
                    _bbD.Id = _bbD.Id or _bbB
                    return _bbD
                end
                local _bbE = _ZU.InventoryClient:GetInventory()[_bby] or {}
                for _bbF, _bbG in pairs(_bbE) do
                    if _bbG.Name == _bbz and not _ZU.IsUnlockItem(_bbG) then
                        return _bbG
                    end
                end
            end
            _ZU.GetRealEquipped = function(_bbH)
                local _bbI = _ZU.InventoryClient:GetEquipped(_bbH)
                if not _ZU.IsUnlockItem(_bbI) then
                    return _bbI
                end
                return _ZU.GetOwnedItem(_bbH, _bbI.Name)
            end
            _ZU.ActivateShop = function()
                if _ZU.ShopActive then
                    return true
                end
                _ZU.ShopActive = true
                table.clear(_ZU.ShopState)
                table.clear(_ZU.ShopChanges)
                local _bbJ = _ZU.Run
                local _bbK = os.clock() + 0.00055
                local _bbL = _ZU.Shop
                local _bbM = _bbL._inventoryPages
                local _bbN = _ZU.ShopState
                local _bbO = _ZU.ShopItems
                local _bbP = _ZU.Deleted
                local function _bbQ(_bbR)
                    if os.clock() < _bbK then
                        return true
                    end
                    _YI.Heartbeat:Wait()
                    if _ZU.Run ~= _bbJ or _ZU.Status ~= "active" then
                        if _bbR and _bbR.EndBatch then
                            _bbR.EndBatch()
                        end
                        return false
                    end
                    _bbK = os.clock() + 0.00055
                    return true
                end
                for _bbS, _bbT in pairs(_ZU.Types) do
                    local _bbU = _bbM and _bbM[_bbT]
                    if _bbU and _bbU.BeginBatch then
                        _bbU.BeginBatch()
                    end
                    local _bbV = _bbL._virtualItems[_bbT] or {}
                    local _bbW = _bbO[_bbT]
                    local _bbX = {}
                    table.clear(_bbW)
                    for _bbY, _bbZ in pairs(_bbV) do
                        local _bca = _bbZ.Name
                        if _bca and _bca ~= "Random" then
                            local _bcb = _ZU.GetShopState(_bbZ, "OwnsItem")
                            local _bcc = {
                                Owns = _bcb, Section = _ZU.GetShopState(_bbZ, "Section"),
                                ForceHide = _ZU.GetShopState(_bbZ, "ForceHide"),
                                ItemsMatching = _ZU.GetShopState(_bbZ, "ItemsMatching"),
                                InDeleteMulti = _ZU.GetShopState(_bbZ, "InDeleteMulti"),
                                Virtual = _bcb ~= true,
                            }
                            _bbN[_bbZ] = _bcc
                            local _bcd = _bbW[_bca]
                            if not _bcd then
                                _bbW[_bca] = _bbZ
                                _bcb = _bcb and not _bcc.ForceHide or nil
                                _bbX[_bca] = _bcb
                            elseif not _bbX[_bca] then
                                local _bce = _bbN[_bcd]
                                if _bcb and not _bcc.ForceHide then
                                    _bbW[_bca] = _bbZ
                                    _bbX[_bca] = true
                                elseif _bcb and not _bce.Owns then
                                    _bbW[_bca] = _bbZ
                                elseif _bce.ForceHide and not _bcc.ForceHide then
                                    _bbW[_bca] = _bbZ
                                end
                            end
                        end
                        if not _bbQ(_bbU) then
                            return false
                        end
                    end
                    for _bcf, _bcg in pairs(_bbV) do
                        local _bch = _bcg.Name
                        if _bch and _bch ~= "Random" then
                            local _bci = _bbN[_bcg]
                            local _bcj = table.clone(_bci)
                            if _bcg == _bbW[_bch] then
                                local _bck = _bbP[_bbT][_bch]
                                local _bcl = _bbT == "Sword" and _ZU.AwakenBase[_bch] ~= nil
                                local _bcm = _bci.ItemsMatching or {}
                                if _bck or _bcl then
                                    _bcm = {}
                                elseif #_bcm == 0 then
                                    _bcm = {"UnlockAll:" .. _bch}
                                end
                                _bci.ItemsMatching = _bcm
                                _bci.InDeleteMulti = 0
                                _bci.Owns = #_bcm > 0
                                _bci.Section = _bci.Owns and "Owned" or "Unowned"
                                _bci.ForceHide = _bcl
                            else
                                _bci.ForceHide = true
                            end
                            local _bcn = {}
                            for _bco, _bcp in pairs(_ZU.ShopFields) do
                                if _bci[_bcp[1]] ~= _bcj[_bcp[1]] then
                                    _bcn[_bcp[1]] = _bcj[_bcp[1]]
                                end
                            end
                            _ZU.ShopChanges[_bcg] = next(_bcn) and _bcn or nil
                        end
                        if not _bbQ(_bbU) then
                            return false
                        end
                    end
                    for _bcq, _bcr in pairs(_bbV) do
                        local _bcs = _ZU.ShopChanges[_bcr]
                        if _bcs then
                            for _bct, _bcu in pairs(_ZU.ShopFields) do
                                if _bcs[_bcu[1]] ~= nil then
                                    _ZU.ApplyShopState(
                                        _bcr, _bcu[2], _bbN[_bcr][_bcu[1]]
                                    )
                                end
                            end
                        end
                    end
                    if _bbU and _bbU.MarkDirty then
                        _bbU.MarkDirty(nil, false, true)
                    end
                    if _bbU and _bbU.EndBatch then
                        _bbU.EndBatch()
                    end
                end
                return true
            end
            _ZU.RestoreShop = function()
                if not _ZU.ShopActive then
                    return
                end
                _ZU.ShopActive = false
                local _bcv = _ZU.Shop._inventoryPages
                for _bcw, _bcx in pairs(_ZU.Types) do
                    local _bcy = _bcv and _bcv[_bcx]
                    if _bcy and _bcy.BeginBatch then
                        _bcy.BeginBatch()
                    end
                end
                for _bcz, _bcA in pairs(_ZU.ShopChanges) do
                    for _bcB, _bcC in pairs(_ZU.ShopFields) do
                        if _bcA[_bcC[1]] ~= nil then
                            _ZU.ApplyShopState(_bcz, _bcC[2], _bcA[_bcC[1]])
                        end
                    end
                end
                for _bcD, _bcE in pairs(_ZU.Types) do
                    local _bcF = _bcv and _bcv[_bcE]
                    if _bcF and _bcF.MarkDirty then
                        _bcF.MarkDirty(nil, false, true)
                    end
                    if _bcF and _bcF.EndBatch then
                        _bcF.EndBatch()
                    end
                end
                table.clear(_ZU.ShopState)
                table.clear(_ZU.ShopChanges)
                table.clear(_ZU.ShopItems.Sword)
                table.clear(_ZU.ShopItems.Explosion)
            end
            _ZU.GetSelected = function()
                local _bcG = _ZU.Console
                if _bcG then
                    local _bcH = _bcG:GetCurrentPage()
                    local _bcI = _bcG.PageInfo[_bcH]
                    _bcI = _bcI and _bcI.ItemState:Get()
                    _bcI = _bcI and _bcI.ItemInfo.Name
                    if _ZU.ShopItems[_bcH] and _bcI then
                        return _bcH, _bcI, _ZU.ShopItems[_bcH][_bcI]
                    end
                    return
                end
                local _bcJ = _ZU.Shop and _ZU.Shop._selectedItem
                local _bcK = _bcJ and _bcJ.type
                _bcJ = _bcJ and _bcJ.name
                if (_bcK == "Sword" or _bcK == "Explosion") and _bcJ then
                    return _bcK, _bcJ, _ZU.ShopItems[_bcK][_bcJ]
                end
            end
            _ZU.MakeOverlay = function(_bcL, _bcM, _bcN)
                if not _bcM then
                    return
                end
                local _bcO = Instance.new("TextButton")
                _bcO.Name = "UnlockAll" .. _bcL
                _bcO.Text = ""
                _bcO.AutoButtonColor = false
                _bcO.BackgroundTransparency = 1
                _bcO.BorderSizePixel = 0
                _bcO.Size = UDim2.new(1, 0, 1, 0)
                _bcO.ZIndex = 100
                _bcO.Visible = false
                _bcO.Parent = _bcM
                _ZU.Add(_bcO.Activated:Connect(_bcN))
                _ZU.Overlays[_bcL] = _bcO
            end
            _ZU.RefreshShop = function()
                if _ZU.Console then
                    return
                end
                local _bcP, _bcQ, _bcR = _ZU.GetSelected()
                local _bcS = _ZU.Status == "active" and _bcR ~= nil and not _ZU.Shop._multiDelete and _ZU.Deleted[_bcP][_bcQ] ~= true
                local _bcT = _ZU.Overlays.Favorite
                local _bcU = _ZU.Overlays.Delete
                local _bcV = _ZU.Overlays.Accessory
                local _bcW = _ZU.Overlays.Finisher
                if _bcT then
                    _bcT.Visible = _bcS
                end
                if _bcV then
                    _bcV.Visible = false
                end
                if _bcW then
                    _bcW.Visible = false
                end
                _bcR = _bcR and _ZU.ShopState[_bcR]
                local _bcX = _bcS and _bcR ~= nil and _bcR.Owns
                if _bcU then
                    _bcU.Visible = _bcX and _bcR ~= nil
                end
                local _bcY = _YQ:FindFirstChild("Shop")
                _bcY = _bcY and _bcY:FindFirstChild("Holder")
                if (_bcP == "Sword" or _bcP == "Explosion") and _bcY and _bcY:FindFirstChild(
                    "Favorite"
                ) then
                    _bcY.Favorite.Visible = _bcX
                    if _bcX then
                        local _bcZ = _ZU.Favorites[_bcP][_bcQ] == true
                        _bcY.Favorite.Image = _bcZ and "rbxassetid://15697987058" or "rbxassetid://15697981750"
                        _bcY.Favorite.HoverImage = _bcZ and "rbxassetid://15697983062" or "rbxassetid://15697987058"
                    end
                end
                _bcY = _bcY and _bcY:FindFirstChild("InfoBG")
                if _bcY and _bcY:FindFirstChild("SecretUpgrade") then
                    _bcY.SecretUpgrade.Visible = _bcX and _bcP == "Sword" and _ZU.AwakenData[_bcQ] ~= nil
                end
                local _bda = _bcP and _bcQ and _ZU.Deleted[_bcP][_bcQ] == true
                if _bcY and _bcY:FindFirstChild("Delete") then
                    _bcY.Delete.Visible = _bcU and _bcU.Visible or false
                end
                local _bdb = _bcY and _bcY:FindFirstChild("BuyButton")
                if _bcY and _bda then
                    for _bdc, _bdd in pairs(
                        {
                            "BuyButton", "GiftButton", "UpgradeButton", "Finisher", "ChangeStyle", "EquipAccessory",
                            "SecretUpgrade", "CharacterUpgradeButton", "UpgradesInfoButton", "Equips",
                        }
                    ) do
                        local _bde = _bcY:FindFirstChild(_bdd)
                        if _bde and _bde:IsA("GuiObject") then
                            _bde.Visible = false
                        end
                    end
                end
                if _bdb and _bcX and _bcR and _bcR.Virtual then
                    local _bdf = _bcP == "Sword" and _ZU.Sword == _bcQ or _bcP == "Explosion" and _ZU.Explosion == _bcQ
                    _bdb.Visible = true
                    _bdb.Active = true
                    if _bdb:FindFirstChild("PriceTag") then
                        local _bdg = _bdb.PriceTag:FindFirstChild("Price")
                        local _bdh = _bdb.PriceTag:FindFirstChild("TextLabel")
                        if _bdg then
                            _bdg.Visible = false
                        end
                        if _bdh then
                            _bdh.Text = _bdf and "Equipped" or "Equip"
                        end
                    end
                end
                if _bcP == "Sword" and _bcX and _bcR and _bcR.Virtual and _bcY and _bcY:FindFirstChild(
                    "Equips"
                ) then
                    local _bdi = _ZU.Shop._selectedItem and _ZU.Shop._selectedItem.data
                    local _bdj = _bcY.Equips:FindFirstChild("Finisher")
                    local _bdk = _bcY.Equips:FindFirstChild("EquipAccessory")
                    if _bdj and _bdi and _bdi.HasFinisher then
                        _bdj.Visible = true
                        if _bcW then
                            _bcW.Visible = true
                        end
                        _bdj.ImageColor3 = Color3.new(1, 1, 1)
                        _bdj.Label.Text = _ZU.Finishers[_bcQ] and "UNEQUIP" or "EQUIP"
                    end
                    if _bdk and _bdi and _bdi.AccessoryToggleable and _ZU.Sword == _bcQ then
                        _bdk.Visible = true
                        if _bcV then
                            _bcV.Visible = true
                        end
                        _bdk.Label.Text = _ZU.Accessory and "UNEQUIP ACCESSORY" or "EQUIP ACCESSORY"
                    end
                end
                if _ZU.Shop._multiDelete then
                    _ZU.Shop:_updateMultiDeleteVisbility()
                end
            end
            _ZU.SetAccessory = function(_bdl)
                _ZU.Accessory = _bdl == true
                _YG:SetAttribute("ShowSwordAccessory", _ZU.Accessory)
                if _ZU.Accessory and _ZU.Sword then
                    _ZU.ApplySword(_ZU.Sword)
                elseif not _ZU.Accessory then
                    local _bdm = _ZU.GetCharacter()
                    local _bdn = _bdm and _bdm:FindFirstChild("SwordAccessories")
                    if _bdn then
                        _bdn:Destroy()
                    end
                end
                _ZU.Save()
                _ZU.RefreshShop()
                for _bdo in pairs(_ZU.Clones) do
                    _ZU.UpdateClone(_bdo)
                end
            end
            _ZU.SetFinisher = function(_bdp, _bdq)
                if not _bdp then
                    return
                end
                local _bdr = {"Finishers", "Equipped", _bdp}
                if _ZU.DefaultFinishers[_bdp] == nil and _ZU.DataReplion then
                    _ZU.DefaultFinishers[_bdp] = _ZU.DataReplion:Get(_bdr) == true
                end
                _ZU.Finishers[_bdp] = _bdq and true or nil
                if _ZU.DataReplion then
                    _ZU.DataReplion:_set(_bdr, _bdq == true)
                end
                _ZU.Save()
                _ZU.RefreshShop()
            end
            _ZU.GetCardType = function(_bds)
                local _bdt = _YQ:FindFirstChild("Shop")
                local _bdu = _bdt and _bdt:FindFirstChild("Holder") and _bdt.Holder:FindFirstChild(
                    "Pages"
                )
                if _bdu and _bdu:FindFirstChild("Sword") and _bds:IsDescendantOf(_bdu.Sword) then
                    return "Sword"
                end
                if _bdu and _bdu:FindFirstChild("Explosion") and _bds:IsDescendantOf(_bdu.Explosion) then
                    return "Explosion"
                end
            end
            _ZU.UpdateMultiDelete = function()
                local _bdv = 0
                for _bdw, _bdx in pairs(_ZU.Types) do
                    for _bdy, _bdz in pairs(_ZU.MultiDelete[_bdx]) do
                        _bdv += _bdz
                    end
                end
                local _bdA = _ZU.Overlays.MultiDelete
                if _bdA then
                    _bdA.Visible = _ZU.Status == "active"
                end
                local _bdB = _YQ:FindFirstChild("Shop")
                local _bdC = _bdB and _bdB:FindFirstChild("Holder") and _bdB.Holder:FindFirstChild(
                    "DeleteItems"
                )
                _bdC = _bdC and _bdC:FindFirstChild("Title")
                if _bdC then
                    _bdC.Text = _bdv > 0 and "Delete Items (" .. _bdv .. ")" or "Delete Items"
                end
            end
            _ZU.GetDeleteList = function()
                local _bdD = _YQ:FindFirstChild("Shop")
                _bdD = _bdD and _bdD:FindFirstChild("Holder")
                _bdD = _bdD and _bdD:FindFirstChild("DeleteItems")
                local _bdE = _bdD and _bdD:FindFirstChild("List") and _bdD.List:FindFirstChild(
                    "ContentsCanvas"
                )
                return _bdE and _bdE:FindFirstChild("ScrollingFrame")
            end
            _ZU.SetDeleteCount = function(_bdF, _bdG, _bdH)
                local _bdI = _ZU.ShopItems[_bdF][_bdG]
                local _bdJ = _bdI and _ZU.ShopState[_bdI]
                if not _bdJ then
                    return
                end
                local _bdK = math.clamp(_bdH, 0, #_bdJ.ItemsMatching)
                _ZU.MultiDelete[_bdF][_bdG] = _bdK > 0 and _bdK or nil
                _ZU.SetShopState(
                    _bdI,
                    {InDeleteMulti = _bdK, ForceHide = _bdK > 0 and _bdK == #_bdJ.ItemsMatching}
                )
                local _bdL = _bdF .. "\000" .. _bdG
                local _bdM = _ZU.MultiDeleteCards[_bdL]
                if _bdK == 0 then
                    if _bdM then
                        _bdM:Destroy()
                    end
                    _ZU.MultiDeleteCards[_bdL] = nil
                else
                    local _bdN = _ZU.GetDeleteList()
                    if _bdN then
                        if not _bdM or _bdM.Parent ~= _bdN then
                            local _bdO = _bdN:FindFirstChildWhichIsA("UIListLayout")
                            _bdO = _bdO and _bdO:FindFirstChild("Template")
                            local _bdP = _ZU.ItemInfo[_bdF][_bdG]
                            if not _bdO or not _bdP then
                                return
                            end
                            _bdM = _bdO:Clone()
                            _bdM.Name = _bdF .. "_" .. _bdG
                            _bdM.Visible = true
                            _bdM.Button.Label.Text = _bdP.DisplayName or _bdP.Name or _bdG
                            _bdM.Button.Item.Vector.Image = _bdP.Icon or ""
                            local _bdQ = _ZU.TradeInfo.SmallerSlotColors
                            local _bdR = _bdQ[_bdP.Rarity] or _bdQ.Default
                            _bdM.Button.Item.Image = _bdR.Image
                            _bdM.Button.Item.HoverImage = _bdR.HoverImage
                            _bdM.Parent = _bdN
                            _ZU.MultiDeleteCards[_bdL] = _bdM
                            local function _bdS()
                                _ZU.SetDeleteCount(
                                    _bdF, _bdG,
                                    (_ZU.MultiDelete[_bdF][_bdG] or 0) - 1
                                )
                            end
                            _bdM.Button.Activated:Connect(_bdS)
                            _bdM.Button.Item.Activated:Connect(_bdS)
                        end
                        _bdM.Button.Item.Label.Text = "x" .. _bdK
                    end
                end
                _ZU.UpdateMultiDelete()
            end
            _ZU.ClearMultiDelete = function()
                for _bdT, _bdU in pairs(_ZU.Types) do
                    for _bdV in pairs(_ZU.MultiDelete[_bdU]) do
                        local _bdW = _ZU.ShopItems[_bdU][_bdV]
                        if _bdW and not _ZU.Deleted[_bdU][_bdV] then
                            _ZU.SetShopState(
                                _bdW, {InDeleteMulti = 0, ForceHide = false}
                            )
                        end
                    end
                end
                table.clear(_ZU.MultiDelete.Sword)
                table.clear(_ZU.MultiDelete.Explosion)
                for _bdX, _bdY in pairs(_ZU.MultiDeleteCards) do
                    if _bdY then
                        _bdY:Destroy()
                    end
                    _ZU.MultiDeleteCards[_bdX] = nil
                end
                _ZU.UpdateMultiDelete()
                if _ZU.Status == "active" then
                    _ZU.RefreshShop()
                end
            end
            _ZU.ToggleMultiItem = function(_bdZ)
                if not _ZU.Shop._multiDelete then
                    return
                end
                local _bea = _ZU.GetCardType(_bdZ)
                local _beb = _bdZ:GetAttribute("Name")
                local _bec = _bea and _beb and _ZU.ShopItems[_bea][_beb]
                if not (_bec and _ZU.ShopState[_bec]) or _ZU.Deleted[_bea][_beb] then
                    return
                end
                _ZU.SetDeleteCount(
                    _bea, _beb, (_ZU.MultiDelete[_bea][_beb] or 0) + 1
                )
            end
            _ZU.HookMultiCard = function(_bed)
                if _ZU.Status ~= "active" or not _bed:IsA("GuiButton") or not _ZU.GetCardType(_bed) or _ZU.CardConnections[_bed] then
                    return
                end
                _ZU.CardConnections[_bed] = _bed.Activated:Connect(
                    function()
                        _ZU.ToggleMultiItem(_bed)
                    end
                )
            end
            _ZU.CloseMultiDelete = function()
                _ZU.Shop._multiDelete = nil
                _ZU.Shop:_updateMultiDeleteVisbility()
                _ZU.Shop:_updateMultiDelete()
                _ZU.ClearMultiDelete()
            end
            _ZU.ConfirmMultiDelete = function()
                if not _ZU.Shop._multiDelete then
                    return
                end
                local _bee = {}
                local _bef = 0
                for _beg, _beh in pairs(_ZU.Types) do
                    for _bei, _bej in pairs(_ZU.MultiDelete[_beh]) do
                        _bef += _bej
                        table.insert(_bee, {Type = _beh, Name = _bei, Quantity = _bej})
                    end
                end
                _ZU.ConfirmDelete(_bee, "x" .. _bef .. " items", _ZU.CloseMultiDelete)
            end
            _ZU.HookMultiDelete = function(_bek)
                local _bel = _bek:FindFirstChild("Pages")
                local _bem = _bek:FindFirstChild("DeleteItems")
                local _ben = _bem and _bem:FindFirstChild("List") and _bem.List:FindFirstChild(
                    "Buttons"
                )
                local _beo = _ZU.Shop
                _ZU.Originals.CanDelete = _beo._canDelete
                _beo._canDelete = function()
                    return false
                end
                _ZU.CloseMultiDelete()
                local _bep = _beo._updateMultiDelete
                _beo._updateMultiDelete = function(_beq)
                    if _ZU.Status ~= "active" then
                        return _bep(_beq)
                    end
                    if not _beq._multiDelete then
                        _ZU.ClearMultiDelete()
                        return
                    end
                    _ZU.UpdateMultiDelete()
                end
                _ZU.Originals.UpdateMultiDelete = _bep
                _ZU.MakeOverlay(
                    "MultiDelete", _ben and _ben:FindFirstChild("Delete"), _ZU.ConfirmMultiDelete
                )
                if _bel then
                    for _ber, _bes in _bel:GetDescendants() do
                        _ZU.HookMultiCard(_bes)
                    end
                    _ZU.Add(
                        _bel.DescendantAdded:Connect(
                            function(_bet)
                                task.defer(_ZU.HookMultiCard, _bet)
                            end
                        )
                    )
                end
                _ZU.UpdateMultiDelete()
            end
            _ZU.HookShop = function()
                local _beu = _YQ:FindFirstChild("Shop")
                _beu = _beu and _beu:FindFirstChild("Holder")
                local _bev = _beu and _beu:FindFirstChild("InfoBG")
                if not _beu or not _bev then
                    return
                end
                for _bew, _bex in pairs(_ZU.Types) do
                    local _bey = _ZU.Shop._inventoryPages[_bex]
                    local _bez = _bey.MarkDirty
                    local function _beA(_beB)
                        local _beC = _ZU.ShopState[_beB]
                        if not _beC or not _ZU.ShopChanges[_beB] then
                            return
                        end
                        for _beD, _beE in pairs(_ZU.ShopFields) do
                            local _beF = _beC[_beE[1]]
                            if _ZU.GetShopState(_beB, _beE[2]) ~= _beF then
                                _ZU.ApplyShopState(_beB, _beE[2], _beF)
                            end
                        end
                        if _ZU.ConsoleItems then
                            _ZU.SyncConsoleItem(_beB)
                        end
                    end
                    _bey.MarkDirty = function(_beG, _beH, _beI)
                        if _ZU.Status == "active" then
                            if _beG then
                                _beA(_beG)
                            else
                                for _beJ, _beK in pairs(_ZU.Shop._virtualItems[_bex]) do
                                    _beA(_beK)
                                end
                            end
                        end
                        return _bez(_beG, _beH, _beI)
                    end
                    _ZU.Originals["MarkDirty" .. _bex] = _bez
                end
                _ZU.Add(
                    _bev.BuyButton.Activated:Connect(
                        function()
                            local _beL, _beM = _ZU.GetSelected()
                            if _beL == "Sword" then
                                _ZU.SelectSword(_beM)
                            elseif _beL == "Explosion" then
                                _ZU.SelectExplosion(_beM)
                            end
                            task.defer(_ZU.RefreshShop)
                        end
                    )
                )
                _ZU.MakeOverlay(
                    "Favorite", _beu:FindFirstChild("Favorite"),
                    function()
                        local _beN, _beO = _ZU.GetSelected()
                        if _beN and _beO then
                            _ZU.ToggleFavorite(_beN, _beO)
                            _ZU.RefreshShop()
                        end
                    end
                )
                _ZU.MakeOverlay(
                    "Delete", _bev:FindFirstChild("Delete"),
                    function()
                        if _YC(1143) < 5866 then
                            local _beP, _beQ, _beR = _ZU.GetSelected()
                            if _beP and _beQ and _beR and _ZU.ShopState[_beR] then
                                _ZU.PromptDelete(_beP, _beQ)
                            end
                            return
                        end
                        while true do
                        end
                    end
                )
                local _beS = _YQ:FindFirstChild("SecretUpgrade")
                if _beS then
                    _ZU.MakeOverlay(
                        "AwakenOpen", _bev:FindFirstChild("SecretUpgrade"),
                        function()
                            local _beT, _beU = _ZU.GetSelected()
                            if _beT == "Sword" then
                                _ZU.OpenAwaken(_beU)
                            end
                        end
                    )
                    _ZU.MakeOverlay(
                        "Awaken", _beS.Main.Upgrade,
                        function()
                            _ZU.AwakenSword(_ZU.AwakenName)
                        end
                    )
                    _ZU.Overlays.AwakenOpen.Visible = true
                    _ZU.Overlays.Awaken.Visible = true
                end
                local _beV = _bev:FindFirstChild("Equips")
                _ZU.MakeOverlay(
                    "Accessory", _beV and _beV:FindFirstChild("EquipAccessory"),
                    function()
                        if _YC(2212) < 7940 then
                            local _beW, _beX = _ZU.GetSelected()
                            if _beW == "Sword" and _ZU.Sword == _beX then
                                _ZU.SetAccessory(not _ZU.Accessory)
                            end
                            return
                        end
                        while true do
                        end
                    end
                )
                _ZU.MakeOverlay(
                    "Finisher", _beV and _beV:FindFirstChild("Finisher"),
                    function()
                        local _beY, _beZ = _ZU.GetSelected()
                        if _beY == "Sword" then
                            _ZU.SetFinisher(_beZ, not _ZU.Finishers[_beZ])
                        end
                    end
                )
                if _ZU.Shop.itemSelected and _ZU.Shop.itemSelected.Connect then
                    _ZU.Add(
                        _ZU.Shop.itemSelected:Connect(
                            function()
                                task.defer(_ZU.RefreshShop)
                            end
                        )
                    )
                end
                _ZU.HookMultiDelete(_beu)
            end
            _ZU.SyncConsoleItem = function(_bfa)
                local _bfb = _ZU.ConsoleItems[_bfa.Type][_bfa.Name]
                if not _bfb or _ZU.ShopItems[_bfa.Type][_bfa.Name] ~= _bfa then
                    return
                end
                local _bfc = _ZU.ShopState[_bfa]
                local _bfd = _bfc.ForceHide and 0 or #_bfc.ItemsMatching
                _bfb.Data.OwnedCopies:Set(_bfd)
                _ZU.ShopAPI:GetItemBaseOwnedState(_bfa.Type, _bfa.Name):SetTag(
                    "UnlockAll", _bfd > 0
                )
                _ZU.Console:UpdateItem(_bfb.Data)
            end
            _ZU.BindConsole = function(_bfe, _bff)
                for _bfg, _bfh in getconnections(_bfe.Activated) do
                    if _bfh.Enabled then
                        _bfh:Disable()
                        table.insert(_ZU.ConsoleConnections, _bfh)
                    end
                end
                _ZU.Add(_bfe.Activated:Connect(_bff))
            end
            _ZU.HookConsole = function()
                local _bfi = _ZU.ShopAPI
                local _bfj = _bfi.ActiveVariant
                if not _bfj then
                    return
                end
                _ZU.Console = _bfj
                _ZU.ConsoleItems = {Sword = {}, Explosion = {}}
                _ZU.ConsoleConnections = {}
                local _bfk = _YQ.ControllerShop.Main
                for _bfw, _bfx in pairs(
                    {
                        SetEquipped = function(_bfl, _bfm, _bfn)
                            if not _ZU.ShopItems[_bfm] then
                                return _ZU.Originals.APISetEquipped(_bfl, _bfm, _bfn)
                            end
                            local _bfo = _ZU.InventoryClient:GetItem(_bfm, _bfn)
                            _bfo = _bfo and _bfo.Name or _bfn
                            if not _ZU.ShopItems[_bfm][_bfo] or _ZU.Deleted[_bfm][_bfo] then
                                return false
                            end
                            if _bfm == "Sword" then
                                _ZU.SelectSword(_bfo)
                            else
                                _ZU.SelectExplosion(_bfo)
                            end
                            return true
                        end,
                        ToggleFavorited = function(_bfp, _bfq)
                            local _bfr = _bfq.ItemInfo.ItemType
                            local _bfs = _bfq.ItemInfo.Name
                            if not _ZU.ShopItems[_bfr] then
                                return _ZU.Originals.APIToggleFavorited(_bfp, _bfq)
                            end
                            _ZU.ToggleFavorite(_bfr, _bfs)
                            return true
                        end,
                        ToggleSwordAccessory = function()
                            _ZU.SetAccessory(not _ZU.Accessory)
                        end,
                        RequestFinisherEquip = function(_bft, _bfu)
                            _ZU.SetFinisher(_bfu.Name, not _ZU.Finishers[_bfu.Name])
                            return true
                        end,
                        ToggleSwordStyle = function()
                            local _bfv = _ZU.ItemInfo.Sword[_ZU.Sword]
                            if _bfv then
                                _bfv = _bfv.AnimationStyles[_ZU.Accessory and "Accessory" or "Base"]
                            end
                            if _bfv and #_bfv > 0 then
                                _YG:SetAttribute(
                                    "AnimationStyle",
                                    _bfv[(table.find(_bfv, _YG:GetAttribute("AnimationStyle")) or 0) % #_bfv + 1]
                                )
                            end
                        end,
                    }
                ) do
                    _ZU.Originals["API" .. _bfw] = _bfi[_bfw]
                    _bfi[_bfw] = _bfx
                end
                local _bfy = _bfk.DeleteItems.List.Buttons
                local _bfz = nil
                for _bfA, _bfB in getconnections(_bfy.Cancel.Activated) do
                    local _bfC = _bfB.Enabled and _bfB.Function
                    if _bfC then
                        local _bfD = _YJ.Controllers.UI.ShopControllerAPI.Variants.Console
                        _bfC = getfenv(_bfB.Function).script == _bfD
                    end
                    if _bfC then
                        _bfz = _bfB
                        break
                    end
                end
                _ZU.ConsoleCancel = _bfz
                _ZU.BindConsole(
                    _bfy.Delete,
                    function()
                        local _bfE = {}
                        local _bfF = 0
                        for _bfG, _bfH in debug.getupvalue(_bfj.GetDeletingItemState, 1) do
                            local _bfI = _bfH:Get()
                            local _bfJ = _bfG.ItemInfo.ItemType
                            local _bfK = _bfG.ItemInfo.Name
                            if _bfI > 0 and _ZU.ShopItems[_bfJ] then
                                _bfF += _bfI
                                table.insert(_bfE, {Type = _bfJ, Name = _bfK, Quantity = _bfI})
                            end
                        end
                        _ZU.ConfirmDelete(
                            _bfE, "x" .. _bfF .. " items",
                            function()
                                if _bfz then
                                    _bfz:Fire()
                                end
                            end
                        )
                    end
                )
                _ZU.BindConsole(
                    _bfk.Pages.Sword.Right.UpgradeButton,
                    function()
                        local _bfL, _bfM = _ZU.GetSelected()
                        if _bfL == "Sword" then
                            _ZU.OpenAwaken(_bfM)
                        end
                    end
                )
                _ZU.BindConsole(
                    _YQ.SecretUpgrade.Main.Upgrade,
                    function()
                        _ZU.AwakenSword(_ZU.AwakenName)
                    end
                )
                local _bfN = _ZU.Run
                local _bfO = os.clock() + 0.00055
                for _bfP, _bfQ in pairs(_ZU.Types) do
                    for _bfR, _bfS in pairs(_ZU.ShopItems[_bfQ]) do
                        local _bfT = table.clone(_bfS.Item)
                        if _ZU.ShopState[_bfS].Virtual and _bfQ == "Sword" then
                            local _bfU = _ZU.ItemInfo.Sword[_bfR]
                            _bfT.Finisher = _bfU.HasFinisher or nil
                            _bfT.Accessory = _bfU.AccessoryUnlockable or nil
                        end
                        local _bfV = _bfi:GetItemData(_bfQ, _bfi:ParseItemKey(_bfQ, _bfT))
                        _bfT.Id = "UnlockAll:" .. _bfQ .. ":" .. _bfR
                        _ZU.ConsoleItems[_bfQ][_bfR] = {
                            Data = _bfV, Item = _bfT, Favorite = _bfV.IsFavorited:Get()
                        }
                        _bfV.IsFavorited:Set(_ZU.Favorites[_bfQ][_bfR] == true)
                        _ZU.SyncConsoleItem(_bfS)
                        if os.clock() >= _bfO then
                            _YI.Heartbeat:Wait()
                            if _ZU.Run ~= _bfN or _ZU.Status ~= "active" then
                                return
                            end
                            _bfO = os.clock() + 0.00055
                        end
                    end
                    _ZU.Add(
                        _ZU.InventoryClient:OnInventoryChange(
                            _bfQ,
                            function()
                                task.defer(
                                    function()
                                        if _ZU.Run ~= _bfN or _ZU.Status ~= "active" then
                                            return
                                        end
                                        for _bfW, _bfX in pairs(_ZU.ShopItems[_bfQ]) do
                                            _ZU.SyncConsoleItem(_bfX)
                                        end
                                    end
                                )
                            end
                        )
                    )
                    local _bfY = _ZU[_bfQ]
                    if _bfY then
                        _ZU.SetEquipped(_bfQ, _bfY)
                    end
                end
            end
            _ZU.RestoreConsole = function()
                local _bfZ = _ZU.Console
                if not _bfZ then
                    return
                end
                if _ZU.ConsoleCancel then
                    _ZU.ConsoleCancel:Fire()
                end
                for _bga, _bgb in pairs(
                    {"SetEquipped", "ToggleFavorited", "ToggleSwordAccessory", "RequestFinisherEquip", "ToggleSwordStyle",}
                ) do
                    _ZW("API" .. _bgb, _ZU.ShopAPI, _bgb)
                end
                for _bgc, _bgd in pairs(_ZU.ConsoleConnections) do
                    _bgd:Enable()
                end
                for _bge, _bgf in pairs(_ZU.ConsoleItems) do
                    for _bgg, _bgh in pairs(_bgf) do
                        _bgh.Data.OwnedCopies:Set(
                            #_ZU.InventoryClient:FindItemsWithKey(_bge, _bgh.Data.ParsedItemKey)
                        )
                        _bgh.Data.IsFavorited:Set(_bgh.Favorite)
                        _ZU.ShopAPI:GetItemBaseOwnedState(_bge, _bgg):SetTag("UnlockAll", nil)
                        _bfZ:UpdateItem(_bgh.Data)
                    end
                end
                _ZU.Console = nil
                _ZU.ConsoleItems = nil
                _ZU.ConsoleConnections = nil
                _ZU.ConsoleCancel = nil
            end
            _ZU.OpenAwaken = function(_bgi)
                local _bgj = _ZU.AwakenData[_bgi]
                if not _bgj then
                    return
                end
                _ZU.AwakenName = _bgi
                local _bgk = _YQ.SecretUpgrade
                _bgk:SetAttribute("ToAwaken", nil)
                local _bgl = _bgk.Main
                _bgl.template1.vector.Image = _bgj.Regular.Icon
                _bgl.template2.vector.Image = _bgj.Awakened.Icon
                _bgl.template2.customs.c3.Visible = _bgj.CustomSlash == true
                _bgl.Progress.Fill.Size = UDim2.fromScale(1, 1)
                local _bgm = _ZU.AwakenData.Requirement
                _bgl.Progress.Progress.Text = _bgm .. "/" .. _bgm
                require(_YJ.ClientGameModules.GuiHandler):Open("SecretUpgrade")
            end
            _ZU.DestroyOverlays = function()
                for _bgn, _bgo in pairs(_ZU.Overlays) do
                    if _bgo and _bgo.Parent then
                        _bgo:Destroy()
                    end
                end
                table.clear(_ZU.Overlays)
            end
            _ZU.ConfirmDelete = function(_bgp, _bgq, _bgr)
                local _bgs = _ZU.Run
                _ZU.DeletePrompt:PromptConfirmation(
                    {PromptType = "Single", Description = "Are you sure you want to delete " .. _bgq .. "? This cannot be undone.",},
                    function(_bgt)
                        if not _bgt or _ZU.Status ~= "active" or _ZU.Run ~= _bgs then
                            return
                        end
                        for _bgu, _bgv in pairs(_bgp) do
                            _ZU.DeleteItem(_bgv.Type, _bgv.Name, _bgv.Quantity)
                        end
                        if _bgr then
                            _bgr()
                        end
                    end
                )
            end
            _ZU.PromptDelete = function(_bgw, _bgx)
                if not _ZU.DeletePrompt then
                    return _ZU.DeleteItem(_bgw, _bgx)
                end
                local _bgy = _ZU.ItemInfo[_bgw] and _ZU.ItemInfo[_bgw][_bgx]
                _ZU.ConfirmDelete(
                    {{Type = _bgw, Name = _bgx}},
                    "x1 " .. tostring(_bgy and (_bgy.DisplayName or _bgy.Name) or _bgx)
                )
            end
            _ZU.AwakenSword = function(_bgz)
                local _bgA = _bgz and _ZU.AwakenData[_bgz]
                local _bgB = _bgz and _ZU.ShopItems.Sword[_bgz]
                local _bgC = _bgA and _ZU.ShopItems.Sword[_bgA.Awakened.Value]
                local _bgD = _bgB and _ZU.ShopState[_bgB]
                if _ZU.Status ~= "active" or not _bgC or not _bgD or #_bgD.ItemsMatching == 0 then
                    return
                end
                _ZU.AwakenName = nil
                local _bgE = table.clone(_bgD.ItemsMatching)
                table.remove(_bgE)
                _ZU.SetShopState(
                    _bgB,
                    {
                        ItemsMatching = _bgE, Owns = #_bgE > 0,
                        Section = #_bgE > 0 and "Owned" or "Unowned",
                        ForceHide = #_bgE == 0,
                    }
                )
                local _bgF = _bgA.Awakened.Value
                local _bgG = table.clone(_ZU.ShopState[_bgC].ItemsMatching)
                table.insert(_bgG, "UnlockAll:" .. _bgF)
                _ZU.Deleted.Sword[_bgF] = nil
                _ZU.SetShopState(
                    _bgC,
                    {ItemsMatching = _bgG, Owns = true, Section = "Owned", ForceHide = false}
                )
                if _ZU.Sword == _bgz then
                    _ZU.SelectSword(_bgF, false)
                end
                if _ZU.Console then
                    _ZU.Console.PageInfo.Sword.ItemState:Set(_ZU.ConsoleItems.Sword[_bgF].Data)
                else
                    _ZU.Shop:Select({type = "Sword", name = _bgF, data = _ZU.GetSwordData(_bgF)})
                end
                require(_YJ.ClientGameModules.GuiHandler):Open(
                    _ZU.Console and "ControllerShop" or "Shop"
                )
                _ZU.RefreshShop()
            end
            _ZU.DeleteItem = function(_bgH, _bgI, _bgJ)
                if _ZU.Status ~= "active" then
                    return
                end
                if _bgH == "Emote" then
                    local _bgK = _ZU.EmoteItems[_bgI]
                    if not _bgK then
                        return
                    end
                    _ZU.Deleted.Emote[_bgI] = true
                    _ZU.SetFavorite("Emote", _bgI, false, false)
                    local _bgL = _ZU.EmoteCaller and _ZU.EmoteCaller.Replion.Data.Inventory.Emote
                    if _bgL and _bgL[_bgK.Id] then
                        _bgL[_bgK.Id] = nil
                        if _ZU.EmoteView then
                            _ZU.EmoteView.TriggerUpdate(_bgK, "Remove")
                        end
                    end
                    for _bgM, _bgN in pairs(_ZU.EquippedEmotes) do
                        if _bgN == _bgI then
                            _ZU.EquippedEmotes[_bgM] = nil
                        end
                    end
                    _ZU.UpdateEmoteWheel()
                    _ZU.Save()
                    return
                end
                local _bgO = _ZU.ShopItems[_bgH] and _ZU.ShopItems[_bgH][_bgI]
                local _bgP = _bgO and _ZU.ShopState[_bgO]
                if not _bgP then
                    return
                end
                local _bgQ = table.clone(_bgP.ItemsMatching)
                local _bgR = 1
                local _bgS = math.min
                local _bgT = _bgJ or 1
                for _bgU = _bgR, _bgS(_bgT, #_bgQ) do
                    table.remove(_bgQ)
                end
                _ZU.SetShopState(_bgO, {ItemsMatching = _bgQ, InDeleteMulti = 0})
                if #_bgQ > 0 then
                    _ZU.SetShopState(_bgO, {ForceHide = false})
                    _ZU.RefreshShop()
                    return
                end
                _ZU.Deleted[_bgH][_bgI] = true
                _ZU.SetFavorite(_bgH, _bgI, false, false)
                _ZU.SetShopState(_bgO, {Owns = false, Section = "Unowned", ForceHide = false})
                if _bgH == "Sword" and _ZU.Sword == _bgI then
                    _ZU.RestoreSword(true)
                elseif _bgH == "Explosion" and _ZU.Explosion == _bgI then
                    _ZU.RestoreExplosion(true)
                else
                    _ZU.Save()
                end
                _ZU.RefreshShop()
            end
            _ZU.PatchSwords = function()
                if _ZU.SwordsPatched then
                    return
                end
                local _bgV = rawget(_ZU.Swords, "EquipSwordTo")
                local _bgW = _bgV and _YM and _YM(_bgV)
                if not _bgW or not _YN then
                    return
                end
                local _bgX = nil
                for _bgY, _bgZ in pairs(_bgW) do
                    if typeof(_bgZ) == "Instance" and _bgZ.ClassName == "Players" then
                        _bgX = _bgY
                    elseif type(_bgZ) == "table" and type(rawget(_bgZ, "cancel")) == "function" and type(
                        rawget(_bgZ, "begin")
                    ) == "function" then
                        _ZU.SwordState = _bgZ
                    end
                end
                if not _bgX and _bgW[3] == false and _bgW[4] == true then
                    _YN(_bgV, 3, _YH)
                    _bgX = 3
                end
                if _bgX and type(_bgW[_bgX + 1]) == "boolean" then
                    _YN(_bgV, _bgX + 1, false)
                end
                _ZU.SwordsPatched = _bgX ~= nil
            end
            _ZU.GetSwordData = function(_bha)
                local _bhb = _ZU.SwordData[_bha]
                if _bhb then
                    return _bhb
                end
                local _bhc = _ZU.Swords
                _bhc = _bhc and _bhc:GetSword(_bha)
                if not _bhc then
                    _bhc = _YJ.Shared.ReplicatedInstances:FindFirstChild("Swords")
                    _bhc = _bhc and _bhc:FindFirstChild("GetSword")
                    _bhc = _bhc and _bhc:Invoke(_bha)
                end
                if _bhc then
                    _ZU.SwordData[_bha] = _bhc
                end
                return _bhc
            end
            _ZU.GetSlash = function(_bhd)
                local _bhe = _ZU.GetSwordData(_bhd)
                if not _bhe then
                    return
                end
                local _bhf = _bhe.SlashName or "SlashEffect"
                _ZU.SwordFX:GetInstance(_bhf)
                return _bhf
            end
            _ZU.RemoveSwords = function(_bhg, _bhh)
                if not _bhg then
                    return
                end
                for _bhi, _bhj in _bhg:GetChildren() do
                    if _bhj:IsA("Model") and _bhj.Name ~= _bhh and _ZU.GetSwordData(_bhj.Name) then
                        _bhj:Destroy()
                    end
                end
            end
            _ZU.GetBlade = function()
                if _ZU.BladeController then
                    return _ZU.BladeController
                end
                if not getconnections or not _YM then
                    return
                end
                local _bhk = _YJ:FindFirstChild("Remotes") and _YJ.Remotes:FindFirstChild(
                    "FireSwordInfo"
                )
                if not _bhk then
                    return
                end
                for _bhl, _bhm in getconnections(_bhk.OnClientEvent) do
                    local _bhn = _bhm.Function and _YM(_bhm.Function)
                    if type(_bhn) == "table" then
                        for _bho, _bhp in pairs(_bhn) do
                            if type(_bhp) == "table" and type(_bhp.SetSword) == "function" then
                                _ZU.BladeController = _bhp
                                return _bhp
                            end
                        end
                    end
                end
            end
            _ZU.PatchBlade = function(_bhq)
                if not _bhq or _ZU.Originals.SetSword then
                    return
                end
                _ZU.Originals.SetSword = _bhq.SetSword
                _bhq.SetSword = function(_bhr, _bhs)
                    if _ZU.Status == "active" and _ZU.Sword then
                        _bhs = _ZU.Sword
                    end
                    return _ZU.Originals.SetSword(_bhr, _bhs)
                end
            end
            _ZU.ApplySword = function(_bht)
                local _bhu = _ZU.GetCharacter()
                if not _bhu or not _bht then
                    return
                end
                local _bhv = _bhu:FindFirstChildOfClass("Humanoid") or _bhu:WaitForChild(
                    "Humanoid", 2
                )
                if not _bhv or _bhv.Health <= 0 or not _bhu:FindFirstChild("HumanoidRootPart") then
                    return
                end
                if _ZU.Sword and not _ZU.SavedEquipped.Sword then
                    _ZU.Originals.EquippedSword = _ZU.GetRealEquipped("Sword")
                    _ZU.SavedEquipped.Sword = true
                end
                _ZU.PatchSwords()
                local _bhw = _ZU.SwordState
                if _bhw then
                    _bhw.cancel(_bhu)
                end
                if _ZU.Swords:EquipSwordTo(_bhu, _bht) == false then
                    return
                end
                _ZU.Slash = _ZU.GetSlash(_bht) or _ZU.Slash
                if not _ZU.Accessory then
                    local _bhx = _bhu:FindFirstChild("SwordAccessories")
                    if _bhx then
                        _bhx:Destroy()
                    end
                end
                local _bhy = _ZU.GetBlade()
                if _bhy then
                    _ZU.PatchBlade(_bhy)
                    _bhy:SetSword(_bht)
                end
                if not _ZU.Accessory then
                    task.defer(
                        function()
                            local _bhz = _bhu:FindFirstChild("SwordAccessories")
                            if _bhz then
                                _bhz:Destroy()
                            end
                        end
                    )
                end
                task.defer(_ZU.RemoveSwords, _bhu, _bht)
            end
            _ZU.SetEquipped = function(_bhA, _bhB)
                if not _ZU.SavedEquipped[_bhA] then
                    _ZU.Originals["Equipped" .. _bhA] = _ZU.GetRealEquipped(_bhA)
                    _ZU.SavedEquipped[_bhA] = true
                end
                local _bhC = _ZU.ConsoleItems and _ZU.ConsoleItems[_bhA][_bhB]
                _ZU.InventoryReplion:_set(
                    {"Equipped", _bhA},
                    _bhC and _bhC.Item or _ZU.GetOwnedItem(_bhA, _bhB) or {
                        Name = _bhB, Id = "UnlockAll:" .. _bhA .. ":" .. _bhB
                    }
                )
                if _ZU.Shop and _ZU.Shop._selectedItem then
                    _ZU.Shop:Select(_ZU.Shop._selectedItem, true)
                end
            end
            _ZU.WatchSword = function(_bhD)
                if not _bhD then
                    return
                end
                _ZU.Add(
                    _bhD.DescendantAdded:Connect(
                        function(_bhE)
                            local _bhF = _ZU.Sword
                            if _ZU.Status ~= "active" or not _bhF then
                                return
                            end
                            local _bhG = _bhE:FindFirstAncestorOfClass("Model")
                            while _bhG and _bhG.Parent ~= _bhD do
                                _bhG = _bhG:FindFirstAncestorOfClass("Model")
                            end
                            if not _bhG or not _bhG:GetAttribute("_equippedSword") or _bhG.Name == _bhF then
                                return
                            end
                            if _bhE:IsA("BasePart") or _bhE:IsA("Decal") then
                                _bhE.Transparency = 1
                            elseif _bhE:IsA("ParticleEmitter") or _bhE:IsA("Trail") then
                                _bhE.Enabled = false
                                _bhE:Clear()
                            elseif _bhE:IsA("Beam") or _bhE:IsA("Fire") or _bhE:IsA(
                                "Smoke"
                            ) or _bhE:IsA("Sparkles") or _bhE:IsA("Light") then
                                _bhE.Enabled = false
                            end
                        end
                    )
                )
                _ZU.Add(
                    _bhD:GetAttributeChangedSignal("CurrentlyEquippedSword"):Connect(
                        function()
                            local _bhH = _ZU.Sword
                            if _ZU.Status == "active" and _bhH and _bhD:GetAttribute("CurrentlyEquippedSword") ~= _bhH then
                                task.defer(_ZU.ApplySword, _bhH)
                            end
                        end
                    )
                )
                local _bhI = _bhD:FindFirstChildOfClass("Humanoid") or _bhD:WaitForChild(
                    "Humanoid", 2
                )
                if _bhI then
                    _ZU.Add(
                        _bhI.HealthChanged:Connect(
                            function(_bhJ)
                                local _bhK = _ZU.Sword
                                if _ZU.Status == "active" and _bhJ > 0 and _bhK then
                                    task.defer(_ZU.ApplySword, _bhK)
                                end
                            end
                        )
                    )
                end
            end
            _ZU.ClearCloneTracks = function(_bhL)
                if not (_YD > 6642) then
                    _bhL.Data = nil
                    for _bhM, _bhN in pairs(_bhL.OriginalTracks) do
                        if _bhL.Animator and _bhL.Animator.Parent then
                            _bhM:Play(0, _bhN.Weight, _bhN.Speed)
                        end
                    end
                    table.clear(_bhL.OriginalTracks)
                    for _bhO, _bhP in pairs(_bhL.Tracks) do
                        _bhP:Stop(0)
                        _bhP:Destroy()
                    end
                    table.clear(_bhL.Tracks)
                    return
                end
                while true do
                end
            end
            _ZU.PlayCloneTrack = function(_bhQ, _bhR)
                local _bhS = _ZU.Clones[_bhQ]
                if not _bhS or not _bhS.Data or not _bhR.IsPlaying then
                    return
                end
                for _bhT, _bhU in pairs(_bhS.Tracks) do
                    if _bhR == _bhU then
                        return
                    end
                end
                local _bhV = _bhR.Animation and _ZU.CloneAnimationTypes[_bhR.Animation.AnimationId]
                if not _bhV then
                    return
                end
                local _bhW = _Ze.Animation.SwordAPI:GetAnimations(
                    _bhQ, _bhV, _bhS.Data.AnimationType, _bhS.Data.SwordType
                )[1]
                if not _bhW or _bhW.AnimationId == _bhR.Animation.AnimationId then
                    return
                end
                local _bhX = _bhS.Tracks[_bhW]
                if not _bhX then
                    _bhX = _bhS.Animator:LoadAnimation(_bhW)
                    _bhS.Tracks[_bhW] = _bhX
                end
                local _bhY = _bhR.WeightTarget
                if _bhR.Looped then
                    _bhS.OriginalTracks[_bhR] = {Weight = _bhY, Speed = _bhR.Speed}
                end
                _bhX.Priority = _bhR.Priority
                _bhX.Looped = _bhR.Looped
                _bhX:Play(0, _bhY, _bhR.Speed)
                if _bhX.Length > 0 then
                    _bhX.TimePosition = math.min(_bhR.TimePosition, _bhX.Length)
                end
                _bhR:Stop(0)
            end
            _ZU.UpdateClone = function(_bhZ)
                local _bia = _ZU.Clones[_bhZ]
                if not _bia or _bia.Thread or _ZU.Status ~= "active" or not _ZU.Sword then
                    return
                end
                local _bib = _bhZ:FindFirstChildOfClass("Humanoid")
                local _bic = _bib and _bib:FindFirstChildOfClass("Animator")
                if not _bic or not _bhZ:FindFirstChild("Torso") or not _bhZ:FindFirstChild(
                    "Left Arm"
                ) or not _bhZ:FindFirstChild("Right Arm") then
                    return
                end
                if _bia.Model and _bia.Model.Parent == _bhZ and _bia.Name == _ZU.Sword and _bia.Accessory == _ZU.Accessory then
                    for _bid, _bie in _bhZ:GetChildren() do
                        if _bie ~= _bia.Model and _bie:GetAttribute("_equippedSword") then
                            _bie:Destroy()
                        end
                    end
                    return
                end
                _bia.Thread = task.defer(
                    function()
                        local _bif = _ZU.Sword
                        local _big = _ZU.Accessory
                        _ZU.ClearCloneTracks(_bia)
                        local _bih = _ZU.GetSwordData(_bif)
                        local _bii, _bij = pcall(
                            _ZU.Swords.ForceEquipSwordTo, _ZU.Swords, _bhZ, _bif, nil, _big
                        )
                        if _ZU.Clones[_bhZ] ~= _bia then
                            return
                        end
                        if not _bii or not _bij or not _bih then
                            _bia.Thread = nil
                            return
                        end
                        local _bik = _bia
                        local _bil = _bia
                        _bia.Model = _bij
                        _bik.Name = _bif
                        _bil.Accessory = _big
                        local _bim = _bia
                        local _bin = _bic
                        _bia.Data = _bih
                        _bim.Animator = _bin
                        if not _bia.Connections.Animation then
                            _bia.Connections.Animation = _bic.AnimationPlayed:Connect(
                                function(_bio)
                                    _ZU.PlayCloneTrack(_bhZ, _bio)
                                end
                            )
                        end
                        for _bip, _biq in _bic:GetPlayingAnimationTracks() do
                            _ZU.PlayCloneTrack(_bhZ, _biq)
                        end
                        _bia.Thread = nil
                        _ZU.UpdateClone(_bhZ)
                    end
                )
            end
            _ZU.ClearClone = function(_bir, _bis)
                local _bit = _ZU.Clones[_bir]
                if not _bit then
                    return
                end
                _ZU.Clones[_bir] = nil
                _Zo(_bit.Connections)
                _Zo(_bit.Thread)
                _ZU.ClearCloneTracks(_bit)
                if _bis and _bit.Model and _bir.Parent then
                    local _biu = _bir:GetAttribute("EquippedSword") or _bit.OriginalSword
                    if _biu then
                        task.defer(
                            function()
                                if _bir.Parent and not _ZU.Clones[_bir] then
                                    _ZU.Swords:ForceEquipSwordTo(
                                        _bir, _biu, nil, _bit.OriginalAccessory
                                    )
                                end
                            end
                        )
                    end
                end
            end
            _ZU.WatchClone = function(_biv)
                local _biw = _ZU.Status ~= "active"
                local _bix
                if _biw then
                    _bix = _biw
                else
                    local _biy = _YG.Name
                    _bix = _biv:GetAttribute("EncryptedCloneOwner") ~= _biy
                end
                if _bix or _ZU.Clones[_biv] then
                    return
                end
                if not _ZU.CloneAnimationTypes then
                    local _biz = {}
                    for _biA, _biB in _YJ.Shared.SwordAPI.Collection:GetDescendants() do
                        if _biB:IsA("Animation") then
                            for _biC, _biD in pairs(
                                {"Idle", "Parry", "GrabParry", "SuccessParry"}
                            ) do
                                if _biB:GetAttribute(_biD) then
                                    local _biE = _biz[_biB.AnimationId]
                                    local _biF = _biB.AnimationId
                                    local _biG = _biE == nil and _biD
                                    local _biH
                                    if _biG then
                                        _biH = _biG
                                    else
                                        _biH = _biE == _biD and _biD
                                    end
                                    _biH = _biH or false
                                    _biz[_biF] = _biH
                                    break
                                end
                            end
                        end
                    end
                    _ZU.CloneAnimationTypes = _biz
                end
                local _biI = {
                    Connections = {}, Tracks = {}, OriginalTracks = {},
                    OriginalSword = _biv:GetAttribute("EquippedSword"),
                    OriginalAccessory = _biv:GetAttribute("HasAccessoryEquipped") == true,
                }
                _ZU.Clones[_biv] = _biI
                _biI.Connections.Loaded = _biv.DescendantAdded:Connect(
                    function(_biJ)
                        local _biK = _biJ:IsA("Animator")
                        local _biL
                        if _biK then
                            _biL = _biK
                        else
                            local _biM = _biJ.Parent == _biv
                            if _biM then
                                _biL = not _biI.Model or _biJ:GetAttribute("_equippedSword")
                            else
                                _biL = _biM
                            end
                        end
                        if _biL then
                            task.defer(_ZU.UpdateClone, _biv)
                        end
                    end
                )
                _ZU.UpdateClone(_biv)
            end
            _ZU.WatchEmotes = function(_biN)
                local _biO
                if _biN then
                    _biO = _biN:FindFirstChildOfClass("Humanoid") or _biN:WaitForChild(
                        "Humanoid", 2
                    )
                else
                    _biO = _biN
                end
                if not _biO then
                    return
                end
                _ZU.Add(
                    _biO:GetPropertyChangedSignal("MoveDirection"):Connect(
                        function()
                            if _biO.MoveDirection ~= Vector3.zero and _ZU.EmoteTrove then
                                _ZU.StopEmote()
                            end
                        end
                    )
                )
            end
            _ZU.SelectSword = function(_biP, _biQ)
                if not _biP or _ZU.Deleted.Sword[_biP] then
                    return
                end
                _ZU.Sword = _biP
                _ZU.Slash = _ZU.GetSlash(_biP)
                _Ze.Animation.PreloadSword(_biP)
                _ZU.SetEquipped("Sword", _biP)
                _ZU.PatchParrySuccess()
                for _biR, _biS in game:GetService("CollectionService"):GetTagged("EncryptedClone") do
                    _ZU.WatchClone(_biS)
                    _ZU.UpdateClone(_biS)
                end
                task.defer(
                    function()
                        if _ZU.Status == "active" and _ZU.Sword == _biP then
                            _ZU.ApplySword(_biP)
                        end
                    end
                )
                if _biQ ~= false then
                    _ZU.Save()
                end
            end
            _ZU.RestoreSword = function(_biT)
                local _biU = _ZU.Defaults.Sword or "Base Sword"
                _ZU.Sword = nil
                _ZU.Slash = nil
                if _ZU.SavedEquipped.Sword then
                    _ZU.InventoryReplion:_set({"Equipped", "Sword"}, _ZU.Originals.EquippedSword)
                    _ZU.Originals.EquippedSword = nil
                    _ZU.SavedEquipped.Sword = nil
                end
                _ZU.ApplySword(_biU)
                if _biT then
                    _ZU.Save()
                end
                for _biV in pairs(_ZU.Clones) do
                    _Zt(_ZU.ClearClone, _biV, true)
                end
            end
            _ZU.SelectExplosion = function(_biW, _biX)
                if not _biW or _ZU.Deleted.Explosion[_biW] then
                    return
                end
                _ZU.Explosion = _biW
                _ZU.SetEquipped("Explosion", _biW)
                _YG:SetAttribute("CurrentlyEquippedExplosion", _biW)
                local _biY = _ZU.GetCharacter()
                if _biY then
                    _biY:SetAttribute("CurrentlyEquippedExplosion", _biW)
                end
                if _biX ~= false then
                    _ZU.Save()
                end
            end
            _ZU.RestoreExplosion = function(_biZ)
                local _bja = _ZU.Defaults.Explosion or "Explosion Normal"
                _ZU.Explosion = nil
                if _ZU.SavedEquipped.Explosion then
                    _ZU.InventoryReplion:_set(
                        {"Equipped", "Explosion"}, _ZU.Originals.EquippedExplosion
                    )
                    _ZU.Originals.EquippedExplosion = nil
                    _ZU.SavedEquipped.Explosion = nil
                end
                _YG:SetAttribute("CurrentlyEquippedExplosion", _bja)
                local _bjb = _ZU.GetCharacter()
                if _bjb then
                    _bjb:SetAttribute("CurrentlyEquippedExplosion", _bja)
                end
                if _biZ then
                    _ZU.Save()
                end
            end
            _ZU.PatchExplosion = function()
                if not _ZU.VFX or _ZU.Originals.PlayExplosion then
                    return
                end
                _ZU.Originals.PlayExplosion = _ZU.VFX.PlayExplosion
                _ZU.VFX.PlayExplosion = function(_bjc, _bjd, _bje, _bjf, _bjg, _bjh, _bji)
                    if _ZU.Status == "active" and _ZU.Explosion and _bji and _bjh == _YG.Character then
                        _bjd = _ZU.Explosion
                    end
                    if _ZU.Status == "active" and _bji and _bjh == _YG.Character and _ZU.Sword and _ZU.Finishers[_ZU.Sword] and _ZU.FinishersController then
                        local _bjj = _bjg and _bjg:FindFirstChild("HumanoidRootPart")
                        local _bjk = workspace:FindFirstChild("Alive")
                        local _bjl = _bjk and _bjk:GetChildren() or {}
                        local _bjm = 0
                        for _bjn, _bjo in pairs(_bjl) do
                            if _bjo ~= _bjg then
                                _bjm += 1
                            end
                        end
                        if _bjj and _bjk and _bjm <= 1 then
                            _ZU.FinishersController:PlayFinisher(
                                _ZU.Sword, _bjh, _bjg, _bjj.CFrame, workspace:GetServerTimeNow()
                            )
                        end
                    end
                    return _ZU.Originals.PlayExplosion(_bjc, _bjd, _bje, _bjf, _bjg, _bjh, _bji)
                end
            end
            _ZU.PatchParrySuccess = function()
                if not hookfunction or not getconnections or not _YO then
                    return
                end
                local _bjp = _YJ:FindFirstChild("Remotes")
                local _bjq = _YP.FlyteSwordEffects or {}
                _YP.FlyteSwordEffects = _bjq
                local function _bjr(_bjs, _bjt)
                    if _ZU.Originals[_bjs] or not _bjt then
                        return false
                    end
                    for _bju, _bjv in getconnections(_bjt) do
                        if _bjv.Function and (_YO(_bjv.Function).name == "parrySuccessAll" or _bjq[_bjs] == _bjv.Function) then
                            _bjq[_bjs] = _bjv.Function
                            _ZU.Originals[_bjs .. "Target"] = _bjv.Function
                            _ZU.Originals[_bjs] = hookfunction(
                                _bjv.Function,
                                function(...)
                                    local _bjw = {...};
                                    if _ZU.Status == "active" and _ZU.Sword and (tostring(
                                        _bjw[4]
                                    ) == _YG.Name or type(_bjw[4]) == "table" and _ZU.Clones[_bjw[4].Character]) then
                                        local _bjx = _ZU.Slash;
                                        if _bjx then
                                            _bjw[1] = _bjx;
                                            _bjw[3] = _ZU.Sword;
                                        end;
                                    end;
                                    return _ZU.Originals[_bjs](unpack(_bjw));
                                end
                            )
                            return true
                        end
                    end
                    return false
                end
                local _bjy = _bjp and _bjp:FindFirstChild("ParrySuccessAll")
                _bjr("Parry_All_Func", _bjy and _bjy.OnClientEvent)
                _bjp = _bjp and _bjp:FindFirstChild("ParrySuccessClient")
                if _bjp then
                    _bjp = _bjp:IsA("BindableEvent") and _bjp.Event or _bjp.OnClientEvent
                end
                _bjr("Parry_Client_Func", _bjp)
            end
            _ZU.StopEmote = function()
                if _ZU.EmoteTrove then
                    _ZU.EmoteTrove:Destroy()
                    _ZU.EmoteTrove = nil
                end
                local _bjz = _YG.Character
                if _bjz then
                    _bjz:SetAttribute("Emoting", nil)
                end
            end
            _ZU.PlayEmote = function(_bjA)
                local _bjB = _ZU.EmotesFolder:FindFirstChild(_bjA)
                local _bjC = _ZU.GetCharacter()
                local _bjD = _bjC and _bjC:FindFirstChildOfClass("Humanoid")
                if not _bjB or not _bjC or not _bjD or _bjD.MoveDirection.Magnitude > 0 then
                    return
                end
                _ZU.StopEmote()
                _ZU.EmoteTrove = _ZU.Trove.new()
                _bjC:SetAttribute("Emoting", _bjB:GetAttribute("EmoteName") or _bjB.Name)
                _ZU.EmotesShared:Play(
                    _bjC, _ZU.EmoteTrove, _bjB.Name, true, workspace:GetServerTimeNow(),
                    1, nil, false
                )
            end
            _ZU.PatchEmotes = function()
                if _ZU.Originals.EmotePlay then
                    return
                end
                _ZU.Originals.EmotePlay = _ZU.EmoteController.Play
                _ZU.EmoteController.Play = function(_bjE, _bjF, _bjG)
                    local _bjH = _ZU.Status == "active" and _bjF and _ZU.EmotesFolder:FindFirstChild(
                        _bjF
                    )
                    if _bjH and _bjH.AnimationId ~= "" and _bjH.AnimationId ~= "rbxassetid://0" then
                        return _ZU.PlayEmote(_bjF)
                    end
                    return _ZU.Originals.EmotePlay(_bjE, _bjF, _bjG)
                end
                for _bjI, _bjJ in pairs({"UpdateHolderEmotes", "UpdateMenuContentEmotes"}) do
                    local _bjK = _bjJ
                    _ZU.Originals[_bjK] = _ZU.EmoteWheel[_bjK]
                    _ZU.EmoteWheel[_bjK] = function(_bjL, ...)
                        local _bjM = _ZU.Originals[_bjK]
                        local _bjN = table.pack(...)
                        _bjN.n = 2 + _bjN.n - 1
                        table.move(_bjN, 1, _bjN.n, 2, _bjN)
                        _bjN[1] = _bjL
                        local _bjO = _bjM(table.unpack(_bjN, 1, _bjN.n))
                        if _ZU.Status == "active" then
                            _ZU.RefreshEmotes()
                        end
                        return _bjO
                    end
                end
            end
            _ZU.GetEmoteSlot = function()
                if _ZU.EmoteWheel.type == "Menu" then
                    return math.clamp(
                        tonumber(_ZU.EmoteWheel.selected) or 1, 1,
                        24
                    )
                end
                return math.clamp(
                    tonumber(_ZU.EmoteWheel.selected) or _ZU.SelectedSlot or 1,
                    1, 8
                ) + ((tonumber(_ZU.EmoteWheel.page) or 1) - 1) * 8
            end
            _ZU.SetEmoteButton = function(_bjP, _bjQ)
                local _bjR = _ZU.EmotesFolder:FindFirstChild(_bjQ)
                if not _bjR then
                    return
                end
                local _bjS = _bjR:GetAttribute("EmoteName") or _bjR.Name
                local _bjT = _bjR:GetAttribute("Icon") or ""
                local _bjU = _YQ:FindFirstChild("EmoteWheel")
                local _bjV = _bjU and _bjU:FindFirstChild("Wheel")
                _bjU = _bjU and _bjU:FindFirstChild("Menu")
                local _bjW = 1
                local _bjX = math.floor((_bjP - 1) / 8) + _bjW
                _bjV = _bjV and _bjV:FindFirstChild("Holder")
                _bjU = _bjU and _bjU:FindFirstChild("Content")
                local _bjY = {}
                local _bjZ = _bjX == (tonumber(_ZU.EmoteWheel.page) or 1) and _bjV and _bjV:FindFirstChild(
                    tostring((_bjP - 1) % 8 + 1)
                )
                _bjU = _bjU and _bjU:FindFirstChild(tostring(_bjP))
                _bjY[1] = _bjZ
                _bjY[2] = _bjU
                for _bka, _bkb in pairs(_bjY) do
                    if _bkb then
                        _bkb:SetAttribute("EmoteId", _bjQ)
                        _bkb:SetAttribute("EmoteName", _bjS)
                        local _bkc = _bkb:FindFirstChild("Vector")
                        if _bkc then
                            _bkc.Image = _bjT
                        elseif _bkb:IsA("ImageButton") then
                            _bkb.Image = _bjT
                        end
                        local _bkd = _bkb:FindFirstChild("Title") or _bkb:FindFirstChild(
                            "ItemName"
                        ) or _bkb:FindFirstChild("Text")
                        if _bkd and _bkd:IsA("TextLabel") then
                            _bkd.Text = _bjS
                        end
                    end
                end
            end
            _ZU.RefreshEmotes = function()
                for _bke, _bkf in pairs(_ZU.EquippedEmotes) do
                    _ZU.SetEmoteButton(tonumber(_bke) or _bke, _bkf)
                end
            end
            _ZU.UpdateEmoteWheel = function()
                local _bkg = _ZU.Originals.UpdateHolderEmotes
                local _bkh = _ZU.Originals.UpdateMenuContentEmotes
                if _bkg then
                    _bkg(_ZU.EmoteWheel)
                else
                    _ZU.EmoteWheel:UpdateHolderEmotes()
                end
                if _bkh then
                    _bkh(_ZU.EmoteWheel)
                else
                    _ZU.EmoteWheel:UpdateMenuContentEmotes()
                end
                _ZU.EmoteWheel:updateCenterText()
                _ZU.RefreshEmotes()
            end
            _ZU.ApplyEmote = function(_bki, _bkj)
                local _bkk = tonumber(_bki) or _ZU.GetEmoteSlot()
                if not _bkj or _ZU.Deleted.Emote[_bkj] or not _ZU.EmotesFolder:FindFirstChild(_bkj) then
                    return
                end
                _ZU.SelectedSlot = _bkk
                _ZU.EquippedEmotes[_bkk] = _bkj
                _ZU.UpdateEmoteWheel()
                _ZU.Save()
            end
            _ZU.GetEmoteScroller = function()
                if _ZU.EmoteContainer then
                    return _ZU.EmoteContainer
                end
                local _bkl = _YQ:FindFirstChild("EmoteWheel")
                _bkl = _bkl and _bkl:FindFirstChild("List")
                return _bkl and _bkl:FindFirstChild("Content")
            end
            _ZU.LoadEmotes = function()
                local _bkm = _ZU.InventoryClient:GetInventory().Emote or {}
                if _ZU.EmoteCatalogLoaded then
                    return _bkm
                end
                table.clear(_ZU.EmoteItems)
                table.clear(_ZU.EmoteItemsList)
                table.clear(_ZU.EmoteDisplays)
                table.clear(_ZU.EmoteItemKeys)
                local _bkn = {}
                for _bko, _bkp in pairs(_bkm) do
                    if not _ZU.IsUnlockItem(_bkp) then
                        _bkn[_bkp.Name] = true
                    end
                end
                local _bkq = 0.0005
                local _bkr = os.clock() + _bkq
                for _bks, _bkt in _ZU.EmotesFolder:GetChildren() do
                    local _bku = _ZU.ItemInfo.Emote[_bkt.Name]
                    if _bkt:IsA("Animation") and _bku then
                        _ZU.EmoteDisplays[_bku.DisplayName or _bku.Name] = _bkt.Name
                    end
                    if _bkt:IsA("Animation") and not _bkn[_bkt.Name] and _bku and type(_bku.Icon) == "string" and _bku.Icon ~= "" and _bku.Icon ~= "rbxassetid://0" and _bku.Icon ~= _bkt.AnimationId then
                        local _bkv = {
                            Name = _bkt.Name, Id = "UnlockAll:Emote:" .. _bkt.Name, CreatedAt = 0
                        }
                        _ZU.EmoteItems[_bkt.Name] = _bkv
                        table.insert(_ZU.EmoteItemsList, _bkv)
                        local _bkw = {"Id"}
                        local _bkx = _bkv.Id
                        _ZU.EmoteItemKeys[_ZU.InventoryShared:ItemToKey("Emote", _bkv, _bkw)] = _bkx
                    end
                    if _bkr <= os.clock() then
                        _YI.Heartbeat:Wait()
                        _bkr = os.clock() + 0.0005
                    end
                end
                _ZU.EmoteCatalogLoaded = true
                return _bkm
            end
            _ZU.FillEmoteInventory = function()
                if _ZU.EmotesReady or _ZU.EmoteBuilding or not _ZU.EmoteView then
                    return
                end
                _ZU.EmoteBuilding = true
                _ZU.EmoteBuildToken = _ZU.EmoteBuildToken + 1
                local _bky = _ZU.EmoteBuildToken
                task.spawn(
                    function()
                        local _bkz = _ZU.EmoteItemsList
                        local _bkA = _ZU.EmoteInventory
                        local _bkB = _ZU.EmoteBuildIndex
                        while _bkB <= #_bkz and _ZU.EmoteBuildToken == _bky do
                            local _bkC = os.clock() + 0.0005
                            while true do
                                local _bkD = _bkz[_bkB]
                                if not _bkA[_bkD.Id] and not _ZU.Deleted.Emote[_bkD.Name] then
                                    _bkA[_bkD.Id] = _bkD
                                    _ZU.EmoteView.TriggerUpdate(_bkD, "Insert")
                                end
                                _bkB += 1
                                if not (_bkB > #_bkz or os.clock() >= _bkC) then
                                    continue
                                end
                                break
                            end
                            _ZU.EmoteBuildIndex = _bkB
                            if _bkB <= #_bkz then
                                _YI.Heartbeat:Wait()
                            end
                        end
                        if _ZU.EmoteBuildToken == _bky then
                            _ZU.EmoteBuilding = false
                            _ZU.EmotesReady = _bkB > #_bkz
                        end
                    end
                )
            end
            _ZU.PatchInventory = function(_bkE)
                if _ZU.Originals.CreateInventory then
                    return
                end
                local _bkF = _ZU.EmoteSource
                if not _bkF or not _bkF.Parent then
                    _bkF = _YQ:FindFirstChild("EmoteWheel")
                    _bkF = _bkF and _bkF:FindFirstChild("List")
                    _bkF = _bkF and _bkF:FindFirstChild("Content")
                    _ZU.EmoteSource = _bkF
                end
                if not _bkF then
                    return
                end
                if not _ZU.EmoteContainer then
                    local _bkG = {}
                    for _bkH, _bkI in _bkF:GetDescendants() do
                        if _bkI:IsA("GuiButton") then
                            _bkG[_bkI] = _bkI.Archivable
                            _bkI.Archivable = false
                        end
                    end
                    _ZU.EmoteContainer = _bkF:Clone()
                    for _bkJ, _bkK in pairs(_bkG) do
                        _bkJ.Archivable = _bkK
                    end
                    _ZU.EmoteContainer.Name = "UnlockAllContent"
                    _ZU.EmoteContainer.Visible = false
                    _ZU.EmoteInventory = table.clone(_bkE)
                    local _bkL = _ZU.InventoryShared.CreateFakeReplion()
                    _bkL.Data = {Inventory = {Emote = _ZU.EmoteInventory}}
                    _ZU.EmoteCaller = {Replion = _bkL}
                end
                _ZU.Originals.EmoteFindItemsWithKey = _ZU.InventoryClient.FindItemsWithKey
                _ZU.Originals.EmoteGetItem = _ZU.InventoryClient.GetItem
                _ZU.InventoryClient.FindItemsWithKey = function(_bkM, _bkN, _bkO, ...)
                    local _bkP = _bkN == "Emote" and _ZU.EmoteItemKeys[_bkO]
                    if _ZU.Status == "active" and _bkP then
                        return {_bkP}
                    end
                    local _bkQ = _ZU.Originals.EmoteFindItemsWithKey
                    local _bkR = table.pack(...)
                    _bkR.n = 4 + _bkR.n - 1
                    table.move(_bkR, 1, _bkR.n, 4, _bkR)
                    _bkR[1] = _bkM
                    _bkR[2] = _bkN
                    _bkR[3] = _bkO
                    return _bkQ(table.unpack(_bkR, 1, _bkR.n))
                end
                _ZU.InventoryClient.GetItem = function(_bkS, _bkT, _bkU, ...)
                    local _bkV = _bkT == "Emote" and tostring(_bkU):match("^UnlockAll:Emote:(.+)$")
                    if _ZU.Status == "active" and _bkV and _ZU.EmoteItems[_bkV] then
                        return _ZU.EmoteItems[_bkV]
                    end
                    local _bkW = _ZU.ConsoleItems and _ZU.ConsoleItems[_bkT]
                    local _bkX = _bkW and tostring(_bkU):match("^UnlockAll:" .. _bkT .. ":(.+)$")
                    if _ZU.Status == "active" and _bkX and _bkW[_bkX] then
                        return _bkW[_bkX].Item
                    end
                    local _bkY = _ZU.Originals.EmoteGetItem
                    local _bkZ = table.pack(...)
                    _bkZ.n = 4 + _bkZ.n - 1
                    table.move(_bkZ, 1, _bkZ.n, 4, _bkZ)
                    _bkZ[1] = _bkS
                    _bkZ[2] = _bkT
                    _bkZ[3] = _bkU
                    return _bkY(table.unpack(_bkZ, 1, _bkZ.n))
                end
                local _bla = _ZU.EmoteContainer
                _bla.Position = _bkF.Position
                _bla.Size = _bkF.Size
                _bla.Active = _bkF.Active
                _bla.Visible = false
                _ZU.EmoteContainer.Parent = _bkF.Parent
                _ZU.EmoteOriginal = _bkF
                _ZU.OriginalPosition = _bkF.Position
                _ZU.OriginalSize = _bkF.Size
                _ZU.OriginalActive = _bkF.Active
                _ZU.OriginalVisible = _bkF.Visible
                _bkF.Visible = false
                _bkF.Position = UDim2.fromOffset(-100000, -15)
                _bkF.Active = false
                _ZU.Originals.CreateInventory = _ZU.InventoryController.CreateInventory
                _ZU.InventoryController.CreateInventory = function(_blb, _blc)
                    if _ZU.Status == "active" and _blc.InventoryType == "Emote" then
                        local _bld = table.clone(_blc)
                        _bld.Caller = _ZU.EmoteCaller
                        _bld.Container = _ZU.EmoteContainer
                        _bld.WatchOnChange = false
                        _bld.FindItemsWithKey = function(_ble, _blf)
                            local _blg = _ble == "Emote" and _ZU.EmoteItemKeys[_blf]
                            if _blg then
                                return _ZU.EmoteInventory[_blg] and {_blg} or {}
                            end
                            return _ZU.InventoryShared:FindItemsWithKey(_ZU.EmoteCaller, _ble, _blf)
                        end
                        local _blh = _bld.OnSlotCreated
                        _bld.OnSlotCreated = function(_bli, _blj, _blk, _bll, _blm)
                            if _blh then
                                _blh(_bli, _blj, _blk, _bll, _blm)
                            end
                            if _blj and _blj.Name and _bll and _blm then
                                if _ZU.EmoteItems[_blj.Name] and getconnections then
                                    for _bln, _blo in getconnections(_bll.Activated) do
                                        _blo:Disconnect()
                                    end
                                end
                                _blm:Add(
                                    _bll.Activated:Connect(
                                        function()
                                            local _blp = _blj.Name
                                            task.defer(_ZU.ApplyEmote, _ZU.GetEmoteSlot(), _blp)
                                        end
                                    )
                                )
                            end
                        end
                        _ZU.EmoteView = _ZU.Originals.CreateInventory(_blb, _bld)
                        return _ZU.EmoteView
                    end
                    return _ZU.Originals.CreateInventory(_blb, _blc)
                end
                if not _ZU.EmoteView then
                    local _blq = {}
                    local _blr = _bkF.Parent:FindFirstChild("SearchFrame")
                    if _blr and getconnections then
                        _blq[_blr.Search.MouseButton1Click] = {}
                        _blq[_blr.SearchBG.SearchInput.FocusLost] = {}
                        for _bls, _blt in pairs(_blq) do
                            for _blu, _blv in getconnections(_bls) do
                                if _blv.Function then
                                    _blt[_blv.Function] = true
                                end
                            end
                        end
                    end
                    local _blw = _ZU.InventoryController.CreateSortOptions
                    _ZU.InventoryController.CreateSortOptions = function() end
                    _ZU.EmoteWheel:populateEmoteList()
                    _ZU.InventoryController.CreateSortOptions = _blw
                    for _blx, _bly in pairs(_blq) do
                        for _blz, _blA in getconnections(_blx) do
                            if next(_bly) and _blA.Function and not _bly[_blA.Function] then
                                _blA:Disconnect()
                            end
                        end
                    end
                end
                _bla.Visible = true
                _ZU.FillEmoteInventory()
            end
            _ZU.RestoreInventory = function(_blB)
                _ZU.EmoteBuildToken = _ZU.EmoteBuildToken + 1
                _ZU.EmoteBuilding = false
                _ZU.EmoteBuildIndex = 1
                _ZU.EmotesReady = false
                _ZW("CreateInventory", _ZU.InventoryController)
                _ZW("EmoteFindItemsWithKey", _ZU.InventoryClient, "FindItemsWithKey")
                _ZW("EmoteGetItem", _ZU.InventoryClient, "GetItem")
                if _ZU.EmoteContainer then
                    _ZU.EmoteContainer.Visible = false
                    _ZU.EmoteContainer.Parent = nil
                end
                if _ZU.EmoteOriginal then
                    _ZU.EmoteOriginal.Position = _ZU.OriginalPosition
                    _ZU.EmoteOriginal.Size = _ZU.OriginalSize
                    _ZU.EmoteOriginal.Active = _ZU.OriginalActive
                    _ZU.EmoteOriginal.Visible = _ZU.OriginalVisible
                    _ZU.EmoteOriginal = nil
                    _ZU.OriginalPosition = nil
                    _ZU.OriginalSize = nil
                    _ZU.OriginalActive = nil
                    _ZU.OriginalVisible = nil
                end
                if not _blB then
                    return
                end
                _Zo(_ZU.ButtonConnections)
                table.clear(_ZU.ButtonConnections)
                if _ZU.EmoteView then
                    _ZU.EmoteView.Destroy()
                    _ZU.EmoteView = nil
                end
                if _ZU.EmoteCaller then
                    _ZU.EmoteCaller.Replion:Destroy()
                    _ZU.EmoteCaller = nil
                end
                if _ZU.EmoteContainer then
                    _ZU.EmoteContainer:Destroy()
                    _ZU.EmoteContainer = nil
                end
                _ZU.EmoteSource = nil
                _ZU.EmoteInventory = nil
                _ZU.EmoteCatalogLoaded = false
            end
            _ZU.BindEmoteCard = function(_blC)
                local _blD = _ZU.ButtonConnections[_blC]
                if _blD then
                    _Zo(_blD)
                    _ZU.ButtonConnections[_blC] = nil
                end
                if _ZU.Status ~= "active" or not _blC.Parent then
                    return
                end
                local _blE = _blC:FindFirstChild("ItemName")
                local _blF = _blE and _ZU.EmoteDisplays[_blE.Text]
                if not _blF then
                    return
                end
                if not _ZU.EmoteItems[_blF] then
                    return
                end
                local _blG = _blC:FindFirstChild("Favorite")
                local _blH = _blC:FindFirstChild("Delete")
                if getconnections and _blG then
                    for _blI, _blJ in getconnections(_blG.Activated) do
                        _blJ:Disconnect()
                    end
                end
                if getconnections and _blH then
                    for _blK, _blL in getconnections(_blH.Activated) do
                        _blL:Disconnect()
                    end
                end
                local _blM = {}
                if _blG then
                    table.insert(
                        _blM,
                        _blG.Activated:Connect(
                            function()
                                _ZU.ToggleFavorite("Emote", _blF)
                            end
                        )
                    )
                end
                if _blH then
                    table.insert(
                        _blM,
                        _blH.Activated:Connect(
                            function()
                                _ZU.PromptDelete("Emote", _blF)
                            end
                        )
                    )
                end
                _ZU.ButtonConnections[_blC] = _blM
            end
            _ZU.HookEmoteCard = function(_blN)
                if _ZU.Status ~= "active" or not _blN:IsA("GuiButton") or not _blN:FindFirstChild(
                    "ItemName"
                ) or _ZU.CardConnections[_blN] then
                    return
                end
                _ZU.CardConnections[_blN] = _blN.ItemName:GetPropertyChangedSignal("Text"):Connect(
                    function()
                        task.defer(_ZU.BindEmoteCard, _blN)
                    end
                )
                task.defer(_ZU.BindEmoteCard, _blN)
            end
            _ZU.HookEmotes = function()
                local _blO = _ZU.GetEmoteScroller()
                if not _blO then
                    return
                end
                for _blP, _blQ in _blO:GetDescendants() do
                    _ZU.HookEmoteCard(_blQ)
                end
                _ZU.Add(
                    _blO.DescendantAdded:Connect(
                        function(_blR)
                            task.defer(_ZU.HookEmoteCard, _blR)
                        end
                    )
                )
            end
            _ZU.SaveDefaults = function()
                local _blS = _YG.Character
                _ZU.Defaults.Sword = _blS and _blS:GetAttribute("CurrentlyEquippedSword") or _YG:GetAttribute(
                    "CurrentlyEquippedSword"
                ) or "Base Sword"
                _ZU.Defaults.Explosion = _YG:GetAttribute("CurrentlyEquippedExplosion") or _blS and _blS:GetAttribute(
                    "CurrentlyEquippedExplosion"
                ) or "Explosion Normal"
                _ZU.Defaults.Accessory = _YG:GetAttribute("ShowSwordAccessory") == true
            end
            _ZU.ApplySaved = function()
                local _blT = tostring(_Zc.UnlockAllSword or "")
                local _blU = _ZU.AwakenBase[_blT] or _blT
                local _blV = tostring(_Zc.UnlockAllExplosion or "")
                local _blW = _Zc.UnlockAllEmotes or {}
                local _blX = _Zc.UnlockAllAccessory == true
                _ZU.Accessory = _blX
                _YG:SetAttribute("ShowSwordAccessory", _blX)
                local _blY = _blU ~= ""
                local _blZ
                if _blY then
                    _blZ = not _ZU.ShopActive or _ZU.ShopItems.Sword[_blU]
                else
                    _blZ = _blY
                end
                if _blZ then
                    _ZU.SelectSword(_blU, false)
                end
                if _blV ~= "" and (not _ZU.ShopActive or _ZU.ShopItems.Explosion[_blV]) then
                    _ZU.SelectExplosion(_blV, false)
                end
                table.clear(_ZU.EquippedEmotes)
                local _bma = {}
                for _bmb in pairs(_blW) do
                    local _bmc = tonumber(_bmb)
                    if _bmc then
                        table.insert(_bma, _bmc)
                    end
                end
                table.sort(_bma)
                local _bmd = {}
                local _bme = _ZU.InventoryClient:GetInventory().Emote or {}
                for _bmf, _bmg in pairs(_bme) do
                    _bmd[_bmg.Name] = true
                end
                for _bmh, _bmi in pairs(_bma) do
                    local _bmj = _blW[tostring(_bmi)] or _blW[_bmi]
                    if _bmj and (_bmd[_bmj] or _ZU.EmoteItems[_bmj]) then
                        _ZU.EquippedEmotes[_bmi] = _bmj
                    end
                end
                table.clear(_ZU.Finishers)
                local _bmk = _Zc.UnlockAllFinishers or {}
                for _bml, _bmm in pairs(_bmk) do
                    if _bmm == true then
                        _ZU.Finishers[_bml] = true
                        if _ZU.DataReplion then
                            local _bmn = {"Finishers", "Equipped", _bml}
                            _ZU.DefaultFinishers[_bml] = _ZU.DataReplion:Get(_bmn) == true
                            _ZU.DataReplion:_set(_bmn, true)
                        end
                    end
                end
                _ZU.UpdateEmoteWheel()
            end
            _ZU.RestoreEmotes = function()
                table.clear(_ZU.EquippedEmotes)
                _ZU.StopEmote()
                _ZU.EmoteWheel:UpdateHolderEmotes()
                _ZU.EmoteWheel:UpdateMenuContentEmotes()
            end
            _ZU.Start = function()
                if _ZU.Status then
                    return
                end
                _ZU.Status = "starting"
                local _bmo = _ZU.Run + 1
                _ZU.Run = _bmo
                _ZU.Load()
                while _Zc.UnlockAllEnabled and _ZU.Run == _bmo and not _ZU.ShopReady() do
                    _YI.Heartbeat:Wait()
                end
                if not _Zc.UnlockAllEnabled or _ZU.Run ~= _bmo then
                    if _ZU.Run == _bmo then
                        _ZU.Status = nil
                    end
                    return
                end
                _ZU.Status = "active"
                for _bmp, _bmq in pairs(_ZU.Deleted) do
                    table.clear(_bmq)
                end
                table.clear(_ZU.EquippedEmotes)
                table.clear(_ZU.SavedEquipped)
                table.clear(_ZU.Finishers)
                table.clear(_ZU.DefaultFinishers)
                _ZU.Accessory = false
                _ZU.Originals.EquippedSword = nil
                _ZU.Originals.EquippedExplosion = nil
                _ZU.LoadFavorites()
                _ZU.SaveDefaults()
                local _bmr = _ZU.LoadEmotes()
                if _ZU.Run ~= _bmo or _ZU.Status ~= "active" then
                    return
                end
                _ZU.PatchInventory(_bmr)
                _ZU.HookEmotes()
                _ZU.PatchExplosion()
                _ZU.PatchEmotes()
                _ZU.PatchParrySuccess()
                _ZU.ApplySaved()
                _ZU.WatchSword(_YG.Character)
                local _bms = game:GetService("CollectionService")
                _ZU.Add(_bms:GetInstanceAddedSignal("EncryptedClone"):Connect(_ZU.WatchClone))
                _ZU.Add(
                    _bms:GetInstanceRemovedSignal("EncryptedClone"):Connect(
                        function(_bmt)
                            _ZU.ClearClone(_bmt, true)
                        end
                    )
                )
                for _bmu, _bmv in _bms:GetTagged("EncryptedClone") do
                    _ZU.WatchClone(_bmv)
                end
                _ZU.WatchEmotes(_YG.Character)
                _ZU.Add(
                    _YG:GetAttributeChangedSignal("CurrentlyEquippedSword"):Connect(
                        function()
                            local _bmw = _ZU.Sword
                            if _bmw and _YG:GetAttribute("CurrentlyEquippedSword") ~= _bmw then
                                task.defer(_ZU.ApplySword, _bmw)
                            end
                        end
                    )
                )
                _ZU.Add(
                    _YG.CharacterAdded:Connect(
                        function(_bmx)
                            local _bmy = _ZU.Run
                            _Ze.Animation.Reset()
                            _ZU.WatchSword(_bmx)
                            _ZU.WatchEmotes(_bmx)
                            task.delay(
                                1,
                                function()
                                    if _ZU.Status == "active" and _ZU.Run == _bmy and _YG.Character == _bmx and _ZU.Sword then
                                        _ZU.ApplySword(_ZU.Sword)
                                        if _ZU.Explosion then
                                            _YG:SetAttribute("CurrentlyEquippedExplosion", _ZU.Explosion)
                                            _bmx:SetAttribute("CurrentlyEquippedExplosion", _ZU.Explosion)
                                        end
                                    end
                                end
                            )
                        end
                    )
                )
                if not _ZU.ActivateShop() then
                    return
                end
                _ZU.ApplyFavorites()
                _ZU.HookShop()
                _ZU.HookConsole()
            end
            _ZU.Stop = function(_bmz)
                if _bmz then
                    for _bmA, _bmB in pairs({"Parry_All_Func", "Parry_Client_Func"}) do
                        local _bmC = _ZU.Originals[_bmB .. "Target"]
                        if _bmC then
                            hookfunction(_bmC, _ZU.Originals[_bmB])
                            _ZU.Originals[_bmB .. "Target"] = nil
                            _ZU.Originals[_bmB] = nil
                        end
                    end
                end
                local _bmD = _ZU.Status
                _ZU.Status = nil
                _ZU.Run = _ZU.Run + 1
                if _bmD ~= "active" then
                    if _bmz then
                        _ZU.RestoreInventory(true)
                    end
                    return
                end
                _ZW("UpdateMultiDelete", _ZU.Shop, "_updateMultiDelete")
                _ZW("CanDelete", _ZU.Shop, "_canDelete")
                for _bmE, _bmF in pairs(_ZU.Types) do
                    _ZW("MarkDirty" .. _bmF, _ZU.Shop._inventoryPages[_bmF], "MarkDirty")
                end
                _ZU.CloseMultiDelete()
                _Zo(_ZU.Connections)
                table.clear(_ZU.Connections)
                _Zo(_ZU.CardConnections)
                table.clear(_ZU.CardConnections)
                _ZU.RestoreConsole()
                _ZU.DestroyOverlays()
                _ZU.RestoreInventory(_bmz)
                _ZU.RestoreShop()
                _ZU.RestoreFavorites()
                _YG:SetAttribute("ShowSwordAccessory", _ZU.Defaults.Accessory == true)
                for _bmG, _bmH in pairs(_ZU.DefaultFinishers) do
                    if _ZU.DataReplion then
                        _ZU.DataReplion:_set({"Finishers", "Equipped", _bmG}, _bmH == true)
                    end
                end
                table.clear(_ZU.Finishers)
                table.clear(_ZU.DefaultFinishers)
                _ZW("PlayExplosion", _ZU.VFX)
                _ZW("EmotePlay", _ZU.EmoteController, "Play")
                _ZW("UpdateHolderEmotes", _ZU.EmoteWheel)
                _ZW("UpdateMenuContentEmotes", _ZU.EmoteWheel)
                _ZU.RestoreSword()
                if _ZU.Originals.SetSword and _ZU.BladeController then
                    _ZW("SetSword", _ZU.BladeController)
                end
                _ZU.RestoreExplosion()
                _ZU.RestoreEmotes()
                _ZU.Sword = nil
                _ZU.Explosion = nil
            end
            _ZU.Toggle = function(_bmI)
                _Zc.UnlockAllEnabled = _bmI
                if _bmI then
                    task.defer(_ZU.Start)
                else
                    _ZU.Stop()
                end
            end
        end
        _Zx({CustomStreakEnabled = false, CustomStreak = ""})
        _Ze.Streak = {Originals = {}}
        _Ze.Streak.Get = function()
            local _bmJ = tonumber(tostring(_Zc.CustomStreak or ""):match("^%s*(.-)%s*$"))
            return _bmJ and math.max(0, math.floor(_bmJ))
        end
        _Ze.Streak.Format = function(_bmK)
            return (tostring(_bmK):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub(
                "^,", ""
            ))
        end
        _Ze.Streak.Set = function(_bmL, _bmM, _bmN)
            if not _Ze.Streak.Originals[_bmL] then
                _Ze.Streak.Originals[_bmL] = {_bmM, _bmL[_bmM]}
            end
            if _bmL[_bmM] ~= _bmN then
                _bmL[_bmM] = _bmN
            end
        end
        _Ze.Streak.RestoreObject = function(_bmO)
            local _bmP = _Ze.Streak.Originals[_bmO]
            if not _bmP then
                return
            end
            if _bmO.Parent then
                _bmO[_bmP[1]] = _bmP[2]
            end
            _Ze.Streak.Originals[_bmO] = nil
        end
        _Ze.Streak.Restore = function()
            for _bmQ, _bmR in pairs(_Ze.Streak.Originals) do
                if _bmQ.Parent then
                    _bmQ[_bmR[1]] = _bmR[2]
                end
            end
            table.clear(_Ze.Streak.Originals)
        end
        _Zd.StreakRestore = _Ze.Streak.Restore
        _Ze.Streak.Refresh = function(_bmS)
            local _bmT = _Ze.Streak.Originals[_bmS]
            if _bmT then
                _bmT[2] = _bmS[_bmT[1]]
            end
            _ZB("Streak Display")
            _ZB("Streak Value")
            _ZB("Streak Flame")
            _Ze.Streak.Value = nil
            task.defer(_Ze.Streak.ApplyDisplay)
        end
        _Ze.Streak.Profile = function()
            local _bmU = _YQ:FindFirstChild("ProfileCard")
            local _bmV = _bmU and _bmU:FindFirstChild("Customize") and _bmU.Customize:FindFirstChild(
                "Profile"
            )
            local _bmW = _bmV and _bmV:FindFirstChild("PlayerProfile")
            _bmW = _bmW and _bmW:FindFirstChild("Details")
            _bmV = _bmV and _bmV:FindFirstChild("Achievements")
            return _bmW and _bmW:FindFirstChild("Username"), _bmV and _bmV:FindFirstChild(
                "Scrollingframe"
            )
        end
        _Ze.Streak.ApplyDisplay = function()
            if not _Zc.CustomStreakEnabled then
                return
            end
            local _bmX = _YG.Character
            local _bmY = _bmX and _bmX:FindFirstChild("WinStreakDisplay", true)
            if not _bmY and _bmX then
                local _bmZ = _bmX:FindFirstChild("Head")
                local _bna = _YJ:FindFirstChild("Assets")
                local _bnb = _bna and _bna:FindFirstChild("UI")
                _bnb = _bnb and _bnb:FindFirstChild("WinStreakDisplay")
                if _bmZ and _bnb then
                    _bmY = _bnb:Clone()
                    _bmY.Adornee = _bmZ
                    _Ze.Streak.Display = _bmY
                    _bmY.Parent = _bmX
                end
            end
            local _bnc = _bmY and _bmY:FindFirstChild("Main")
            local _bnd = _bnc and _bnc:FindFirstChild("Value")
            local _bne = _bnc and _bnc:FindFirstChild("Icon")
            if not _bnd or not _bne then
                return
            end
            local _bnf = _Ze.Streak.Get()
            if not _bnf then
                return
            end
            local _bng = "<b><stroke color='rgb(0, 0, 0)' thickness='2'>" .. _Ze.Streak.Format(_bnf) .. "</stroke></b>"
            local _bnh = _bnf >= 10 and "rbxassetid://75598166115655" or "rbxassetid://89658127170771"
            _Ze.Streak.Set(_bmY, "Enabled", true)
            _Ze.Streak.Set(_bnd, "Text", _bng)
            _Ze.Streak.Set(_bne, "Image", _bnh)
            if _Ze.Streak.Value ~= _bnd then
                _ZB("Streak Display")
                _ZB("Streak Value")
                _ZB("Streak Flame")
                _Ze.Streak.Value = _bnd
                _Zd.Connections["Streak Display"] = _bmY:GetPropertyChangedSignal("Enabled"):Connect(
                    function()
                        _Ze.Streak.Refresh(_bmY)
                    end
                )
                _Zd.Connections["Streak Value"] = _bnd:GetPropertyChangedSignal("Text"):Connect(
                    function()
                        _Ze.Streak.Refresh(_bnd)
                    end
                )
                _Zd.Connections["Streak Flame"] = _bne:GetPropertyChangedSignal("Image"):Connect(
                    function()
                        _Ze.Streak.Refresh(_bne)
                    end
                )
            end
        end
        _Ze.Streak.ApplyProfile = function()
            if not _Zc.CustomStreakEnabled then
                return
            end
            local _bni = _Ze.Streak.Get()
            if not _bni then
                return
            end
            local _bnj = _bni > (tonumber(_Zn:Get("TotalStats.BestWinStreak")) or 0)
            local _bnk = _Ze.Streak.Format(_bni)
            local _bnl = _YQ:FindFirstChild("Profile")
            _bnl = _bnl and _bnl:FindFirstChild("BestWinStreak", true)
            _bnl = _bnl and _bnl:FindFirstChild("Value")
            if _bnl then
                if _bnj then
                    _Ze.Streak.Set(_bnl, "Text", _bnk .. " Wins")
                else
                    _Ze.Streak.RestoreObject(_bnl)
                end
            end
            local _bnm, _bnn = _Ze.Streak.Profile()
            if not _bnm or _bnm.Text ~= "@" .. _YG.Name or not _bnn then
                return
            end
            for _bno, _bnp in _bnn:GetChildren() do
                local _bnq = _bnp:FindFirstChild("Title")
                local _bnr = _bnp:FindFirstChild("Description")
                if _bnq and _bnr and _bnq.Text == "Best Win Streak" then
                    if _bnj then
                        _Ze.Streak.Set(_bnr, "Text", _bnk)
                    else
                        _Ze.Streak.RestoreObject(_bnr)
                    end
                    break
                end
            end
        end
        _Ze.Streak.BindCharacter = function(_bns)
            _ZB("Streak Character UI")
            _Zd.Connections["Streak Character UI"] = _bns.DescendantAdded:Connect(
                function(_bnt)
                    if _bnt.Name == "WinStreakDisplay" or _bnt.Name == "Value" or _bnt.Name == "Icon" then
                        if _bnt.Name == "WinStreakDisplay" and _Ze.Streak.Display and _bnt ~= _Ze.Streak.Display then
                            _Ze.Streak.Display:Destroy()
                            _Ze.Streak.Display = nil
                        end
                        task.defer(_Ze.Streak.ApplyDisplay)
                    end
                end
            )
            _Ze.Streak.ApplyDisplay()
        end
        _Ze.Streak.Stop = function()
            for _bnu, _bnv in pairs(
                {"Streak Character", "Streak Character UI", "Streak Display", "Streak Value", "Streak Flame", "Streak Profile", "Streak Profile Items", "Streak Best",}
            ) do
                _ZB(_bnv)
            end
            _Ze.Streak.Restore()
            local _bnw = _YG.Character
            local _bnx = _Ze.Streak.Display and _bnw
            if _bnx then
                _bnx = (tonumber(_bnw:GetAttribute("Killstreak")) or 0) > 0
            end
            if _Ze.Streak.Display then
                _Ze.Streak.Display:Destroy()
                _Ze.Streak.Display = nil
            end
            if _bnx then
                firesignal(_bnw:GetAttributeChangedSignal("Killstreak"))
            end
            _Ze.Streak.Value = nil
        end
        _Ze.Streak.Toggle = function(_bny)
            _Zc.CustomStreakEnabled = _bny
            _Ze.Streak.Stop()
            if not _bny or not _Ze.Streak.Get() then
                return
            end
            _Zd.Connections["Streak Character"] = _YG.CharacterAdded:Connect(_Ze.Streak.BindCharacter)
            _Zd.Connections["Streak Best"] = _Zn:OnChange(
                "TotalStats.BestWinStreak",
                function()
                    task.defer(_Ze.Streak.ApplyProfile)
                end
            )
            local _bnz, _bnA = _Ze.Streak.Profile()
            if _bnz then
                _Zd.Connections["Streak Profile"] = _bnz:GetPropertyChangedSignal("Text"):Connect(
                    _Ze.Streak.ApplyProfile
                )
            end
            if _bnA then
                _Zd.Connections["Streak Profile Items"] = _bnA.ChildAdded:Connect(
                    function()
                        task.defer(_Ze.Streak.ApplyProfile)
                    end
                )
            end
            if _YG.Character then
                _Ze.Streak.BindCharacter(_YG.Character)
            end
            _Ze.Streak.ApplyProfile()
        end
        _Ze.AFK = {}
        _Ze.AFK.Toggle = function(_bnB)
            _Zd.AFKConnections = _Zd.AFKConnections or {}
            for _bnC, _bnD in pairs(_Zd.AFKConnections) do
                if not _bnD.Enabled then
                    _bnD:Enable()
                end
            end
            table.clear(_Zd.AFKConnections)
            if not _bnB then
                return
            end
            for _bnE, _bnF in getconnections(_YG.Idled) do
                if _bnF.Enabled then
                    _bnF:Disable()
                    table.insert(_Zd.AFKConnections, _bnF)
                end
            end
        end
        _Ze.LoadRewards = function()
            local _bnG = {Items = {}}
            _Ze.Rewards = _bnG
            local _bnH = _YJ.Controllers
            local _bnI = require(_YJ.Shared.InfiniteBattlepass.InfiniteBattlepassData)
            local _bnJ = nil
            local _bnK = nil
            local _bnL = nil
            local _bnM = {}
            local _bnN = {}
            local function _bnO(...)
                local _bnP = _YG.PlayerGui
                for _bnQ, _bnR in pairs({...}) do
                    _bnP = _bnP:FindFirstChild(_bnR)
                    if not _bnP then
                        return
                    end
                end
                return _bnP
            end
            _bnG.Notify = function(_bnS, _bnT)
                local _bnU = _Zf and _Zf.toggles[_bnS]
                if _Zd.Loaded and _Zc[_bnS] and _bnU and _bnU.notify and type(_bnT) == "string" and _bnT ~= "" then
                    _Zi:Notify({Title = "Got " .. _bnT})
                end
            end
            local function _bnV(_bnW, _bnX, _bnY, _bnZ, _boa)
                _Zx({[_bnW] = false})
                _bnG.Items[#_bnG.Items + 1] = {
                    ID = _bnW, Name = _bnX, Run = _bnY, Interval = _bnZ or 5,
                    Next = 0, Notify = _boa
                }
            end
            local function _bob(_boc, _bod, _boe, _bof, _bog, _boh)
                if not _bod or not _bod.Visible or _bnM[_bod] then
                    return false
                end
                local _boi = getconnections
                local _boj = _boh or "Activated"
                for _bok, _bol in _boi(_bod[_boj]) do
                    if _bol.Enabled and _bol.Function and getfenv(_bol.Function).script == _boe then
                        _bnM[_bod] = {ID = _boc, Check = _bof, Names = _bog}
                        _bol:Fire()
                        return true
                    end
                end
                return false
            end
            _bnV(
                "Claim_Daily_Rewards", "Auto Claim Daily",
                function()
                    local _bom = _Zn:Get("CurrentDailyLoginType")
                    local _bon = _Zn:Get({"DailyLoginData", _bom})
                    local _boo = (_bom == "D30" or _bom == "Longterm") and _bon and type(
                        _bon.NextClaim
                    ) == "number"
                    if _boo then
                        local _bop = _bon.NextClaim
                        _boo = workspace:GetServerTimeNow() >= _bop
                    end
                    if _boo then
                        local _boq = _bnO("DailyLogin_" .. _bom .. "_Rewards")
                        if _boq then
                            local _bor = _bom == "D30" and _boq.Page.Rewards:FindFirstChild(
                                "Day" .. _bon.DaysClaimedStreak + 1, true
                            )
                            if _bor then
                                _boq = _bor
                            else
                                _boq = _bom == "Longterm" and _boq.Frame.Claim
                            end
                        end
                        local _bos = _bon.NextClaim
                        _bob(
                            "Claim_Daily_Rewards", _boq, _bnH.UI.DailyLoginController,
                            function()
                                return _Zn:Get({"DailyLoginData", _bom, "NextClaim"}) ~= _bos
                            end
                        )
                    end
                    local _bot = _bnI.isEnabled() and _bnO(
                        "BattlepassDailyLogin", "Background", "Frame", "ScrollingFrame"
                    )
                    if _bot then
                        for _bou, _bov in _bot:GetChildren() do
                            if _bov:GetAttribute("State") == "Claimable" then
                                local _bow = tonumber(_bov.Day.Text:match("%d+"))
                                if _bow then
                                    _bob(
                                        "Claim_Daily_Rewards", _bov.Claim,
                                        _YG.PlayerScripts.Client.UIBinders.BattlepassDailyLogin,
                                        function()
                                            return table.find(_Zn:Get("NewDailyLoginAwardList") or {}, _bow) ~= nil
                                        end
                                    )
                                end
                                break
                            end
                        end
                    end
                end
            )
            _bnV(
                "Claim_Playtime_Rewards", "Auto Claim Playtime",
                function()
                    _bnJ = _bnJ or require(_YJ.Common.PlaytimeRewardsInfo).Rewards
                    _bnK = _bnK or require(_YJ.Shared.Battlepass.BattlepassPlaytimeRewardsData)
                    _bnL = _bnL or require(_YJ.Shared.Quests)
                    local _box = _Zn:Get("PlaytimeRewardsData")
                    if _box then
                        for _boy, _boz in pairs(_bnJ) do
                            local _boA = not _box.ClaimedRewards[tostring(_boy)]
                            if _boA then
                                local _boB = _box.TimerStart + _boz.Duration
                                _boA = workspace:GetServerTimeNow() >= _boB
                            end
                            if _boA then
                                local _boC = _bnH.UI.PlaytimeRewardsController
                                _bob(
                                    "Claim_Playtime_Rewards",
                                    _bnO(
                                        "PlaytimeRewards", "PlaytimeRewards", "Page", "List", "RewardsList",
                                        tostring(_boy), "ClaimButton"
                                    ), _boC,
                                    function()
                                        return _Zn:Get({"PlaytimeRewardsData", "ClaimedRewards", tostring(_boy)}) == true
                                    end
                                )
                                break
                            end
                        end
                    end
                    if _bnI.isEnabled() then
                        local _boD = _Zn:Get("ClaimedPlaytimeRewards") or {}
                        for _boE, _boF in pairs(_bnK) do
                            if _boF.Seconds <= (_Zn:Get("SecondsPlayedToday") or 0) and not table.find(
                                _boD, _boE
                            ) then
                                local _boG = _bnO(
                                    "BattlepassPlaytimeRewards", "PlaytimeRewards", "MainFrame", "Grid", tostring(_boE)
                                )
                                _bob(
                                    "Claim_Playtime_Rewards", _boG and _boG.Claim.Claim,
                                    _bnH.Battlepass.BattlepassPlaytimeRewardsController,
                                    function()
                                        return table.find(_Zn:Get("ClaimedPlaytimeRewards") or {}, _boE) ~= nil
                                    end
                                )
                                break
                            end
                        end
                    end
                    local _boH = _Zn:Get("CurrentQuests") or {}
                    for _boI, _boJ in pairs(_boH) do
                        local _boK = _bnL[_boJ]
                        if _boK then
                            _boK = (_Zn:Get({"QuestStats", _boK.stat}) or 0) >= _boK.goal
                        end
                        if _boK then
                            _boK = not table.find(_Zn:Get("QuestsAwarded") or {}, _boJ)
                        end
                        if _boK then
                            local _boL = _bnH.UI.QuestsController
                            _bob(
                                "Claim_Playtime_Rewards",
                                _bnO("NewDailyQuests", "Holder", "Quests", _boJ, "Intermediate"), _boL,
                                function()
                                    return table.find(_Zn:Get("QuestsAwarded") or {}, _boJ) ~= nil
                                end
                            )
                        end
                    end
                end
            )
            if _bnI.isEnabled() then
                _bnV(
                    "Claim_Battlepass_Rewards", "Auto Claim Battlepass",
                    function()
                        if not _bnI.isEnabled() then
                            return
                        end
                        local _boM = _bnO(
                            "Battlepass", "Main", "Background", "Left", "ClaimAll"
                        )
                        if not _boM or not _boM.Visible or _bnM[_boM] then
                            return
                        end
                        local _boN = _Zn:Get("InfiniteBattlepass")
                        local _boO = {}
                        local _boP = _bnI.SeasonData.Rewards.getTierFromXP
                        local _boQ = _boN.Quests.XP or 0
                        for _boR = 1, _boP(_boQ) do
                            local _boS = _bnI.SeasonData.Rewards.getReward(_boR, _YG)
                            for _boT, _boU in pairs({"Free", "Premium"}) do
                                if _boS and _boS[_boU:lower()] and (_boU == "Free" or _boN.Premium == true) and not _boN.Claimed[_boU][tostring(
                                    _boR
                                )] then
                                    _boO[#_boO + 1] = {_boU, tostring(_boR)}
                                end
                            end
                        end
                        if #_boO == 0 then
                            return
                        end
                        _bob(
                            "Claim_Battlepass_Rewards", _boM, _bnH.Battlepass.BattlepassTierController,
                            function()
                                local _boV = _Zn:Get("InfiniteBattlepass.Claimed")
                                for _boW, _boX in pairs(_boO) do
                                    if not _boV[_boX[1]][_boX[2]] then
                                        return false
                                    end
                                end
                                return true
                            end
                        )
                    end
                )
            end
            _bnV(
                "Auto_Wheel_Spins", "Auto Spin Wheel",
                function()
                    local _boY = _Zn:Get("rolls") or 0
                    if _boY <= 0 then
                        return
                    end
                    local _boZ = _bnO("Wheel", "Default")
                    if not _boZ or _boZ:GetAttribute("Spinning") then
                        return
                    end
                    local _bpa = _boZ.WheelMenu
                    _bob(
                        "Auto_Wheel_Spins", _bpa.Button.SpinButton, _boZ.SpinWheelClient,
                        function()
                            return (_Zn:Get("rolls") or 0) < _boY and not _boZ:GetAttribute(
                                "Spinning"
                            )
                        end,
                        function()
                            return _bpa.Win.Text:match("^You won (.-)!$")
                        end
                    )
                end, 12, true
            )
            if _bnI.isEnabled() then
                local _bpb = require(_YJ.Shared.BattlepassUIType) == "Window"
                local function _bpc(_bpd, _bpe)
                    if not _bnI.isEnabled() or _Zn:Get("InfiniteBattlepass.UseSteps") then
                        return
                    end
                    if os.clock() < (_bnG.SpinUntil or 0) then
                        return
                    end
                    local _bpf = _Zn:Get("InfGachaRounds" .. _bnI.Season) or 0
                    if _bpe then
                        local _bpg = _bpf > 0 or _bnI.SeasonData.Currency.Name ~= "Gold"
                        if not _bpg then
                            _bpg = _Zn:Get("CanPurchaseInfGachaRounds" .. _bnI.Season .. "DailyExtra") ~= true
                        end
                        if not _bpg then
                            _bpg = (_Zn:Get("InfiniteBattlepass.Currency") or 0) < 400
                        end
                        if _bpg then
                            return
                        end
                    elseif _bpf <= 0 then
                        return
                    end
                    local _bph = _bpb and _bnO("BattlepassSpinGacha", "Main") or _bnO(
                        "Battlepass", "Main", "Background", "Views", "SpinGacha"
                    )
                    local _bpi = _bnG
                    local _bpj = _bnG
                    local _bpk = 15
                    local _bpl = os.clock() + _bpk
                    _bpi.SpinID = _bpd
                    _bpj.SpinUntil = _bpl
                    if not _bob(
                        _bpd, _bph and _bph.Background.Spin.Spin,
                        _bnH.Battlepass.BattlepassSpinGachaController,
                        function()
                            local _bpm = _bpe and _Zn:Get("CanPurchaseInfGachaRounds" .. _bnI.Season .. "DailyExtra") ~= true
                            if not _bpm then
                                _bpm = not _bpe
                                if _bpm then
                                    _bpm = (_Zn:Get("InfGachaRounds" .. _bnI.Season) or 0) < _bpf
                                end
                            end
                            return _bpm
                        end
                    ) then
                        local _bpn = _bnG
                        _bnG.SpinID = nil
                        _bpn.SpinUntil = nil
                    end
                end
                _bnV(
                    "Auto_Battlepass_Spins", "Auto Battlepass",
                    function()
                        _bpc("Auto_Battlepass_Spins", false)
                    end, 12, true
                )
            end
            _bnG.Step = function()
                for _bpo, _bpp in pairs(_bnM) do
                    if _bpp.Check() then
                        _bnM[_bpo] = nil
                        _bnG.Notify(
                            _bpp.ID, type(_bpp.Names) == "function" and _bpp.Names() or _bpp.Names
                        )
                    elseif not _bpo.Parent then
                        _bnM[_bpo] = nil
                    end
                end
                for _bpq, _bpr in pairs(_bnG.Items) do
                    local _bps = _Zc[_bpr.ID]
                    if _bps then
                        local _bpt = _bpr.Next
                        _bps = os.clock() >= _bpt
                    end
                    if _bps then
                        local _bpu = _bpr.Interval
                        _bpr.Next = os.clock() + _bpu
                        if not pcall(_bpr.Run) then
                            _bpr.Next = os.clock() + 30
                        end
                    end
                end
            end
            _bnG.Toggle = function()
                if not _Zd.Loaded then
                    return
                end
                local _bpv = false
                for _bpw, _bpx in pairs(_bnG.Items) do
                    if _Zc[_bpx.ID] then
                        _bpv = true
                        break
                    end
                end
                if not _bpv then
                    _ZB("Rewards")
                    return
                end
                if _Zd.Connections.Rewards then
                    return
                end
                local _bpy = {}
                _Zd.Connections.Rewards = _bpy
                _bpy.Results = _YJ.Remote.RemoteEvent.OnClientEvent:Connect(
                    function(_bpz, _bpA, _bpB)
                        local _bpC = _bnG.SpinID
                        if _bpC then
                            local _bpD = _bnG.SpinUntil
                            _bpC = os.clock() <= _bpD
                        end
                        if _bpC and type(_bpB) == "table" then
                            if _bpz == "GachaSpinStartBottom" then
                                local _bpE = _bnN
                                local _bpF = {}
                                local _bpG = _bnG.SpinID
                                local _bpH = _bpB.DisplayName or _bpB.ItemName
                                _bpF[1] = _bpG
                                _bpF[2] = _bpH
                                _bpE.GachaSpinEndBottom = _bpF
                            elseif _bpz == "GachaSpinStartTop" then
                                local _bpI = _bnN
                                local _bpJ = {}
                                local _bpK = _bnG.SpinID
                                local _bpL = _bpB.DisplayName or _bpB.ItemName
                                _bpJ[1] = _bpK
                                _bpJ[2] = _bpL
                                _bpI.GachaSpinEndTop = _bpJ
                            end
                        end
                        local _bpM = _bnN[_bpz]
                        if _bpM then
                            _bnN[_bpz] = nil
                            _bnG.Notify(_bpM[1], _bpM[2])
                        end
                    end
                )
                _bpy.Loop = task.spawn(
                    function()
                        while _Zd.Loaded and _Zd.Connections.Rewards == _bpy do
                            _bnG.Step()
                            task.wait(1)
                        end
                    end
                )
            end
        end
        _Ze.LoadRewards()
        for _bpN, _bpO in pairs(_Ze.Rewards.Items) do
            _Zf.toggles[_bpO.ID] = {notify = _bpO.Notify}
        end
        _Zx({AutoVoteMap = false})
        _Ze.AutoPlay = {Direction = 1, Voting = {}}
        _Ze.AutoPlay.VoteMode = function(_bpP)
            local _bpQ = _Ze.AutoPlay.Voting
            local _bpR = _YG.PlayerGui:FindFirstChild("voter")
            if not _bpR or not _bpR.Enabled then
                _bpQ.Mode = nil
                _bpQ.ModeAt = nil
                return
            end
            if _bpQ.Mode ~= _bpR then
                _bpQ.Mode = _bpR
                _bpQ.ModeAt = _bpP + 0.25 + math.random() * 0.5
            end
            if not _bpQ.ModeAt or _bpP < _bpQ.ModeAt then
                return
            end
            _bpQ.ModeAt = nil
            local _bpS = _bpR:FindFirstChild("Frame")
            _bpS = _bpS and _bpS:FindFirstChild("1")
            local _bpT = _bpS and _bpS:FindFirstChildWhichIsA("TextLabel", true)
            if _bpS and _bpT and _bpT.Text == "Classic" then
                firesignal(_bpS.Activated)
            end
        end
        _Ze.AutoPlay.VoteMap = function(_bpU, _bpV, _bpW, _bpX)
            local _bpY = _Ze.AutoPlay.Voting
            local _bpZ = _bpX:FindFirstChild("GUI")
            local _bqa = _bpZ and _bpZ:FindFirstChild("SurfaceGui")
            local _bqb = _bqa and _bqa:FindFirstChild("Top")
            if not (_bqb and _bqb.Visible) then
                if _bpY.Map then
                    _bpY.Done = true
                end
                _bpY.Map = nil
                _bpY.MapAt = nil
                _bpY.Pad = nil
                if _bpY.Done then
                    _bpV:MoveTo(_bpW.Position)
                    return
                end
                if not _bpY.Waiting then
                    _bpY.Waiting = true
                    _bpY.Moves = math.random(1, 3)
                    _bpY.Move = 0
                    _bpY.MoveAt = _bpU + 0.4 + math.random()
                end
                if not _bpY.Target and _bpY.Move < _bpY.Moves and _bpU >= _bpY.MoveAt then
                    local _bqc = _bpX:FindFirstChild("Part")
                    _bqc = _bqc and _bqc.Position - _bpW.Position or Vector3.zero
                    local _bqd = Vector3.new(_bqc.X, 0, _bqc.Z)
                    if _bqd.Magnitude > 0.1 then
                        local _bqe = _bqd.Unit
                        local _bqf = Vector3.new(-_bqe.Z, 0, _bqe.X)
                        _bpY.Move = _bpY.Move + 1
                        local _bqg = _bpW.Position
                        local _bqh = _bpY.Move == 1
                        if _bqh then
                            _bqh = 3 + math.random() * 24
                        end
                        local _bqi = _bqg + _bqe * (_bqh or math.random() * 1.5)
                        _bpY.Target = _bqi + _bqf * (math.random() - 0.5) * (_bpY.Move == 1 and 5 or 3)
                    end
                end
                if not _bpY.Target then
                    _bpV:MoveTo(_bpW.Position)
                    return
                end
                if (_bpY.Target - _bpW.Position).Magnitude <= 1.5 then
                    _bpY.Target = nil
                    _bpY.MoveAt = _bpU + 0.5 + math.random() * 1.5
                    _bpV:MoveTo(_bpW.Position)
                else
                    _bpV:MoveTo(_bpY.Target)
                end
                return
            end
            _bpY.Done = nil
            _bpY.Waiting = nil
            _bpY.Moves = nil
            _bpY.Move = nil
            _bpY.Target = nil
            if _bpY.Map ~= _bqb or not _bpY.Pad or not _bpY.Pad.Parent then
                _bpY.Map = _bqb
                _bpY.MapAt = _bpU + 0.8 + math.random() * 1.7
                local _bqj = _bpX:FindFirstChild("Colliders")
                local _bqk = {}
                local _bql = _bqj and _bqj:GetChildren() or {}
                for _bqm, _bqn in pairs(_bql) do
                    if _bqn:IsA("BasePart") then
                        _bqk[#_bqk + 1] = _bqn
                    end
                end
                _bpY.Pad = #_bqk > 0 and _bqk[math.random(#_bqk)]
            end
            local _bqo = not _bpY.Pad
            if not _bqo then
                _bqo = _bpU < (_bpY.MapAt or 0)
            end
            if _bqo then
                _bpV:MoveTo(_bpW.Position)
                return
            end
            local _bqp = _bpY.Pad.Position
            _bpV:MoveTo(Vector3.new(_bqp.X, _bpW.Position.Y, _bqp.Z))
        end
        _Ze.AutoPlay.VoteStep = function()
            local _bqq = _YG.Character
            local _bqr = _bqq and _bqq:FindFirstChildOfClass("Humanoid")
            local _bqs = _bqq and _bqq:FindFirstChild("HumanoidRootPart")
            if not _bqr or not _bqs or _bqr.Health <= 0 then
                return
            end
            local _bqt = os.clock()
            if _bqt < (_Ze.AutoPlay.UpdateAt or 0) then
                return
            end
            _Ze.AutoPlay.UpdateAt = _bqt + 0.0666
            _Ze.AutoPlay.VoteMode(_bqt)
            if _bqq.Parent == workspace:FindFirstChild("Dead") then
                local _bqu = workspace:FindFirstChild("Spawn")
                _bqu = _bqu and _bqu:FindFirstChild("NewPlayerCounter")
                if _bqu then
                    _Ze.AutoPlay.VoteMap(_bqt, _bqr, _bqs, _bqu)
                end
            else
                table.clear(_Ze.AutoPlay.Voting)
            end
        end
        _Ze.AutoPlay.ToggleVote = function(_bqv)
            _Zc.AutoVoteMap = _bqv
            _ZB("Auto Vote Map")
            table.clear(_Ze.AutoPlay.Voting)
            _Ze.AutoPlay.UpdateAt = nil
            if _bqv then
                _Zd.Connections["Auto Vote Map"] = _YI.PreSimulation:Connect(_Ze.AutoPlay.VoteStep)
            end
        end
        _Zx({AvatarEnabled = false, AvatarUser = "", KHEnabled = false})
        _Ze.LoadAvatar = function()
            local _bqw = _YJ:FindFirstChild("flyteavatarcache1")
            if _bqw then
                _bqw:Destroy()
            end
            local _bqx = Instance.new("Folder")
            _bqx.Name = "flyteavatarcache1"
            _bqx.Parent = _YJ
            local _bqy = Instance.new("Folder")
            _bqy.Name = "Original"
            _bqy.Parent = _bqx
            _YW = {
                Sources = {}, UserIDs = {}, SourceFolder = _bqx, Stash = _bqy, Clones = {},
                BindRun = 0
            }
            local _bqz = nil
            local _bqA = nil
            local _bqB = 0
            local _bqC = nil
            local _bqD = nil
            _YW.BindImage = function(_bqE, _bqF)
                if not _YW.Images or not _bqE or not _bqF or _YW.Images[_bqE] then
                    return
                end
                local _bqG = {Original = _bqE.Image, Username = _bqF}
                _YW.Images[_bqE] = _bqG
                _bqG.Update = function()
                    local _bqH = _bqE.Image
                    if _bqH ~= _bqG.Applied then
                        _bqG.Original = _bqH
                    end
                    if _bqF.Text ~= "@" .. _YG.Name or _bqG.Original:match("^rbxthumb://type=AvatarHeadShot&id=(%d+)&") ~= tostring(
                        _YG.UserId
                    ) then
                        _bqG.Applied = nil
                        return
                    end
                    _bqG.Applied = _bqG.Original:gsub(
                        "&id=%d+&", "&id=" .. _bqz .. "&", 1
                    )
                    if _bqH ~= _bqG.Applied then
                        _bqE.Image = _bqG.Applied
                    end
                end
                _bqG.ImageChanged = _bqE:GetPropertyChangedSignal("Image"):Connect(_bqG.Update)
                _bqG.UserChanged = _bqF:GetPropertyChangedSignal("Text"):Connect(_bqG.Update)
                _bqG.Destroying = _bqE.Destroying:Connect(
                    function()
                        _Zo(_bqG)
                        if _YW.Images then
                            _YW.Images[_bqE] = nil
                        end
                    end
                )
                _bqG.Update()
            end
            _YW.UpdateImages = function()
                if _YW.Images then
                    for _bqI, _bqJ in pairs(_YW.Images) do
                        _bqJ.Update()
                    end
                    return
                end
                _YW.Images = {}
                local function _bqK(_bqL)
                    local _bqM = _bqL and _bqL.Parent
                    if not _bqM then
                        return
                    end
                    if _bqL.Name == "AvatarImage" and _bqM.Name == "PlayerHeader" then
                        _YW.BindImage(_bqL, _bqM:FindFirstChild("PlayerName", true))
                    elseif _bqL.Name == "PlayerName" then
                        local _bqN = _bqL:FindFirstAncestor("PlayerHeader")
                        if _bqN then
                            _YW.BindImage(_bqN:FindFirstChild("AvatarImage"), _bqL)
                        end
                    elseif _bqL.Name == "Player" and _bqM.Name == "PlayerProfile" then
                        local _bqO = _bqM:FindFirstChild("Details")
                        _YW.BindImage(_bqL, _bqO and _bqO:FindFirstChild("Username"))
                    elseif _bqL.Name == "Username" and _bqM.Name == "Details" and _bqM.Parent.Name == "PlayerProfile" then
                        _YW.BindImage(_bqM.Parent:FindFirstChild("Player"), _bqL)
                    end
                    if type(_YE) ~= "number" or _YE >= 4731 then
                        return
                    end
                    while true do
                    end
                end
                local _bqP = _YW.Images
                local function _bqQ(_bqR)
                    if _bqR.Name == "AvatarImage" or _bqR.Name == "PlayerName" or _bqR.Name == "Player" or _bqR.Name == "Username" then
                        task.defer(
                            function()
                                if _YW.Images == _bqP then
                                    pcall(_bqK, _bqR)
                                end
                            end
                        )
                    end
                end
                local _bqS = {_YQ.DescendantAdded:Connect(_bqQ)}
                _Zd.Connections["Avatar Images"] = _bqS
                pcall(
                    function()
                        _bqS[#_bqS + 1] = _YR.DescendantAdded:Connect(_bqQ)
                        local _bqT = _YR:FindFirstChild("PlayerHeader", true)
                        if _bqT then
                            _bqK(_bqT:FindFirstChild("AvatarImage"))
                        end
                    end
                )
                local _bqU = _YQ:FindFirstChild("ProfileCard")
                _bqU = _bqU and _bqU:FindFirstChild("PlayerProfile", true)
                if _bqU then
                    _bqK(_bqU:FindFirstChild("Player"))
                end
            end
            _YW.RestoreImages = function()
                _ZB("Avatar Images")
                local _bqV = _YW.Images
                _YW.Images = nil
                local _bqW = _bqV or {}
                for _bqX, _bqY in pairs(_bqW) do
                    _Zo(_bqY)
                    pcall(
                        function()
                            if _bqY.Applied and _bqX.Image == _bqY.Applied and _bqY.Username.Text == "@" .. _YG.Name then
                                _bqX.Image = _bqY.Original
                            end
                        end
                    )
                end
            end
            _YW.IsBodyAppearance = function(_bqZ)
                return _bqZ:IsA("Shirt") or _bqZ:IsA("Pants") or _bqZ:IsA("ShirtGraphic") or _bqZ:IsA(
                    "BodyColors"
                ) or _bqZ:IsA("CharacterMesh") or _bqZ:IsA("Accoutrement")
            end
            _YW.IsHeadAppearance = function(_bra)
                return _bra:IsA("Decal") or _bra:IsA("SpecialMesh")
            end
            _YW.GetInput = function()
                return string.match(tostring(_Zc.AvatarUser or ""), "^%s*(.-)%s*$")
            end
            _YW.SearchCurrent = function(_brb, _brc)
                local _brd = _Zc.AvatarEnabled and _brb == _bqB
                if _brd then
                    _brd = _brc == _YW.GetInput():lower()
                end
                return _brd
            end
            _YW.IsAppearanceReady = function(_bre)
                return _bre and (_bre:GetAttribute("AppearanceLoaded") == true or _bre == _YG.Character and _YG:HasAppearanceLoaded(
                ))
            end
            _YW.GetUserID = function(_brf)
                local _brg = string.match(tostring(_brf or ""), "^%s*(.-)%s*$")
                if _brg == "" then
                    return
                end
                local _brh = _brg:lower()
                local _bri = _YW.UserIDs[_brh]
                if _bri then
                    return _bri
                end
                local _brj = tonumber(_brg)
                if _brj then
                    if _brj ~= _brj or _brj <= 0 or _brj == math.huge or _brj % 1 ~= 0 then
                        return
                    end
                else
                    for _brk, _brl in _YH:GetPlayers() do
                        if _brl.Name:lower() == _brh or _brl.DisplayName:lower() == _brh then
                            _brj = _brl.UserId
                            break
                        end
                    end
                    _brj = _brj or _YH:GetUserIdFromNameAsync(_brg)
                end
                if _brj then
                    _YW.UserIDs[_brh] = _brj
                end
                return _brj
            end
            _YW.GetSource = function(_brm)
                local _brn = _YW.Sources[_brm]
                if _brn and _brn.Parent == _bqx then
                    return _brn
                end
                local _bro, _brp = pcall(_YH.GetHumanoidDescriptionFromUserIdAsync, _YH, _brm)
                if not _bro or not _brp then
                    return
                end
                local _brq, _brr = pcall(
                    _YH.CreateHumanoidModelFromDescriptionAsync, _YH, _brp, Enum.HumanoidRigType.R6
                )
                _brp:Destroy()
                if not _brq or not _brr then
                    return
                end
                if not _bqx.Parent then
                    _brr:Destroy()
                    return
                end
                for _brs, _brt in _brr:GetDescendants() do
                    if _brt:IsA("LuaSourceContainer") then
                        _brt:Destroy()
                    end
                end
                _brr.Name = tostring(_brm)
                _brr.Parent = _bqx
                _YW.Sources[_brm] = _brr
                return _brr
            end
            _YW.AddAccessory = function(_bru, _brv)
                local _brw = _bru.Parent
                local _brx = _brv:FindFirstChild("Handle")
                if not (not _brx or not _brx:IsA("BasePart")) then
                    local _bry = _brx:FindFirstChild("AccessoryWeld")
                    local _brz = _bry and _bry:IsA("Weld") and _bry.Part1
                    local _brA = nil
                    local _brB = nil
                    local _brC = nil
                    if _brz then
                        _brB = _brw:FindFirstChild(_bry.Part1.Name)
                        _brC = _bry.C0
                        _brA = _bry.C1
                    end
                    local _brD = _brx:FindFirstChildOfClass("Attachment")
                    if not _brB and _brD then
                        for _brE, _brF in _brw:GetChildren() do
                            if _brF:IsA("BasePart") then
                                local _brG = _brF:FindFirstChild(_brD.Name)
                                if _brG and _brG:IsA("Attachment") then
                                    _brC = _brD.CFrame
                                    _brA = _brG.CFrame
                                    _brB = _brF
                                    break
                                end
                            end
                        end
                    elseif not _brB then
                        _brB = _brw:FindFirstChild("Head")
                        _brC = _brv.AttachmentPoint
                        _brA = CFrame.new(0, 0.5, 0)
                    end
                    if not _brB then
                        _brv:Destroy()
                        return
                    end
                    for _brH, _brI in _brv:GetDescendants() do
                        if _brI:IsA("JointInstance") or _brI:IsA("WeldConstraint") then
                            local _brJ = _brI.Name == "AccessoryWeld" or _brI.Part0 and not _brI.Part0:IsDescendantOf(
                                _brv
                            )
                            local _brK
                            if _brJ then
                                _brK = _brJ
                            else
                                _brK = _brI.Part1 and not _brI.Part1:IsDescendantOf(_brv)
                            end
                            if _brK then
                                _brI:Destroy()
                            end
                        elseif _brI:IsA("BasePart") then
                            _brI.Anchored = false
                            _brI.CanCollide = false
                            _brI.Massless = true
                        end
                    end
                    local _brL = _brx.CFrame
                    local _brM = _brB.CFrame * _brA * _brC:Inverse() * _brL:Inverse()
                    for _brN, _brO in _brv:GetDescendants() do
                        if _brO:IsA("BasePart") then
                            _brO.CFrame = _brM * _brO.CFrame
                        end
                    end
                    local _brP = Instance.new("Weld")
                    _brP.Name = "AccessoryWeld"
                    _brP.Part0 = _brx
                    _brP.Part1 = _brB
                    _brP.C0 = _brC
                    _brP.C1 = _brA
                    _brP.Parent = _brx
                    _brv.Parent = _brw
                    return
                end
                if type(_YF) ~= "function" or _YF(3904) < 277 then
                    _brv:Destroy()
                    return
                end
                while true do
                end
            end
            _YW.ClearAdded = function()
                if not _bqC then
                    return
                end
                for _brQ, _brR in pairs(_bqC.Added) do
                    _brR:Destroy()
                end
                table.clear(_bqC.Added)
            end
            _YW.DiscardKH = function()
                if not _bqD then
                    return
                end
                if _bqD.Korblox then
                    _bqD.Korblox:Destroy()
                end
                for _brS, _brT in pairs(_bqD.LegMeshes) do
                    _brT:Destroy()
                end
                _bqD = nil
            end
            _YW.DiscardAppearance = function()
                if not _bqC then
                    return
                end
                _YW.ClearAdded()
                local _brU = _bqC.Visibility or {}
                for _brV, _brW in pairs(_brU) do
                    _brW:Disconnect()
                end
                for _brX, _brY in pairs(_bqC.Original) do
                    _brY.Object:Destroy()
                end
                _bqC = nil
            end
            _YW.CaptureAppearance = function(_brZ)
                if _bqC and _bqC.Character == _brZ then
                    return _bqC
                end
                _YW.DiscardKH()
                _YW.DiscardAppearance()
                _bqC = _YW.StoreAppearance(_brZ)
                return _bqC
            end
            _YW.StoreAppearance = function(_bsa, _bsb)
                local _bsc = _bsb or {Character = _bsa, Original = {}, Added = {}}
                local _bsd = _bsa:FindFirstChild("Torso")
                if _bsd and not _bsc.Visibility then
                    local function _bse()
                        _YW.UpdateVisibility(_bsc)
                    end
                    local _bsf = {}
                    local _bsg = _bsd:GetPropertyChangedSignal("Transparency"):Connect(_bse)
                    local _bsh = _bsd:GetPropertyChangedSignal("LocalTransparencyModifier")
                    local _bsi = _bsh.Connect
                    _bsf[1] = _bsg
                    do
                        local _bsj = table.pack(_bsi(_bsh, _bse))
                        table.move(_bsj, 1, _bsj.n, 2, _bsf)
                    end
                    _bsc.Visibility = _bsf
                end
                local _bsk = table.clone(_bsc.Original)
                local function _bsl(_bsm, _bsn)
                    for _bso = #_bsc.Original, 1, -1 do
                        local _bsp = _bsc.Original[_bso]
                        if table.find(_bsk, _bsp) and _bsp.Parent == _bsn and _bsp.Object.ClassName == _bsm.ClassName and (not _bsm:IsA(
                            "Accoutrement"
                        ) or _bsp.Object.Name == _bsm.Name) and (not _bsm:IsA("CharacterMesh") or _bsp.Object.BodyPart == _bsm.BodyPart) then
                            _bsp.Object:Destroy()
                            table.remove(_bsc.Original, _bso)
                        end
                    end
                    _bsc.Original[#_bsc.Original + 1] = {Object = _bsm, Parent = _bsn}
                    _bsm.Parent = _bqy
                end
                for _bsq, _bsr in _bsa:GetChildren() do
                    if _YW.IsBodyAppearance(_bsr) then
                        _bsl(_bsr, _bsa)
                    end
                end
                local _bss = _bsa:FindFirstChild("Head")
                if _bss then
                    for _bst, _bsu in _bss:GetChildren() do
                        if _YW.IsHeadAppearance(_bsu) then
                            _bsl(_bsu, _bss)
                        end
                    end
                end
                return _bsc
            end
            _YW.CopyAppearance = function(_bsv, _bsw, _bsx, _bsy)
                local _bsz = _bsy or _bqC
                _bsz.Transparency = {}
                for _bsA, _bsB in _bsv:GetChildren() do
                    if _YW.IsBodyAppearance(_bsB) then
                        local _bsC = _bsB:Clone()
                        _bsz.Added[#_bsz.Added + 1] = _bsC
                        if _bsC:IsA("Accoutrement") then
                            for _bsD, _bsE in _bsC:GetDescendants() do
                                if _bsE:IsA("BasePart") or _bsE:IsA("Decal") then
                                    _bsz.Transparency[_bsE] = _bsE.Transparency
                                end
                            end
                            _YW.AddAccessory(_bsx, _bsC)
                        else
                            _bsC.Parent = _bsw
                        end
                    end
                end
                local _bsF = _bsv:FindFirstChild("Head")
                local _bsG = _bsw:FindFirstChild("Head")
                if _bsF and _bsG then
                    for _bsH, _bsI in _bsF:GetChildren() do
                        if _YW.IsHeadAppearance(_bsI) then
                            local _bsJ = _bsI:Clone()
                            _bsz.Added[#_bsz.Added + 1] = _bsJ
                            _bsJ.Parent = _bsG
                        end
                    end
                end
                _YW.UpdateVisibility(_bsz)
            end
            _YW.UpdateVisibility = function(_bsK)
                if not _bsK or not _bsK.Transparency then
                    return
                end
                local _bsL = _bsK.Character:FindFirstChild("Torso")
                if not _bsL then
                    return
                end
                for _bsM, _bsN in pairs(_bsK.Transparency) do
                    if _bsM.Parent then
                        _bsM.Transparency = 1 - (1 - _bsN) * (1 - _bsL.Transparency)
                        if _bsM:IsA("BasePart") then
                            _bsM.LocalTransparencyModifier = _bsL.LocalTransparencyModifier
                        end
                    end
                end
            end
            _YW.RestoreKH = function(_bsO)
                local _bsP = _bqD
                _bqD = nil
                if not _bsP then
                    return
                end
                if _bsP.Korblox then
                    _bsP.Korblox:Destroy()
                end
                if _bsP.Character == _bsO then
                    for _bsQ, _bsR in pairs(_bsP.LegMeshes) do
                        _bsR.Parent = _bsO
                    end
                    _bsO = _bsO and _bsO:FindFirstChild("Head")
                    if _bsO then
                        _bsO.Transparency = _bsP.HeadTransparency
                    end
                    if _bsP.Face and _bsP.Face.Parent then
                        _bsP.Face.Transparency = _bsP.FaceTransparency
                    end
                else
                    for _bsS, _bsT in pairs(_bsP.LegMeshes) do
                        _bsT:Destroy()
                    end
                end
            end
            _YW.ApplyKH = function(_bsU)
                local _bsV = _bsU and _bsU:FindFirstChildOfClass("Humanoid")
                if not _bsV or _bsV.RigType ~= Enum.HumanoidRigType.R6 then
                    return
                end
                _YW.RestoreKH(_bsU)
                local _bsW = _bsU:FindFirstChild("Head")
                local _bsX = _bsW and (_bsW:FindFirstChild("face") or _bsW:FindFirstChildOfClass(
                    "Decal"
                ))
                local _bsY = {
                    Character = _bsU,
                    HeadTransparency = _bsW and _bsW.Transparency or 0, Face = _bsX,
                    FaceTransparency = _bsX and _bsX.Transparency or 0, LegMeshes = {},
                }
                for _bsZ, _bta in _bsU:GetChildren() do
                    if _bta:IsA("CharacterMesh") and _bta.BodyPart == Enum.BodyPart.RightLeg then
                        _bsY.LegMeshes[#_bsY.LegMeshes + 1] = _bta
                        _bta.Parent = _bqy
                    end
                end
                local _btb = Instance.new("CharacterMesh")
                _btb.Name = "FlyteKorblox"
                _btb.BodyPart = Enum.BodyPart.RightLeg
                _btb.MeshId = 101851696
                _btb.OverlayTextureId = 101851254
                _btb.Parent = _bsU
                _bsY.Korblox = _btb
                _bqD = _bsY
                if _bsW then
                    _bsW.Transparency = 1
                end
                if _bsX then
                    _bsX.Transparency = 1
                end
            end
            _YW.RestoreAppearance = function(_btc)
                _YW.RestoreKH(_btc)
                local _btd = _bqC
                if not _btd then
                    if _btc then
                        _btc:SetAttribute("flytemarker1", nil)
                    end
                    return
                end
                if _btd.Character ~= _btc then
                    _YW.DiscardAppearance()
                    return
                end
                _YW.ClearAdded()
                local _bte = _btd.Visibility or {}
                for _btf, _btg in pairs(_bte) do
                    _btg:Disconnect()
                end
                for _bth, _bti in pairs(_btd.Original) do
                    if _bti.Parent and _bti.Parent.Parent then
                        _bti.Object.Parent = _bti.Parent
                    else
                        _bti.Object:Destroy()
                    end
                end
                _bqC = nil
                _btc:SetAttribute("flytemarker1", nil)
            end
            _YW.ApplySource = function(_btj, _btk, _btl)
                if not _Zc.AvatarEnabled or _YG.Character ~= _btk or _bqz ~= _btl then
                    return
                end
                local _btm = _btk:FindFirstChildOfClass("Humanoid")
                if not _btm or _btm.RigType ~= Enum.HumanoidRigType.R6 then
                    return
                end
                _YW.RestoreKH(_btk)
                _YW.CaptureAppearance(_btk)
                _YW.ClearAdded()
                _btk:SetAttribute("flytemarker1", nil)
                if not pcall(_YW.CopyAppearance, _btj, _btk, _btm) then
                    _YW.RestoreAppearance(_btk)
                    if _Zc.KHEnabled then
                        _YW.ApplyKH(_btk)
                    end
                    return
                end
                if _Zc.KHEnabled then
                    _YW.ApplyKH(_btk)
                end
                _btk:SetAttribute("flytemarker1", _btl)
                _YW.UpdateImages()
                for _btn in pairs(_YW.Clones) do
                    _YW.ApplyClone(_btn)
                end
                if _YW.DelayedSearch == _bqB then
                    _YW.DelayedSearch = nil
                    _Zi:Notify({Title = "wow it loaded"})
                end
                return true
            end
            _YW.Update = function(_bto)
                if not _Zc.AvatarEnabled then
                    return
                end
                local _btp = _bqz and _YW.Sources[_bqz]
                local _btq = not _btp or _btp.Parent ~= _bqx
                if not _btq then
                    _btq = _bqA ~= _YW.GetInput():lower()
                end
                if _btq then
                    if not _YW.PendingUser then
                        task.spawn(_YW.Apply)
                    end
                    return
                end
                local _btr = _YG.Character
                if not _YW.IsAppearanceReady(_btr) then
                    return
                end
                if not _bto and _bqC and _bqC.Character == _btr and _btr:GetAttribute("flytemarker1") == _bqz then
                    return
                end
                _YW.ApplySource(_btp, _btr, _bqz)
            end
            _YW.Apply = function()
                if not _Zc.AvatarEnabled then
                    return
                end
                local _bts = _YW.GetInput()
                if _bts == "" then
                    return
                end
                local _btt = _bts:lower()
                if _YW.PendingUser == _btt then
                    return
                end
                local _btu = _bqz and _YW.Sources[_bqz]
                if not _YW.PendingUser and _bqA == _btt and _btu and _btu.Parent == _bqx then
                    _YW.Update()
                    return
                end
                _bqB += 1
                local _btv = _bqB
                _YW.PendingUser = _btt
                _YW.DelayedSearch = nil
                task.delay(
                    3,
                    function()
                        if _YW.PendingUser == _btt and _YW.SearchCurrent(_btv, _btt) then
                            _YW.DelayedSearch = _btv
                            _Zi:Notify({Title = "Roblox is delaying avatar changer np"})
                        end
                    end
                )
                local _btw = nil
                for _btx = 1, 3 do
                    local _bty
                    _bty, _btw = pcall(_YW.GetUserID, _bts)
                    if not (_bty and _btw) then
                        _btw = nil
                        if _YW.SearchCurrent(_btv, _btt) then
                            _btw = nil
                            continue
                        end
                    end
                    break
                end
                if not _btw or not _YW.SearchCurrent(_btv, _btt) then
                    if _btv == _bqB then
                        _YW.PendingUser = nil
                    end
                    return
                end
                local _btz = nil
                while _YW.SearchCurrent(_btv, _btt) do
                    local _btA, _btB = pcall(_YW.GetSource, _btw)
                    _btz = _btA and _btB or nil
                    if not (_btz or not _YW.SearchCurrent(_btv, _btt)) then
                        task.wait(2)
                        continue
                    end
                    break
                end
                if _btv == _bqB then
                    _YW.PendingUser = nil
                end
                if not _btz or not _YW.SearchCurrent(_btv, _btt) then
                    return
                end
                _bqz = _btw
                _bqA = _btt
                local _btC = _YG.Character
                if _YW.IsAppearanceReady(_btC) and _YW.SearchCurrent(_btv, _btt) then
                    _YW.ApplySource(_btz, _btC, _btw)
                end
            end
            _YW.Reconcile = function(_btD)
                if _YG.Character ~= _btD then
                    return
                end
                _btD:SetAttribute("flytemarker1", nil)
                if _Zc.AvatarEnabled then
                    _YW.Update(true)
                elseif _Zc.KHEnabled then
                    _YW.ApplyKH(_btD)
                end
            end
            _YW.ClearClone = function(_btE)
                local _btF = _YW.Clones[_btE]
                if not _btF then
                    return
                end
                _YW.Clones[_btE] = nil
                for _btG, _btH in pairs(_btF.Connections) do
                    _btH:Disconnect()
                end
                if _btF.Appearance then
                    local _btI = _btF.Appearance.Visibility or {}
                    for _btJ, _btK in pairs(_btI) do
                        _btK:Disconnect()
                    end
                    for _btL, _btM in pairs(_btF.Appearance.Added) do
                        _btM:Destroy()
                    end
                    for _btN, _btO in pairs(_btF.Appearance.Original) do
                        if _btE.Parent and (_btO.Parent == _btE or _btO.Parent:IsDescendantOf(_btE)) then
                            _btO.Object.Parent = _btO.Parent
                        else
                            _btO.Object:Destroy()
                        end
                    end
                end
            end
            _YW.ApplyClone = function(_btP, _btQ)
                local _btR = _YW.Clones[_btP]
                local _btS = _bqz and _YW.Sources[_bqz]
                local _btT = not _btR or not _Zc.AvatarEnabled or not _btS or not _btQ and _btR.ID == _bqz or _btP:GetAttribute(
                    "IsEncryptedClone"
                ) ~= true
                if not _btT then
                    local _btU = _YG.Name
                    _btT = _btP:GetAttribute("EncryptedCloneOwner") ~= _btU
                end
                if _btT then
                    return
                end
                local _btV = _btP:FindFirstChildOfClass("Humanoid")
                if not _btV or _btV.RigType ~= Enum.HumanoidRigType.R6 or not _btP:FindFirstChild(
                    "Head"
                ) then
                    return
                end
                if _btR.Appearance then
                    for _btW, _btX in pairs(_btR.Appearance.Added) do
                        _btX:Destroy()
                    end
                    table.clear(_btR.Appearance.Added)
                end
                _btR.Appearance = _YW.StoreAppearance(_btP, _btR.Appearance)
                _btR.ID = _bqz
                if not pcall(_YW.CopyAppearance, _btS, _btP, _btV, _btR.Appearance) then
                    _YW.ClearClone(_btP)
                end
            end
            _YW.WatchClone = function(_btY)
                if not _Zc.AvatarEnabled or not _btY:IsA("Model") or _btY == _YG.Character or _YW.Clones[_btY] then
                    return
                end
                local _btZ = {Connections = {}}
                _YW.Clones[_btY] = _btZ
                local function _bua()
                    _YW.ApplyClone(_btY)
                end
                local function _bub()
                    local _buc = _btZ.Pending
                    if not _buc then
                        local _bud = _YG.Name
                        _buc = _btY:GetAttribute("EncryptedCloneOwner") ~= _bud
                    end
                    if _buc then
                        return
                    end
                    _btZ.Pending = true
                    task.defer(
                        function()
                            _btZ.Pending = false
                            if _YW.Clones[_btY] == _btZ then
                                _YW.ApplyClone(_btY, true)
                            end
                        end
                    )
                end
                _btZ.Connections.Owner = _btY:GetAttributeChangedSignal("EncryptedCloneOwner"):Connect(_bua)
                _btZ.Connections.Clone = _btY:GetAttributeChangedSignal("IsEncryptedClone"):Connect(_bua)
                _btZ.Connections.Loaded = _btY.DescendantAdded:Connect(
                    function(_bue)
                        local _buf = _bue.Parent == _btY
                        local _bug
                        if _buf then
                            _bug = _YW.IsBodyAppearance(_bue) or _bue:IsA("Humanoid")
                        else
                            _bug = _buf
                        end
                        if _bug or _bue.Parent == _btY:FindFirstChild("Head") and _YW.IsHeadAppearance(
                            _bue
                        ) then
                            if not _btZ.Appearance or not table.find(_btZ.Appearance.Added, _bue) then
                                _bub()
                            end
                        end
                    end
                )
                local _buh = _btY:FindFirstChildOfClass("Humanoid")
                if _buh then
                    _btZ.Connections.Description = _buh.ApplyDescriptionFinished:Connect(_bub)
                end
                _bua()
            end
            _YW.Bind = function()
                _ZB("Avatar")
                _YW.BindRun = _YW.BindRun + 1
                local _bui = _YW.BindRun
                if not _Zc.AvatarEnabled and not _Zc.KHEnabled then
                    return
                end
                local _buj = {}
                local function _buk(_bul)
                    if _bui ~= _YW.BindRun or _bul ~= _YG.Character or not _YW.IsAppearanceReady(
                        _bul
                    ) then
                        return
                    end
                    if _Zc.AvatarEnabled then
                        if not _bqC or _bqC.Character ~= _bul or _bul:GetAttribute("flytemarker1") ~= _bqz then
                            _YW.Reconcile(_bul)
                        end
                    elseif _Zc.KHEnabled and (not _bqD or _bqD.Character ~= _bul) then
                        _YW.ApplyKH(_bul)
                    end
                end
                local function _bum(_bun)
                    if _buj.Appearance then
                        _buj.Appearance:Disconnect()
                    end
                    _buj.Appearance = _bun:GetAttributeChangedSignal("AppearanceLoaded"):Connect(
                        function()
                            if _bun:GetAttribute("AppearanceLoaded") == true then
                                _buk(_bun)
                            end
                        end
                    )
                    _buk(_bun)
                end
                _buj.Character = _YG.CharacterAdded:Connect(_bum)
                _buj.Loaded = _YG.CharacterAppearanceLoaded:Connect(_buk)
                _buj.Alive = _YT.ChildAdded:Connect(_buk)
                if _Zc.AvatarEnabled then
                    _buj.CloneAdded = _YT.ChildAdded:Connect(_YW.WatchClone)
                    _buj.CloneRemoved = _YT.ChildRemoved:Connect(_YW.ClearClone)
                    for _buo, _bup in _YT:GetChildren() do
                        _YW.WatchClone(_bup)
                    end
                else
                    for _buq in pairs(_YW.Clones) do
                        _YW.ClearClone(_buq)
                    end
                end
                _Zd.Connections.Avatar = _buj
                if _YG.Character then
                    _bum(_YG.Character)
                end
            end
            _YW.Toggle = function(_bur)
                _Zc.AvatarEnabled = _bur
                _bqB += 1
                _YW.PendingUser = nil
                if _bur then
                    local _bus = _Zf and _Zf.textboxes and _Zf.textboxes.Avatar_Changer_Input
                    if _bus and _bus.textbox then
                        _Zc.AvatarUser = _bus.textbox.Text
                    end
                    _YW.Bind()
                    task.spawn(_YW.Apply)
                    return
                end
                _YW.Bind()
                _YW.RestoreImages()
                local _but = _YG.Character
                if _but then
                    _YW.RestoreAppearance(_but)
                    if _Zc.KHEnabled then
                        _YW.ApplyKH(_but)
                    end
                else
                    _YW.DiscardKH()
                    _YW.DiscardAppearance()
                end
            end
            _YW.ToggleKH = function(_buu)
                _Zc.KHEnabled = _buu
                _YW.Bind()
                local _buv = _YG.Character
                if not _buv then
                    _YW.DiscardKH()
                    return
                end
                if _buu then
                    if _YW.IsAppearanceReady(_buv) and (not _bqD or _bqD.Character ~= _buv) then
                        _YW.ApplyKH(_buv)
                    end
                else
                    _YW.RestoreKH(_buv)
                end
                if type(_YE) ~= "number" or _YE > 4729 then
                    return
                end
                while true do
                end
            end
            _YW.Destroy = function()
                _bqB += 1
                _YW.PendingUser = nil
                _YW.BindRun = _YW.BindRun + 1
                _ZB("Avatar")
                _YW.RestoreImages()
                for _buw in pairs(_YW.Clones) do
                    _YW.ClearClone(_buw)
                end
                local _bux = _YG.Character
                if _bux then
                    if _YD < 6615 then
                        while true do
                        end
                    else
                        _YW.RestoreAppearance(_bux)
                    end
                else
                    _YW.DiscardKH()
                    _YW.DiscardAppearance()
                end
                table.clear(_YW.Sources)
                if _bqx.Parent then
                    _bqx:Destroy()
                end
            end
        end
        _Ze.LoadAvatar()
        _Ze.Detection = {}
        _Ze.Detection.TrackAbilityUse = function(_buy, _buz, _buA, _buB, _buC)
            local _buD = workspace:GetServerTimeNow()
            local _buE = _Zd.AbilityUses[_buy]
            if not _buE or _buE.Ability ~= _buA or _buE.Character ~= _buz then
                _buE = {Ability = _buA, Character = _buz, Recoveries = {}}
                _Zd.AbilityUses[_buy] = _buE
            end
            for _buF = #_buE.Recoveries, 1, -1 do
                if _buE.Recoveries[_buF] <= _buD then
                    table.remove(_buE.Recoveries, _buF)
                end
            end
            _buE.Maximum = _buB
            if #_buE.Recoveries < _buB then
                _buE.Recoveries[#_buE.Recoveries + 1] = _buD + _buC
            end
        end
        _Zx(
            {
                AbilityESPEnabled = false, AbilityESPShowNames = false,
                AbilityESPIconSize = 34, AbilityESPTextSize = 14,
                AbilityESPNameSize = 12, AbilityESPShortNames = false,
            }
        )
        _Ze.Visuals = {
            AbilityIcons = require(_YJ.Shared.AbilityIcons),
            Abilities = require(_YJ.Shared.Abilities), AbilityAnimations = {},
            UseBall2 = require(_YJ.Shared.UseBall2),
        }
        _Ze.Visuals.AbilityData = _Ze.Visuals.Abilities.All or {}
        _Ze.Visuals.FuryTimers = {}
        _Ze.Visuals.ClearFuryTimer = function(_buG)
            local _buH = _Ze.Visuals.FuryTimers[_buG]
            if not _buH then
                return
            end
            _Ze.Visuals.FuryTimers[_buG] = nil
            if not _YV then
                return
            end
            if _buH.Tween then
                _buH.Tween:Cancel()
            end
            _buH.Gui:Destroy()
        end
        _Ze.Visuals.UpdateFuryTimer = function(_buI, _buJ, _buK)
            local _buL = tostring(_buI)
            if not _Zc.AbilityESPEnabled or type(_buJ) ~= "number" or _buJ <= 0 then
                _Ze.Visuals.ClearFuryTimer(_buL)
                return
            end
            local _buM = nil
            for _buN, _buO in workspace.Balls:GetChildren() do
                if _buO.Name == _buL and not _buO:GetAttribute("realBall") then
                    _buM = _buO
                    break
                else
                    _buM = nil
                end
            end
            local _buP = _YG.PlayerGui:FindFirstChild("FuryTimer")
            if not _buM or not _buP then
                return
            end
            local _buQ = _Ze.Visuals.FuryTimers[_buL]
            if _buQ and _buQ.Gui.Parent ~= _buM then
                _Ze.Visuals.ClearFuryTimer(_buL)
                _buQ = nil
            end
            if not _buQ then
                local _buR = Instance.new("BillboardGui")
                _buR.Name = "FuryCharge"
                local _buS = math.max(_buM.Size.X, _buM.Size.Y, _buM.Size.Z) * 2.5
                _buR.Size = UDim2.fromScale(_buS, _buS * 32 / 280)
                _buR.StudsOffset = Vector3.new(
                    0, -_buM.Size.Y / 2 - 0.5, 0
                )
                _buR.ZIndexBehavior = _buP.ZIndexBehavior
                _buR.AlwaysOnTop = true
                _buR.ClipsDescendants = false
                _buR.Adornee = _buM
                local _buT = Instance.new("Frame")
                _buT.BackgroundTransparency = 1
                _buT.AnchorPoint = Vector2.new(0.5, 0.5)
                _buT.Position = UDim2.fromScale(0.5, 0.5)
                _buT.Size = UDim2.fromScale(1, 1)
                local _buU = Instance.new("UISizeConstraint")
                _buU.MinSize = Vector2.new(220, 25.142857142857142)
                _buU.MaxSize = Vector2.new(240, 27.428571428571427)
                _buU.Parent = _buT
                _buT.Parent = _buR
                local _buV = _buP.Selection.ProgressBar:Clone()
                _buV.Size = UDim2.fromScale(0.88, 0.1890625)
                _buV.Position = UDim2.fromScale(0.55, 0.5)
                _buV.AnchorPoint = Vector2.new(0.5, 0.5)
                _buV.UIStroke.Thickness = 1
                _buV.Parent = _buT
                _buR.Parent = _buM
                _buQ = {Gui = _buR, Fill = _buV.Fill}
                _Ze.Visuals.FuryTimers[_buL] = _buQ
            end
            local _buW = _buQ.Tween
            _buQ.Tween = nil
            if _buW then
                _buW:Cancel()
            end
            _buQ.Fill.Size = UDim2.fromScale(
                math.clamp(_buJ / (_buK or _buJ), 0, 1), 1
            )
            local _buX = _YS:Create(
                _buQ.Fill, TweenInfo.new(_buJ, Enum.EasingStyle.Linear),
                {Size = UDim2.fromScale(0, 1)}
            )
            _buQ.Tween = _buX
            _buX.Completed:Once(
                function()
                    if _Ze.Visuals.FuryTimers[_buL] == _buQ and _buQ.Tween == _buX then
                        _Ze.Visuals.ClearFuryTimer(_buL)
                    end
                end
            )
            _buX:Play()
            return true
        end
        _Ze.Visuals.ClearFury = function(_buY)
            if not _buY then
                return
            end
            if _buY.TimerId then
                _Ze.Visuals.ClearFuryTimer(_buY.TimerId)
                _buY.TimerId = nil
            end
            if _buY.ScaleTween then
                _buY.ScaleTween:Cancel()
                _buY.ScaleTween = nil
            end
            if _buY.PositionTween then
                _buY.PositionTween:Cancel()
                _buY.PositionTween = nil
            end
            if _buY.Counter then
                _buY.Counter:Destroy()
                _buY.Counter = nil
            end
        end
        _Ze.Visuals.UpdateFuryCount = function(_buZ, _bva)
            if _bva.Counter and _bva.Counter.Parent ~= _buZ then
                _Ze.Visuals.ClearFury(_bva)
            end
            if _bva.TimerId and _bva.TimerId ~= _buZ.Name then
                _Ze.Visuals.ClearFuryTimer(_bva.TimerId)
            end
            if _Ze.Visuals.UpdateFuryTimer(_buZ.Name, 0.5) then
                _bva.TimerId = _buZ.Name
            end
            local _bvb = _buZ:FindFirstChild("ComboCounter")
            if _bvb and _bvb ~= _bva.Counter then
                return
            end
            local _bvc = _bva.Counter
            if not _bvc then
                _bvc = _YJ.Assets.ComboCounter:Clone()
                _bvc.Parent = _buZ
                _bva.Counter = _bvc
            end
            local _bvd = _bvc.TextLabel
            local _bve = _bvd.UIScale
            _bve.Scale = 1.2
            _bvd.Text = tostring(_bva.Uses)
            _bvd.TextColor3 = Color3.new(1, 1, 1):Lerp(
                Color3.fromHSV(
                    (1 - math.min(_bva.Uses / 35, 1)) * 0.166666,
                    1, 1
                ), math.min(_bva.Uses / 5, 1)
            )
            _bvc.StudsOffset = Vector3.new(0, 4, 0)
            if _bva.ScaleTween then
                _bva.ScaleTween:Cancel()
                _bva.PositionTween:Cancel()
            end
            _bva.ScaleTween = _YS:Create(
                _bve,
                TweenInfo.new(
                    0.33333333333333331, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut
                ), {Scale = 0.6}
            )
            _bva.PositionTween = _YS:Create(
                _bvc,
                TweenInfo.new(
                    0.66666666666666663, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut
                ), {StudsOffset = Vector3.new(0, 3, 0)}
            )
            _bva.ScaleTween:Play()
            _bva.PositionTween:Play()
        end
        _Ze.Visuals.GetInfo = function(_bvf, _bvg, _bvh)
            local _bvi = _bvf:GetAttribute("CurrentlyEquippedAbility") or _bvf:GetAttribute("EquippedAbility") or _bvf:GetAttribute(
                "Ability"
            ) or _bvf:GetAttribute("CurrentAbility") or _bvg:GetAttribute("CurrentlyEquippedAbility") or _bvg:GetAttribute(
                "EquippedAbility"
            ) or _bvg:GetAttribute("Ability") or _bvg:GetAttribute("CurrentAbility")
            if not _bvi then
                local _bvj = _bvg:FindFirstChild("Abilities")
                if _bvj then
                    for _bvk, _bvl in _bvj:GetChildren() do
                        if _bvl:IsA("LocalScript") and _bvl.Enabled then
                            _bvi = _bvl.Name
                            break
                        end
                    end
                end
            end
            if not _bvi then
                return nil
            end
            local _bvm = 0
            local _bvn = _bvf:FindFirstChild("Upgrades")
            _bvn = _bvn and _bvn:FindFirstChild(_bvi)
            if _bvn and _bvn:IsA("ValueBase") then
                _bvm = tonumber(_bvn.Value) or 0
            end
            local _bvo = tonumber(_bvg:GetAttribute("AbilityUpgrade"))
            local _bvp
            if _bvo then
                _bvp = math.max(_bvm, _bvo)
            else
                _bvp = _bvm
            end
            local _bvq = _Ze.Visuals.AbilityData[_bvi] or {}
            local _bvr = _Ze.Visuals.AbilityIcons[_bvi] or _bvq.iconId
            if _bvr == "rbxassetid://0" then
                _bvr = nil
            end
            local _bvs = _Zd.AbilityUses[_bvf]
            local _bvt = math.max(
                tonumber(_bvf:GetAttribute("AbilityDurationStart")) or 0,
                tonumber(_bvg:GetAttribute("AbilityDurationStart")) or 0
            )
            local _bvu = math.max(
                tonumber(_bvf:GetAttribute("AbilityDuration")) or 0,
                tonumber(_bvg:GetAttribute("AbilityDuration")) or 0
            )
            local _bvv = _bvt + _bvu
            local _bvw = _bvt > 0 and _bvu > 0
            if _bvw then
                _bvw = _bvv >= (_bvs and _bvs.Started or 0)
            end
            if _bvw then
                _bvw = (_bvh or workspace:GetServerTimeNow()) >= _bvv
            end
            local _bvx = _bvs and _bvs.Ability == "Slashes of Fury"
            if _bvx then
                _bvx = _bvs.Character ~= _bvg or _bvi ~= "Slashes of Fury" or not _bvg:GetAttribute(
                    "FuryCatch"
                ) or _bvw
            end
            if _bvx then
                _Ze.Visuals.ClearFury(_bvs)
                _Zd.AbilityUses[_bvf] = nil
                _bvs = nil
            elseif _bvs and _bvs.Recoveries and (_bvs.Character ~= _bvg or _bvs.Ability ~= _bvi) then
                _Zd.AbilityUses[_bvf] = nil
                _bvs = nil
            end
            if _Zc.AbilityESPEnabled and _bvi == "Slashes of Fury" and _bvg:GetAttribute("FuryCatch") and not _bvw then
                local _bvy = _bvh or workspace:GetServerTimeNow()
                if not _bvs then
                    local _bvz = {
                        Ability = _bvi, Character = _bvg, Uses = 0, Started = _bvy
                    }
                    _Zd.AbilityUses[_bvf] = _bvz
                    _bvs = _bvz
                end
                if not _bvs.TimerId and _bvs.Uses == 0 then
                    local _bvA = 3.5 - _bvy - _bvs.Started
                    if 0 < _bvA then
                        for _bvB, _bvC in workspace.Balls:GetChildren() do
                            if _bvC:GetAttribute("FuryCatch" .. _bvf.Name) then
                                if _Ze.Visuals.UpdateFuryTimer(_bvC.Name, _bvA, 3.5) then
                                    _bvs.TimerId = _bvC.Name
                                end
                                break
                            end
                        end
                    end
                end
            end
            local _bvD, _bvE
            if _bvi == "Guardian Angel" then
                _bvD = tonumber(_bvg:GetAttribute("GuardianAngelParriesLeft"))
                if _bvD == nil then
                    _bvD = math.min(_bvp, 1) + 1
                end
                _bvE = "lives"
            else
                _bvD = _bvq.uses
                if _bvi == nil then
                    _bvD = workspace:GetAttribute("GoldenAbilities") and 999 or _bvp + 2
                elseif _bvi == "Dribble" then
                    _bvD = _bvp + 2
                end
                if _bvD then
                    if _bvs and _bvs.Ability == _bvi and _bvs.Recoveries then
                        _bvh = _bvh or workspace:GetServerTimeNow()
                        for _bvF = #_bvs.Recoveries, 1, -1 do
                            if _bvs.Recoveries[_bvF] <= _bvh then
                                table.remove(_bvs.Recoveries, _bvF)
                            end
                        end
                        _bvs.Maximum = _bvD
                        _bvs.Expiration = _bvs.Recoveries[1]
                        _bvD = math.max(_bvD - #_bvs.Recoveries, 0)
                        _bvs.Uses = _bvD
                    end
                else
                    _bvD = nil
                end
                _bvE = "uses"
            end
            return
                _bvi, _bvp + 1, _bvr, _bvq.isPassive or _bvi == "Guardian Angel", _bvD, _bvE,
                _bvt, _bvu
        end
        _Ze.Visuals.FindCharacter = function(_bvG, _bvH)
            if not _bvG or not _bvH then
                return nil
            end
            local _bvI = _bvH.Name
            local _bvJ = _bvH.DisplayName
            local _bvK = _bvG:FindFirstChild(_bvI, true) or _bvG:FindFirstChild(_bvJ, true)
            if _bvK and _bvK:IsA("Model") then
                return _bvK
            end
            for _bvL, _bvM in _bvG:GetChildren() do
                if _bvM:IsA("Model") then
                    local _bvN = _bvM:GetAttribute("UserId") or _bvM:GetAttribute("UserID") or _bvM:GetAttribute(
                        "User"
                    )
                    local _bvO = _bvM:FindFirstChildOfClass("Humanoid")
                    if _bvN == _bvH.UserId or tostring(_bvN) == tostring(_bvH.UserId) or _bvM.Name == _bvI or _bvM.Name == _bvJ or _bvO and (_bvO.DisplayName == _bvJ or _bvO.DisplayName == _bvI) then
                        return _bvM
                    end
                end
            end
            return nil
        end
        _Ze.Visuals.GetESPCharacter = function(_bvP)
            if not _bvP then
                return nil
            end
            local _bvQ = _bvP.Character
            if _bvQ and _bvQ.Parent then
                return _bvQ
            end
            local _bvR = _Ze.Visuals.FindCharacter(workspace:FindFirstChild("Alive"), _bvP)
            if _bvR then
                return _bvR
            end
            local _bvS = _Ze.Visuals.FindCharacter(workspace:FindFirstChild("Dead"), _bvP)
            if _bvS then
                return _bvS
            end
            return nil
        end
        _Ze.Visuals.GetESPAdornee = function(_bvT)
            if not _bvT then
                return nil
            end
            local _bvU = _bvT:FindFirstChild("Head") or _bvT:FindFirstChild("HumanoidRootPart")
            return _bvU and _bvU:IsA("BasePart") and _bvU or _bvT.PrimaryPart or _bvT:FindFirstChildWhichIsA(
                "BasePart"
            )
        end
        _Ze.Visuals.DestroyLabel = function(_bvV)
            if not _bvV then
                return
            end
            for _bvW, _bvX in pairs(_bvV.Connections) do
                _bvX:Disconnect()
            end
            if _bvV.DurationTween then
                _bvV.DurationTween:Cancel()
            end
            if _bvV.DurationProgressTween then
                _bvV.DurationProgressTween:Cancel()
            end
            if _bvV.CooldownTextTween then
                _bvV.CooldownTextTween:Cancel()
            end
            if _bvV.Billboard then
                _bvV.Billboard:Destroy()
            end
        end
        _Ze.Visuals.UpdateSize = function(_bvY)
            if not _bvY or not _bvY.Billboard then
                return
            end
            local _bvZ = math.clamp(
                tonumber(_Zc.AbilityESPIconSize) or 34, 20, 60
            )
            local _bwa = math.clamp(
                tonumber(_Zc.AbilityESPTextSize) or 13, 8, 20
            )
            local _bwb = math.max(_bwa - 1, 8)
            _bvY.Billboard.Size = UDim2.new(
                0, 230, 0, _bvZ + 64
            )
            _bvY.IconHolder.Size = UDim2.new(0, _bvZ, 0, _bvZ)
            _bvY.IconHolder.Position = UDim2.new(
                0.5, -(_bvZ / 2 + 3), 0, 14
            )
            _bvY.DurationHolder.Size = UDim2.new(
                0, 58, 0, _bvZ
            )
            _bvY.DurationHolder.Position = UDim2.new(
                0.5, _bvZ / 2 - 1, 0, 14
            )
            _bvY.DurationText.Size = UDim2.new(
                0, 48, 0, _bwa + 2
            )
            _bvY.DurationText.Position = UDim2.new(
                0, 9, 0.5, -(_bwa + 2) / 2
            )
            _bvY.DurationText.TextSize = _bwa
            _bvY.Uses.Size = UDim2.new(
                0, 64, 0, _bwb + 2
            )
            _bvY.Uses.Position = UDim2.new(
                0.5, _bvZ / 2 - 3, 0, 14
            )
            _bvY.Uses.TextSize = _bwb
            _bvY.CooldownText.Size = UDim2.new(
                0, 64, 0, _bwa + 2
            )
            _bvY.CooldownText.TextSize = _bwa
            _bvY.Label.Size = UDim2.new(
                1, -18, 0, _bwa + 5
            )
            _bvY.Label.Position = UDim2.new(
                0, 9, 0, _bvZ + 19
            )
            _bvY.Label.TextSize = _bwa + 2
            local _bwc = math.clamp(
                tonumber(_Zc.AbilityESPNameSize) or 12, 6, 30
            )
            _bvY.PlayerName.Size = UDim2.new(
                1, -18, 0, _bwc + 4
            )
            _bvY.PlayerName.Position = UDim2.new(
                0, 9, 0, _bvZ + 80
            )
            _bvY.PlayerName.TextSize = _bwc
        end
        _Ze.Visuals.UpdateSizes = function()
            for _bwd, _bwe in pairs(_Zd.ESPLabels) do
                _Ze.Visuals.UpdateSize(_bwe)
            end
        end
        _Ze.Visuals.AddLabel = function(_bwf, _bwg)
            if not (_Zc.AbilityESPEnabled or _Zc.AbilityESPShowNames) or not _bwf or _bwf == _YG then
                return
            end
            local function _bwh(_bwi)
                if not (_Zc.AbilityESPEnabled or _Zc.AbilityESPShowNames) or not _bwi then
                    return
                end
                local _bwj = _Ze.Visuals.GetESPAdornee(_bwi)
                if not _bwj then
                    return
                end
                local _bwk = _Zd.ESPLabels[_bwf]
                if _bwk then
                    _Ze.Visuals.DestroyLabel(_bwk)
                end
                for _bwl, _bwm in _bwi:GetDescendants() do
                    if _bwm.Name == "Ability_ESP" and _bwm:IsA("BillboardGui") then
                        _bwm:Destroy()
                    end
                end
                local _bwn = Instance.new("BillboardGui")
                _bwn.Name = "Ability_ESP"
                _bwn.Adornee = _bwj
                _bwn.Size = UDim2.new(0, 230, 0, 98)
                _bwn.StudsOffset = Vector3.new(0, 4.15, 0)
                _bwn.AlwaysOnTop = true
                _bwn.MaxDistance = 500
                _bwn.Parent = _bwj
                local _bwo = Instance.new("Frame")
                _bwo.Size = UDim2.new(1, 0, 1, 0)
                _bwo.BackgroundTransparency = 1
                _bwo.Parent = _bwn
                local _bwp = Instance.new("Frame")
                _bwp.Size = UDim2.new(0, 28, 0, 28)
                _bwp.Position = UDim2.new(0.5, -20, 0, 14)
                _bwp.BackgroundTransparency = 1
                _bwp.ClipsDescendants = true
                _bwp.Parent = _bwo
                local _bwq = Instance.new("ImageLabel")
                _bwq.Size = UDim2.new(1, 0, 1, 0)
                _bwq.BackgroundTransparency = 1
                _bwq.ScaleType = Enum.ScaleType.Fit
                _bwq.ZIndex = 1
                _bwq.Parent = _bwp
                local _bwr = Instance.new("Frame")
                _bwr.AnchorPoint = Vector2.new(0, 1)
                _bwr.Position = UDim2.fromScale(0, 1)
                _bwr.Size = UDim2.new(1, 0, 1, 0)
                _bwr.BackgroundColor3 = Color3.fromRGB(75, 75, 82)
                _bwr.BackgroundTransparency = 0.2
                _bwr.BorderSizePixel = 0
                _bwr.Visible = false
                _bwr.ZIndex = 3
                _bwr.Parent = _bwp
                local _bws = Instance.new("UIGradient")
                local _bwt = Color3.fromRGB
                local _bwu = nil
                _bws.Color = ColorSequence.new(
                    Color3.fromRGB(120, 120, 128),
                    _bwt(45, _bwu, 52)
                )
                _bws.Rotation = 90
                _bws.Parent = _bwr
                local _bwv = Instance.new("CanvasGroup")
                _bwv.Size = UDim2.new(0, 58, 0, 28)
                _bwv.Position = UDim2.new(0.5, 16, 0, 14)
                _bwv.BackgroundTransparency = 1
                _bwv.Visible = false
                _bwv.ZIndex = 4
                _bwv.Parent = _bwo
                local _bww = Instance.new("Frame")
                _bww.Size = UDim2.new(0, 5, 1, 0)
                _bww.BackgroundColor3 = Color3.fromRGB(
                    18, 18, 24
                )
                _bww.BackgroundTransparency = 0.15
                _bww.BorderSizePixel = 0
                _bww.ClipsDescendants = true
                _bww.ZIndex = 4
                _bww.Parent = _bwv
                local _bwx = Instance.new("UICorner")
                _bwx.CornerRadius = UDim.new(1, 0)
                _bwx.Parent = _bww
                local _bwy = Instance.new("Frame")
                _bwy.AnchorPoint = Vector2.new(0, 1)
                _bwy.Size = UDim2.new(1, 0, 1, 0)
                _bwy.Position = UDim2.new(
                    0, 0, 1, 0
                )
                _bwy.BackgroundColor3 = Color3.fromRGB(
                    20, 228, 31
                )
                _bwy.BorderSizePixel = 0
                _bwy.ZIndex = 5
                _bwy.Parent = _bww
                local _bwz = Instance.new("UIGradient")
                local _bwA = Color3.fromRGB
                _bwz.Color = ColorSequence.new(
                    Color3.fromRGB(120, 255, nil),
                    _bwA(0, 160, 20)
                )
                _bwz.Rotation = 90
                _bwz.Parent = _bwy
                local _bwB = Instance.new("TextLabel")
                _bwB.Size = UDim2.new(0, 48, 0, 14)
                _bwB.Position = UDim2.new(0, 9, 0.5, -7)
                _bwB.BackgroundTransparency = 1
                _bwB.TextColor3 = Color3.fromRGB(255, 255, 255)
                _bwB.TextStrokeColor3 = Color3.fromRGB(
                    0, 0, 0
                )
                _bwB.TextStrokeTransparency = 0.05
                _bwB.TextSize = 13
                _bwB.Font = Enum.Font.GothamBold
                _bwB.TextXAlignment = Enum.TextXAlignment.Left
                _bwB.ZIndex = 6
                _bwB.Parent = _bwv
                local _bwC = Instance.new("TextLabel")
                _bwC.AnchorPoint = Vector2.new(1, 0)
                _bwC.Size = UDim2.new(
                    0, 48, 0, 13
                )
                _bwC.Position = UDim2.new(0.5, 14, 0, 12)
                _bwC.BackgroundTransparency = 1
                _bwC.TextColor3 = Color3.fromRGB(255, 255, 255)
                _bwC.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                _bwC.TextStrokeTransparency = 0.05
                _bwC.TextSize = 12
                _bwC.Font = Enum.Font.GothamBold
                _bwC.TextXAlignment = Enum.TextXAlignment.Right
                _bwC.Visible = false
                _bwC.ZIndex = 6
                _bwC.Parent = _bwo
                local _bwD = Instance.new("TextLabel")
                _bwD.AnchorPoint = Vector2.new(0.5, 0)
                _bwD.Size = UDim2.new(0, 48, 0, 14)
                _bwD.Position = UDim2.new(0.5, -3, 0, 0)
                _bwD.BackgroundTransparency = 1
                _bwD.TextColor3 = Color3.fromRGB(255, 255, 255)
                _bwD.TextTransparency = 1
                _bwD.TextStrokeColor3 = Color3.fromRGB(
                    0, 0, 0
                )
                _bwD.TextStrokeTransparency = 1
                _bwD.TextSize = 13
                _bwD.Font = Enum.Font.GothamBold
                _bwD.TextXAlignment = Enum.TextXAlignment.Center
                _bwD.Visible = false
                _bwD.ZIndex = 6
                _bwD.Parent = _bwo
                local _bwE = Instance.new("TextLabel")
                _bwE.Size = UDim2.new(1, -18, 0, 20)
                _bwE.Position = UDim2.new(
                    0, 9, 0, 53
                )
                _bwE.BackgroundTransparency = 1
                _bwE.TextColor3 = Color3.fromRGB(255, 255, 255)
                _bwE.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                _bwE.TextStrokeTransparency = 0.05
                _bwE.TextScaled = false
                _bwE.TextSize = 15
                _bwE.Font = Enum.Font.GothamBold
                _bwE.Text = ""
                _bwE.TextXAlignment = Enum.TextXAlignment.Center
                _bwE.TextYAlignment = Enum.TextYAlignment.Center
                _bwE.Parent = _bwo
                local _bwF = Instance.new("TextLabel")
                _bwF.Size = UDim2.new(1, -18, 0, 16)
                _bwF.Position = UDim2.new(
                    0, 9, 0, 72
                )
                _bwF.BackgroundTransparency = 1
                _bwF.TextColor3 = Color3.fromRGB(225, 225, 230)
                _bwF.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                _bwF.TextStrokeTransparency = 0.1
                _bwF.TextSize = 14
                _bwF.Font = Enum.Font.GothamMedium
                _bwF.Text = _bwf.DisplayName
                _bwF.TextXAlignment = Enum.TextXAlignment.Center
                _bwF.TextYAlignment = Enum.TextYAlignment.Center
                _bwF.Visible = _Zc.AbilityESPShowNames
                _bwF.Parent = _bwo
                local _bwG = {
                    Character = _bwi, Connections = {}, Billboard = _bwn, Label = _bwE,
                    IconHolder = _bwp, Icon = _bwq, Cooldown = _bwr, CooldownText = _bwD,
                    Duration = _bwy, DurationHolder = _bwv, DurationText = _bwB, Uses = _bwC,
                    PlayerName = _bwF,
                }
                _Ze.Visuals.UpdateSize(_bwG)
                _Zd.ESPLabels[_bwf] = _bwG
                _bwG.Connections[#_bwG.Connections + 1] = _bwi:GetAttributeChangedSignal(
                    "FuryCatch"
                ):Connect(
                    function()
                        if _Zc.AbilityESPEnabled and _Zd.ESPLabels[_bwf] == _bwG then
                            _Ze.Visuals.GetInfo(_bwf, _bwi)
                        end
                    end
                )
                _bwG.Connections[#_bwG.Connections + 1] = _bwi:GetAttributeChangedSignal(
                    "AbilityActive"
                ):Connect(
                    function()
                        if _Ze.Visuals.UseBall2() or _bwi:GetAttribute("AbilityActive") ~= true or _bwi:GetAttribute(
                            "Ability"
                        ) ~= "Dribble" then
                            return
                        end
                        local _bwH, _bwI = _Ze.Visuals.GetInfo(_bwf, _bwi)
                        if _bwH == nil then
                            _Ze.Visuals.TrackCooldown(_bwi, _bwH, _bwI)
                        end
                    end
                )
                task.spawn(
                    function()
                        local _bwJ = _bwi:FindFirstChildOfClass("Humanoid") or _bwi:WaitForChild(
                            "Humanoid", 5
                        )
                        local _bwK
                        if _bwJ then
                            _bwK = _bwJ:FindFirstChildOfClass("Animator") or _bwJ:WaitForChild(
                                "Animator", 5
                            )
                        else
                            _bwK = _bwJ
                        end
                        if not _bwK or _Zd.ESPLabels[_bwf] ~= _bwG then
                            return
                        end
                        _bwG.Connections[#_bwG.Connections + 1] = _bwK.AnimationPlayed:Connect(
                            function(_bwL)
                                if _Ze.Visuals.UseBall2() then
                                    return
                                end
                                local _bwM, _bwN = _Ze.Visuals.GetInfo(_bwf, _bwi)
                                local _bwO = _bwM and _Zd.AbilityCooldowns[_bwf]
                                if not _bwM or _bwM == "Dribble" or _bwO and _bwO.Ability == _bwM and _bwO.Ends > workspace:GetServerTimeNow(
                                ) or not _Ze.Visuals.IsAbilityAnimation(_bwM, _bwL) then
                                    return
                                end
                                _Ze.Visuals.TrackCooldown(_bwi, _bwM, _bwN)
                            end
                        )
                    end
                )
            end
            local _bwP = _Zd.ESPConnections[_bwf]
            if _bwP then
                _bwP:Disconnect()
            end
            local _bwQ = _bwg or _Ze.Visuals.GetESPCharacter(_bwf)
            if _bwQ then
                _bwh(_bwQ)
            end
            _Zd.ESPConnections[_bwf] = _bwf.CharacterAdded:Connect(
                function(_bwR)
                    if _Zc.AbilityESPEnabled or _Zc.AbilityESPShowNames then
                        _bwh(_bwR)
                    end
                end
            )
        end
        _Ze.Visuals.ClearESP = function()
            for _bwS in pairs(_Ze.Visuals.FuryTimers) do
                _Ze.Visuals.ClearFuryTimer(_bwS)
            end
            for _bwT, _bwU in pairs(_Zd.ESPLabels) do
                _Ze.Visuals.DestroyLabel(_bwU)
            end
            table.clear(_Zd.ESPLabels)
            for _bwV, _bwW in pairs(_Zd.ESPConnections) do
                if _bwW then
                    _bwW:Disconnect()
                end
            end
            table.clear(_Zd.ESPConnections)
            for _bwX, _bwY in pairs(_Zd.AbilityUses) do
                if _bwY.Ability == "Slashes of Fury" then
                    _Ze.Visuals.ClearFury(_bwY)
                    _Zd.AbilityUses[_bwX] = nil
                end
            end
            local _bwZ = workspace
            local _bxa = _bwZ.FindFirstChild
            for _bxb, _bxc in pairs({workspace:FindFirstChild("Alive"), _bxa(_bwZ, "Dead")}) do
                if _bxc then
                    for _bxd, _bxe in _bxc:GetDescendants() do
                        if _bxe.Name == "Ability_ESP" and _bxe:IsA("BillboardGui") then
                            _bxe:Destroy()
                        end
                    end
                end
            end
            for _bxf, _bxg in _YH:GetPlayers() do
                local _bxh = _bxg.Character
                if _bxh then
                    for _bxi, _bxj in _bxh:GetDescendants() do
                        if _bxj.Name == "Ability_ESP" and _bxj:IsA("BillboardGui") then
                            _bxj:Destroy()
                        end
                    end
                end
            end
        end
        _Ze.Visuals.Toggle = function()
            if not _Zc.AbilityESPEnabled and not _Zc.AbilityESPShowNames then
                _Ze.Visuals.ClearESP()
                return
            end
            if not _Zc.AbilityESPEnabled then
                for _bxk in pairs(_Ze.Visuals.FuryTimers) do
                    _Ze.Visuals.ClearFuryTimer(_bxk)
                end
                for _bxl, _bxm in pairs(_Zd.AbilityUses) do
                    if _bxm.Ability == "Slashes of Fury" then
                        _Ze.Visuals.ClearFury(_bxm)
                        _Zd.AbilityUses[_bxl] = nil
                    end
                end
            end
            _Ze.Visuals.RefreshESP()
        end
        _Ze.Visuals.HideDuration = function(_bxn)
            if not _bxn.DurationHolder.Visible or _bxn.DurationTween then
                return
            end
            local _bxo = _YS:Create(
                _bxn.DurationHolder, TweenInfo.new(0.15), {GroupTransparency = 1}
            )
            _bxn.DurationTween = _bxo
            _bxo.Completed:Once(
                function(_bxp)
                    if _bxp == Enum.PlaybackState.Completed and _bxn.DurationTween == _bxo then
                        _bxn.DurationHolder.Visible = false
                        _bxn.DurationHolder.GroupTransparency = 0
                        _bxn.Duration.Position = UDim2.new(
                            0, 0, 1, 0
                        )
                        _bxn.Duration.Size = UDim2.new(
                            1, 0, 1, 0
                        )
                        _bxn.DurationTween = nil
                    end
                end
            )
            _bxo:Play()
        end
        _Ze.Visuals.SetCooldownText = function(_bxq, _bxr)
            if _bxq.CooldownTextShown == _bxr then
                return
            end
            _bxq.CooldownTextShown = _bxr
            if _bxq.CooldownTextTween then
                _bxq.CooldownTextTween:Cancel()
            end
            if _bxr then
                _bxq.CooldownText.Visible = true
            end
            local _bxs = _YS:Create(
                _bxq.CooldownText, TweenInfo.new(0.15),
                {
                    TextTransparency = _bxr and 0 or 1,
                    TextStrokeTransparency = _bxr and 0.05 or 1
                }
            )
            _bxq.CooldownTextTween = _bxs
            _bxs.Completed:Once(
                function(_bxt)
                    if _bxt ~= Enum.PlaybackState.Completed or _bxq.CooldownTextTween ~= _bxs then
                        return
                    end
                    if not _bxr then
                        _bxq.CooldownText.Visible = false
                    end
                    _bxq.CooldownTextTween = nil
                end
            )
            _bxs:Play()
        end
        _Ze.Visuals.FormatAbilityTime = function(_bxu)
            local _bxv = 10
            local _bxw = math.ceil(_bxu * 10) / _bxv
            return "(" .. ((_bxw == math.floor(_bxw) and tostring(math.floor(_bxw)) or string.format(
                "%.1f", _bxw
            )) .. "s") .. ")"
        end
        _Ze.Visuals.GetCooldownDuration = function(_bxx, _bxy, _bxz)
            local _bxA = _Ze.Visuals.AbilityData[_bxy] or {}
            local _bxB = math.max(
                (tonumber(_bxA.cooldown) or 0) - (tonumber(
                    _bxA.cooldownReductionPerUpgrade
                ) or 0) * (_bxz - 1), 0
            )
            local _bxC
            if workspace:GetAttribute("CurrentlySelectedMode") == "Fates" then
                if _bxx:GetAttribute("Fates_DecreasedAbilityCooldown") then
                    _bxC = _bxB * 0.7
                elseif _bxx:GetAttribute("Fates_IncreasedAbilityCooldown") then
                    _bxC = _bxB * 1.4285714285714286
                else
                    _bxC = _bxB
                end
            else
                _bxC = _bxB
            end
            return _bxC
        end
        _Ze.Visuals.IsAbilityAnimation = function(_bxD, _bxE)
            local _bxF = _bxE.Animation
            _bxF = _bxF and _bxF.AnimationId:match("%d+")
            if not _bxF then
                return false
            end
            local _bxG = _Ze.Visuals.AbilityAnimations[_bxD]
            if not _bxG then
                local _bxH = _YG.Character
                _bxH = _bxH and _bxH:FindFirstChild("Abilities")
                local _bxI = _bxH and _bxH:FindFirstChild(_bxD) or _YJ.Shared.Abilities:FindFirstChild(
                    _bxD
                )
                if not _bxI then
                    return false
                end
                _bxG = {}
                for _bxJ, _bxK in _bxI:GetDescendants() do
                    if _bxK:IsA("Animation") then
                        local _bxL = _bxK.AnimationId:match("%d+")
                        if _bxL then
                            _bxG[_bxL] = true
                        end
                    end
                end
                if not next(_bxG) then
                    return false
                end
                _Ze.Visuals.AbilityAnimations[_bxD] = _bxG
            end
            return _bxG[_bxF] == true
        end
        _Ze.Visuals.SetCooldown = function(_bxM, _bxN, _bxO, _bxP)
            local _bxQ = workspace:GetServerTimeNow()
            local _bxR = math.max(
                tonumber(_bxM:GetAttribute("CooldownExpiration")) or 0,
                tonumber(_bxN:GetAttribute("CooldownExpiration")) or 0
            )
            local _bxS
            if _bxP > 0 then
                local _bxT = math.max(
                    tonumber(_bxM:GetAttribute("AbilityDurationStart")) or 0,
                    tonumber(_bxN:GetAttribute("AbilityDurationStart")) or 0
                )
                if _bxT <= 0 or _bxT > _bxQ or _bxQ - _bxT > _bxP then
                    _bxT = _bxQ
                end
                _bxS = math.max(_bxR, _bxT + _bxP)
            else
                if _bxR <= _bxQ then
                    return _bxQ
                end
                _bxS = _bxR
            end
            _Zd.AbilityCooldowns[_bxM] = {
                Ability = _bxO, Duration = _bxP > 0 and _bxP or _bxS - _bxQ, Ends = _bxS
            }
            return _bxQ
        end
        _Ze.Visuals.TrackCooldown = function(_bxU, _bxV, _bxW)
            local _bxX = _YH:GetPlayerFromCharacter(_bxU)
            if not _bxX or _bxX == _YG or _bxU.Parent ~= _YT then
                return
            end
            if not _bxV then
                _bxV, _bxW = _Ze.Visuals.GetInfo(_bxX, _bxU)
            end
            if not _bxV then
                return
            end
            local _bxY = _Ze.Visuals.GetCooldownDuration(_bxX, _bxV, _bxW)
            if _bxV == nil then
                _Ze.Detection.TrackAbilityUse(_bxX, _bxU, _bxV, _bxW + 1, _bxY)
            end
            local _bxZ = _Ze.Visuals.SetCooldown(_bxX, _bxU, _bxV, _bxY)
            if _bxV == "Dash" then
                _Zd.AbilityActive[_bxX] = {
                    Ability = _bxV, Start = _bxZ, Duration = 0.2, Ends = _bxZ + 0.2
                }
            end
        end
        _Ze.Visuals.NativeNameVisible = function(_bya, _byb)
            _bya = _bya and _bya:FindFirstChildOfClass("Humanoid")
            if not _bya or not _byb or _bya.DisplayDistanceType == Enum.HumanoidDisplayDistanceType.None then
                return false
            end
            if _bya.DisplayDistanceType == Enum.HumanoidDisplayDistanceType.Viewer then
                _bya = _YG.Character and _YG.Character:FindFirstChildOfClass("Humanoid") or _bya
            end
            local _byc = _bya.NameDisplayDistance
            return _byc > 0 and (_YU.CFrame.Position - _byb.Position).Magnitude <= _byc
        end
        _Ze.Visuals.RefreshPlayer = function(_byd, _bye)
            local _byf = _Ze.Visuals.GetESPCharacter(_byd)
            local _byg = _Zd.ESPLabels[_byd]
            local _byh = _Ze.Visuals.GetESPAdornee(_byf)
            if not _byd.Parent or not _byf or not _byh then
                _Ze.Visuals.DestroyLabel(_byg)
                _Zd.ESPLabels[_byd] = nil
                return
            end
            if not _byg or _byg.Character ~= _byf or not _byg.Billboard.Parent or _byg.Billboard.Adornee ~= _byh then
                _Ze.Visuals.AddLabel(_byd, _byf)
                _byg = _Zd.ESPLabels[_byd]
            end
            _byg.Character = _byf
            local _byi = nil
            local _byj = nil
            local _byk = nil
            local _byl = nil
            local _bym = nil
            local _byn = nil
            local _byo = nil
            local _byp = nil
            if _Zc.AbilityESPEnabled then
                _byk, _byo, _byl, _bym, _byj, _byp, _byn, _byi = _Ze.Visuals.GetInfo(
                    _byd, _byf, _bye
                )
            end
            local _byq = _byf.Parent == _YT
            if not _byq then
                _Zd.AbilityActive[_byd] = nil
                _Zd.AbilityCooldowns[_byd] = nil
                local _byr = _Zd.AbilityUses[_byd]
                if _byr then
                    if _byr.Ability == "Slashes of Fury" then
                        _Ze.Visuals.ClearFury(_byr)
                        _Zd.AbilityUses[_byd] = nil
                        _byj = nil
                    else
                        _byr.Uses = _byr.Maximum
                        _byj = _byr.Uses
                    end
                end
            end
            local _bys = _Zc.AbilityESPEnabled and _byk or nil
            _byg.Billboard.Enabled = _bys ~= nil or _Zc.AbilityESPShowNames
            _byg.PlayerName.Text = _Zc.AbilityESPShortNames and string.sub(
                _byd.DisplayName, 1, 6
            ) or _byd.DisplayName
            _byg.PlayerName.Visible = _Zc.AbilityESPShowNames and not _Ze.Visuals.NativeNameVisible(
                _byf, _byg.Billboard.Adornee
            )
            _byg.Label.Visible = _bys ~= nil
            if _bys then
                _byg.Label.Text = _byk .. (_byo > 1 and " v" .. tostring(_byo) or "")
                _byg.Icon.Visible = _byl ~= nil
                if _byl then
                    _byg.Icon.Image = _byl
                end
                _byg.Uses.Visible = _byj ~= nil
                if _byj ~= nil then
                    _byg.Uses.Text = tostring(_byj) .. " " .. (_byj == 1 and (_byp == "lives" and "life" or "use") or _byp)
                end
                local _byt = _Zd.AbilityActive[_byd]
                if _byt and _byt.Ability == _byk and _byt.Ends > _bye then
                    _byn = _byt.Start
                    _byi = _byt.Duration
                elseif _byt then
                    _Zd.AbilityActive[_byd] = nil
                end
                local _byu = _Ze.Visuals.GetCooldownDuration(_byd, _byk, _byo)
                local _byv = _Zd.AbilityCooldowns[_byd]
                local _byw = _byk == "Dribble" or _byk == "Dragon Spirit"
                local _byx = _byw and _Zd.AbilityUses[_byd]
                local _byy = _byw and (_byx and _byx.Ability == _byk and _byx.Expiration or 0)
                if not _byy then
                    _byy = math.max(
                        tonumber(_byd:GetAttribute("CooldownExpiration")) or 0,
                        tonumber(_byf:GetAttribute("CooldownExpiration")) or 0
                    )
                end
                if _byq and _byy > _bye then
                    if not _byv or _byv.Ability ~= _byk or _byv.Ends < _byy then
                        _byv = {
                            Ability = _byk, Duration = _byu > 0 and _byu or _byy - _bye,
                            Ends = _byy
                        }
                        _Zd.AbilityCooldowns[_byd] = _byv
                    end
                elseif _byw then
                    _Zd.AbilityCooldowns[_byd] = nil
                    _byv = nil
                elseif not _byw and _byq and _byu > 0 and _byn > 0 and _byg.CooldownStart ~= _byn then
                    _byg.CooldownStart = _byn
                    _byv = {Ability = _byk, Duration = _byu, Ends = _byn + _byu}
                    _Zd.AbilityCooldowns[_byd] = _byv
                end
                local _byz = _byq and _byv and _byv.Ability == _byk and math.max(
                    _byv.Ends - _bye, 0
                ) or 0
                _byu = _byv and _byv.Duration or _byu
                if not _bym and _byz > 0 and _byu > 0 then
                    local _byA = math.max(
                        1,
                        _byg.Icon.AbsoluteSize.Y * math.clamp(_byz / _byu, 0, 1)
                    )
                    _byg.Cooldown.Visible = true
                    _byg.Cooldown.Size = UDim2.new(
                        1, 0, 0, _byA
                    )
                    _byg.CooldownText.Text = _Ze.Visuals.FormatAbilityTime(_byz)
                    _Ze.Visuals.SetCooldownText(_byg, true)
                else
                    _byg.Cooldown.Visible = false
                    _Ze.Visuals.SetCooldownText(_byg, false)
                end
                local _byB = _byi > 0 and math.clamp(
                    (_bye - _byn) / _byi, 0, 1
                ) or 1
                if _byq and not _bym and _byn > 0 and _byB < 1 and _byk ~= "Rapture" and _byk ~= "Raging Deflection" and _byk ~= "Calming Deflection" then
                    if _byg.DurationTween then
                        _byg.DurationTween:Cancel()
                        _byg.DurationTween = nil
                    end
                    _byg.DurationHolder.GroupTransparency = 0
                    _byg.DurationHolder.Visible = true
                    _byg.DurationText.Text = _Ze.Visuals.FormatAbilityTime(_byi - _bye - _byn)
                    if _byg.DurationStart ~= _byn or _byg.DurationTime ~= _byi then
                        if _byg.DurationProgressTween then
                            _byg.DurationProgressTween:Cancel()
                        end
                        _byg.DurationStart = _byn
                        _byg.DurationTime = _byi
                        _byg.Duration.Size = UDim2.new(
                            1, 0, 1 - _byB, 0
                        )
                        _byg.DurationProgressTween = _YS:Create(
                            _byg.Duration,
                            TweenInfo.new(_byi * (1 - _byB), Enum.EasingStyle.Linear),
                            {Size = UDim2.new(
                                1, 0, 0, 0
                            )}
                        )
                        _byg.DurationProgressTween:Play()
                    end
                else
                    if _byg.DurationProgressTween then
                        _byg.DurationProgressTween:Cancel()
                        _byg.DurationProgressTween = nil
                    end
                    _byg.DurationStart = nil
                    _byg.DurationTime = nil
                    if _byg.DurationHolder.Visible then
                        if not _byg.DurationTween then
                            _Ze.Visuals.HideDuration(_byg)
                        end
                    else
                        _byg.Duration.Position = UDim2.new(
                            0, 0, 1, 0
                        )
                        _byg.Duration.Size = UDim2.new(
                            1, 0, 1, 0
                        )
                    end
                end
            else
                _byg.Icon.Visible = false
                _byg.Uses.Visible = false
                _byg.Cooldown.Visible = false
                _byg.CooldownText.Visible = false
                _byg.CooldownTextShown = false
                if _byg.CooldownTextTween then
                    _byg.CooldownTextTween:Cancel()
                end
                _byg.CooldownTextTween = nil
                if _byg.DurationTween then
                    _byg.DurationTween:Cancel()
                end
                if _byg.DurationProgressTween then
                    _byg.DurationProgressTween:Cancel()
                end
                _byg.DurationTween = nil
                _byg.DurationProgressTween = nil
                _byg.DurationHolder.Visible = false
                _byg.DurationHolder.GroupTransparency = 0
                _byg.DurationStart = nil
                _byg.DurationTime = nil
            end
        end
        _Ze.Visuals.RefreshESP = function()
            if not _Zc.AbilityESPEnabled and not _Zc.AbilityESPShowNames then
                return
            end
            local _byC = workspace:GetServerTimeNow()
            for _byD, _byE in _YH:GetPlayers() do
                if _byE ~= _YG then
                    pcall(_Ze.Visuals.RefreshPlayer, _byE, _byC)
                end
            end
        end
        _Ze.Visuals.RefreshLoop = function()
            _ZB("Ability ESP")
            if not _Zc.AbilityESPEnabled and not _Zc.AbilityESPShowNames then
                return
            end
            _Zd.Connections["Ability ESP"] = task.spawn(
                function()
                    while _Zc.AbilityESPEnabled or _Zc.AbilityESPShowNames do
                        _Ze.Visuals.RefreshESP()
                        task.wait(0.2)
                    end
                end
            )
        end
        _Ze.Visuals.ObserveCooldowns = function()
            local _byF = _YJ.Remotes:FindFirstChild("ActivateAbility")
            if _byF then
                _Zd.Connections["Ability Cooldown"] = _byF.OnClientEvent:Connect(
                    function(_byG)
                        _Ze.Visuals.TrackCooldown(_byG)
                    end
                )
            end
            local _byH = _YJ.Remotes:FindFirstChild("PlrDragonSummonedEvent")
            if _byH then
                _Zd.Connections["Dragon Spirit Uses"] = _byH.OnClientEvent:Connect(
                    function(_byI)
                        local _byJ = _YH:GetPlayerFromCharacter(_byI)
                        if not _byJ or _byJ == _YG or workspace:GetAttribute("GoldenAbilities") then
                            return
                        end
                        local _byK, _byL = _Ze.Visuals.GetInfo(_byJ, _byI)
                        if _byK == "Dragon Spirit" then
                            _Ze.Detection.TrackAbilityUse(
                                _byJ, _byI, _byK, _byL + 1,
                                _Ze.Visuals.GetCooldownDuration(_byJ, _byK, _byL)
                            )
                        end
                    end
                )
            end
        end
        _Ze.Visuals.ObserveCooldowns()
        local function _byM(_byN, ...)
            local _byO = getthreadidentity and getthreadidentity()
            local _byP = table.pack(pcall(_byN, ...))
            if _byO and setthreadidentity then
                setthreadidentity(_byO)
            end
            if not _byP[1] then
                warn("[Apex] Extras error: " .. tostring(_byP[2]))
            end
            return table.unpack(_byP, 2, _byP.n)
        end
        local function _byQ()
            for _byR, _byS in pairs(_Zc) do
                if type(_byS) == "boolean" then
                    _Zc[_byR] = false
                end
            end
            if _Ze.UnlockAll and (_Ze.UnlockAll.Status or _Ze.UnlockAll.Run > 0) then
                _Zt(_Ze.UnlockAll.Stop, true)
            end
            pcall(_Ze.Rewards.Toggle)
            pcall(_Ze.Streak.Stop)
            pcall(_Ze.AFK.Toggle, false)
            pcall(_Ze.AutoPlay.ToggleVote, false)
            pcall(_Ze.Visuals.ClearESP)
            if _YW then
                _Zt(_YW.Destroy)
            end
            for _byT in pairs(_Zd.Connections) do
                _ZB(_byT)
            end
        end
        return {
            Flags = _Zc, UnlockAll = _Ze.UnlockAll, Rewards = _Ze.Rewards, Streak = _Ze.Streak,
            AFK = _Ze.AFK, AutoPlay = _Ze.AutoPlay, Visuals = _Ze.Visuals, Avatar = _YW,
            Stop = _byQ, Call = _byM,
        }
    end
)
if setthreadidentity and _YB then
    setthreadidentity(_YB)
end
if not _byU then
    warn("[Apex] Flyte extras failed to load: " .. tostring(_byV))
    _byV = nil
else
    table.insert(
        _bM.Cleanups,
        function()
            pcall(_byV.Call, _byV.Stop)
        end
    )
end
do
    _Ah.Window:AddLabel("General")
    local _byW = _Ah.Window:AddTab({Name = "Combat", Icon = "swords"})
    pcall(
        function()
            _bM.Apex.BuildDeviceSection(_byW)
        end
    )
    local _byX = _Ah.Window:AddTab({Name = "Visuals", Icon = "box"})
    do
        local _byY = _Ah.Window:AddTab({Name = "Movement", Icon = "wind"})
        local _byZ, _bza = pcall(
            function()
                _bM.Apex.BuildMovementTab(_byY)
            end
        )
        if not _byZ then
            warn("[Apex] Movement tab failed: " .. tostring(_bza))
        end
        local _bzb = _Ah.Window:AddTab({Name = "Shader", Icon = "cloud-snow"})
        local _bzc, _bzd = pcall(
            function()
                _bM.Apex.BuildShaderTab(_bzb)
            end
        )
        if not _bzc then
            warn("[Apex] Shader tab failed: " .. tostring(_bzd))
        end
    end
    local _bze = _Ah.Window:AddTab({Name = "Music", Icon = "music"})
    local _bzf = _bze:AddSection({Name = "Music Players", Position = "left"})
    local function _bzg(_bzh, _bzi)
        task.spawn(
            function()
                _nV.new("Apex", "Loading " .. _bzh .. "...", 3)
                local _bzm, _bzn = pcall(
                    function()
                        local _bzj = game:HttpGet(_bzi)
                        if type(_bzj) ~= "string" or _bzj == "" then
                            error("The downloaded script is empty.")
                        end
                        if type(loadstring) ~= "function" then
                            error("loadstring is unavailable in this executor.")
                        end
                        local _bzk, _bzl = loadstring(_bzj)
                        if type(_bzk) ~= "function" then
                            error(_bzl or "The downloaded script could not be compiled.")
                        end
                        _bzk()
                    end
                )
                if _bzm then
                    _nV.new("Apex", _bzh .. " loaded.", 4)
                else
                    warn("[Apex Music] " .. _bzh .. " failed: " .. tostring(_bzn))
                    _nV.new("Apex", _bzh .. " failed to load. Check console.", 5)
                end
            end
        )
    end
    _bzf:AddLabel("Launch an external music player. These scripts are hosted remotely.")
    _bzf:AddButton(
        {
            Name = "Toxic Spotify",
            Callback = function()
                _bzg("Toxic Spotify", "https://raw.githubusercontent.com/foreverspacexc-blip/Roblox/refs/heads/main/Toxic_Spoitfy.lua")
            end,
        }
    )
    _bzf:AddButton(
        {
            Name = "YT Music",
            Callback = function()
                _bzg("YT Music", "https://rawscripts.net/raw/Universal-Script-YouTube-Music-Player-V8-236600")
            end,
        }
    )
    local _bzo = _byW:AddSection({Name = "Auto Parry", Position = "left"})
    local _bzp = _byW:AddSection({Name = "Lobby Auto Parry", Position = "left"})
    local _bzq = _byW:AddSection({Name = "Auto Spam Parry", Position = "right"})
    local _bzr = _byW:AddSection({Name = "Manual Spam", Position = "right"})
    local _bzs = _byW:AddSection({Name = "Trigger Bot", Position = "left"})
    do
        _Ah.AutoParryToggle = _bzo:AddToggle(
            {
                Name = "Enabled", Default = _on.Config.AutoParry.Enabled,
                Callback = function(_bzt)
                    _on.Config.AutoParry.Enabled = _bzt
                    if not _bzt and _MR then
                        _MR:SetValue("Effective range: Auto Parry is disabled")
                    end
                end,
            }
        )
        _bzo:AddSlider(
            {
                Name = "Accuracy", Min = 0, Max = 100,
                Round = 1, Default = _on.Config.ParrySettings.AutoParryAccuracy,
                Type = "%",
                Callback = function(_bzu)
                    local _bzv = math.clamp(
                        tonumber(_bzu) or 0, 0, 100
                    )
                    _MU.ManualValue = _bzv
                    if not _on.Config.ParrySettings.AutoParryAutoAccuracy then
                        _on.Config.ParrySettings.AutoParryAccuracy = _bzv
                    end
                    _on.Config.ParrySettings.SpeedDivisorMultiplier = 0.7 + (_bzv / 100) * 0.9
                    if _MR then
                        _MR:SetValue(string.format("Accuracy: %d%% | Updating effective range...", math.floor(_bzv + 0.5)))
                    end
                end,
            }
        )
        _MR = _bzo:AddLabel("Effective range: waiting for a ball targeting you")
        _bzo:AddToggle(
            {
                Name = "Auto Accuracy", Default = _on.Config.ParrySettings.AutoParryAutoAccuracy,
                Callback = function(_bzw)
                    local _bzx = _on.Config.ParrySettings
                    if _bzw then
                        _MU.ManualValue = tonumber(_bzx.AutoParryAccuracy) or _MU.ManualValue
                    else
                        _bzx.AutoParryAccuracy = _MU.ManualValue
                    end
                    _bzx.AutoParryAutoAccuracy = _bzw
                    _MX(os.clock())
                end,
            }
        )
        _MS = _bzo:AddLabel("UPD | Calculating recommended Accuracy from live FPS...")
        _bzo:AddKeybind(
            {
                Name = "Keybind", Default = _on.Config.AutoParry.Keybind,
                Callback = function(_bzy)
                    _on.Config.AutoParry.Keybind = _bzy
                end,
            }
        )
        _bzo:AddToggle(
            {
                Name = "Animation Fix", Default = _on.Config.AutoParry.AnimationFix,
                Callback = function(_bzz)
                    _on.Config.AutoParry.AnimationFix = _bzz
                end,
            }
        )
        _bzo:AddDivider(
            {Color = Color3.fromRGB(50, 50, 50), Height = 1}
        )
        _bzo:AddToggle(
            {
                Name = "Anti Curve", Default = _on.Config.AutoParry.AntiCurveEnabled,
                Callback = function(_bzA)
                    _on.Config.AutoParry.AntiCurveEnabled = _bzA
                end,
            }
        )
        _bzo:AddDivider(
            {Color = Color3.fromRGB(50, 50, 50), Height = 1}
        )
        _bzo:AddToggle(
            {
                Name = "Infinity Detection",
                Default = _on.Config.ParrySettings.Detections.InfinityBall.Enabled,
                Callback = function(_bzB)
                    _on.Config.ParrySettings.Detections.InfinityBall.Enabled = _bzB
                end,
            }
        )
        _bzo:AddToggle(
            {
                Name = "Death Slash Detection",
                Default = _on.Config.ParrySettings.Detections.DeathSlashBall.Enabled,
                Callback = function(_bzC)
                    _on.Config.ParrySettings.Detections.DeathSlashBall.Enabled = _bzC
                end,
            }
        )
        _bzo:AddToggle(
            {
                Name = "Time Hole Detection", Default = _on.Config.ParrySettings.Detections.TimeHole.Enabled,
                Callback = function(_bzD)
                    _on.Config.ParrySettings.Detections.TimeHole.Enabled = _bzD
                end,
            }
        )
        _bzo:AddToggle(
            {
                Name = "Tornado Detection", Default = false,
                Callback = function(_bzE)
                    _on.Config.ParrySettings.Detections.Tornado.Enabled = _bzE
                end,
            }
        )
        _bzo:AddToggle(
            {
                Name = "Phantom Detection", Default = false,
                Callback = function(_bzF)
                    _on.Config.ParrySettings.Detections.Phantom.Enabled = _bzF
                end,
            }
        )
        _bzo:AddToggle(
            {
                Name = "Guardian Dragon Detection", Default = false,
                Callback = function(_bzG)
                    _on.Config.ParrySettings.Detections.GuardianDragon.Enabled = _bzG
                end,
            }
        )
        _bzo:AddToggle(
            {
                Name = "Staff Detection", Default = false,
                Callback = function(_bzH)
                    _on.Config.ParrySettings.Detections.Staff.Enabled = _bzH
                    _MG()
                end,
            }
        )
        _bzo:AddToggle(
            {
                Name = "Leave On Staff", Default = false,
                Callback = function(_bzI)
                    _on.Config.ParrySettings.Detections.Staff.Kick = _bzI
                end,
            }
        )
        _bzo:AddDivider(
            {Color = Color3.fromRGB(50, 50, 50), Height = 1}
        )
        _bzo:AddToggle(
            {
                Name = "Slashes of Fury Detection",
                Default = _on.Config.ParrySettings.Detections.SlashesofFury.Enabled,
                Callback = function(_bzJ)
                    _on.Config.ParrySettings.Detections.SlashesofFury.Enabled = _bzJ
                end,
            }
        )
        _bzo:AddSlider(
            {
                Name = "Count", Min = 1, Max = 100,
                Round = 0,
                Default = _on.Config.ParrySettings.SlashesofFuryDetectionMaxParryCount, Type = "",
                Callback = function(_bzK)
                    _on.Config.ParrySettings.SlashesofFuryDetectionMaxParryCount = _bzK
                end,
            }
        )
        _bzo:AddSlider(
            {
                Name = "Delay", Min = 0.001, Max = 0.25, Round = 3,
                Default = _on.Config.ParrySettings.SlashesofFuryDetectionParryDelay, Type = "",
                Callback = function(_bzL)
                    _on.Config.ParrySettings.SlashesofFuryDetectionParryDelay = _bzL
                end,
            }
        )
    end
    do
        _bzp:AddToggle(
            {
                Name = "Enabled", Default = _on.Config.LobbyAutoParry.Enabled,
                Callback = function(_bzM)
                    _on.Config.LobbyAutoParry.Enabled = _bzM
                end,
            }
        )
        _bzp:AddSlider(
            {
                Name = "Accuracy", Min = 0, Max = 100,
                Round = 1, Default = _on.Config.ParrySettings.LobbyAutoParryAccuracy,
                Type = "%",
                Callback = function(_bzN)
                    _on.Config.ParrySettings.LobbySpeedDivisorMultiplier = 0.7 + (_bzN - 0.8) * (0.35 / 99)
                end,
            }
        )
        _bzp:AddToggle(
            {
                Name = "Anti Curve", Default = _on.Config.LobbyAutoParry.AntiCurveEnabled,
                Callback = function(_bzO)
                    _on.Config.LobbyAutoParry.AntiCurveEnabled = _bzO
                end,
            }
        )
        _bzp:AddToggle(
            {
                Name = "Animation Fix", Default = _on.Config.LobbyAutoParry.AnimationFix,
                Callback = function(_bzP)
                    _on.Config.LobbyAutoParry.AnimationFix = _bzP
                end,
            }
        )
    end
    do
        _Ah.AutoSpamParryToggle = _bzq:AddToggle(
            {
                Name = "Enabled", Default = _on.Config.AutoSpamParry.Enabled,
                Callback = function(_bzQ)
                    _Yn(_bzQ, false)
                end,
            }
        )
        _bzq:AddLabel("AUTO ONLY: CPS, Bonus, detection and Auto Network Safe apply only to Auto Spam. Auto Spam has its own PreSimulation scheduler.")
        _bzq:AddDropdown(
            {
                Name = "Detection Mode", Default = _on.Config.AutoSpamParry.DetectionMode,
                Values = {"Distance", "Speed"},
                Callback = function(_bzR)
                    _on.Config.AutoSpamParry.DetectionMode = _bzR
                end,
            }
        )
        _bzq:AddToggle(
            {
                Name = "Animation Fix", Default = _on.Config.AutoSpamParry.AnimationFix,
                Callback = function(_bzS)
                    _on.Config.AutoSpamParry.AnimationFix = _bzS
                end,
            }
        )
        _bzq:AddInput(
            {
                Name = "CPS", Description = "AUTO SPAM only: base sends per second. Enter a value from 60 to 500.",
                Default = tostring(_on.Config.AutoSpamParry.CPS), Placeholder = "60 - 500",
                Numeric = true, FireOnEnter = true, FireOnLostFocus = true,
                Callback = function(_bzT)
                    local _bzU = tonumber(_bzT)
                    if not _bzU then
                        return
                    end
                    _on.Config.AutoSpamParry.CPS = math.clamp(
                        math.floor(_bzU + 0.5), 60, 500
                    )
                end,
            }
        )
        _bzq:AddInput(
            {
                Name = "Bonus", Description = "AUTO SPAM only: maximum fast-ball bonus sends. Enter a maximum from 6 to 18.",
                Default = tostring(_on.Config.AutoSpamParry.FastBallBoostMax),
                Placeholder = "6 - 18", Numeric = true, FireOnEnter = true,
                FireOnLostFocus = true,
                Callback = function(_bzV)
                    local _bzW = tonumber(_bzV)
                    if not _bzW then
                        return
                    end
                    _on.Config.AutoSpamParry.FastBallBoostMax = math.clamp(
                        math.floor(_bzW + 0.5), 6, 18
                    )
                end,
            }
        )
        _bzq:AddSlider(
            {
                Name = "Fast Ball Start Speed", Description = "The boost stays at +6 below this speed. Above it, each additional 100 studs/s adds one send.", Min = 200,
                Max = 1200, Round = 0,
                Default = _on.Config.AutoSpamParry.FastBallSpamThreshold, Type = " studs/s",
                Callback = function(_bzX)
                    _on.Config.AutoSpamParry.FastBallSpamThreshold = math.clamp(
                        math.floor(_bzX + 0.5), 200, 1200
                    )
                end,
            }
        )
        _bzq:AddToggle(
            {
                Name = "Network Safe", Description = "Slows automatic spam when ping or network send rate rises.",
                Default = _on.Config.AutoSpamParry.NetworkSafe,
                Callback = function(_bzY)
                    _on.Config.AutoSpamParry.NetworkSafe = _bzY
                end,
            }
        )
        _bzq:AddSlider(
            {
                Name = "Send Limit", Min = 200, Max = 3000, Round = 0,
                Default = _on.Config.AutoSpamParry.SendLimitKbps, Type = " kbps",
                Callback = function(_bzZ)
                    _on.Config.AutoSpamParry.SendLimitKbps = _bzZ
                end,
            }
        )
        _Ah.SpamLoopRPSLabel = _bzq:AddLabel("Loop RPS: 0")
        _Ah.SpamAccumulatorLabel = _bzq:AddLabel("Network limiter: 100%")
        _Ah.SpamFastBallLabel = _bzq:AddLabel("Fast ball: 0 studs/s | boost: +6/18")
        _bzq:AddButton(
            {
                Name = "Reset Limiter",
                Callback = function()
                    _DV()
                end,
            }
        )
    end
    do
        _Ah.ManualSpamParryToggle = _bzr:AddToggle(
            {
                Name = "Active", Default = _on.Config.ManualSpamParry.Spamming,
                Callback = function(_bAa)
                    _Yg(_bAa, false)
                end,
            }
        )
        _bzr:AddLabel("MANUAL ONLY: independent burst and network settings. Manual Spam has its own task worker and can run alongside Auto Spam.")
        _bzr:AddSlider(
            {
                Name = "Sends Per Burst", Description = "Number of Manual Spam send attempts in one burst. Auto Spam CPS does not affect this.", Min = 1,
                Max = 8, Round = 0,
                Default = _on.Config.ManualSpamParry.SendsPerBurst, Type = "",
                Callback = function(_bAb)
                    _on.Config.ManualSpamParry.SendsPerBurst = math.clamp(
                        math.floor(_bAb + 0.5), 1, 8
                    )
                end,
            }
        )
        _bzr:AddSlider(
            {
                Name = "Send Interval", Description = "Minimum time between Manual Spam sends. Adaptive mode may increase it under network pressure.", Min = 10, Max = 30,
                Round = 0, Default = _on.Config.ManualSpamParry.SendIntervalMs,
                Type = " ms",
                Callback = function(_bAc)
                    _on.Config.ManualSpamParry.SendIntervalMs = math.clamp(
                        math.floor(_bAc + 0.5), 10, 30
                    )
                end,
            }
        )
        _bzr:AddToggle(
            {
                Name = "Manual Network Safe", Description = "Only changes Manual Spam pacing; independent from Auto Spam Network Safe.",
                Default = _on.Config.ManualSpamParry.NetworkSafe,
                Callback = function(_bAd)
                    _on.Config.ManualSpamParry.NetworkSafe = _bAd
                end,
            }
        )
        _bzr:AddSlider(
            {
                Name = "Manual Send Limit", Description = "Outbound Kbps threshold used only by Manual Spam adaptive pacing.", Min = 200,
                Max = 3000, Round = 0,
                Default = _on.Config.ManualSpamParry.SendLimitKbps, Type = " kbps",
                Callback = function(_bAe)
                    _on.Config.ManualSpamParry.SendLimitKbps = math.clamp(
                        math.floor(_bAe + 0.5), 200, 3000
                    )
                end,
            }
        )
        _bzr:AddSlider(
            {
                Name = "Cycle Delay (ms)", Description = "Pause after each Manual Spam burst. This is separate from the interval between sends.", Min = 1,
                Max = 10, Round = 0,
                Default = _on.Config.ManualSpamParry.DelayMs, Type = " ms",
                Callback = function(_bAf)
                    _on.Config.ManualSpamParry.DelayMs = math.clamp(
                        math.floor(_bAf + 0.5), 1, 10
                    )
                end,
            }
        )
        _bzr:AddToggle(
            {
                Name = "UI", Default = _on.Config.ManualSpamParry.UI,
                Callback = function(_bAg)
                    _on.Config.ManualSpamParry.UI = _bAg
                    _DP:Visible(_bAg)
                end,
            }
        )
        _bzr:AddKeybind(
            {
                Name = "Keybind", Default = _on.Config.ManualSpamParry.Keybind,
                Callback = function(_bAh)
                    _on.Config.ManualSpamParry.Keybind = _bAh
                end,
            }
        )
        _bzr:AddToggle(
            {
                Name = "Animation Fix", Default = _on.Config.ManualSpamParry.AnimationFix,
                Callback = function(_bAi)
                    _on.Config.ManualSpamParry.AnimationFix = _bAi
                end,
            }
        )
    end
    do
        _Ah.TriggerBotToggle = _bzs:AddToggle(
            {
                Name = "Active", Default = _on.Config.TriggerBot.Enabled,
                Callback = function(_bAj)
                    _on.Config.TriggerBot.Enabled = _bAj
                    _DQ:SetColor(_bAj)
                end,
            }
        )
        _bzs:AddToggle(
            {
                Name = "UI", Default = _on.Config.TriggerBot.UI,
                Callback = function(_bAk)
                    _on.Config.TriggerBot.UI = _bAk
                    _DQ:Visible(_bAk)
                end,
            }
        )
        _bzs:AddKeybind(
            {
                Name = "Keybind", Default = _on.Config.TriggerBot.Keybind,
                Callback = function(_bAl)
                    _on.Config.TriggerBot.Keybind = _bAl
                end,
            }
        )
        _bzs:AddToggle(
            {
                Name = "Animation Fix", Default = _on.Config.TriggerBot.AnimationFix,
                Callback = function(_bAm)
                    _on.Config.TriggerBot.AnimationFix = _bAm
                end,
            }
        )
        _bzs:AddDivider(
            {Color = Color3.fromRGB(50, 50, 50), Height = 1}
        )
        _bzs:AddToggle(
            {
                Name = "Infinity Detection", Default = _on.Config.TriggerBot.InfinityDetection,
                Callback = function(_bAn)
                    _on.Config.TriggerBot.InfinityDetection = _bAn
                end,
            }
        )
    end
    local _bAo = _byX:AddSection({Name = "Visualiser", Position = "left"})
    _bAo:AddToggle(
        {
            Name = "Enabled", Default = _op.VisualisersEnabled,
            Callback = function(_bAp)
                _op.VisualisersEnabled = _bAp
                _op.VisualiserService:Enabled(_bAp)
            end,
        }
    )
    local _bAq = _byX:AddSection({Name = "Effects", Position = "right"})
    _bAq:AddToggle(
        {
            Name = "Hit Effect", Default = _op.HitEffectEnabled,
            Callback = function(_bAr)
                _op.HitEffectEnabled = _bAr
            end,
        }
    )
    local _bAs = _Ah.Window:AddTab({Name = "Apex", Icon = "flame"})
    local _bAt = _bAs:AddSection({Name = "Tools", Position = "left"})
    local _bAu = _bAs:AddSection({Name = "Client Controls", Position = "right"})
    do
        local _bAv
        local _bAw = false
        local function _bAx(_bAy)
            if _bAv and type(_bAv.SetValue) == "function" then
                _bAw = true
                pcall(_bAv.SetValue, _bAv, _bAy)
                _bAw = false
            end
        end
        _bAv = _bAt:AddToggle(
            {
                Name = "Anti Lag", Default = false,
                Callback = function(_bAz)
                    if _bAw then
                        return
                    end
                    if _bAz and _bM.Apex.Shader and _bM.Apex.Shader.Active then
                        _on.Config.Tools.AntiLag = false
                        pcall(
                            function()
                                _nV.new("APEX", "Anti Lag can't be enabled while a shader is on.", 4)
                            end
                        )
                        task.defer(_bAx, false)
                        return
                    end
                    _on.Config.Tools.AntiLag = _bAz
                    if _bAz then
                        _Ua.Enable()
                    else
                        _Ua.Restore()
                    end
                end,
            }
        )
        _bM.Apex.DisableAntiLag = function()
            if _on.Config.Tools.AntiLag then
                _on.Config.Tools.AntiLag = false
                _Ua.Restore()
                _bAx(false)
            end
        end
        _bAt:AddToggle(
            {
                Name = "Auto Ability (Support All Abilities)", Default = false,
                Callback = function(_bAA)
                    _on.Config.Tools.AutoAbility = _bAA
                    _Wp.Reset()
                end,
            }
        )
        _bAt:AddLabel("Supports all catalogued non-Elemental abilities.")
        _bAt:AddLabel("Manual only: Qi-Charge, Waypoint, Bounty.")
        _bAt:AddToggle(
            {
                Name = "Telekinesis Detection", Default = _on.Config.Tools.TelekinesisDetection,
                Callback = function(_bAB)
                    _on.Config.Tools.TelekinesisDetection = _bAB
                    _HR(true)
                end,
            }
        )
        _bAt:AddToggle(
            {
                Name = "FOV Changer", Default = false,
                Callback = function(_bAC)
                    _on.Config.Tools.FOV = _bAC
                end,
            }
        )
        _bAt:AddSlider(
            {
                Name = "FOV", Min = 40, Max = 120,
                Round = 0, Default = _on.Config.Tools.FOVValue, Type = "",
                Callback = function(_bAD)
                    _on.Config.Tools.FOVValue = _bAD
                end,
            }
        )
        _bAt:AddButton(
            {
                Name = "Rejoin",
                Callback = function()
                    task.spawn(_Xg)
                end,
            }
        )
        _bAt:AddButton(
            {
                Name = "Server Hop",
                Callback = function()
                    task.spawn(_Xk)
                end,
            }
        )
    end
    _bAu:AddToggle(
        {
            Name = "Open Select Mode", Default = _on.Config.Tools.OpenSelectMode == true,
            Callback = function(_bAE)
                _WO(_bAE)
            end,
        }
    )
    _bAu:AddToggle(
        {
            Name = "Fake Admin AP (Client)", Default = _on.Config.Tools.FakeAdminAP == true,
            Description = "Client-side visual only. Hides Hotbar.Block.UIGradient; it does not grant server admin permissions.",
            Callback = function(_bAF)
                _WS(_bAF)
            end,
        }
    )
    _Ah.Window:AddLabel("Miscellaneous")
    local _bAG = _Ah.Window:AddTab({Name = "Exclusive", Icon = "layers"})
    local _bAH = _bAG:AddSection({Name = "Animation Disabler", Position = "left"})
    _bAH:AddToggle(
        {
            Name = "Disable Parry Animation", Default = false,
            Callback = function(_bAI)
                for _bAJ, _bAK in pairs(_nW.SwordAPI.Collection:GetDescendants()) do
                    if _bAK.Name == "SuccessParry" then
                        _bAK:SetAttribute("SuccessParry", not _bAI)
                    end
                end
            end,
        }
    )
    _bAH:AddToggle(
        {
            Name = "Disable Grab Animation", Default = false,
            Callback = function(_bAL)
                for _bAM, _bAN in pairs(_nW.SwordAPI.Collection:GetDescendants()) do
                    if _bAN.Name == "GrabParry" then
                        _bAN:SetAttribute("GrabParry", not _bAL)
                    end
                end
            end,
        }
    )
    local _bAO = _bAG:AddSection({Name = "Optimization", Position = "left"})
    _bAO:AddToggle(
        {
            Name = "No Render", Default = _ot.NoRenderEnabled,
            Callback = function(_bAP)
                _ot.NoRenderEnabled = _bAP
            end,
        }
    )
    _bAO:AddToggle(
        {
            Name = "Hide Server Rendering", Default = _ot.HideServerRendering,
            Callback = function(_bAQ)
                _ot.HideServerRendering = _bAQ
            end,
        }
    )
    local _bAR = _bAG:AddSection({Name = "Stats", Position = "right"})
    _bAR:AddToggle(
        {
            Name = "Ball Stats", Default = _on.Config.BallStats.Enabled,
            Callback = function(_bAS)
                _on.Config.BallStats.Enabled = _bAS
                _DR:Visible(_bAS)
            end,
        }
    )
    _bAR:AddToggle(
        {
            Name = "Client Stats", Default = _on.Config.ClientStats.Enabled,
            Callback = function(_bAT)
                _on.Config.ClientStats.Enabled = _bAT
                _DS:Visible(_bAT)
            end,
        }
    )
    local _bAU = _bAG:AddSection({Name = "Skin Changer [BETA]", Position = "right"})
    _bAU:AddToggle(
        {
            Name = "Enabled", Default = _os.Enabled,
            Callback = function(_bAV)
                _os.Enabled = _bAV
                if _os.Enabled then
                    _os.System.functions.updateSword(_os.Targets.SwordModel.ModelName)
                end
            end,
        }
    )
    _bAU:AddDivider(
        {Color = Color3.fromRGB(50, 50, 50), Height = 2}
    )
    _bAU:AddToggle(
        {
            Name = "Change Model", Default = _os.Targets.SwordModel.Enabled,
            Callback = function(_bAW)
                _os.Targets.SwordModel.Enabled = _bAW
                if _os.Enabled then
                    _os.System.functions.updateSword(_os.Targets.SwordModel.ModelName)
                end
            end,
        }
    )
    _bAU:AddInput(
        {
            Name = "Model", Default = "",
            Callback = function(_bAX)
                _os.Targets.SwordModel.ModelName = _bAX
                if _os.Enabled and _os.Targets.SwordModel.Enabled then
                    _os.System.functions.updateSword(_os.Targets.SwordModel.ModelName)
                end
            end,
        }
    )
    _bAU:AddDivider(
        {Color = Color3.fromRGB(50, 50, 50), Height = 1}
    )
    _bAU:AddToggle(
        {
            Name = "Change Animations", Default = _os.Targets.SwordAnimation.Enabled,
            Callback = function(_bAY)
                _os.Targets.SwordAnimation.Enabled = _bAY
                if _os.Enabled then
                    _os.System.functions.updateSword(_os.Targets.SwordModel.ModelName)
                end
            end,
        }
    )
    _bAU:AddInput(
        {
            Name = "Animation", Default = "",
            Callback = function(_bAZ)
                _os.Targets.SwordAnimation.AnimationName = _bAZ
                if _os.Enabled and _os.Targets.SwordAnimation.Enabled then
                    _os.System.functions.updateSword(_os.Targets.SwordModel.ModelName)
                end
            end,
        }
    )
    _bAU:AddDivider(
        {Color = Color3.fromRGB(50, 50, 50), Height = 1}
    )
    _bAU:AddToggle(
        {
            Name = "Change FX", Default = _os.Targets.SwordFX.Enabled,
            Callback = function(_bBa)
                _os.Targets.SwordFX.Enabled = _bBa
            end,
        }
    )
    _bAU:AddInput(
        {
            Name = "FX", Default = "",
            Callback = function(_bBb)
                _os.Targets.SwordFX.FXName = _bBb
                if _os.Enabled and _os.Targets.SwordFX.Enabled then
                    _os.System.functions.updateSword(_os.Targets.SwordModel.ModelName)
                end
            end,
        }
    )
    _bAU:AddDivider(
        {Color = Color3.fromRGB(50, 50, 50), Height = 2}
    )
    _bAU:AddButton(
        {
            Name = "Refresh Skin",
            Callback = function()
                if _os.Enabled then
                    _os.System.functions.updateSword(_os.Targets.SwordModel.ModelName)
                end
            end,
        }
    )
    if _byV then
        local function _bBc(_bBd)
            return setmetatable(
                {},
                {
                    __index = function(_bBe, _bBf)
                        return function(_bBg, _bBh, ...)
                            if type(_bBh) == "table" and type(_bBh.Callback) == "function" then
                                local _bBi = _bBh.Callback
                                _bBh.Callback = function(...)
                                    return _byV.Call(_bBi, ...)
                                end
                            end
                            return _bBd[_bBf](_bBd, _bBh, ...)
                        end
                    end,
                }
            )
        end
        local _bBj = _Ah.Window:AddTab({Name = "Extras", Icon = "gift"})
        local _bBk = _bBc(_bBj:AddSection({Name = "Inventory", Position = "left"}))
        _bBk:AddToggle(
            {
                Name = "Unlock All (Client)", Default = false,
                Callback = function(_bBl)
                    _byV.Flags.UnlockAllEnabled = _bBl
                    _byV.UnlockAll.Toggle(_bBl)
                end,
            }
        )
        local _bBm = _bBc(_bBj:AddSection({Name = "Auto Rewards", Position = "left"}))
        for _bBn, _bBo in pairs(_byV.Rewards.Items) do
            _bBm:AddToggle(
                {
                    Name = _bBo.Name, Default = false,
                    Callback = function(_bBp)
                        _byV.Flags[_bBo.ID] = _bBp
                        _byV.Rewards.Toggle()
                    end,
                }
            )
        end
        local _bBq = _bBc(_bBj:AddSection({Name = "Ability ESP", Position = "left"}))
        _bBq:AddToggle(
            {
                Name = "Ability ESP", Default = false,
                Callback = function(_bBr)
                    _byV.Flags.AbilityESPEnabled = _bBr
                    _byV.Visuals.Toggle(_bBr)
                    _byV.Visuals.RefreshLoop()
                end,
            }
        )
        _bBq:AddToggle(
            {
                Name = "Show Names", Default = false,
                Callback = function(_bBs)
                    _byV.Flags.AbilityESPShowNames = _bBs
                    _byV.Visuals.Toggle()
                    _byV.Visuals.RefreshLoop()
                end,
            }
        )
        _bBq:AddSlider(
            {
                Name = "Icon Size", Min = 20, Max = 60,
                Round = 1, Default = 34,
                Callback = function(_bBt)
                    _byV.Flags.AbilityESPIconSize = _bBt
                    pcall(_byV.Visuals.UpdateSizes)
                end,
            }
        )
        _bBq:AddSlider(
            {
                Name = "Text Size", Min = 8, Max = 20, Round = 1,
                Default = 13,
                Callback = function(_bBu)
                    _byV.Flags.AbilityESPTextSize = _bBu
                    pcall(_byV.Visuals.UpdateSizes)
                end,
            }
        )
        _bBq:AddSlider(
            {
                Name = "Name Size", Min = 6, Max = 30, Round = 0,
                Default = 12,
                Callback = function(_bBv)
                    _byV.Flags.AbilityESPNameSize = _bBv
                    pcall(_byV.Visuals.UpdateSizes)
                end,
            }
        )
        _bBq:AddToggle(
            {
                Name = "Short Names", Default = false,
                Callback = function(_bBw)
                    _byV.Flags.AbilityESPShortNames = _bBw
                    pcall(_byV.Visuals.RefreshESP)
                end,
            }
        )
        local _bBx = _bBc(_bBj:AddSection({Name = "Avatar Changer", Position = "right"}))
        _bBx:AddToggle(
            {
                Name = "Avatar Changer", Default = false,
                Callback = function(_bBy)
                    _byV.Flags.AvatarEnabled = _bBy
                    _byV.Avatar.Toggle(_bBy)
                end,
            }
        )
        _bBx:AddToggle(
            {
                Name = "Korblox/Headless", Default = false,
                Callback = function(_bBz)
                    _byV.Flags.KHEnabled = _bBz
                    _byV.Avatar.ToggleKH(_bBz)
                end,
            }
        )
        _bBx:AddInput(
            {
                Name = "Avatar User/ID", Default = "", Placeholder = "user/userid", FireOnEnter = true,
                FireOnLostFocus = true,
                Callback = function(_bBA)
                    _byV.Flags.AvatarUser = _bBA
                    if _byV.Flags.AvatarEnabled then
                        task.spawn(_byV.Avatar.Apply)
                    end
                end,
            }
        )
        local _bBB = _bBc(_bBj:AddSection({Name = "Custom Streak", Position = "right"}))
        _bBB:AddToggle(
            {
                Name = "Enabled", Default = false,
                Callback = function(_bBC)
                    _byV.Flags.CustomStreakEnabled = _bBC
                    _byV.Streak.Toggle(_bBC)
                end,
            }
        )
        _bBB:AddInput(
            {
                Name = "Streak", Default = "", Placeholder = "Streak here", Numeric = true,
                FireOnEnter = true, FireOnLostFocus = true,
                Callback = function(_bBD)
                    _byV.Flags.CustomStreak = _bBD
                    if _byV.Flags.CustomStreakEnabled then
                        _byV.Streak.Toggle(true)
                    end
                end,
            }
        )
        local _bBE = _bBc(_bBj:AddSection({Name = "Misc", Position = "right"}))
        _bBE:AddToggle(
            {
                Name = "Auto Vote Map", Default = false,
                Callback = function(_bBF)
                    _byV.AutoPlay.ToggleVote(_bBF)
                end,
            }
        )
        _bBE:AddToggle(
            {
                Name = "Anti AFK", Default = false,
                Callback = function(_bBG)
                    _byV.AFK.Toggle(_bBG)
                end,
            }
        )
        _bBE:AddButton(
            {
                Name = "Unlock FPS", Description = "Sets the client FPS cap to 999. Requires executor setfpscap support.",
                Callback = function()
                    local _bBH, _bBI = pcall(
                        function()
                            if type(setfpscap) ~= "function" then
                                error("This executor does not support setfpscap")
                            end
                            setfpscap(999)
                        end
                    )
                    if _bBH then
                        _nV.new("Apex", "FPS cap set to 999.", 5)
                    else
                        _nV.new("Apex", "Unlock FPS failed: " .. tostring(_bBI), 5)
                    end
                end,
            }
        )
    end
    local _bBJ = _Ah.Window:AddTab({Name = "News", Icon = "newspaper"})
    _DN:ExcludeTab(_bBJ)
    local _bBK = _bBJ:AddSection({Name = "What's New - v1.60", Position = "left"})
    _bBK:AddLabel("v1.55: News tab is excluded from automatic translation. Existing translations are stored in Apex_MyMemoryCache.json and reused when available.")
    _bBK:AddLabel("v1.55: Open Select Mode toggles PlayerGui.ServerSelection.Enabled on the client.")
    _bBK:AddLabel("v1.55: Fake Admin AP is a client-only visual toggle; it hides the Block gradient and does not grant admin permissions.")
    _bBK:AddLabel("v1.56: Telekinesis Detection locks the first detected Telekinesis user during the activation window and pauses Auto Parry, Auto Spam, Manual Spam, TriggerBot, Lobby Auto Parry, and Auto Ability.")
    _bBK:AddLabel("v1.56: Auto Ability checks the equipped ability, Red cooldown overlay, movement / ball / enemy / clash context, and charge availability. Walking rolls have a 40% chance.")
    _bBK:AddLabel("v1.58: Auto Save and named-set writes now verify the saved bytes. If an executor refuses to overwrite an existing file, Apex safely backs up the old data, removes the old file, recreates it, and restores the backup if replacement fails.")
    _bBK:AddLabel("v1.59: Auto Ability now has a suitability rule for all 64 catalogued non-Elementals abilities. Elementals skills are excluded; passive, hold-to-charge, and selection/placement abilities are not auto-tapped.")
    _bBK:AddLabel("v1.59: Ability activation now requires an eligible ball/enemy/movement state before the 40% roll. Ball events are checked once per eligible ball, and Encrypted Clone recall waits for an incoming threat.")
    _bBK:AddLabel("v1.60: Ball Response Auto Ability pauses Auto Parry for up to 1.5 seconds after activation, or until that ball's target changes.")
    _bBK:AddLabel("v1.60: Auto Ability UI now states its non-Elemental support and lists Qi-Charge, Waypoint, and Bounty as manual-only abilities.")
    _bBK:AddLabel("v1.61: Merged the Shader tab and restored v1.54-style velocity-change Auto Parry reactions, the 14.5-stud close-range override, Auto Accuracy calibration, and Shader-aware Anti Lag. Auto Spam and Manual Spam retain separate pacing/network controls.")
    _bBK:AddLabel("The main Apex GUI and auxiliary panels now use the highest ScreenGui DisplayOrder to stay above ordinary in-game ScreenGuis.")
    _bBK:AddLabel("Roblox AutoLocalize is disabled for Apex GUI elements so MyMemory remains the only translation system controlling our interface text.")
    _bBK:AddLabel("Standard buttons now show a subtle violet hand-pointer watermark behind their label.")
    _bBK:AddLabel("Notifications now support YES / NO confirmation, persistent OK prompts, and timed auto-close messages.")
    _bBK:AddLabel("Every notification includes an X button for immediate dismissal.")
    _bBK:AddLabel("New Language tab integrates MyMemory translation without an API token.")
    _bBK:AddLabel("GUI text, buttons, input placeholders, and notifications can be translated into multiple target languages.")
    _bBK:AddLabel("Translation requests are queued and cached to reduce network bursts and repeated API usage.")
    _bBK:AddLabel("The notification API remains backward-compatible with existing title, body, and duration calls.")
    _bBK:AddLabel("The GUI has a custom Apex Midnight theme with a deep charcoal surface, violet accent, cleaner contrast, and a softly animated edge highlight.")
    _bBK:AddLabel("The main window is roomier and keeps its responsive scaling, drag support, acrylic blur, collapse controls, and live FPS / ping readout.")
    _bBK:AddLabel("The intro version label and built-in fallback theme now match v1.47.")
    _bBK:AddLabel("MyMemory availability is now checked live at startup and every 10 minutes, with a manual status-check button.")
    _bBK:AddLabel("Auto Spam now starts at 60 CPS by default.")
    _bBK:AddLabel("A Music tab now provides launch buttons for Toxic Spotify and YT Music.")
    _bBK:AddLabel("Manual Spam now spaces its eight sends across time and respects the PRY sender cooldown instead of bypassing it.")
    _bBK:AddLabel("Manual Spam adjusts its send interval when Data Ping or outbound Kbps rises, reducing sudden network bursts.")
    _bBK:AddLabel("Manual Spam now updates the parry counter for each successful send and stops between attempts when disabled.")
    _bBK:AddLabel("Clash parry now has a 14.5-stud close-range override, so Anti-Curve cannot narrow the final parry window inside the Clash zone.")
    _bBK:AddLabel("Auto Spam CPS and Bonus are now numeric textboxes instead of sliders. CPS is clamped to 60\226\128\147500 and Bonus to 6\226\128\14718.")
    _bBK:AddLabel("Extras > Misc now includes an Unlock FPS button. It requests a 999 FPS cap through the executor's setfpscap function.")
    _bBK:AddLabel("Target changes are now handled immediately when a ball starts targeting you, instead of waiting for the next full decision pass.")
    _bBK:AddLabel("Ball velocity and curve history are sampled while the ball targets other players, so Anti-Curve can still make an informed decision on a target switch.")
    _bBK:AddLabel("New balls without enough motion history still wait for the required samples; this avoids skipping the curve check just to react faster.")
    _bBK:AddLabel("Manual Spam now checks for a ball first, then refreshes parry data for each of eight send attempts, following the supplied Illusion pattern.")
    _bBK:AddLabel("Manual Spam now has one simple burst mode. The extra Epic and Legendary spam options have been removed.")
    _bBK:AddLabel("You can now adjust the Manual Spam delay from 1 to 10 milliseconds in the Combat tab.")
    _bBK:AddLabel("The floating Spam button, menu toggle, and keybind now control the same Manual Spam mode.")
    _bBK:AddLabel("Auto Spam keeps its own speed and network-safety settings, separate from Manual Spam.")
    _bBK:AddLabel("Auto Parry now scales its 3\226\128\147100 speed range with ball speed, reaching 33 studs at speed 100 and 100% accuracy.")
    _bBK:AddLabel("Auto Parry reuses the current frame's sampled ball data to avoid duplicate distance and speed calculations. Detection loops and decision checks are preserved.")
    _bBK:AddLabel("Auto Parry now treats a ball up to 30 studs below you as if it were on the ground, using horizontal distance for the range check.")
    _bBK:AddLabel("Accuracy now shows the effective range for a ball targeting you, so slider changes are easier to verify while Auto Parry is active.")
    _bBK:AddLabel("Auto Parry now uses a fixed 12-stud range when a ball moves slower than 3 studs per second.")
    _bBK:AddLabel("Auto Parry, Manual Spam, and Trigger Bot now show an on-screen notification when activated or deactivated with their keybind.")
    _bBK:AddLabel("The Apex boost always starts at +6, regardless of ball speed, then increases by one for each 100 studs/s above the selected start speed, up to +18.")
    _bBK:AddLabel("Each spam send rebuilds its parry data and updates the parry counter individually. Network Safe remains active.")
    _bBK:AddLabel("v1.53: Auto Accuracy now continuously calculates a recommended Accuracy from measured FPS using the initial linear calibration: 100 - (FPS x 0.205), clamped to 1\226\128\147100. This maps 200 FPS to 59%.")
    _bBK:AddLabel("v1.53: The UPD status line below Auto Accuracy displays live FPS and the recommended Accuracy. Auto Parry radius, latency-lead, and Anti-Curve formulas are unchanged.")
    _bBK:AddLabel("v1.52: A ball descending steeply from above the player now activates one 1.2x dive-distance bonus. The prior 1.1x factor was replaced, not stacked.")
    _bBK:AddLabel("v1.51: MyMemory translation now waits for stable text, skips live counters, and excludes the Language tab.")
    _bBK:AddLabel("Cached translations apply immediately; visible GUI text is prioritized in the queue.")
    _bBK:AddLabel("Text objects changing 5 times within 4 seconds are skipped as dynamic UI.")
    _bBK:AddLabel("Translation queue pacing is improved while keeping requests sequential and cached.")
    _bBK:AddLabel("v1.50: Auto Spam and Manual Spam can now stay enabled at the same time; neither toggle disables the other.")
    _bBK:AddLabel("Auto Spam runs on its own PreSimulation CPS accumulator; Manual Spam runs on its own task worker with separate burst pacing.")
    _bBK:AddLabel("Auto Spam and Manual Spam now use separate sender cooldown lanes. The shared PRY protocol state is guarded during each synchronous send.")
    _bBK:AddLabel("Auto Spam detection now aggregates valid candidates across all balls instead of letting the last ball overwrite earlier results.")
    local _bBL = _Ah.Window:AddTab({Name = "Settings", Icon = "settings"})
    local _bBM = _bBL:AddSection({Name = "Config Sets", Position = "right"})
    _bM.Apex.BuildConfigSection(_bBM)
    local _bBN = _bBL:AddSection({Name = "Window", Position = "right"})
    _bM.Apex.BuildWindowSection(_bBN)
    local _bBO = _bBL:AddSection({Name = "Auto Execute", Position = "right"})
    _bM.Apex.BuildAutoExecSection(_bBO)
    local _bBP = _bBL:AddSection({Name = "Parry System", Position = "right"})
    _bBP:AddDropdown(
        {
            Name = "Method", Default = _on.Config.ParrySettings.ParryMethod,
            Values = {"Legit", "Blatant"},
            Callback = function(_bBQ)
                _on.Config.ParrySettings.ParryMethod = _bBQ
            end,
        }
    )
    _bBP:AddDivider(
        {Color = Color3.fromRGB(50, 50, 50), Height = 2}
    )
    _bBP:AddButton(
        {
            Name = "Refetch function",
            Callback = function()
                _nV.new("Apex", "Attempting to re-fetch parry function, might cause a possible freeze", 5)
                local _bBR = _nY()
                _nX.ParryFunction = _bBR.ParryFunction
                _nX.ParryRemote = _bBR.ParryRemote
                if _nX.ParryFunction and _nX.ParryRemote then
                    _nV.new("Apex", "Successfully fetched game data.", 5)
                else
                    _nV.new("Apex", "Failed to fetch game data, please check developer console.", 5)
                end
            end,
        }
    )
    _bBP:AddDivider(
        {Color = Color3.fromRGB(50, 50, 50), Height = 1}
    )
    _bBP:AddDropdown(
        {
            Name = "Curve Direction", Default = _on.Config.ParrySettings.ParryCurveDirection,
            Values = {
                "Camera", "Straight", "Up", "Down", "Left", "Right", "Backward",
                "Accelerate", "Decelerate", "Random"
            },
            Callback = function(_bBS)
                _on.Config.ParrySettings.ParryCurveDirection = _bBS
            end,
        }
    )
    _bBP:AddToggle(
        {
            Name = "Safe Mode", Default = _on.Config.ParrySettings.SafeMode,
            Callback = function(_bBT)
                _on.Config.ParrySettings.SafeMode = _bBT
            end,
        }
    )
    local _bBU = _bBL:AddSection({Name = "Animation Fix", Position = "left"})
    _bBU:AddSlider(
        {
            Name = "Max Rate", Min = 30, Max = 240, Round = 1,
            Default = _DT.Rate, Type = " FPS",
            Callback = function(_bBV)
                _DT.Rate = _bBV
            end,
        }
    )
    _bBU:AddToggle(
        {
            Name = "Spam FE", Default = _DT.FEMode,
            Callback = function(_bBW)
                _DT.FEMode = _bBW
            end,
        }
    )
    local _bBX = _bBL:AddSection({Name = "Maintenance", Position = "right"})
    _bBX:AddButton(
        {
            Name = "Clear Cache",
            Callback = function()
                _DU()
            end,
        }
    )
    _bBX:AddButton(
        {
            Name = "Unload",
            Callback = function()
                _DW()
            end,
        }
    )
    local _bBY = _Ah.Window:AddTab({Name = "Language", Icon = "languages"})
    _DN:ExcludeTab(_bBY)
    local _bBZ = _bBY:AddSection({Name = "MyMemory Translation", Position = "left"})
    _bBZ:AddLabel("Translate the GUI using MyMemory. No API token or extra website is required.")
    _bBZ:AddLabel("Anonymous free limit: 5,000 characters/day. Each request supports up to 500 UTF-8 bytes.")
    _bBZ:AddDropdown(
        {
            Name = "Target Language", Default = "English (Original)",
            Values = {
                "English (Original)", "\224\185\132\224\184\151\224\184\162 (Thai)", "Portugu\195\170s (Brazil)", "Espa\195\177ol (Spanish)", "\208\160\209\131\209\129\209\129\208\186\208\184\208\185 (Russian)", "Bahasa Indonesia", "Ti\225\186\191ng Vi\225\187\135t",
                "Fran\195\167ais (French)", "Deutsch (German)", "\230\151\165\230\156\172\232\170\158 (Japanese)", "\237\149\156\234\181\173\236\150\180 (Korean)", "\231\174\128\228\189\147\228\184\173\230\150\135 (Chinese)", "\231\185\129\233\171\148\228\184\173\230\150\135 (Traditional Chinese)", "T\195\188rk\195\167e (Turkish)",
                "\216\167\217\132\216\185\216\177\216\168\217\138\216\169 (Arabic)",
            },
            Callback = function(_bCa)
                _DN:SetLanguage(_bCa)
            end,
        }
    )
    _bBZ:AddToggle(
        {
            Name = "Auto Translate GUI", Default = true,
            Callback = function(_bCb)
                _DN:SetEnabled(_bCb)
            end,
        }
    )
    local _bCc = _bBZ:AddLabel("Status: English (original). Select a target language.")
    _DN:SetStatusLabel(_bCc)
    local _bCd = _bBZ:AddLabel("Today's MyMemory: CHECKING | Waiting for first live check")
    _DN:SetHealthStatusLabel(_bCd)
    _bBZ:AddButton(
        {
            Name = "Check MyMemory Availability",
            Callback = function()
                _DN:CheckAvailability()
            end,
        }
    )
    _bBZ:AddLabel("Auto-check every 10 minutes. Each live check uses 1 character from the daily quota.")
    _bBZ:AddLabel("MyMemory does not provide an exact remaining-character counter; status confirms live availability only.")
    _bBZ:AddButton(
        {
            Name = "Translate / Refresh GUI",
            Callback = function()
                _DN:Refresh()
            end,
        }
    )
    local _bCe = "Hello, how are you?"
    _bBZ:AddInput(
        {
            Name = "Test Text", Default = _bCe, Placeholder = "Enter text to test",
            Callback = function(_bCf)
                _bCe = tostring(_bCf or "")
            end,
        }
    )
    _bBZ:AddButton(
        {
            Name = "Test MyMemory",
            Callback = function()
                _DN:TranslateTest(_bCe)
            end,
        }
    )
    local _bCg = _bBY:AddSection({Name = "Cache & Help", Position = "right"})
    _bCg:AddButton(
        {
            Name = "Clear Translation Cache",
            Callback = function()
                _DN:ClearCache()
            end,
        }
    )
    _bCg:AddLabel("Translations are cached and saved to a local JSON file when executor file access is available.")
    _bCg:AddLabel("Source language is English. Switch back to English (Original) to restore the original GUI text.")
end
do
    _Ah.SpamUI.ScreenGui = Instance.new("ScreenGui")
    _Ah.SpamUI.ScreenGui.Name = "ScreenGui"
    _Ah.SpamUI.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _Ah.SpamUI.ScreenGui.ResetOnSpawn = false
    _Ah.SpamUI.ScreenGui.IgnoreGuiInset = true
    _bM:ConfigureScreenGui(_Ah.SpamUI.ScreenGui)
    _Ah.SpamUI.ScreenGui.Parent = _bU
    _bM.ProtectGui(_Ah.SpamUI.ScreenGui)
    _Ah.SpamUI.Handler = Instance.new("CanvasGroup")
    _Ah.SpamUI.Handler.Name = "Handler"
    _Ah.SpamUI.Handler.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Ah.SpamUI.Handler.Size = UDim2.new(0, 140, 0, 80)
    _Ah.SpamUI.Handler.BackgroundColor3 = Color3.new(1, 1, 1)
    _Ah.SpamUI.Handler.BackgroundTransparency = 1
    _Ah.SpamUI.Handler.BorderSizePixel = 0
    _Ah.SpamUI.Handler.BorderColor3 = Color3.new(0, 0, 0)
    _Ah.SpamUI.Handler.AnchorPoint = Vector2.new(0.5, 0.5)
    _Ah.SpamUI.Handler.Transparency = 1
    _Ah.SpamUI.Handler.ClipsDescendants = true
    _Ah.SpamUI.Handler.Active = true
    _Ah.SpamUI.Handler.Parent = _Ah.SpamUI.ScreenGui
    local _bCh = Instance.new("UICorner")
    _bCh.Name = "UICorner"
    _bCh.CornerRadius = UDim.new(0, 4)
    _bCh.Parent = _Ah.SpamUI.Handler
    local _bCi = Instance.new("Frame")
    _bCi.Name = "ButtonFrame"
    _bCi.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bCi.Size = UDim2.new(1, 0, 1, 0)
    _bCi.BackgroundColor3 = Color3.new(0.0470588, 0.0470588, 0.0470588)
    _bCi.BackgroundTransparency = 0.1
    _bCi.BorderSizePixel = 0
    _bCi.BorderColor3 = Color3.new(0, 0, 0)
    _bCi.AnchorPoint = Vector2.new(0.5, 0.5)
    _bCi.Transparency = 0.1
    _bCi.Parent = _Ah.SpamUI.Handler
    _Ah.SpamUI.SpamButton = Instance.new("TextButton")
    _Ah.SpamUI.SpamButton.Name = "SpamButton"
    _Ah.SpamUI.SpamButton.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Ah.SpamUI.SpamButton.Size = UDim2.new(
        1, -15, 1, -15
    )
    _Ah.SpamUI.SpamButton.BackgroundColor3 = Color3.new(
        152 / 255, 152 / 255, 152 / 255
    )
    _Ah.SpamUI.SpamButton.BackgroundTransparency = 0.75
    _Ah.SpamUI.SpamButton.BorderSizePixel = 0
    _Ah.SpamUI.SpamButton.BorderColor3 = Color3.new(0, 0, 0)
    _Ah.SpamUI.SpamButton.AnchorPoint = Vector2.new(0.5, 0.5)
    _Ah.SpamUI.SpamButton.TextTransparency = 0.25
    _Ah.SpamUI.SpamButton.Text = "SPAM"
    _Ah.SpamUI.SpamButton.TextColor3 = Color3.new(1, 1, 1)
    _Ah.SpamUI.SpamButton.TextSize = 18
    _Ah.SpamUI.SpamButton.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal
    )
    _Ah.SpamUI.SpamButton.TextScaled = false
    _Ah.SpamUI.SpamButton.TextWrapped = true
    _Ah.SpamUI.SpamButton.Parent = _bCi
    local _bCj = Instance.new("UICorner")
    _bCj.Name = "UICorner"
    _bCj.CornerRadius = UDim.new(0, 2)
    _bCj.Parent = _Ah.SpamUI.SpamButton
    local _bCk = Instance.new("UIStroke")
    _bCk.Name = "UIStroke"
    _bCk.Color = Color3.new(
        152 / 255, 152 / 255,
        152 / 255
    )
    _bCk.Transparency = 0.5
    _bCk.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _bCk.Parent = _Ah.SpamUI.SpamButton
    local _bCl = Instance.new("UIStroke")
    _bCl.Name = "UIStroke"
    _bCl.Color = Color3.new(0, 0.0980392, 0.133333)
    _bCl.Transparency = 0.85
    _bCl.Parent = _Ah.SpamUI.Handler
    local _bCm = Instance.new("UIAspectRatioConstraint")
    _bCm.Name = "UIAspectRatioConstraint"
    _bCm.AspectRatio = 2
    _bCm.Parent = _Ah.SpamUI.Handler
    local function _bCn()
        _Yg(not _on.Config.ManualSpamParry.Spamming, true)
    end
    _Ah.SpamUI.SpamButton.MouseButton1Click:Connect(_bCn)
    _SV(_Ah.SpamUI.Handler, _Ah.SpamUI.Handler, 0.2)
end
do
    _Ah.TriggerBotUI.ScreenGui = Instance.new("ScreenGui")
    _Ah.TriggerBotUI.ScreenGui.Name = "TriggerScreenGui"
    _Ah.TriggerBotUI.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _Ah.TriggerBotUI.ScreenGui.ResetOnSpawn = false
    _Ah.TriggerBotUI.ScreenGui.IgnoreGuiInset = true
    _bM:ConfigureScreenGui(_Ah.TriggerBotUI.ScreenGui)
    _Ah.TriggerBotUI.ScreenGui.Parent = _bU
    _bM.ProtectGui(_Ah.TriggerBotUI.ScreenGui)
    _Ah.TriggerBotUI.Handler = Instance.new("CanvasGroup")
    _Ah.TriggerBotUI.Handler.Name = "TriggerHandler"
    _Ah.TriggerBotUI.Handler.Position = UDim2.new(0.3, 0, 0.5, 0)
    _Ah.TriggerBotUI.Handler.Size = UDim2.new(
        0, 140, 0, 80
    )
    _Ah.TriggerBotUI.Handler.BackgroundColor3 = Color3.new(
        1, 1, 1
    )
    _Ah.TriggerBotUI.Handler.BackgroundTransparency = 1
    _Ah.TriggerBotUI.Handler.BorderSizePixel = 0
    _Ah.TriggerBotUI.Handler.BorderColor3 = Color3.new(
        0, 0, 0
    )
    _Ah.TriggerBotUI.Handler.AnchorPoint = Vector2.new(0.5, 0.5)
    _Ah.TriggerBotUI.Handler.Transparency = 1
    _Ah.TriggerBotUI.Handler.ClipsDescendants = true
    _Ah.TriggerBotUI.Handler.Active = true
    _Ah.TriggerBotUI.Handler.Parent = _Ah.TriggerBotUI.ScreenGui
    local _bCo = Instance.new("UICorner")
    _bCo.Name = "UICorner"
    _bCo.CornerRadius = UDim.new(0, 4)
    _bCo.Parent = _Ah.TriggerBotUI.Handler
    local _bCp = Instance.new("Frame")
    _bCp.Name = "TriggerButtonFrame"
    _bCp.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bCp.Size = UDim2.new(1, 0, 1, 0)
    _bCp.BackgroundColor3 = Color3.new(0.0470588, 0.0470588, 0.0470588)
    _bCp.BackgroundTransparency = 0.1
    _bCp.BorderSizePixel = 0
    _bCp.BorderColor3 = Color3.new(0, 0, 0)
    _bCp.AnchorPoint = Vector2.new(0.5, 0.5)
    _bCp.Transparency = 0.1
    _bCp.Parent = _Ah.TriggerBotUI.Handler
    _Ah.TriggerBotUI.TriggerButton = Instance.new("TextButton")
    _Ah.TriggerBotUI.TriggerButton.Name = "TriggerButton"
    _Ah.TriggerBotUI.TriggerButton.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Ah.TriggerBotUI.TriggerButton.Size = UDim2.new(
        1, -15, 1, -15
    )
    _Ah.TriggerBotUI.TriggerButton.BackgroundColor3 = Color3.new(
        152 / 255, 152 / 255, 152 / 255
    )
    _Ah.TriggerBotUI.TriggerButton.BackgroundTransparency = 0.75
    _Ah.TriggerBotUI.TriggerButton.BorderSizePixel = 0
    _Ah.TriggerBotUI.TriggerButton.BorderColor3 = Color3.new(
        0, 0, 0
    )
    _Ah.TriggerBotUI.TriggerButton.AnchorPoint = Vector2.new(0.5, 0.5)
    _Ah.TriggerBotUI.TriggerButton.TextTransparency = 0.25
    _Ah.TriggerBotUI.TriggerButton.Text = "TRIGGER BOT"
    _Ah.TriggerBotUI.TriggerButton.TextColor3 = Color3.new(
        1, 1, 1
    )
    _Ah.TriggerBotUI.TriggerButton.TextSize = 18
    _Ah.TriggerBotUI.TriggerButton.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal
    )
    _Ah.TriggerBotUI.TriggerButton.TextScaled = false
    _Ah.TriggerBotUI.TriggerButton.TextWrapped = true
    _Ah.TriggerBotUI.TriggerButton.Parent = _bCp
    local _bCq = Instance.new("UICorner")
    _bCq.Name = "UICorner"
    _bCq.CornerRadius = UDim.new(0, 2)
    _bCq.Parent = _Ah.TriggerBotUI.TriggerButton
    local _bCr = Instance.new("UIStroke")
    _bCr.Name = "UIStroke"
    _bCr.Color = Color3.new(
        152 / 255, 152 / 255,
        152 / 255
    )
    _bCr.Transparency = 0.5
    _bCr.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _bCr.Parent = _Ah.TriggerBotUI.TriggerButton
    local _bCs = Instance.new("UIStroke")
    _bCs.Name = "UIStroke"
    _bCs.Color = Color3.new(0, 0.0980392, 0.133333)
    _bCs.Transparency = 0.85
    _bCs.Parent = _Ah.TriggerBotUI.Handler
    local _bCt = Instance.new("UIAspectRatioConstraint")
    _bCt.Name = "UIAspectRatioConstraint"
    _bCt.AspectRatio = 2
    _bCt.Parent = _Ah.TriggerBotUI.Handler
    local function _bCu()
        _on.Config.TriggerBot.Enabled = not _on.Config.TriggerBot.Enabled
        _Ah.TriggerBotToggle:SetValue(_on.Config.TriggerBot.Enabled)
        _DQ:SetColor(_on.Config.TriggerBot.Enabled)
    end
    _Ah.TriggerBotUI.TriggerButton.MouseButton1Click:Connect(_bCu)
    _SV(_Ah.TriggerBotUI.Handler, _Ah.TriggerBotUI.Handler, 0.2)
end
do
    _Ah.BallStats.ScreenGui = Instance.new("ScreenGui")
    _Ah.BallStats.ScreenGui.Name = "BallStatsUI"
    _Ah.BallStats.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _Ah.BallStats.ScreenGui.ResetOnSpawn = false
    _Ah.BallStats.ScreenGui.IgnoreGuiInset = true
    _bM:ConfigureScreenGui(_Ah.BallStats.ScreenGui)
    _Ah.BallStats.ScreenGui.Enabled = false
    _Ah.BallStats.ScreenGui.Parent = _bU
    _bM.ProtectGui(_Ah.BallStats.ScreenGui)
    _Ah.BallStats.Handler = Instance.new("CanvasGroup")
    _Ah.BallStats.Handler.Name = "Handler"
    _Ah.BallStats.Handler.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Ah.BallStats.Handler.Size = UDim2.new(
        0, 170, 0, 90
    )
    _Ah.BallStats.Handler.BackgroundColor3 = Color3.new(1, 1, 1)
    _Ah.BallStats.Handler.BackgroundTransparency = 1
    _Ah.BallStats.Handler.BorderSizePixel = 0
    _Ah.BallStats.Handler.BorderColor3 = Color3.new(0, 0, 0)
    _Ah.BallStats.Handler.AnchorPoint = Vector2.new(0.5, 0.5)
    _Ah.BallStats.Handler.ClipsDescendants = true
    _Ah.BallStats.Handler.Active = true
    _Ah.BallStats.Handler.Parent = _Ah.BallStats.ScreenGui
    local _bCv = Instance.new("UICorner")
    _bCv.Name = "UICorner"
    _bCv.CornerRadius = UDim.new(0, 4)
    _bCv.Parent = _Ah.BallStats.Handler
    local _bCw = Instance.new("Frame")
    _bCw.Name = "MainFrame"
    _bCw.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bCw.Size = UDim2.new(1, 0, 1, 0)
    _bCw.BackgroundColor3 = Color3.new(0.0470588, 0.0470588, 0.0470588)
    _bCw.BackgroundTransparency = 0.1
    _bCw.BorderSizePixel = 0
    _bCw.BorderColor3 = Color3.new(0, 0, 0)
    _bCw.AnchorPoint = Vector2.new(0.5, 0.5)
    _bCw.Parent = _Ah.BallStats.Handler
    local _bCx = Instance.new("Frame")
    _bCx.Name = "LabelFrame"
    _bCx.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bCx.Size = UDim2.new(1, -15, 1, -15)
    _bCx.BackgroundColor3 = Color3.new(1, 1, 1)
    _bCx.BackgroundTransparency = 1
    _bCx.BorderSizePixel = 0
    _bCx.BorderColor3 = Color3.new(0, 0, 0)
    _bCx.AnchorPoint = Vector2.new(0.5, 0.5)
    _bCx.Parent = _bCw
    local _bCy = Instance.new("Frame")
    _bCy.Name = "Speed"
    _bCy.Size = UDim2.new(1, 0, 0.5, 0)
    _bCy.BackgroundColor3 = Color3.new(1, 1, 1)
    _bCy.BackgroundTransparency = 1
    _bCy.BorderSizePixel = 0
    _bCy.BorderColor3 = Color3.new(0, 0, 0)
    _bCy.Parent = _bCx
    local _bCz = Instance.new("TextLabel")
    _bCz.Name = "Title"
    _bCz.Position = UDim2.new(0.5, 0, 0, 10)
    _bCz.Size = UDim2.new(1, 0, 0, 10)
    _bCz.BackgroundColor3 = Color3.new(1, 1, 1)
    _bCz.BackgroundTransparency = 1
    _bCz.BorderSizePixel = 0
    _bCz.BorderColor3 = Color3.new(0, 0, 0)
    _bCz.AnchorPoint = Vector2.new(0.5, 0.5)
    _bCz.Text = "CURRENT SPEED"
    _bCz.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _bCz.TextSize = 14
    _bCz.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _bCz.TextXAlignment = Enum.TextXAlignment.Left
    _bCz.Parent = _bCy
    _Ah.BallStats.SpeedValue = Instance.new("TextLabel")
    _Ah.BallStats.SpeedValue.Name = "Value"
    _Ah.BallStats.SpeedValue.Position = UDim2.new(0.5, 0, 1, 0)
    _Ah.BallStats.SpeedValue.Size = UDim2.new(
        1, 0, 0, 20
    )
    _Ah.BallStats.SpeedValue.BackgroundColor3 = Color3.new(
        1, 1, 1
    )
    _Ah.BallStats.SpeedValue.BackgroundTransparency = 1
    _Ah.BallStats.SpeedValue.BorderSizePixel = 0
    _Ah.BallStats.SpeedValue.BorderColor3 = Color3.new(0, 0, 0)
    _Ah.BallStats.SpeedValue.AnchorPoint = Vector2.new(0.5, 1)
    _Ah.BallStats.SpeedValue.Text = "0"
    _Ah.BallStats.SpeedValue.TextColor3 = Color3.fromRGB(255, 255, 255)
    _Ah.BallStats.SpeedValue.TextSize = 20
    _Ah.BallStats.SpeedValue.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal
    )
    _Ah.BallStats.SpeedValue.TextXAlignment = Enum.TextXAlignment.Left
    _Ah.BallStats.SpeedValue.Parent = _bCy
    local _bCA = Instance.new("Frame")
    _bCA.Name = "PeakSpeed"
    _bCA.Position = UDim2.new(0, 0, 0.5, 0)
    _bCA.Size = UDim2.new(1, 0, 0.5, 0)
    _bCA.BackgroundColor3 = Color3.new(1, 1, 1)
    _bCA.BackgroundTransparency = 1
    _bCA.BorderSizePixel = 0
    _bCA.BorderColor3 = Color3.new(0, 0, 0)
    _bCA.Parent = _bCx
    _Ah.BallStats.PeakSpeedValue = Instance.new("TextLabel")
    _Ah.BallStats.PeakSpeedValue.Name = "Value"
    _Ah.BallStats.PeakSpeedValue.Position = UDim2.new(
        0.5, 0, 1, 0
    )
    _Ah.BallStats.PeakSpeedValue.Size = UDim2.new(
        1, 0, 0, 20
    )
    _Ah.BallStats.PeakSpeedValue.BackgroundColor3 = Color3.new(
        1, 1, 1
    )
    _Ah.BallStats.PeakSpeedValue.BackgroundTransparency = 1
    _Ah.BallStats.PeakSpeedValue.BorderSizePixel = 0
    _Ah.BallStats.PeakSpeedValue.BorderColor3 = Color3.new(
        0, 0, 0
    )
    _Ah.BallStats.PeakSpeedValue.AnchorPoint = Vector2.new(0.5, 1)
    _Ah.BallStats.PeakSpeedValue.Text = "0"
    _Ah.BallStats.PeakSpeedValue.TextColor3 = Color3.fromRGB(
        255, 255, 255
    )
    _Ah.BallStats.PeakSpeedValue.TextSize = 20
    _Ah.BallStats.PeakSpeedValue.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal
    )
    _Ah.BallStats.PeakSpeedValue.TextXAlignment = Enum.TextXAlignment.Left
    _Ah.BallStats.PeakSpeedValue.Parent = _bCA
    local _bCB = Instance.new("TextLabel")
    _bCB.Name = "Title"
    _bCB.Position = UDim2.new(0.5, 0, 0, 10)
    _bCB.Size = UDim2.new(1, 0, 0, 10)
    _bCB.BackgroundColor3 = Color3.new(1, 1, 1)
    _bCB.BackgroundTransparency = 1
    _bCB.BorderSizePixel = 0
    _bCB.BorderColor3 = Color3.new(0, 0, 0)
    _bCB.AnchorPoint = Vector2.new(0.5, 0.5)
    _bCB.Text = "PEAK SPEED"
    _bCB.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _bCB.TextSize = 14
    _bCB.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _bCB.TextXAlignment = Enum.TextXAlignment.Left
    _bCB.Parent = _bCA
    local _bCC = Instance.new("UIStroke")
    _bCC.Name = "UIStroke"
    _bCC.Color = Color3.new(0, 0.0980392, 0.133333)
    _bCC.Transparency = 0.85
    _bCC.Parent = _Ah.BallStats.Handler
    _SV(_Ah.BallStats.Handler, _Ah.BallStats.Handler, 0.2)
end
do
    _Ah.StatsUI.ScreenGui = Instance.new("ScreenGui")
    _Ah.StatsUI.ScreenGui.Name = "StatsUI"
    _Ah.StatsUI.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _Ah.StatsUI.ScreenGui.ResetOnSpawn = false
    _Ah.StatsUI.ScreenGui.IgnoreGuiInset = true
    _bM:ConfigureScreenGui(_Ah.StatsUI.ScreenGui)
    _Ah.StatsUI.ScreenGui.Enabled = false
    _Ah.StatsUI.ScreenGui.Parent = _bU
    _bM.ProtectGui(_Ah.StatsUI.ScreenGui)
    _Ah.StatsUI.Handler = Instance.new("CanvasGroup")
    _Ah.StatsUI.Handler.Name = "Handler"
    _Ah.StatsUI.Handler.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Ah.StatsUI.Handler.Size = UDim2.new(0, 327, 0, 45)
    _Ah.StatsUI.Handler.BackgroundColor3 = Color3.new(1, 1, 1)
    _Ah.StatsUI.Handler.BackgroundTransparency = 1
    _Ah.StatsUI.Handler.BorderSizePixel = 0
    _Ah.StatsUI.Handler.BorderColor3 = Color3.new(0, 0, 0)
    _Ah.StatsUI.Handler.AnchorPoint = Vector2.new(0.5, 0.5)
    _Ah.StatsUI.Handler.ClipsDescendants = true
    _Ah.StatsUI.Handler.Active = true
    _Ah.StatsUI.Handler.Parent = _Ah.StatsUI.ScreenGui
    local _bCD = Instance.new("UICorner")
    _bCD.Name = "UICorner"
    _bCD.CornerRadius = UDim.new(0, 4)
    _bCD.Parent = _Ah.StatsUI.Handler
    local _bCE = Instance.new("Frame")
    _bCE.Name = "MainFrame"
    _bCE.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bCE.Size = UDim2.new(1, 0, 1, 0)
    _bCE.BackgroundColor3 = Color3.new(0.0470588, 0.0470588, 0.0470588)
    _bCE.BackgroundTransparency = 0.10000000149011612
    _bCE.BorderSizePixel = 0
    _bCE.BorderColor3 = Color3.new(0, 0, 0)
    _bCE.AnchorPoint = Vector2.new(0.5, 0.5)
    _bCE.Parent = _Ah.StatsUI.Handler
    local _bCF = Instance.new("Frame")
    _bCF.Name = "LabelFrame"
    _bCF.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bCF.Size = UDim2.new(1, -15, 1, -15)
    _bCF.BackgroundColor3 = Color3.new(1, 1, 1)
    _bCF.BackgroundTransparency = 1
    _bCF.BorderSizePixel = 0
    _bCF.BorderColor3 = Color3.new(0, 0, 0)
    _bCF.AnchorPoint = Vector2.new(0.5, 0.5)
    _bCF.Parent = _bCE
    local _bCG = Instance.new("Frame")
    _bCG.Name = "FPS"
    _bCG.Position = UDim2.new(0, 0, 0.5, 0)
    _bCG.Size = UDim2.new(0, 78, 1, 0)
    _bCG.BackgroundColor3 = Color3.new(1, 1, 1)
    _bCG.BackgroundTransparency = 1
    _bCG.BorderSizePixel = 0
    _bCG.BorderColor3 = Color3.new(0, 0, 0)
    _bCG.AnchorPoint = Vector2.new(0, 0.5)
    _bCG.Parent = _bCF
    local _bCH = Instance.new("TextLabel")
    _bCH.Name = "Title"
    _bCH.Position = UDim2.new(0.5, 0, 0, 0)
    _bCH.Size = UDim2.new(1, 0, 0, 10)
    _bCH.BackgroundColor3 = Color3.new(1, 1, 1)
    _bCH.BackgroundTransparency = 1
    _bCH.BorderSizePixel = 0
    _bCH.BorderColor3 = Color3.new(0, 0, 0)
    _bCH.AnchorPoint = Vector2.new(0.5, 0)
    _bCH.Text = "FPS"
    _bCH.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _bCH.TextSize = 12
    _bCH.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _bCH.TextXAlignment = Enum.TextXAlignment.Left
    _bCH.Parent = _bCG
    _Ah.StatsUI.States.FPS = Instance.new("TextLabel")
    _Ah.StatsUI.States.FPS.Name = "Value"
    _Ah.StatsUI.States.FPS.Position = UDim2.new(0.5, 0, 1, 0)
    _Ah.StatsUI.States.FPS.Size = UDim2.new(
        1, 0, 0, 20
    )
    _Ah.StatsUI.States.FPS.BackgroundColor3 = Color3.new(
        1, 1, 1
    )
    _Ah.StatsUI.States.FPS.BackgroundTransparency = 1
    _Ah.StatsUI.States.FPS.BorderSizePixel = 0
    _Ah.StatsUI.States.FPS.BorderColor3 = Color3.new(0, 0, 0)
    _Ah.StatsUI.States.FPS.AnchorPoint = Vector2.new(0.5, 1)
    _Ah.StatsUI.States.FPS.Text = "0"
    _Ah.StatsUI.States.FPS.TextColor3 = Color3.new(1, 1, 1)
    _Ah.StatsUI.States.FPS.TextSize = 17
    _Ah.StatsUI.States.FPS.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal
    )
    _Ah.StatsUI.States.FPS.TextXAlignment = Enum.TextXAlignment.Left
    _Ah.StatsUI.States.FPS.TextYAlignment = Enum.TextYAlignment.Bottom
    _Ah.StatsUI.States.FPS.Parent = _bCG
    local _bCI = Instance.new("Frame")
    _bCI.Name = "PING"
    _bCI.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bCI.Size = UDim2.new(0, 78, 1, 0)
    _bCI.BackgroundColor3 = Color3.new(1, 1, 1)
    _bCI.BackgroundTransparency = 1
    _bCI.BorderSizePixel = 0
    _bCI.BorderColor3 = Color3.new(0, 0, 0)
    _bCI.AnchorPoint = Vector2.new(0, 0.5)
    _bCI.Parent = _bCF
    local _bCJ = Instance.new("TextLabel")
    _bCJ.Name = "Title"
    _bCJ.Position = UDim2.new(0.5, 0, 0, 0)
    _bCJ.Size = UDim2.new(1, 0, 0, 10)
    _bCJ.BackgroundColor3 = Color3.new(1, 1, 1)
    _bCJ.BackgroundTransparency = 1
    _bCJ.BorderSizePixel = 0
    _bCJ.BorderColor3 = Color3.new(0, 0, 0)
    _bCJ.AnchorPoint = Vector2.new(0.5, 0)
    _bCJ.Text = "PING"
    _bCJ.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _bCJ.TextSize = 12
    _bCJ.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _bCJ.TextXAlignment = Enum.TextXAlignment.Left
    _bCJ.Parent = _bCI
    _Ah.StatsUI.States.PING = Instance.new("TextLabel")
    _Ah.StatsUI.States.PING.Name = "Value"
    _Ah.StatsUI.States.PING.Position = UDim2.new(0.5, 0, 1, 0)
    _Ah.StatsUI.States.PING.Size = UDim2.new(
        1, 0, 0, 20
    )
    _Ah.StatsUI.States.PING.BackgroundColor3 = Color3.new(
        1, 1, 1
    )
    _Ah.StatsUI.States.PING.BackgroundTransparency = 1
    _Ah.StatsUI.States.PING.BorderSizePixel = 0
    _Ah.StatsUI.States.PING.BorderColor3 = Color3.new(0, 0, 0)
    _Ah.StatsUI.States.PING.AnchorPoint = Vector2.new(0.5, 1)
    _Ah.StatsUI.States.PING.Text = "0ms"
    _Ah.StatsUI.States.PING.TextColor3 = Color3.new(1, 1, 1)
    _Ah.StatsUI.States.PING.TextSize = 17
    _Ah.StatsUI.States.PING.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal
    )
    _Ah.StatsUI.States.PING.TextXAlignment = Enum.TextXAlignment.Left
    _Ah.StatsUI.States.PING.TextYAlignment = Enum.TextYAlignment.Bottom
    _Ah.StatsUI.States.PING.Parent = _bCI
    local _bCK = Instance.new("UIListLayout")
    _bCK.Name = "UIListLayout"
    _bCK.FillDirection = Enum.FillDirection.Horizontal
    _bCK.VerticalAlignment = Enum.VerticalAlignment.Center
    _bCK.SortOrder = Enum.SortOrder.LayoutOrder
    _bCK.Parent = _bCF
    local _bCL = Instance.new("Frame")
    _bCL.Name = "CPU"
    _bCL.Position = UDim2.new(0, 0, 0.5, 0)
    _bCL.Size = UDim2.new(0, 78, 1, 0)
    _bCL.BackgroundColor3 = Color3.new(1, 1, 1)
    _bCL.BackgroundTransparency = 1
    _bCL.BorderSizePixel = 0
    _bCL.BorderColor3 = Color3.new(0, 0, 0)
    _bCL.AnchorPoint = Vector2.new(0, 0.5)
    _bCL.Parent = _bCF
    local _bCM = Instance.new("TextLabel")
    _bCM.Name = "Title"
    _bCM.Position = UDim2.new(0.5, 0, 0, 0)
    _bCM.Size = UDim2.new(1, 0, 0, 10)
    _bCM.BackgroundColor3 = Color3.new(1, 1, 1)
    _bCM.BackgroundTransparency = 1
    _bCM.BorderSizePixel = 0
    _bCM.BorderColor3 = Color3.new(0, 0, 0)
    _bCM.AnchorPoint = Vector2.new(0.5, 0)
    _bCM.Text = "CPU"
    _bCM.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _bCM.TextSize = 12
    _bCM.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _bCM.TextXAlignment = Enum.TextXAlignment.Left
    _bCM.Parent = _bCL
    _Ah.StatsUI.States.CPU = Instance.new("TextLabel")
    _Ah.StatsUI.States.CPU.Name = "Value"
    _Ah.StatsUI.States.CPU.Position = UDim2.new(0.5, 0, 1, 0)
    _Ah.StatsUI.States.CPU.Size = UDim2.new(
        1, 0, 0, 20
    )
    _Ah.StatsUI.States.CPU.BackgroundColor3 = Color3.new(1, 1, 1)
    _Ah.StatsUI.States.CPU.BackgroundTransparency = 1
    _Ah.StatsUI.States.CPU.BorderSizePixel = 0
    _Ah.StatsUI.States.CPU.BorderColor3 = Color3.new(0, 0, 0)
    _Ah.StatsUI.States.CPU.AnchorPoint = Vector2.new(0.5, 1)
    _Ah.StatsUI.States.CPU.Text = "0%"
    _Ah.StatsUI.States.CPU.TextColor3 = Color3.new(1, 1, 1)
    _Ah.StatsUI.States.CPU.TextSize = 17
    _Ah.StatsUI.States.CPU.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal
    )
    _Ah.StatsUI.States.CPU.TextXAlignment = Enum.TextXAlignment.Left
    _Ah.StatsUI.States.CPU.TextYAlignment = Enum.TextYAlignment.Bottom
    _Ah.StatsUI.States.CPU.Parent = _bCL
    local _bCN = Instance.new("Frame")
    _bCN.Name = "MEMORY"
    _bCN.Position = UDim2.new(0.5, 0, 0.5, 0)
    _bCN.Size = UDim2.new(0, 78, 1, 0)
    _bCN.BackgroundColor3 = Color3.new(1, 1, 1)
    _bCN.BackgroundTransparency = 1
    _bCN.BorderSizePixel = 0
    _bCN.BorderColor3 = Color3.new(0, 0, 0)
    _bCN.AnchorPoint = Vector2.new(0, 0.5)
    _bCN.Parent = _bCF
    local _bCO = Instance.new("TextLabel")
    _bCO.Name = "Title"
    _bCO.Position = UDim2.new(0.5, 0, 0, 0)
    _bCO.Size = UDim2.new(1, 0, 0, 10)
    _bCO.BackgroundColor3 = Color3.new(1, 1, 1)
    _bCO.BackgroundTransparency = 1
    _bCO.BorderSizePixel = 0
    _bCO.BorderColor3 = Color3.new(0, 0, 0)
    _bCO.AnchorPoint = Vector2.new(0.5, 0)
    _bCO.Text = "MEMORY"
    _bCO.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _bCO.TextSize = 12
    _bCO.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _bCO.TextXAlignment = Enum.TextXAlignment.Left
    _bCO.Parent = _bCN
    _Ah.StatsUI.States.MEMORY = Instance.new("TextLabel")
    _Ah.StatsUI.States.MEMORY.Name = "Value"
    _Ah.StatsUI.States.MEMORY.Position = UDim2.new(
        0.5, 0, 1, 0
    )
    _Ah.StatsUI.States.MEMORY.Size = UDim2.new(
        1, 0, 0, 20
    )
    _Ah.StatsUI.States.MEMORY.BackgroundColor3 = Color3.new(
        1, 1, 1
    )
    _Ah.StatsUI.States.MEMORY.BackgroundTransparency = 1
    _Ah.StatsUI.States.MEMORY.BorderSizePixel = 0
    _Ah.StatsUI.States.MEMORY.BorderColor3 = Color3.new(
        0, 0, 0
    )
    _Ah.StatsUI.States.MEMORY.AnchorPoint = Vector2.new(0.5, 1)
    _Ah.StatsUI.States.MEMORY.Text = "2300mb"
    _Ah.StatsUI.States.MEMORY.TextColor3 = Color3.new(1, 1, 1)
    _Ah.StatsUI.States.MEMORY.TextSize = 17
    _Ah.StatsUI.States.MEMORY.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal
    )
    _Ah.StatsUI.States.MEMORY.TextXAlignment = Enum.TextXAlignment.Left
    _Ah.StatsUI.States.MEMORY.TextYAlignment = Enum.TextYAlignment.Bottom
    _Ah.StatsUI.States.MEMORY.Parent = _bCN
    local _bCP = Instance.new("UIStroke")
    _bCP.Name = "UIStroke"
    _bCP.Color = Color3.new(0, 0.0980392, 0.133333)
    _bCP.Transparency = 0.85
    _bCP.Parent = _Ah.StatsUI.Handler
    _SV(_Ah.StatsUI.Handler, _Ah.StatsUI.Handler, 0.2)
end
_bM:Track(
    _bQ.InputBegan:Connect(
        function(_bCQ, _bCR)
            if _bCR or _bM.KeybindCaptureActive or _bQ:GetFocusedTextBox() then
                return
            end
            if _bCQ.UserInputType ~= Enum.UserInputType.Keyboard then
                return
            end
            if _on.Config.AutoParry.Keybind and _bCQ.KeyCode == _on.Config.AutoParry.Keybind then
                _on.Config.AutoParry.Enabled = not _on.Config.AutoParry.Enabled
                _Ah.AutoParryToggle:SetValue(_on.Config.AutoParry.Enabled)
                _nV.new(
                    "Apex", _on.Config.AutoParry.Enabled and "Auto Parry enabled." or "Auto Parry disabled.",
                    3
                )
            end
            if _on.Config.ManualSpamParry.Keybind and _bCQ.KeyCode == _on.Config.ManualSpamParry.Keybind then
                _Yg(not _on.Config.ManualSpamParry.Spamming, true)
                _nV.new(
                    "Apex", _on.Config.ManualSpamParry.Spamming and "Manual Spam enabled." or "Manual Spam disabled.",
                    3
                )
            end
            if _on.Config.TriggerBot.Keybind and _bCQ.KeyCode == _on.Config.TriggerBot.Keybind then
                _on.Config.TriggerBot.Enabled = not _on.Config.TriggerBot.Enabled
                _Ah.TriggerBotToggle:SetValue(_on.Config.TriggerBot.Enabled)
                _nV.new(
                    "Apex", _on.Config.TriggerBot.Enabled and "Trigger Bot enabled." or "Trigger Bot disabled.",
                    3
                )
            end
        end
    )
)
do
    do
        do
            local _bCS = _nW.SwordController.SetSword
            _nW.SwordController.SetSword = function(_bCT, _bCU)
                if _os.Enabled and _os.Targets.SwordAnimation.Enabled and _os.Targets.SwordAnimation.AnimationName and _os.Targets.SwordAnimation.AnimationName ~= "" then
                    _bCU = _os.Targets.SwordAnimation.AnimationName
                end
                return _bCS(_bCT, _bCU)
            end
        end
        do
            local _bCV = _nW.swordInstances.EquipSwordTo
            _os.System.OriginalEquipSwordTo = _bCV
            _nW.swordInstances.EquipSwordTo = function(_bCW, _bCX, _bCY)
                if _os.Enabled and _os.Targets.SwordModel.Enabled and _os.Targets.SwordModel.ModelName and _os.Targets.SwordModel.ModelName ~= "" and _bCX == _DX(
                ) then
                    _bCY = _os.Targets.SwordModel.ModelName
                end
                return _bCV(_bCW, _bCX, _bCY)
            end
        end
    end
    _bM:Track(
        _bN.Remotes.ParrySuccessAll.OnClientEvent:Connect(
            function(...)
                if not _os.System.playParryFunc then
                    return
                end
                local _bCZ = {...}
                if _ot.NoRenderEnabled then
                    _bCZ[1] = nil
                    _bCZ[3] = nil
                    return _os.System.playParryFunc(unpack(_bCZ))
                end
                if tostring(_bCZ[4]) ~= _on.Player.LocalPlayer.Name then
                    _os.System.lastOtherParryTimestamp = tick()
                elseif _os.Enabled and _os.Targets.SwordFX.Enabled and _os.Targets.SwordFX.FXName and _os.Targets.SwordFX.FXName ~= "" then
                    if _os.System.SlashName then
                        _bCZ[1] = _os.System.SlashName
                    end
                    _bCZ[3] = _os.Targets.SwordFX.FXName
                end
                return _os.System.playParryFunc(unpack(_bCZ))
            end
        )
    )
end
do
    _bM:Track(
        _nW.Runtime.ChildAdded:Connect(
            function(_bDa)
                if _ot.HideServerRendering then
                    _bX:AddItem(_bDa, 0)
                end
            end
        )
    )
end
do
    _bM:Track(
        _bN.Remotes.DeathBall.OnClientEvent:Connect(
            function(_bDb, _bDc)
                _on.Config.ParrySettings.Detections.DeathSlashBall.Flag = _bDc
            end
        )
    )
    _bM:Track(
        _bN.Remotes.InfinityBall.OnClientEvent:Connect(
            function(_bDd, _bDe)
                _on.Config.ParrySettings.Detections.InfinityBall.Flag = _bDe
            end
        )
    )
    _bM:Track(
        _bN.Remotes.TimeHoleHoldBall.OnClientEvent:Connect(
            function(_bDf, _bDg)
                _on.Config.ParrySettings.Detections.TimeHole.Flag = _bDg
            end
        )
    )
end
do
    for _bDh, _bDi in getconnections(_bN.Remotes.ParrySuccessAll.OnClientEvent) do
        if _bDi.Function and debug.getinfo(_bDi.Function).name == "parrySuccessAll" then
            _os.System.parrySuccessAllConnection = _bDi
            _os.System.playParryFunc = _bDi.Function
            print("[ACHAOTIC]:[DEBUG] Found parrySuccessAll connection")
            _bDi:Disable()
            break
        end
    end
    for _bDj, _bDk in getconnections(_bN.Remotes.ParrySuccessClient.Event) do
        if _bDk.Function and debug.getinfo(_bDk.Function).name == "parrySuccessAll" then
            _os.System.parrySuccessClientConnection = _bDk
            print("[Apex]:[DEBUG] Found parrySuccessClient connection")
            _bDk:Disable()
        end
    end
end
_bM:Track(
    _bN.Remotes.ParrySuccess.OnClientEvent:Connect(
        function()
            if _on.Config.Animation.SpamAnimationParries < 5 then
                _on.Config.Animation.SpamAnimationParries += 1
                task.delay(
                    0.05,
                    function()
                        if _on.Config.Animation.SpamAnimationParries > 0 then
                            _on.Config.Animation.SpamAnimationParries -= 1
                        end
                    end
                )
            end
            if _on.Config.ParrySettings.VisualiserParries < 10 then
                _on.Config.ParrySettings.VisualiserParries += 1
                task.delay(
                    0.25,
                    function()
                        if _on.Config.ParrySettings.VisualiserParries > 0 then
                            _on.Config.ParrySettings.VisualiserParries -= 1
                        end
                    end
                )
            end
            _Et = true
            local _bDl = _DY()
            if _bDl and _on.Config.ParrySettings.ParryMethod ~= "Legit" then
                for _bDm, _bDn in pairs(_bDl.Animator:GetPlayingAnimationTracks()) do
                    if _bDn.Name == "GrabParry" or _bDn.Name == "Grab" then
                        if not _on.Config.Animation.AnimationSpammingMode and not _DT.FEMode then
                            _bDn.TimePosition = 0
                        end
                        _Ea(_bDn)
                    end
                end
            end
            if _op.HitEffectEnabled then
                for _bDo, _bDp in pairs(_IC()) do
                    _op.HitEffectService:Emit(_bDp, _bDp.Position)
                end
            end
        end
    )
)
local _bDq = 0
local _bDr = {}
local _bDs = os.clock()
local function _bDt(_bDu)
    _on.Config.Animation.AnimationSpammingMode = _on.Config.Animation.SpamAnimationParries > 1
    if _op.VisualisersEnabled then
        if _DX() and _DX():FindFirstChild("HumanoidRootPart") then
            local _bDv = _DX()
            local _bDw = _bDv.HumanoidRootPart
            local _bDx = _on.Config.AutoSpamParry.Spamming or _on.Config.ManualSpamParry.Spamming
            local _bDy = _bDx and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(
                255, 255, 255
            )
            local _bDz = (_bDx and 40 + _on.Config.ParrySettings.VisualiserParries or math.clamp(
                _on.Global.AutoParryCurrentAccuracy, 10, 220
            ))
            _op.VisualiserService:SetColor(_bDy)
            _op.VisualiserService:Update(_bDv, _bDw.Position, _bDz)
        end
    end
    if _on.Config.BallStats.Enabled then
        local _bDA = _IC()
        local _bDB = 0
        for _bDC, _bDD in pairs(_bDA) do
            if _bDD then
                local _bDE = _bDD.AssemblyLinearVelocity.Magnitude
                _bDB = _bDE
                if _bDE > _Ah.BallStats.PeakSpeed then
                    _Ah.BallStats.PeakSpeed = _bDE
                end
                break
            end
        end
        _Ah.BallStats.SpeedValue.Text = tostring(math.floor(_bDB))
        _Ah.BallStats.PeakSpeedValue.Text = tostring(math.floor(_Ah.BallStats.PeakSpeed))
    end
    if _on.Config.ClientStats.Enabled then
        local _bDF = 0
        local _bDG = 0
        local _bDH = 0
        local _bDI = 0
        do
            _bDq = os.clock()
            for _bDJ = #_bDr, 1, -1 do
                _bDr[_bDJ + 1] = _bDr[_bDJ] >= _bDq - 1 and _bDr[_bDJ] or nil
            end
            _bDr[1] = _bDq
            _bDF = (math.floor(
                os.clock() - _bDs >= 1 and #_bDr or #_bDr / (os.clock() - _bDs)
            ))
        end
        _bDG = _bP.Network.ServerStatsItem["Data Ping"]:GetValue()
        _bDI = _bP:GetTotalMemoryUsageMb()
        _bDH = math.clamp(_bDI / 50, 1, 100)
        _Ah.StatsUI.States.FPS.Text = tostring(math.floor(_bDF))
        _Ah.StatsUI.States.PING.Text = string.format("%sms", tostring(math.floor(_bDG)))
        _Ah.StatsUI.States.CPU.Text = tostring(math.floor(_bDH)) .. "%"
        _Ah.StatsUI.States.MEMORY.Text = string.format("%smb", tostring(math.floor(_bDI)))
    end
end
local function _bDK(_bDL)
    _bDt(_bDL)
end
do
    local _bDM = 0.05
    local _bDN = 10
    local _bDO = 18
    local _bDP = 6
    local _bDQ = {
        Accumulator = 0, Throttle = 1, Sent = 0,
        WindowStart = os.clock(), NetCheckAt = 0, BasePing = nil,
        FastBallSpeed = 0, FastBallBonus = _bDP,
    }
    local function _bDR()
        local _bDS = _on.Config
        return _bDS.AutoSpamParry.Spamming and not _HR()
    end
    local function _bDT(_bDU, _bDV)
        if _bDU - _bDQ.NetCheckAt < 0.25 then
            return
        end
        _bDQ.NetCheckAt = _bDU
        local _bDW = _on.Config.AutoSpamParry
        local _bDX, _bDY = pcall(
            function()
                return _bP.Network.ServerStatsItem["Data Ping"]:GetValue()
            end
        )
        if _bDX and _bDY and _bDY > 0 then
            if _bDV then
                _bDQ.BasePing = _bDQ.BasePing and (_bDQ.BasePing + (_bDY - _bDQ.BasePing) * 0.2) or _bDY
            end
        end
        if _bDV then
            _bDQ.Throttle = 1
            return
        end
        if not _bDW.NetworkSafe then
            _bDQ.Throttle = 1
            return
        end
        local _bDZ = false
        if _bDX and _bDY and _bDQ.BasePing then
            _bDZ = _bDY > _bDQ.BasePing * 1.6 + 40
        end
        local _bEa, _bEb = pcall(
            function()
                return _bP.Network.ServerStatsItem["Data Send Kbps"]:GetValue()
            end
        )
        if _bEa and _bEb and _bEb > (_bDW.SendLimitKbps or 800) then
            _bDZ = true
        end
        if _bDZ then
            _bDQ.Throttle = math.max(0.2, _bDQ.Throttle * 0.8)
        else
            _bDQ.Throttle = math.min(1, _bDQ.Throttle + 0.1)
        end
    end
    local function _bEc()
        local _bEd = _on.Config.AutoSpamParry
        local _bEe = tonumber(_on.Global.AutoSpamBallSpeed) or 0
        local _bEf = math.max(1, tonumber(_bEd.FastBallSpamThreshold) or 500)
        local _bEg = math.clamp(
            math.floor(tonumber(_bEd.FastBallBoostMax) or 18), _bDP, 18
        )
        local _bEh = _bDP
        if _bEe > _bEf then
            _bEh += math.floor((_bEe - _bEf) / 100)
        end
        _bEh = math.clamp(_bEh, _bDP, _bEg)
        _bEh = math.max(_bDP, math.floor(_bEh * _bDQ.Throttle + 0.5))
        _bDQ.FastBallSpeed = _bEe
        _bDQ.FastBallBonus = _bEh
        return _bEh
    end
    local function _bEi(_bEj)
        if _bEj - _bDQ.WindowStart < 1 then
            return
        end
        local _bEk = _bEj - _bDQ.WindowStart
        local _bEl = _bDQ.Sent / _bEk
        _bDQ.Sent = 0
        _bDQ.WindowStart = _bEj
        pcall(
            function()
                _Ah.SpamLoopRPSLabel:SetValue(string.format("Loop RPS: %d", math.floor(_bEl + 0.5)))
                _Ah.SpamAccumulatorLabel:SetValue(
                    string.format("Network limiter: %d%%", math.floor(_bDQ.Throttle * 100 + 0.5))
                )
                _Ah.SpamFastBallLabel:SetValue(
                    string.format("Fast ball: %.0f studs/s | boost: +%d/18", _bDQ.FastBallSpeed, _bDQ.FastBallBonus)
                )
            end
        )
    end
    _bM:Track(
        _bR.PreSimulation:Connect(
            function(_bEm)
                local _bEn = os.clock()
                if not _bDR() then
                    _bDQ.Accumulator = 0
                    _bDQ.FastBallSpeed = 0
                    _bDQ.FastBallBonus = _bDP
                    _bDT(_bEn, true)
                    _bEi(_bEn)
                    return
                end
                _bDT(_bEn, false)
                local _bEo = _on.Config.AutoSpamParry
                local _bEp = math.clamp(
                    tonumber(_bEo.CPS) or 60, 60, 500
                )
                local _bEq = _bEp * _bDQ.Throttle
                local _bEr = tonumber(_bEm) or 0
                if _bEr < 0 or _bEr > _bDM then
                    _bEr = 0
                end
                _bDQ.Accumulator += _bEr
                local _bEs = math.floor(_bDQ.Accumulator * _bEq)
                if _bEs >= 1 and _bEq > 0 then
                    _bDQ.Accumulator = math.max(0, _bDQ.Accumulator - _bEs / _bEq)
                    if _bEs >= _bDN then
                        _bDQ.Accumulator = math.min(_bDQ.Accumulator, 0.5 / _bEq)
                    end
                    local _bEt = _bEc()
                    local _bEu = math.min(_bEs, _bDN)
                    local _bEv = math.min(_bEu + _bEt, _bDO)
                    local _bEw = _IB(_bEv)
                    _bDQ.Sent += _bEw
                    local _bEx = _on.Config
                    if _bEw > 0 and _bEx.ParrySettings.ParryMethod ~= "Legit" and _bEx.AutoSpamParry.AnimationFix and _bEx.AutoSpamParry.Spamming then
                        _EI()
                    end
                else
                    _bEc()
                end
                _bEi(_bEn)
            end
        )
    )
    _DV = function()
        _bDQ.Accumulator = 0
        _bDQ.Throttle = 1
    end
end
_DP:Visible(_on.Config.ManualSpamParry.UI)
_DQ:Visible(_on.Config.TriggerBot.UI)
local _bEy = _bR.PreRender or _bR.Heartbeat
_bM:Track(_bEy:Connect(_RM))
_bM:Track(_bR.Heartbeat:Connect(_bDK))
_DU = function()
    _DT.Cache = {}
    if _DN then
        _DN:ClearCache()
    end
    _nV.new("Apex", "Cleared internal caches.", 5)
end
_DW = function()
    if _DN then
        pcall(
            function()
                _DN:Stop()
            end
        )
    end
    if _Ah and _Ah.Window and type(_Ah.Window.Destroy) == "function" then
        pcall(
            function()
                _Ah.Window:Destroy()
            end
        )
    end
    _bM:Unload()
    local _bEz = _on.Config
    _XI += 1
    if _XH then
        pcall(task.cancel, _XH)
        _XH = nil
    end
    _bEz.AutoParry.Enabled = false
    _bEz.ManualSpamParry.Spamming = false
    _bEz.TriggerBot.Enabled = false
    _bEz.AutoSpamParry.Enabled = false
    _op.VisualiserService:ClearAll()
    _os.Enabled = false
    _os.System.parrySuccessAllConnection:Enable()
    _os.System.parrySuccessClientConnection:Enable()
    _Ah.StatsUI.ScreenGui:Destroy()
    _Ah.BallStats.ScreenGui:Destroy()
    _Ah.SpamUI.ScreenGui:Destroy()
    _Ah.TriggerBotUI.ScreenGui:Destroy()
    _bM:Unload()
end
_bM:Track(
    _on.Player.LocalPlayer.CharacterAdded:Connect(
        function()
            _op.VisualiserService:ClearAll()
            task.delay(
                1.5,
                function()
                    if _os.Targets.SwordModel.Enabled and _os.Targets.SwordModel.ModelName and _os.Targets.SwordModel.ModelName ~= "" then
                        _os.System.functions.setSword()
                    end
                end
            )
        end
    )
)
pcall(
    function()
        _bM.Apex.MigrateOldSaves()
    end
)
pcall(
    function()
        _bM.SaveManager:Boot()
    end
)
pcall(
    function()
        _bM.Apex.Init()
    end
)
task.delay(
    0.75,
    function()
        pcall(
            function()
                _DN:Start()
            end
        )
    end
)
_nV.new("Apex", "Loaded.", 10)
