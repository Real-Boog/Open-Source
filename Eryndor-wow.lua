-- not renamed. do it urself

local _v = (function()
    local _a = 6.5
    local _b = game:GetService("TweenService")
    local _c = game:GetService("CoreGui")
    local _d = false
    local _e
    local _u = pcall(
        function()
            _e = Instance.new("ScreenGui")
            _e.Name = "EryndorLoading"
            _e.IgnoreGuiInset = true
            _e.ResetOnSpawn = false
            _e.DisplayOrder = 2147483647
            _e.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            local _f = protect_gui or protectgui or (syn and syn.protect_gui)
            if _f then
                pcall(_f, _e)
            end
            local _g = Instance.new("CanvasGroup")
            _g.Name = "Root"
            _g.Size = UDim2.fromScale(1, 1)
            _g.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
            _g.BorderSizePixel = 0
            _g.GroupTransparency = 0
            _g.Parent = _e
            local _h = Instance.new("TextLabel")
            _h.BackgroundTransparency = 1
            _h.AnchorPoint = Vector2.new(0.5, 0.5)
            _h.Position = UDim2.fromScale(0.5, 0.42)
            _h.Size = UDim2.fromOffset(500, 60)
            _h.Font = Enum.Font.GothamBold
            _h.Text = "Eryndor"
            _h.TextSize = 48
            _h.TextColor3 = Color3.fromRGB(235, 235, 245)
            _h.Parent = _g
            local _i = Instance.new("TextLabel")
            _i.BackgroundTransparency = 1
            _i.AnchorPoint = Vector2.new(0.5, 0.5)
            _i.Position = UDim2.new(0.5, 0, 0.42, 42)
            _i.Size = UDim2.fromOffset(500, 24)
            _i.Font = Enum.Font.Gotham
            _i.Text = "Blade Ball"
            _i.TextSize = 16
            _i.TextColor3 = Color3.fromRGB(140, 140, 160)
            _i.Parent = _g
            local _j = Instance.new("Frame")
            _j.AnchorPoint = Vector2.new(0.5, 0.5)
            _j.Position = UDim2.fromScale(0.5, 0.6)
            _j.Size = UDim2.fromOffset(360, 6)
            _j.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
            _j.BorderSizePixel = 0
            _j.Parent = _g
            Instance.new("UICorner", _j).CornerRadius = UDim.new(1, 0)
            local _k = Instance.new("Frame")
            _k.Size = UDim2.fromScale(0, 1)
            _k.BackgroundColor3 = Color3.fromRGB(150, 90, 255)
            _k.BorderSizePixel = 0
            _k.Parent = _j
            Instance.new("UICorner", _k).CornerRadius = UDim.new(1, 0)
            local _l = Instance.new("TextLabel")
            _l.BackgroundTransparency = 1
            _l.AnchorPoint = Vector2.new(0.5, 0.5)
            _l.Position = UDim2.new(0.5, 0, 0.6, 28)
            _l.Size = UDim2.fromOffset(500, 20)
            _l.Font = Enum.Font.Gotham
            _l.Text = "Initializing..."
            _l.TextSize = 14
            _l.TextColor3 = Color3.fromRGB(170, 170, 190)
            _l.Parent = _g
            local _m = Instance.new("TextLabel")
            _m.BackgroundTransparency = 1
            _m.AnchorPoint = Vector2.new(0.5, 0.5)
            _m.Position = UDim2.new(0.5, 0, 0.6, 50)
            _m.Size = UDim2.fromOffset(500, 18)
            _m.Font = Enum.Font.GothamMedium
            _m.Text = "0%"
            _m.TextSize = 13
            _m.TextColor3 = Color3.fromRGB(110, 110, 130)
            _m.Parent = _g
            local _n = pcall(
                function()
                    _e.Parent = _c
                end
            )
            if not _n then
                _e.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
            end
            _b:Create(
                _k, TweenInfo.new(_a, Enum.EasingStyle.Linear),
                {Size = UDim2.fromScale(1, 1)}
            ):Play()
            local _o = {
                {0.0, "Initializing..."}, {0.25, "Checking executor..."}, {0.45, "Fetching game data..."}, {0.70, "Loading modules..."}, {0.90, "Almost there..."},
            }
            task.spawn(
                function()
                    local _p = os.clock()
                    while not _d do
                        local _q = math.clamp(
                            (os.clock() - _p) / _a, 0, 1
                        )
                        _m.Text = string.format("%d%%", math.floor(_q * 100))
                        for _r, _s in ipairs(_o) do
                            if _q >= _s[1] then
                                _l.Text = _s[2]
                            end
                        end
                        if _q >= 1 then
                            break
                        end
                        task.wait()
                    end
                end
            )
            task.delay(
                _a,
                function()
                    if _d then
                        return
                    end
                    _m.Text = "100%"
                    _l.Text = "Ready"
                    task.wait(0.15)
                    if _d then
                        return
                    end
                    local _t = _b:Create(
                        _g, TweenInfo.new(0.4), {GroupTransparency = 1}
                    )
                    _t:Play()
                    _t.Completed:Wait()
                    _d = true
                    if _e then
                        _e:Destroy()
                    end
                end
            )
        end
    )
    return {
        Close = function()
            if _d then
                return
            end
            _d = true
            if _e then
                pcall(
                    function()
                        _e:Destroy()
                    end
                )
            end
        end, Ok = _u,
    }
end)()
repeat
    task.wait()
until game:IsLoaded()
local _w = true
if not setfflag or not hookmetamethod or not newcclosure or not islclosure or not getconnections or not debug.getupvalues or not checkcaller or not getgc or not setthreadidentity or not getthreadidentity then
    _w = false
end
local _x = {Version = "1.3"};
local _y = cloneref(game:GetService("ReplicatedStorage"))
local _z = cloneref(game:GetService("Players"))
local _A = cloneref(game:GetService("Stats"))
local _B = cloneref(game:GetService("UserInputService"))
local _C = cloneref(game:GetService("RunService"))
local _D = cloneref(game:GetService("TweenService"))
local _E = cloneref(game:GetService("CollectionService"))
local _F = cloneref(game:GetService("CoreGui"))
local _H = cloneref(game:GetService("Workspace"))
local _I = cloneref(game:GetService("TextService"));
local _J = cloneref(game:GetService("Debris"))
do
    local _K = workspace.CurrentCamera;
    local _L = _z.LocalPlayer;
    local _M = _L:GetMouse();
    _x.ProtectGui = protect_gui or protectgui or (syn and syn.protect_gui) or function() end;
    _x.MinimumTabSize = 600;
    _x.Connections = {};
    _x.Guis = {};
    _x.Cleanups = {};
    function _x:Track(_N)
        table.insert(_x.Connections, _N);
        return _N;
    end;
    function _x:IsMouseOverFrame(_O)
        local _P, _Q = _O.AbsolutePosition, _O.AbsoluteSize;
        if _M.X >= _P.X and _M.X <= _P.X + _Q.X and _M.Y >= _P.Y and _M.Y <= _P.Y + _Q.Y then
            return true;
        end;
    end;
    function _x:NewInput(_R, _S)
        local _T = Instance.new("TextButton", _R);
        _T.ZIndex = _R.ZIndex + 10;
        _T.Size = UDim2.fromScale(1, 1);
        _T.BackgroundTransparency = 1;
        _T.TextTransparency = 1;
        if _S then
            _T.MouseButton1Click:Connect(_S)
        end
        return _T;
    end;
    _x.Lucide = {
        ["lucide-accessibility"] = "rbxassetid://10709751939", ["lucide-activity"] = "rbxassetid://10709752035", ["lucide-air-vent"] = "rbxassetid://10709752131", ["lucide-airplay"] = "rbxassetid://10709752254",
        ["lucide-alarm-check"] = "rbxassetid://10709752405", ["lucide-alarm-clock"] = "rbxassetid://10709752630", ["lucide-alarm-clock-off"] = "rbxassetid://10709752508", ["lucide-alarm-minus"] = "rbxassetid://10709752732",
        ["lucide-alarm-plus"] = "rbxassetid://10709752825", ["lucide-album"] = "rbxassetid://10709752906", ["lucide-alert-circle"] = "rbxassetid://10709752996", ["lucide-alert-octagon"] = "rbxassetid://10709753064",
        ["lucide-alert-triangle"] = "rbxassetid://10709753149", ["lucide-align-center"] = "rbxassetid://10709753570", ["lucide-align-center-horizontal"] = "rbxassetid://10709753272", ["lucide-align-center-vertical"] = "rbxassetid://10709753421",
        ["lucide-align-end-horizontal"] = "rbxassetid://10709753692", ["lucide-align-end-vertical"] = "rbxassetid://10709753808", ["lucide-align-horizontal-distribute-center"] = "rbxassetid://10747779791", ["lucide-align-horizontal-distribute-end"] = "rbxassetid://10747784534",
        ["lucide-align-horizontal-distribute-start"] = "rbxassetid://10709754118", ["lucide-align-horizontal-justify-center"] = "rbxassetid://10709754204", ["lucide-align-horizontal-justify-end"] = "rbxassetid://10709754317", ["lucide-align-horizontal-justify-start"] = "rbxassetid://10709754436",
        ["lucide-align-horizontal-space-around"] = "rbxassetid://10709754590", ["lucide-align-horizontal-space-between"] = "rbxassetid://10709754749", ["lucide-align-justify"] = "rbxassetid://10709759610", ["lucide-align-left"] = "rbxassetid://10709759764",
        ["lucide-align-right"] = "rbxassetid://10709759895", ["lucide-align-start-horizontal"] = "rbxassetid://10709760051", ["lucide-align-start-vertical"] = "rbxassetid://10709760244", ["lucide-align-vertical-distribute-center"] = "rbxassetid://10709760351",
        ["lucide-align-vertical-distribute-end"] = "rbxassetid://10709760434", ["lucide-align-vertical-distribute-start"] = "rbxassetid://10709760612", ["lucide-align-vertical-justify-center"] = "rbxassetid://10709760814", ["lucide-align-vertical-justify-end"] = "rbxassetid://10709761003",
        ["lucide-align-vertical-justify-start"] = "rbxassetid://10709761176", ["lucide-align-vertical-space-around"] = "rbxassetid://10709761324", ["lucide-align-vertical-space-between"] = "rbxassetid://10709761434", ["lucide-anchor"] = "rbxassetid://10709761530",
        ["lucide-angry"] = "rbxassetid://10709761629", ["lucide-annoyed"] = "rbxassetid://10709761722", ["lucide-aperture"] = "rbxassetid://10709761813", ["lucide-apple"] = "rbxassetid://10709761889",
        ["lucide-archive"] = "rbxassetid://10709762233", ["lucide-archive-restore"] = "rbxassetid://10709762058", ["lucide-armchair"] = "rbxassetid://10709762327", ["lucide-arrow-big-down"] = "rbxassetid://10747796644",
        ["lucide-arrow-big-left"] = "rbxassetid://10709762574", ["lucide-arrow-big-right"] = "rbxassetid://10709762727", ["lucide-arrow-big-up"] = "rbxassetid://10709762879", ["lucide-arrow-down"] = "rbxassetid://10709767827",
        ["lucide-arrow-down-circle"] = "rbxassetid://10709763034", ["lucide-arrow-down-left"] = "rbxassetid://10709767656", ["lucide-arrow-down-right"] = "rbxassetid://10709767750", ["lucide-arrow-left"] = "rbxassetid://10709768114",
        ["lucide-arrow-left-circle"] = "rbxassetid://10709767936", ["lucide-arrow-left-right"] = "rbxassetid://10709768019", ["lucide-arrow-right"] = "rbxassetid://10709768347", ["lucide-arrow-right-circle"] = "rbxassetid://10709768226",
        ["lucide-arrow-up"] = "rbxassetid://10709768939", ["lucide-arrow-up-circle"] = "rbxassetid://10709768432", ["lucide-arrow-up-down"] = "rbxassetid://10709768538", ["lucide-arrow-up-left"] = "rbxassetid://10709768661",
        ["lucide-arrow-up-right"] = "rbxassetid://10709768787", ["lucide-asterisk"] = "rbxassetid://10709769095", ["lucide-at-sign"] = "rbxassetid://10709769286", ["lucide-award"] = "rbxassetid://10709769406",
        ["lucide-axe"] = "rbxassetid://10709769508", ["lucide-axis-3d"] = "rbxassetid://10709769598", ["lucide-baby"] = "rbxassetid://10709769732", ["lucide-backpack"] = "rbxassetid://10709769841",
        ["lucide-baggage-claim"] = "rbxassetid://10709769935", ["lucide-banana"] = "rbxassetid://10709770005", ["lucide-banknote"] = "rbxassetid://10709770178", ["lucide-bar-chart"] = "rbxassetid://10709773755",
        ["lucide-bar-chart-2"] = "rbxassetid://10709770317", ["lucide-bar-chart-3"] = "rbxassetid://10709770431", ["lucide-bar-chart-4"] = "rbxassetid://10709770560", ["lucide-bar-chart-horizontal"] = "rbxassetid://10709773669",
        ["lucide-barcode"] = "rbxassetid://10747360675", ["lucide-baseline"] = "rbxassetid://10709773863", ["lucide-bath"] = "rbxassetid://10709773963", ["lucide-battery"] = "rbxassetid://10709774640",
        ["lucide-battery-charging"] = "rbxassetid://10709774068", ["lucide-battery-full"] = "rbxassetid://10709774206", ["lucide-battery-low"] = "rbxassetid://10709774370", ["lucide-battery-medium"] = "rbxassetid://10709774513",
        ["lucide-beaker"] = "rbxassetid://10709774756", ["lucide-bed"] = "rbxassetid://10709775036", ["lucide-bed-double"] = "rbxassetid://10709774864", ["lucide-bed-single"] = "rbxassetid://10709774968",
        ["lucide-beer"] = "rbxassetid://10709775167", ["lucide-bell"] = "rbxassetid://10709775704", ["lucide-bell-minus"] = "rbxassetid://10709775241", ["lucide-bell-off"] = "rbxassetid://10709775320",
        ["lucide-bell-plus"] = "rbxassetid://10709775448", ["lucide-bell-ring"] = "rbxassetid://10709775560", ["lucide-bike"] = "rbxassetid://10709775894", ["lucide-binary"] = "rbxassetid://10709776050",
        ["lucide-bitcoin"] = "rbxassetid://10709776126", ["lucide-bluetooth"] = "rbxassetid://10709776655", ["lucide-bluetooth-connected"] = "rbxassetid://10709776240", ["lucide-bluetooth-off"] = "rbxassetid://10709776344",
        ["lucide-bluetooth-searching"] = "rbxassetid://10709776501", ["lucide-bold"] = "rbxassetid://10747813908", ["lucide-bomb"] = "rbxassetid://10709781460", ["lucide-bone"] = "rbxassetid://10709781605",
        ["lucide-book"] = "rbxassetid://10709781824", ["lucide-book-open"] = "rbxassetid://10709781717", ["lucide-bookmark"] = "rbxassetid://10709782154", ["lucide-bookmark-minus"] = "rbxassetid://10709781919",
        ["lucide-bookmark-plus"] = "rbxassetid://10709782044", ["lucide-bot"] = "rbxassetid://10709782230", ["lucide-box"] = "rbxassetid://10709782497", ["lucide-box-select"] = "rbxassetid://10709782342",
        ["lucide-boxes"] = "rbxassetid://10709782582", ["lucide-briefcase"] = "rbxassetid://10709782662", ["lucide-brush"] = "rbxassetid://10709782758", ["lucide-bug"] = "rbxassetid://10709782845",
        ["lucide-building"] = "rbxassetid://10709783051", ["lucide-building-2"] = "rbxassetid://10709782939", ["lucide-bus"] = "rbxassetid://10709783137", ["lucide-cake"] = "rbxassetid://10709783217",
        ["lucide-calculator"] = "rbxassetid://10709783311", ["lucide-calendar"] = "rbxassetid://10709789505", ["lucide-calendar-check"] = "rbxassetid://10709783474", ["lucide-calendar-check-2"] = "rbxassetid://10709783392",
        ["lucide-calendar-clock"] = "rbxassetid://10709783577", ["lucide-calendar-days"] = "rbxassetid://10709783673", ["lucide-calendar-heart"] = "rbxassetid://10709783835", ["lucide-calendar-minus"] = "rbxassetid://10709783959",
        ["lucide-calendar-off"] = "rbxassetid://10709788784", ["lucide-calendar-plus"] = "rbxassetid://10709788937", ["lucide-calendar-range"] = "rbxassetid://10709789053", ["lucide-calendar-search"] = "rbxassetid://10709789200",
        ["lucide-calendar-x"] = "rbxassetid://10709789407", ["lucide-calendar-x-2"] = "rbxassetid://10709789329", ["lucide-camera"] = "rbxassetid://10709789686", ["lucide-camera-off"] = "rbxassetid://10747822677",
        ["lucide-car"] = "rbxassetid://10709789810", ["lucide-carrot"] = "rbxassetid://10709789960", ["lucide-cast"] = "rbxassetid://10709790097", ["lucide-charge"] = "rbxassetid://10709790202",
        ["lucide-check"] = "rbxassetid://10709790644", ["lucide-check-circle"] = "rbxassetid://10709790387", ["lucide-check-circle-2"] = "rbxassetid://10709790298", ["lucide-check-square"] = "rbxassetid://10709790537",
        ["lucide-chef-hat"] = "rbxassetid://10709790757", ["lucide-cherry"] = "rbxassetid://10709790875", ["lucide-chevron-down"] = "rbxassetid://10709790948", ["lucide-chevron-first"] = "rbxassetid://10709791015",
        ["lucide-chevron-last"] = "rbxassetid://10709791130", ["lucide-chevron-left"] = "rbxassetid://10709791281", ["lucide-chevron-right"] = "rbxassetid://10709791437", ["lucide-chevron-up"] = "rbxassetid://10709791523",
        ["lucide-chevrons-down"] = "rbxassetid://10709796864", ["lucide-chevrons-down-up"] = "rbxassetid://10709791632", ["lucide-chevrons-left"] = "rbxassetid://10709797151", ["lucide-chevrons-left-right"] = "rbxassetid://10709797006",
        ["lucide-chevrons-right"] = "rbxassetid://10709797382", ["lucide-chevrons-right-left"] = "rbxassetid://10709797274", ["lucide-chevrons-up"] = "rbxassetid://10709797622", ["lucide-chevrons-up-down"] = "rbxassetid://10709797508",
        ["lucide-chrome"] = "rbxassetid://10709797725", ["lucide-circle"] = "rbxassetid://10709798174", ["lucide-circle-dot"] = "rbxassetid://10709797837", ["lucide-circle-ellipsis"] = "rbxassetid://10709797985",
        ["lucide-circle-slashed"] = "rbxassetid://10709798100", ["lucide-citrus"] = "rbxassetid://10709798276", ["lucide-clapperboard"] = "rbxassetid://10709798350", ["lucide-clipboard"] = "rbxassetid://10709799288",
        ["lucide-clipboard-check"] = "rbxassetid://10709798443", ["lucide-clipboard-copy"] = "rbxassetid://10709798574", ["lucide-clipboard-edit"] = "rbxassetid://10709798682", ["lucide-clipboard-list"] = "rbxassetid://10709798792",
        ["lucide-clipboard-signature"] = "rbxassetid://10709798890", ["lucide-clipboard-type"] = "rbxassetid://10709798999", ["lucide-clipboard-x"] = "rbxassetid://10709799124", ["lucide-clock"] = "rbxassetid://10709805144",
        ["lucide-clock-1"] = "rbxassetid://10709799535", ["lucide-clock-10"] = "rbxassetid://10709799718", ["lucide-clock-11"] = "rbxassetid://10709799818", ["lucide-clock-12"] = "rbxassetid://10709799962",
        ["lucide-clock-2"] = "rbxassetid://10709803876", ["lucide-clock-3"] = "rbxassetid://10709803989", ["lucide-clock-4"] = "rbxassetid://10709804164", ["lucide-clock-5"] = "rbxassetid://10709804291",
        ["lucide-clock-6"] = "rbxassetid://10709804435", ["lucide-clock-7"] = "rbxassetid://10709804599", ["lucide-clock-8"] = "rbxassetid://10709804784", ["lucide-clock-9"] = "rbxassetid://10709804996",
        ["lucide-cloud"] = "rbxassetid://10709806740", ["lucide-cloud-cog"] = "rbxassetid://10709805262", ["lucide-cloud-drizzle"] = "rbxassetid://10709805371", ["lucide-cloud-fog"] = "rbxassetid://10709805477",
        ["lucide-cloud-hail"] = "rbxassetid://10709805596", ["lucide-cloud-lightning"] = "rbxassetid://10709805727", ["lucide-cloud-moon"] = "rbxassetid://10709805942", ["lucide-cloud-moon-rain"] = "rbxassetid://10709805838",
        ["lucide-cloud-off"] = "rbxassetid://10709806060", ["lucide-cloud-rain"] = "rbxassetid://10709806277", ["lucide-cloud-rain-wind"] = "rbxassetid://10709806166", ["lucide-cloud-snow"] = "rbxassetid://10709806374",
        ["lucide-cloud-sun"] = "rbxassetid://10709806631", ["lucide-cloud-sun-rain"] = "rbxassetid://10709806475", ["lucide-cloudy"] = "rbxassetid://10709806859", ["lucide-clover"] = "rbxassetid://10709806995",
        ["lucide-code"] = "rbxassetid://10709810463", ["lucide-code-2"] = "rbxassetid://10709807111", ["lucide-codepen"] = "rbxassetid://10709810534", ["lucide-codesandbox"] = "rbxassetid://10709810676",
        ["lucide-coffee"] = "rbxassetid://10709810814", ["lucide-cog"] = "rbxassetid://10709810948", ["lucide-coins"] = "rbxassetid://10709811110", ["lucide-columns"] = "rbxassetid://10709811261",
        ["lucide-command"] = "rbxassetid://10709811365", ["lucide-compass"] = "rbxassetid://10709811445", ["lucide-component"] = "rbxassetid://10709811595", ["lucide-concierge-bell"] = "rbxassetid://10709811706",
        ["lucide-connection"] = "rbxassetid://10747361219", ["lucide-contact"] = "rbxassetid://10709811834", ["lucide-contrast"] = "rbxassetid://10709811939", ["lucide-cookie"] = "rbxassetid://10709812067",
        ["lucide-copy"] = "rbxassetid://10709812159", ["lucide-copyleft"] = "rbxassetid://10709812251", ["lucide-copyright"] = "rbxassetid://10709812311", ["lucide-corner-down-left"] = "rbxassetid://10709812396",
        ["lucide-corner-down-right"] = "rbxassetid://10709812485", ["lucide-corner-left-down"] = "rbxassetid://10709812632", ["lucide-corner-left-up"] = "rbxassetid://10709812784", ["lucide-corner-right-down"] = "rbxassetid://10709812939",
        ["lucide-corner-right-up"] = "rbxassetid://10709813094", ["lucide-corner-up-left"] = "rbxassetid://10709813185", ["lucide-corner-up-right"] = "rbxassetid://10709813281", ["lucide-cpu"] = "rbxassetid://10709813383",
        ["lucide-croissant"] = "rbxassetid://10709818125", ["lucide-crop"] = "rbxassetid://10709818245", ["lucide-cross"] = "rbxassetid://10709818399", ["lucide-crosshair"] = "rbxassetid://10709818534",
        ["lucide-crown"] = "rbxassetid://10709818626", ["lucide-cup-soda"] = "rbxassetid://10709818763", ["lucide-curly-braces"] = "rbxassetid://10709818847", ["lucide-currency"] = "rbxassetid://10709818931",
        ["lucide-database"] = "rbxassetid://10709818996", ["lucide-delete"] = "rbxassetid://10709819059", ["lucide-diamond"] = "rbxassetid://10709819149", ["lucide-dice-1"] = "rbxassetid://10709819266",
        ["lucide-dice-2"] = "rbxassetid://10709819361", ["lucide-dice-3"] = "rbxassetid://10709819508", ["lucide-dice-4"] = "rbxassetid://10709819670", ["lucide-dice-5"] = "rbxassetid://10709819801",
        ["lucide-dice-6"] = "rbxassetid://10709819896", ["lucide-dices"] = "rbxassetid://10723343321", ["lucide-diff"] = "rbxassetid://10723343416", ["lucide-disc"] = "rbxassetid://10723343537",
        ["lucide-divide"] = "rbxassetid://10723343805", ["lucide-divide-circle"] = "rbxassetid://10723343636", ["lucide-divide-square"] = "rbxassetid://10723343737", ["lucide-dollar-sign"] = "rbxassetid://10723343958",
        ["lucide-download"] = "rbxassetid://10723344270", ["lucide-download-cloud"] = "rbxassetid://10723344088", ["lucide-droplet"] = "rbxassetid://10723344432", ["lucide-droplets"] = "rbxassetid://10734883356",
        ["lucide-drumstick"] = "rbxassetid://10723344737", ["lucide-edit"] = "rbxassetid://10734883598", ["lucide-edit-2"] = "rbxassetid://10723344885", ["lucide-edit-3"] = "rbxassetid://10723345088",
        ["lucide-egg"] = "rbxassetid://10723345518", ["lucide-egg-fried"] = "rbxassetid://10723345347", ["lucide-electricity"] = "rbxassetid://10723345749", ["lucide-electricity-off"] = "rbxassetid://10723345643",
        ["lucide-equal"] = "rbxassetid://10723345990", ["lucide-equal-not"] = "rbxassetid://10723345866", ["lucide-eraser"] = "rbxassetid://10723346158", ["lucide-euro"] = "rbxassetid://10723346372",
        ["lucide-expand"] = "rbxassetid://10723346553", ["lucide-external-link"] = "rbxassetid://10723346684", ["lucide-eye"] = "rbxassetid://10723346959", ["lucide-eye-off"] = "rbxassetid://10723346871",
        ["lucide-factory"] = "rbxassetid://10723347051", ["lucide-fan"] = "rbxassetid://10723354359", ["lucide-fast-forward"] = "rbxassetid://10723354521", ["lucide-feather"] = "rbxassetid://10723354671",
        ["lucide-figma"] = "rbxassetid://10723354801", ["lucide-file"] = "rbxassetid://10723374641", ["lucide-file-archive"] = "rbxassetid://10723354921", ["lucide-file-audio"] = "rbxassetid://10723355148",
        ["lucide-file-audio-2"] = "rbxassetid://10723355026", ["lucide-file-axis-3d"] = "rbxassetid://10723355272", ["lucide-file-badge"] = "rbxassetid://10723355622", ["lucide-file-badge-2"] = "rbxassetid://10723355451",
        ["lucide-file-bar-chart"] = "rbxassetid://10723355887", ["lucide-file-bar-chart-2"] = "rbxassetid://10723355746", ["lucide-file-box"] = "rbxassetid://10723355989", ["lucide-file-check"] = "rbxassetid://10723356210",
        ["lucide-file-check-2"] = "rbxassetid://10723356100", ["lucide-file-clock"] = "rbxassetid://10723356329", ["lucide-file-code"] = "rbxassetid://10723356507", ["lucide-file-cog"] = "rbxassetid://10723356830",
        ["lucide-file-cog-2"] = "rbxassetid://10723356676", ["lucide-file-diff"] = "rbxassetid://10723357039", ["lucide-file-digit"] = "rbxassetid://10723357151", ["lucide-file-down"] = "rbxassetid://10723357322",
        ["lucide-file-edit"] = "rbxassetid://10723357495", ["lucide-file-heart"] = "rbxassetid://10723357637", ["lucide-file-image"] = "rbxassetid://10723357790", ["lucide-file-input"] = "rbxassetid://10723357933",
        ["lucide-file-json"] = "rbxassetid://10723364435", ["lucide-file-json-2"] = "rbxassetid://10723364361", ["lucide-file-key"] = "rbxassetid://10723364605", ["lucide-file-key-2"] = "rbxassetid://10723364515",
        ["lucide-file-line-chart"] = "rbxassetid://10723364725", ["lucide-file-lock"] = "rbxassetid://10723364957", ["lucide-file-lock-2"] = "rbxassetid://10723364861", ["lucide-file-minus"] = "rbxassetid://10723365254",
        ["lucide-file-minus-2"] = "rbxassetid://10723365086", ["lucide-file-output"] = "rbxassetid://10723365457", ["lucide-file-pie-chart"] = "rbxassetid://10723365598", ["lucide-file-plus"] = "rbxassetid://10723365877",
        ["lucide-file-plus-2"] = "rbxassetid://10723365766", ["lucide-file-question"] = "rbxassetid://10723365987", ["lucide-file-scan"] = "rbxassetid://10723366167", ["lucide-file-search"] = "rbxassetid://10723366550",
        ["lucide-file-search-2"] = "rbxassetid://10723366340", ["lucide-file-signature"] = "rbxassetid://10723366741", ["lucide-file-spreadsheet"] = "rbxassetid://10723366962", ["lucide-file-symlink"] = "rbxassetid://10723367098",
        ["lucide-file-terminal"] = "rbxassetid://10723367244", ["lucide-file-text"] = "rbxassetid://10723367380", ["lucide-file-type"] = "rbxassetid://10723367606", ["lucide-file-type-2"] = "rbxassetid://10723367509",
        ["lucide-file-up"] = "rbxassetid://10723367734", ["lucide-file-video"] = "rbxassetid://10723373884", ["lucide-file-video-2"] = "rbxassetid://10723367834", ["lucide-file-volume"] = "rbxassetid://10723374172",
        ["lucide-file-volume-2"] = "rbxassetid://10723374030", ["lucide-file-warning"] = "rbxassetid://10723374276", ["lucide-file-x"] = "rbxassetid://10723374544", ["lucide-file-x-2"] = "rbxassetid://10723374378",
        ["lucide-files"] = "rbxassetid://10723374759", ["lucide-film"] = "rbxassetid://10723374981", ["lucide-filter"] = "rbxassetid://10723375128", ["lucide-fingerprint"] = "rbxassetid://10723375250",
        ["lucide-flag"] = "rbxassetid://10723375890", ["lucide-flag-off"] = "rbxassetid://10723375443", ["lucide-flag-triangle-left"] = "rbxassetid://10723375608", ["lucide-flag-triangle-right"] = "rbxassetid://10723375727",
        ["lucide-flame"] = "rbxassetid://10723376114", ["lucide-flashlight"] = "rbxassetid://10723376471", ["lucide-flashlight-off"] = "rbxassetid://10723376365", ["lucide-flask-conical"] = "rbxassetid://10734883986",
        ["lucide-flask-round"] = "rbxassetid://10723376614", ["lucide-flip-horizontal"] = "rbxassetid://10723376884", ["lucide-flip-horizontal-2"] = "rbxassetid://10723376745", ["lucide-flip-vertical"] = "rbxassetid://10723377138",
        ["lucide-flip-vertical-2"] = "rbxassetid://10723377026", ["lucide-flower"] = "rbxassetid://10747830374", ["lucide-flower-2"] = "rbxassetid://10723377305", ["lucide-focus"] = "rbxassetid://10723377537",
        ["lucide-folder"] = "rbxassetid://10723387563", ["lucide-folder-archive"] = "rbxassetid://10723384478", ["lucide-folder-check"] = "rbxassetid://10723384605", ["lucide-folder-clock"] = "rbxassetid://10723384731",
        ["lucide-folder-closed"] = "rbxassetid://10723384893", ["lucide-folder-cog"] = "rbxassetid://10723385213", ["lucide-folder-cog-2"] = "rbxassetid://10723385036", ["lucide-folder-down"] = "rbxassetid://10723385338",
        ["lucide-folder-edit"] = "rbxassetid://10723385445", ["lucide-folder-heart"] = "rbxassetid://10723385545", ["lucide-folder-input"] = "rbxassetid://10723385721", ["lucide-folder-key"] = "rbxassetid://10723385848",
        ["lucide-folder-lock"] = "rbxassetid://10723386005", ["lucide-folder-minus"] = "rbxassetid://10723386127", ["lucide-folder-open"] = "rbxassetid://10723386277", ["lucide-folder-output"] = "rbxassetid://10723386386",
        ["lucide-folder-plus"] = "rbxassetid://10723386531", ["lucide-folder-search"] = "rbxassetid://10723386787", ["lucide-folder-search-2"] = "rbxassetid://10723386674", ["lucide-folder-symlink"] = "rbxassetid://10723386930",
        ["lucide-folder-tree"] = "rbxassetid://10723387085", ["lucide-folder-up"] = "rbxassetid://10723387265", ["lucide-folder-x"] = "rbxassetid://10723387448", ["lucide-folders"] = "rbxassetid://10723387721",
        ["lucide-form-input"] = "rbxassetid://10723387841", ["lucide-forward"] = "rbxassetid://10723388016", ["lucide-frame"] = "rbxassetid://10723394389", ["lucide-framer"] = "rbxassetid://10723394565",
        ["lucide-frown"] = "rbxassetid://10723394681", ["lucide-fuel"] = "rbxassetid://10723394846", ["lucide-function-square"] = "rbxassetid://10723395041", ["lucide-gamepad"] = "rbxassetid://10723395457",
        ["lucide-gamepad-2"] = "rbxassetid://10723395215", ["lucide-gauge"] = "rbxassetid://10723395708", ["lucide-gavel"] = "rbxassetid://10723395896", ["lucide-gem"] = "rbxassetid://10723396000",
        ["lucide-ghost"] = "rbxassetid://10723396107", ["lucide-gift"] = "rbxassetid://10723396402", ["lucide-gift-card"] = "rbxassetid://10723396225", ["lucide-git-branch"] = "rbxassetid://10723396676",
        ["lucide-git-branch-plus"] = "rbxassetid://10723396542", ["lucide-git-commit"] = "rbxassetid://10723396812", ["lucide-git-compare"] = "rbxassetid://10723396954", ["lucide-git-fork"] = "rbxassetid://10723397049",
        ["lucide-git-merge"] = "rbxassetid://10723397165", ["lucide-git-pull-request"] = "rbxassetid://10723397431", ["lucide-git-pull-request-closed"] = "rbxassetid://10723397268", ["lucide-git-pull-request-draft"] = "rbxassetid://10734884302",
        ["lucide-glass"] = "rbxassetid://10723397788", ["lucide-glass-2"] = "rbxassetid://10723397529", ["lucide-glass-water"] = "rbxassetid://10723397678", ["lucide-glasses"] = "rbxassetid://10723397895",
        ["lucide-globe"] = "rbxassetid://10723404337", ["lucide-globe-2"] = "rbxassetid://10723398002", ["lucide-grab"] = "rbxassetid://10723404472", ["lucide-graduation-cap"] = "rbxassetid://10723404691",
        ["lucide-grape"] = "rbxassetid://10723404822", ["lucide-grid"] = "rbxassetid://10723404936", ["lucide-grip-horizontal"] = "rbxassetid://10723405089", ["lucide-grip-vertical"] = "rbxassetid://10723405236",
        ["lucide-hammer"] = "rbxassetid://10723405360", ["lucide-hand"] = "rbxassetid://10723405649", ["lucide-hand-metal"] = "rbxassetid://10723405508", ["lucide-hard-drive"] = "rbxassetid://10723405749",
        ["lucide-hard-hat"] = "rbxassetid://10723405859", ["lucide-hash"] = "rbxassetid://10723405975", ["lucide-haze"] = "rbxassetid://10723406078", ["lucide-headphones"] = "rbxassetid://10723406165",
        ["lucide-heart"] = "rbxassetid://10723406885", ["lucide-heart-crack"] = "rbxassetid://10723406299", ["lucide-heart-handshake"] = "rbxassetid://10723406480", ["lucide-heart-off"] = "rbxassetid://10723406662",
        ["lucide-heart-pulse"] = "rbxassetid://10723406795", ["lucide-help-circle"] = "rbxassetid://10723406988", ["lucide-hexagon"] = "rbxassetid://10723407092", ["lucide-highlighter"] = "rbxassetid://10723407192",
        ["lucide-history"] = "rbxassetid://10723407335", ["lucide-home"] = "rbxassetid://10723407389", ["lucide-hourglass"] = "rbxassetid://10723407498", ["lucide-ice-cream"] = "rbxassetid://10723414308",
        ["lucide-image"] = "rbxassetid://10723415040", ["lucide-image-minus"] = "rbxassetid://10723414487", ["lucide-image-off"] = "rbxassetid://10723414677", ["lucide-image-plus"] = "rbxassetid://10723414827",
        ["lucide-import"] = "rbxassetid://10723415205", ["lucide-inbox"] = "rbxassetid://10723415335", ["lucide-indent"] = "rbxassetid://10723415494", ["lucide-indian-rupee"] = "rbxassetid://10723415642",
        ["lucide-infinity"] = "rbxassetid://10723415766", ["lucide-info"] = "rbxassetid://10723415903", ["lucide-inspect"] = "rbxassetid://10723416057", ["lucide-italic"] = "rbxassetid://10723416195",
        ["lucide-japanese-yen"] = "rbxassetid://10723416363", ["lucide-joystick"] = "rbxassetid://10723416527", ["lucide-key"] = "rbxassetid://10723416652", ["lucide-keyboard"] = "rbxassetid://10723416765",
        ["lucide-lamp"] = "rbxassetid://10723417513", ["lucide-lamp-ceiling"] = "rbxassetid://10723416922", ["lucide-lamp-desk"] = "rbxassetid://10723417016", ["lucide-lamp-floor"] = "rbxassetid://10723417131",
        ["lucide-lamp-wall-down"] = "rbxassetid://10723417240", ["lucide-lamp-wall-up"] = "rbxassetid://10723417356", ["lucide-landmark"] = "rbxassetid://10723417608", ["lucide-languages"] = "rbxassetid://10723417703",
        ["lucide-laptop"] = "rbxassetid://10723423881", ["lucide-laptop-2"] = "rbxassetid://10723417797", ["lucide-lasso"] = "rbxassetid://10723424235", ["lucide-lasso-select"] = "rbxassetid://10723424058",
        ["lucide-laugh"] = "rbxassetid://10723424372", ["lucide-layers"] = "rbxassetid://10723424505", ["lucide-layout"] = "rbxassetid://10723425376", ["lucide-layout-dashboard"] = "rbxassetid://10723424646",
        ["lucide-layout-grid"] = "rbxassetid://10723424838", ["lucide-layout-list"] = "rbxassetid://10723424963", ["lucide-layout-template"] = "rbxassetid://10723425187", ["lucide-leaf"] = "rbxassetid://10723425539",
        ["lucide-library"] = "rbxassetid://10723425615", ["lucide-life-buoy"] = "rbxassetid://10723425685", ["lucide-lightbulb"] = "rbxassetid://10723425852", ["lucide-lightbulb-off"] = "rbxassetid://10723425762",
        ["lucide-line-chart"] = "rbxassetid://10723426393", ["lucide-link"] = "rbxassetid://10723426722", ["lucide-link-2"] = "rbxassetid://10723426595", ["lucide-link-2-off"] = "rbxassetid://10723426513",
        ["lucide-list"] = "rbxassetid://10723433811", ["lucide-list-checks"] = "rbxassetid://10734884548", ["lucide-list-end"] = "rbxassetid://10723426886",
        ["lucide-list-minus"] = "rbxassetid://10723426986", ["lucide-list-music"] = "rbxassetid://10723427081", ["lucide-list-ordered"] = "rbxassetid://10723427199",
        ["lucide-list-plus"] = "rbxassetid://10723427334", ["lucide-list-start"] = "rbxassetid://10723427494", ["lucide-list-video"] = "rbxassetid://10723427619",
        ["lucide-list-x"] = "rbxassetid://10723433655", ["lucide-loader"] = "rbxassetid://10723434070", ["lucide-loader-2"] = "rbxassetid://10723433935",
        ["lucide-locate"] = "rbxassetid://10723434557", ["lucide-locate-fixed"] = "rbxassetid://10723434236", ["lucide-locate-off"] = "rbxassetid://10723434379",
        ["lucide-lock"] = "rbxassetid://10723434711", ["lucide-log-in"] = "rbxassetid://10723434830", ["lucide-log-out"] = "rbxassetid://10723434906",
        ["lucide-luggage"] = "rbxassetid://10723434993", ["lucide-magnet"] = "rbxassetid://10723435069", ["lucide-mail"] = "rbxassetid://10734885430",
        ["lucide-mail-check"] = "rbxassetid://10723435182", ["lucide-mail-minus"] = "rbxassetid://10723435261", ["lucide-mail-open"] = "rbxassetid://10723435342",
        ["lucide-mail-plus"] = "rbxassetid://10723435443", ["lucide-mail-question"] = "rbxassetid://10723435515", ["lucide-mail-search"] = "rbxassetid://10734884739",
        ["lucide-mail-warning"] = "rbxassetid://10734885015", ["lucide-mail-x"] = "rbxassetid://10734885247", ["lucide-mails"] = "rbxassetid://10734885614",
        ["lucide-map"] = "rbxassetid://10734886202", ["lucide-map-pin"] = "rbxassetid://10734886004", ["lucide-map-pin-off"] = "rbxassetid://10734885803",
        ["lucide-maximize"] = "rbxassetid://10734886735", ["lucide-maximize-2"] = "rbxassetid://10734886496", ["lucide-medal"] = "rbxassetid://10734887072",
        ["lucide-megaphone"] = "rbxassetid://10734887454", ["lucide-megaphone-off"] = "rbxassetid://10734887311", ["lucide-meh"] = "rbxassetid://10734887603",
        ["lucide-menu"] = "rbxassetid://10734887784", ["lucide-message-circle"] = "rbxassetid://10734888000", ["lucide-message-square"] = "rbxassetid://10734888228",
        ["lucide-mic"] = "rbxassetid://10734888864", ["lucide-mic-2"] = "rbxassetid://10734888430", ["lucide-mic-off"] = "rbxassetid://10734888646",
        ["lucide-microscope"] = "rbxassetid://10734889106", ["lucide-microwave"] = "rbxassetid://10734895076", ["lucide-milestone"] = "rbxassetid://10734895310",
        ["lucide-minimize"] = "rbxassetid://10734895698", ["lucide-minimize-2"] = "rbxassetid://10734895530", ["lucide-minus"] = "rbxassetid://10734896206",
        ["lucide-minus-circle"] = "rbxassetid://10734895856", ["lucide-minus-square"] = "rbxassetid://10734896029", ["lucide-monitor"] = "rbxassetid://10734896881",
        ["lucide-monitor-off"] = "rbxassetid://10734896360", ["lucide-monitor-speaker"] = "rbxassetid://10734896512", ["lucide-moon"] = "rbxassetid://10734897102",
        ["lucide-more-horizontal"] = "rbxassetid://10734897250", ["lucide-more-vertical"] = "rbxassetid://10734897387", ["lucide-mountain"] = "rbxassetid://10734897956",
        ["lucide-mountain-snow"] = "rbxassetid://10734897665", ["lucide-mouse"] = "rbxassetid://10734898592", ["lucide-mouse-pointer"] = "rbxassetid://10734898476",
        ["lucide-mouse-pointer-2"] = "rbxassetid://10734898194", ["lucide-mouse-pointer-click"] = "rbxassetid://10734898355", ["lucide-move"] = "rbxassetid://10734900011",
        ["lucide-move-3d"] = "rbxassetid://10734898756", ["lucide-move-diagonal"] = "rbxassetid://10734899164", ["lucide-move-diagonal-2"] = "rbxassetid://10734898934",
        ["lucide-move-horizontal"] = "rbxassetid://10734899414", ["lucide-move-vertical"] = "rbxassetid://10734899821", ["lucide-music"] = "rbxassetid://10734905958",
        ["lucide-music-2"] = "rbxassetid://10734900215", ["lucide-music-3"] = "rbxassetid://10734905665", ["lucide-music-4"] = "rbxassetid://10734905823",
        ["lucide-navigation"] = "rbxassetid://10734906744", ["lucide-navigation-2"] = "rbxassetid://10734906332", ["lucide-navigation-2-off"] = "rbxassetid://10734906144",
        ["lucide-navigation-off"] = "rbxassetid://10734906580", ["lucide-network"] = "rbxassetid://10734906975", ["lucide-newspaper"] = "rbxassetid://10734907168",
        ["lucide-octagon"] = "rbxassetid://10734907361", ["lucide-option"] = "rbxassetid://10734907649", ["lucide-outdent"] = "rbxassetid://10734907933",
        ["lucide-package"] = "rbxassetid://10734909540", ["lucide-package-2"] = "rbxassetid://10734908151", ["lucide-package-check"] = "rbxassetid://10734908384",
        ["lucide-package-minus"] = "rbxassetid://10734908626", ["lucide-package-open"] = "rbxassetid://10734908793", ["lucide-package-plus"] = "rbxassetid://10734909016",
        ["lucide-package-search"] = "rbxassetid://10734909196", ["lucide-package-x"] = "rbxassetid://10734909375", ["lucide-paint-bucket"] = "rbxassetid://10734909847",
        ["lucide-paintbrush"] = "rbxassetid://10734910187", ["lucide-paintbrush-2"] = "rbxassetid://10734910030", ["lucide-palette"] = "rbxassetid://10734910430",
        ["lucide-palmtree"] = "rbxassetid://10734910680", ["lucide-paperclip"] = "rbxassetid://10734910927", ["lucide-party-popper"] = "rbxassetid://10734918735",
        ["lucide-pause"] = "rbxassetid://10734919336", ["lucide-pause-circle"] = "rbxassetid://10735024209", ["lucide-pause-octagon"] = "rbxassetid://10734919143",
        ["lucide-pen-tool"] = "rbxassetid://10734919503", ["lucide-pencil"] = "rbxassetid://10734919691", ["lucide-percent"] = "rbxassetid://10734919919",
        ["lucide-person-standing"] = "rbxassetid://10734920149", ["lucide-phone"] = "rbxassetid://10734921524", ["lucide-phone-call"] = "rbxassetid://10734920305",
        ["lucide-phone-forwarded"] = "rbxassetid://10734920508", ["lucide-phone-incoming"] = "rbxassetid://10734920694", ["lucide-phone-missed"] = "rbxassetid://10734920845",
        ["lucide-phone-off"] = "rbxassetid://10734921077", ["lucide-phone-outgoing"] = "rbxassetid://10734921288", ["lucide-pie-chart"] = "rbxassetid://10734921727",
        ["lucide-piggy-bank"] = "rbxassetid://10734921935", ["lucide-pin"] = "rbxassetid://10734922324", ["lucide-pin-off"] = "rbxassetid://10734922180",
        ["lucide-pipette"] = "rbxassetid://10734922497", ["lucide-pizza"] = "rbxassetid://10734922774", ["lucide-plane"] = "rbxassetid://10734922971",
        ["lucide-play"] = "rbxassetid://10734923549", ["lucide-play-circle"] = "rbxassetid://10734923214", ["lucide-plus"] = "rbxassetid://10734924532",
        ["lucide-plus-circle"] = "rbxassetid://10734923868", ["lucide-plus-square"] = "rbxassetid://10734924219", ["lucide-podcast"] = "rbxassetid://10734929553",
        ["lucide-pointer"] = "rbxassetid://10734929723", ["lucide-pound-sterling"] = "rbxassetid://10734929981", ["lucide-power"] = "rbxassetid://10734930466",
        ["lucide-power-off"] = "rbxassetid://10734930257", ["lucide-printer"] = "rbxassetid://10734930632", ["lucide-puzzle"] = "rbxassetid://10734930886",
        ["lucide-quote"] = "rbxassetid://10734931234", ["lucide-radio"] = "rbxassetid://10734931596", ["lucide-radio-receiver"] = "rbxassetid://10734931402",
        ["lucide-rectangle-horizontal"] = "rbxassetid://10734931777", ["lucide-rectangle-vertical"] = "rbxassetid://10734932081", ["lucide-recycle"] = "rbxassetid://10734932295",
        ["lucide-redo"] = "rbxassetid://10734932822", ["lucide-redo-2"] = "rbxassetid://10734932586", ["lucide-refresh-ccw"] = "rbxassetid://10734933056",
        ["lucide-refresh-cw"] = "rbxassetid://10734933222", ["lucide-refrigerator"] = "rbxassetid://10734933465", ["lucide-regex"] = "rbxassetid://10734933655",
        ["lucide-repeat"] = "rbxassetid://10734933966", ["lucide-repeat-1"] = "rbxassetid://10734933826", ["lucide-reply"] = "rbxassetid://10734934252",
        ["lucide-reply-all"] = "rbxassetid://10734934132", ["lucide-rewind"] = "rbxassetid://10734934347", ["lucide-rocket"] = "rbxassetid://10734934585",
        ["lucide-rocking-chair"] = "rbxassetid://10734939942", ["lucide-rotate-3d"] = "rbxassetid://10734940107", ["lucide-rotate-ccw"] = "rbxassetid://10734940376",
        ["lucide-rotate-cw"] = "rbxassetid://10734940654", ["lucide-rss"] = "rbxassetid://10734940825", ["lucide-ruler"] = "rbxassetid://10734941018",
        ["lucide-russian-ruble"] = "rbxassetid://10734941199", ["lucide-sailboat"] = "rbxassetid://10734941354", ["lucide-save"] = "rbxassetid://10734941499",
        ["lucide-scale"] = "rbxassetid://10734941912", ["lucide-scale-3d"] = "rbxassetid://10734941739", ["lucide-scaling"] = "rbxassetid://10734942072",
        ["lucide-scan"] = "rbxassetid://10734942565", ["lucide-scan-face"] = "rbxassetid://10734942198", ["lucide-scan-line"] = "rbxassetid://10734942351",
        ["lucide-scissors"] = "rbxassetid://10734942778", ["lucide-screen-share"] = "rbxassetid://10734943193", ["lucide-screen-share-off"] = "rbxassetid://10734942967",
        ["lucide-scroll"] = "rbxassetid://10734943448", ["lucide-search"] = "rbxassetid://10734943674", ["lucide-send"] = "rbxassetid://10734943902",
        ["lucide-separator-horizontal"] = "rbxassetid://10734944115", ["lucide-separator-vertical"] = "rbxassetid://10734944326", ["lucide-server"] = "rbxassetid://10734949856",
        ["lucide-server-cog"] = "rbxassetid://10734944444", ["lucide-server-crash"] = "rbxassetid://10734944554", ["lucide-server-off"] = "rbxassetid://10734944668",
        ["lucide-settings"] = "rbxassetid://10734950309", ["lucide-settings-2"] = "rbxassetid://10734950020", ["lucide-share"] = "rbxassetid://10734950813",
        ["lucide-share-2"] = "rbxassetid://10734950553", ["lucide-sheet"] = "rbxassetid://10734951038", ["lucide-shield"] = "rbxassetid://10734951847",
        ["lucide-shield-alert"] = "rbxassetid://10734951173", ["lucide-shield-check"] = "rbxassetid://10734951367", ["lucide-shield-close"] = "rbxassetid://10734951535",
        ["lucide-shield-off"] = "rbxassetid://10734951684", ["lucide-shirt"] = "rbxassetid://10734952036", ["lucide-shopping-bag"] = "rbxassetid://10734952273",
        ["lucide-shopping-cart"] = "rbxassetid://10734952479", ["lucide-shovel"] = "rbxassetid://10734952773", ["lucide-shower-head"] = "rbxassetid://10734952942",
        ["lucide-shrink"] = "rbxassetid://10734953073", ["lucide-shrub"] = "rbxassetid://10734953241", ["lucide-shuffle"] = "rbxassetid://10734953451",
        ["lucide-sidebar"] = "rbxassetid://10734954301", ["lucide-sidebar-close"] = "rbxassetid://10734953715", ["lucide-sidebar-open"] = "rbxassetid://10734954000",
        ["lucide-sigma"] = "rbxassetid://10734954538", ["lucide-signal"] = "rbxassetid://10734961133", ["lucide-signal-high"] = "rbxassetid://10734954807",
        ["lucide-signal-low"] = "rbxassetid://10734955080", ["lucide-signal-medium"] = "rbxassetid://10734955336", ["lucide-signal-zero"] = "rbxassetid://10734960878",
        ["lucide-siren"] = "rbxassetid://10734961284", ["lucide-skip-back"] = "rbxassetid://10734961526", ["lucide-skip-forward"] = "rbxassetid://10734961809",
        ["lucide-skull"] = "rbxassetid://10734962068", ["lucide-slack"] = "rbxassetid://10734962339", ["lucide-slash"] = "rbxassetid://10734962600",
        ["lucide-slice"] = "rbxassetid://10734963024", ["lucide-sliders"] = "rbxassetid://10734963400", ["lucide-sliders-horizontal"] = "rbxassetid://10734963191",
        ["lucide-smartphone"] = "rbxassetid://10734963940", ["lucide-smartphone-charging"] = "rbxassetid://10734963671", ["lucide-smile"] = "rbxassetid://10734964441",
        ["lucide-smile-plus"] = "rbxassetid://10734964188", ["lucide-snowflake"] = "rbxassetid://10734964600", ["lucide-sofa"] = "rbxassetid://10734964852",
        ["lucide-sort-asc"] = "rbxassetid://10734965115", ["lucide-sort-desc"] = "rbxassetid://10734965287", ["lucide-speaker"] = "rbxassetid://10734965419",
        ["lucide-sprout"] = "rbxassetid://10734965572", ["lucide-square"] = "rbxassetid://10734965702", ["lucide-star"] = "rbxassetid://10734966248",
        ["lucide-star-half"] = "rbxassetid://10734965897", ["lucide-star-off"] = "rbxassetid://10734966097", ["lucide-stethoscope"] = "rbxassetid://10734966384",
        ["lucide-sticker"] = "rbxassetid://10734972234", ["lucide-sticky-note"] = "rbxassetid://10734972463", ["lucide-stop-circle"] = "rbxassetid://10734972621",
        ["lucide-stretch-horizontal"] = "rbxassetid://10734972862", ["lucide-stretch-vertical"] = "rbxassetid://10734973130", ["lucide-strikethrough"] = "rbxassetid://10734973290",
        ["lucide-subscript"] = "rbxassetid://10734973457", ["lucide-sun"] = "rbxassetid://10734974297", ["lucide-sun-dim"] = "rbxassetid://10734973645",
        ["lucide-sun-medium"] = "rbxassetid://10734973778", ["lucide-sun-moon"] = "rbxassetid://10734973999", ["lucide-sun-snow"] = "rbxassetid://10734974130",
        ["lucide-sunrise"] = "rbxassetid://10734974522", ["lucide-sunset"] = "rbxassetid://10734974689", ["lucide-superscript"] = "rbxassetid://10734974850",
        ["lucide-swiss-franc"] = "rbxassetid://10734975024", ["lucide-switch-camera"] = "rbxassetid://10734975214", ["lucide-sword"] = "rbxassetid://10734975486",
        ["lucide-swords"] = "rbxassetid://10734975692", ["lucide-syringe"] = "rbxassetid://10734975932", ["lucide-table"] = "rbxassetid://10734976230",
        ["lucide-table-2"] = "rbxassetid://10734976097", ["lucide-tablet"] = "rbxassetid://10734976394", ["lucide-tag"] = "rbxassetid://10734976528",
        ["lucide-tags"] = "rbxassetid://10734976739", ["lucide-target"] = "rbxassetid://10734977012", ["lucide-tent"] = "rbxassetid://10734981750",
        ["lucide-terminal"] = "rbxassetid://10734982144", ["lucide-terminal-square"] = "rbxassetid://10734981995", ["lucide-text-cursor"] = "rbxassetid://10734982395",
        ["lucide-text-cursor-input"] = "rbxassetid://10734982297", ["lucide-thermometer"] = "rbxassetid://10734983134", ["lucide-thermometer-snowflake"] = "rbxassetid://10734982571",
        ["lucide-thermometer-sun"] = "rbxassetid://10734982771", ["lucide-thumbs-down"] = "rbxassetid://10734983359", ["lucide-thumbs-up"] = "rbxassetid://10734983629",
        ["lucide-ticket"] = "rbxassetid://10734983868", ["lucide-timer"] = "rbxassetid://10734984606", ["lucide-timer-off"] = "rbxassetid://10734984138",
        ["lucide-timer-reset"] = "rbxassetid://10734984355", ["lucide-toggle-left"] = "rbxassetid://10734984834", ["lucide-toggle-right"] = "rbxassetid://10734985040",
        ["lucide-tornado"] = "rbxassetid://10734985247", ["lucide-toy-brick"] = "rbxassetid://10747361919", ["lucide-train"] = "rbxassetid://10747362105",
        ["lucide-trash"] = "rbxassetid://10747362393", ["lucide-trash-2"] = "rbxassetid://10747362241", ["lucide-tree-deciduous"] = "rbxassetid://10747362534",
        ["lucide-tree-pine"] = "rbxassetid://10747362748", ["lucide-trees"] = "rbxassetid://10747363016", ["lucide-trending-down"] = "rbxassetid://10747363205",
        ["lucide-trending-up"] = "rbxassetid://10747363465", ["lucide-triangle"] = "rbxassetid://10747363621", ["lucide-trophy"] = "rbxassetid://10747363809",
        ["lucide-truck"] = "rbxassetid://10747364031", ["lucide-tv"] = "rbxassetid://10747364593", ["lucide-tv-2"] = "rbxassetid://10747364302",
        ["lucide-type"] = "rbxassetid://10747364761", ["lucide-umbrella"] = "rbxassetid://10747364971", ["lucide-underline"] = "rbxassetid://10747365191",
        ["lucide-undo"] = "rbxassetid://10747365484", ["lucide-undo-2"] = "rbxassetid://10747365359", ["lucide-unlink"] = "rbxassetid://10747365771",
        ["lucide-unlink-2"] = "rbxassetid://10747397871", ["lucide-unlock"] = "rbxassetid://10747366027", ["lucide-upload"] = "rbxassetid://10747366434",
        ["lucide-upload-cloud"] = "rbxassetid://10747366266", ["lucide-usb"] = "rbxassetid://10747366606", ["lucide-user"] = "rbxassetid://10747373176",
        ["lucide-user-check"] = "rbxassetid://10747371901", ["lucide-user-cog"] = "rbxassetid://10747372167", ["lucide-user-minus"] = "rbxassetid://10747372346",
        ["lucide-user-plus"] = "rbxassetid://10747372702", ["lucide-user-x"] = "rbxassetid://10747372992", ["lucide-users"] = "rbxassetid://10747373426",
        ["lucide-utensils"] = "rbxassetid://10747373821", ["lucide-utensils-crossed"] = "rbxassetid://10747373629", ["lucide-venetian-mask"] = "rbxassetid://10747374003",
        ["lucide-verified"] = "rbxassetid://10747374131", ["lucide-vibrate"] = "rbxassetid://10747374489", ["lucide-vibrate-off"] = "rbxassetid://10747374269",
        ["lucide-video"] = "rbxassetid://10747374938", ["lucide-video-off"] = "rbxassetid://10747374721", ["lucide-view"] = "rbxassetid://10747375132",
        ["lucide-voicemail"] = "rbxassetid://10747375281", ["lucide-volume"] = "rbxassetid://10747376008", ["lucide-volume-1"] = "rbxassetid://10747375450",
        ["lucide-volume-2"] = "rbxassetid://10747375679", ["lucide-volume-x"] = "rbxassetid://10747375880", ["lucide-wallet"] = "rbxassetid://10747376205",
        ["lucide-wand"] = "rbxassetid://10747376565", ["lucide-wand-2"] = "rbxassetid://10747376349", ["lucide-watch"] = "rbxassetid://10747376722",
        ["lucide-waves"] = "rbxassetid://10747376931", ["lucide-webcam"] = "rbxassetid://10747381992", ["lucide-wifi"] = "rbxassetid://10747382504",
        ["lucide-wifi-off"] = "rbxassetid://10747382268", ["lucide-wind"] = "rbxassetid://10747382750", ["lucide-wrap-text"] = "rbxassetid://10747383065",
        ["lucide-wrench"] = "rbxassetid://10747383470", ["lucide-x"] = "rbxassetid://10747384394", ["lucide-x-circle"] = "rbxassetid://10747383819",
        ["lucide-x-octagon"] = "rbxassetid://10747384037", ["lucide-x-square"] = "rbxassetid://10747384217", ["lucide-zoom-in"] = "rbxassetid://10747384552",
        ["lucide-zoom-out"] = "rbxassetid://10747384679",
    };
    local function _U(_V, _W, _X, _Y)
        local _Z = _W
        local _ba = _Y
        local _bb = _X - _V
        local _bc = (_Z.x * _bb.x) + (_Z.y * _bb.y) + (_Z.z * _bb.z)
        local _bd = (_Z.x * _ba.x) + (_Z.y * _ba.y) + (_Z.z * _ba.z)
        local _be = -_bc / _bd
        return _X + (_be * _Y), _be;
    end;
    function _x:SetBlur(_bf, _bg)
        local _bh = Instance.new("Part", workspace.Camera);
        local _bi = Instance.new("DepthOfFieldEffect", cloneref(game:GetService("Lighting")));
        local _bj = Instance.new("SurfaceGui", _bh);
        local _bk = Instance.new("BlockMesh");
        _bk.Parent = _bh;
        _bh.Material = Enum.Material.Glass;
        _bh.Transparency = 1;
        _bh.Reflectance = 1;
        _bh.CastShadow = false;
        _bh.Anchored = true;
        _bh.CanCollide = false;
        _bh.CanQuery = false;
        _bh.CollisionGroup = _x:RandomString();
        _bh.Size = Vector3.new(1, 1, 1) * 0.01;
        _bh.Color = Color3.fromRGB(0, 0, 0);
        _D:Create(
            _bh, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
            {Transparency = 0.8;}
        ):Play()
        _bi.Enabled = true;
        _bi.FarIntensity = 1;
        _bi.FocusDistance = 0;
        _bi.InFocusRadius = 500;
        _bi.NearIntensity = 1;
        _bj.AlwaysOnTop = true;
        _bj.Adornee = _bh;
        _bj.Active = true;
        _bj.Face = Enum.NormalId.Front;
        _bj.ZIndexBehavior = Enum.ZIndexBehavior.Global;
        _bi.Name = _x:RandomString();
        _bh.Name = _x:RandomString();
        _bj.Name = _x:RandomString();
        local _bl = {
            Update = nil, Collection = _bj, Enabled = true,
            Instances = {BlockMesh = _bk, Part = _bh, DepthOfField = _bi, SurfaceGui = _bj,},
            Signal = nil
        };
        local _bA = function()
            local _bo, _bp = pcall(
                function()
                    local _bm = UserSettings():GetService("UserGameSettings")
                    local _bn = _bm.SavedQualityLevel.Value
                    if not _bg then
                        if _bn < 8 then
                            _D:Create(
                                _bh,
                                TweenInfo.new(
                                    1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
                                ), {Transparency = 1;}
                            ):Play()
                            _bf.BackgroundTransparency = 0.01
                        else
                            _D:Create(
                                _bh,
                                TweenInfo.new(
                                    1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
                                ), {Transparency = 0.8;}
                            ):Play()
                            _bf.BackgroundTransparency = 0.075
                        end;
                    end;
                end
            )
            local _bq = _bf.AbsolutePosition;
            local _br = _bq + _bf.AbsoluteSize;
            local _bs = _K.ScreenPointToRay(_K, _bq.X, _bq.Y, 1);
            local _bt = _K.ScreenPointToRay(_K, _br.X, _br.Y, 1);
            local _bu = _K.CFrame.Position + _K.CFrame.LookVector * (0.05 - _K.NearPlaneZ);
            local _bv = _K.CFrame.LookVector;
            local _bw = _U(_bu, _bv, _bs.Origin, _bs.Direction);
            local _bx = _U(_bu, _bv, _bt.Origin, _bt.Direction);
            _bw = _K.CFrame:PointToObjectSpace(_bw);
            _bx = _K.CFrame:PointToObjectSpace(_bx);
            local _by = _bx - _bw;
            local _bz = (_bw + _bx) / 2;
            _bk.Offset = _bz
            _bk.Scale = _by / 0.0101;
            _bh.CFrame = _K.CFrame;
        end
        _bl.Update = _bA;
        _bl.Signal = _x:Track(_C.RenderStepped:Connect(_bA));
        pcall(
            function()
                _bl.Signal2 = _x:Track(
                    _K:GetPropertyChangedSignal("CFrame"):Connect(
                        function()
                            _bh.CFrame = _K.CFrame;
                        end
                    )
                );
            end
        )
        _bl.Destroy = function()
            _bl.Signal:Disconnect();
            _bl.Signal2:Disconnect();
            _bl.Update = function() end;
            _D:Create(_bh, TweenInfo.new(1), {Transparency = 1}):Play();
            _bi:Destroy();
            _bh:Destroy()
        end;
        return _bl;
    end;
    function _x:GetIcon(_bB)
        return _x.Lucide["lucide-" .. tostring(_bB)] or _x.Lucide[_bB] or _x.Lucide[tostring(_bB)] or "";
    end;
    function _x:RandomString()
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
    function _x:Rounding(_bC, _bD)
        local _bE = 10 ^ (_bD or 0)
        return math.floor(_bC * _bE + 0.5) / _bE
    end;
    _x.Theme = {
        WindowBackgroundColor = Color3.fromRGB(12, 12, 12),
        HeadText = Color3.fromRGB(209, 209, 209),
        LineColor = Color3.fromRGB(35, 35, 35),
        BackgroundColor = Color3.fromRGB(32, 32, 32),
        SectionColor = Color3.fromRGB(23, 23, 23),
        Hightlight = Color3.fromRGB(161, 208, 42),
        StrokeColor = Color3.fromRGB(40, 40, 40),
        StrokeColor2 = Color3.fromRGB(136, 136, 136),
        BackgroundColor2 = Color3.fromRGB(20, 20, 20),
        IconColor = Color3.fromRGB(255, 255, 255),
    }
    function _x:SetTheme(_bF)
        if _bF == "Default" or _bF == "Gamesense" or _bF == "Skeet" then
            _x.Theme = {
                WindowBackgroundColor = Color3.fromRGB(
                    12, 12, 12
                ), HeadText = Color3.fromRGB(209, 209, 209),
                LineColor = Color3.fromRGB(35, 35, 35),
                BackgroundColor = Color3.fromRGB(32, 32, 32),
                SectionColor = Color3.fromRGB(23, 23, 23),
                Hightlight = Color3.fromRGB(161, 208, 42),
                StrokeColor = Color3.fromRGB(40, 40, 40),
                StrokeColor2 = Color3.fromRGB(136, 136, 136),
                BackgroundColor2 = Color3.fromRGB(20, 20, 20),
                IconColor = Color3.fromRGB(255, 255, 255),
            }
        elseif _bF == "Neverlose" then
            _x.Theme = {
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
        elseif _bF == "Fatality" then
            _x.Theme = {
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
        elseif _bF == "Anyx" then
            _x.Theme = {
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
        elseif _bF == "Hyperion" then
            _x.Theme = {
                WindowBackgroundColor = Color3.fromRGB(
                    23, 26, 29
                ), HeadText = Color3.fromRGB(211, 34, 35),
                LineColor = Color3.fromRGB(52, 55, 60),
                BackgroundColor = Color3.fromRGB(38, 43, 49),
                SectionColor = Color3.fromRGB(38, 42, 48),
                Hightlight = Color3.fromRGB(197, 29, 29),
                StrokeColor = Color3.fromRGB(48, 51, 56),
                StrokeColor2 = Color3.fromRGB(54, 58, 63),
                BackgroundColor2 = Color3.fromRGB(43, 48, 55),
                IconColor = Color3.fromRGB(220, 221, 222),
            };
        elseif _bF == "Airflow" then
            _x.Theme = {
                WindowBackgroundColor = Color3.fromRGB(41, 40, 38),
                HeadText = Color3.fromRGB(229, 229, 228),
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
    function _x.new(_bG)
        _bG = _bG or {};
        _bG.Name = _bG.Name or "NEVERZEN";
        _bG.Keybind = _bG.Keybind or Enum.KeyCode.LeftControl;
        _bG.Scale = _bG.Scale or UDim2.new(
            0, 611, 0, 396
        );
        _bG.Resizable = _bG.Resizable;
        _bG.Shadow = _bG.Shadow or false;
        _bG.ShowProfile = _bG.ShowProfile or false;
        _bG.Acrylic = _bG.Acrylic or false;
        local _bH = {};
        _bH.SelectedTab = nil;
        _bH.Tabs = {};
        _bH.Config = _bG;
        _bH.Toggle = true;
        _bH.FrameMemory = {WindowBackgroundColor = {}, HeadText = {}, LineColor = {},};
        local _bI = Instance.new("ScreenGui")
        local _bJ = Instance.new("Frame")
        local _bK = Instance.new("UICorner")
        local _bL = Instance.new("UIStroke")
        local _bM = Instance.new("Frame")
        local _bN = Instance.new("TextLabel")
        local _bO = Instance.new("TextLabel")
        local _bP = Instance.new("Frame")
        local _bQ = Instance.new("Frame")
        local _bR = Instance.new("UIListLayout")
        local _bS = Instance.new("Frame")
        local _bT = Instance.new("ImageButton")
        local _bU = Instance.new("UIStroke")
        local _bV = Instance.new("UICorner")
        local _bW = Instance.new("TextBox")
        local _bX = Instance.new("ImageButton")
        local _bY = Instance.new("Frame")
        local _bZ = Instance.new("Frame")
        local _ca = Instance.new("Frame")
        local _cb = Instance.new("ImageLabel")
        local _cc = Instance.new("UICorner")
        local _cd = Instance.new("UIStroke")
        local _ce = Instance.new("TextLabel")
        local _cf = Instance.new("UIGradient")
        local _cg = Instance.new("Frame")
        local _ch = Instance.new("ScrollingFrame")
        local _ci = Instance.new("UIListLayout")
        local _cj = Instance.new("Frame")
        local _ck = Instance.new("Frame")
        _bI.Name = _x:RandomString()
        _bI.Parent = _F;
        _bI.ResetOnSpawn = false
        _bI.IgnoreGuiInset = true
        _bI.ZIndexBehavior = Enum.ZIndexBehavior.Global;
        table.insert(_x.Guis, _bI);
        _x.ProtectGui(_bI);
        _bJ.Name = _x:RandomString()
        _bJ.Parent = _bI
        _bJ.BackgroundColor3 = _x.Theme.WindowBackgroundColor
        _bJ.BackgroundTransparency = 0.1
        _bJ.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _bJ.BorderSizePixel = 0
        _bJ.ClipsDescendants = true
        _bJ.Position = UDim2.new(0, 177, 0, 177)
        _bJ.Size = UDim2.new(0, 0, 0, 0)
        _bJ.Active = true
        table.insert(_bH.FrameMemory.WindowBackgroundColor, _bJ)
        if _bG.Shadow then
            local _cl = Instance.new("ImageLabel")
            _cl.Name = _x:RandomString()
            _cl.Parent = _bJ
            _cl.AnchorPoint = Vector2.new(0.5, 0.5)
            _cl.BackgroundTransparency = 1.000
            _cl.BorderSizePixel = 0
            _cl.Position = UDim2.new(0.5, 0, 0.5, 0)
            _cl.Rotation = 0.01
            _cl.Size = UDim2.new(1, 47, 1, 47)
            _cl.ZIndex = -1
            _cl.Image = "rbxassetid://6015897843"
            _cl.ImageColor3 = Color3.fromRGB(0, 0, 0)
            _cl.ImageTransparency = 1
            _cl.ScaleType = Enum.ScaleType.Slice
            _cl.SliceCenter = Rect.new(49, 49, 450, 450)
            task.delay(
                1,
                function()
                    _D:Create(
                        _cl,
                        TweenInfo.new(
                            1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut
                        ), {ImageTransparency = 0.75}
                    ):Play()
                end
            )
        end
        _D:Create(
            _bJ, TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            {
                Size = _bG.Scale,
                Position = UDim2.new(0, 75, 0, 75)
            }
        ):Play()
        if _bG.Acrylic == nil then
            _bG.Acrylic = true
        end
        if _bG.Acrylic then
            local _cm = _x:SetBlur(_bJ)
            table.insert(_x.Cleanups, _cm.Destroy);
        end;
        function _bH:SetScale(_cn)
            _bH.Config.Scale = _cn;
            _D:Create(
                _bJ, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                {Size = _cn,}
            ):Play()
        end;
        function _bH:SetSubTitle(_co)
            _bO.Text = _co or ""
        end;
        _bK.CornerRadius = UDim.new(0, 4)
        _bK.Parent = _bJ
        _bL.Transparency = 0.850
        _bL.Color = Color3.fromRGB(0, 25, 34)
        _bL.Parent = _bJ
        _bM.Name = _x:RandomString()
        _bM.Parent = _bJ
        _bM.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _bM.BackgroundTransparency = 1.000
        _bM.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _bM.BorderSizePixel = 0
        _bM.ClipsDescendants = true
        _bM.Size = UDim2.new(1, 0, 0, 45)
        _bM.Position = UDim2.new(0, 0, 0, -50)
        _bM.Active = true
        task.delay(
            0.2,
            function()
                _D:Create(
                    _bM,
                    TweenInfo.new(
                        1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut
                    ),
                    {Position = UDim2.new(
                        0, 0, 0, 0
                    )}
                ):Play()
            end
        )
        _bN.Name = _x:RandomString()
        _bN.Parent = _bM
        _bN.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _bN.BackgroundTransparency = 1.000
        _bN.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _bN.BorderSizePixel = 0
        _bN.Position = UDim2.new(0, 10, 0, 3)
        _bN.Size = UDim2.new(0, 160, 1, -20)
        _bN.Font = Enum.Font.GothamBold
        _bN.Text = _bG.Name;
        _bN.TextColor3 = _x.Theme.HeadText
        _bN.TextScaled = false
        _bN.TextXAlignment = Enum.TextXAlignment.Left
        _bN.TextSize = 25.000
        _bN.TextWrapped = true
        table.insert(_bH.FrameMemory.HeadText, _bN)
        task.delay(
            0.4,
            function()
                _D:Create(
                    _bN,
                    TweenInfo.new(
                        1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut
                    ),
                    {Position = UDim2.new(
                        0, 10, 0, 5
                    )}
                ):Play()
            end
        )
        _bP.Name = _x:RandomString()
        _bP.Parent = _bM
        _bP.AnchorPoint = Vector2.new(0, 1)
        _bP.BackgroundColor3 = _x.Theme.LineColor
        _bP.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _bP.BorderSizePixel = 0
        _bP.Position = UDim2.new(0, 170, 1, 0)
        _bP.Size = UDim2.new(1, -170, 0, 1)
        _bO.Name = _x:RandomString()
        _bO.Parent = _bM
        _bO.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _bO.BackgroundTransparency = 1.000
        _bO.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _bO.BorderSizePixel = 0
        _bO.AnchorPoint = Vector2.new(0, 0.5)
        _bO.Position = UDim2.new(0, 10, 0.7, 0)
        _bO.Size = UDim2.new(0, 160, 0, 15)
        _bO.Font = Enum.Font.GothamMedium
        _bO.Text = _bG.SubTitle or ""
        _bO.TextColor3 = _x.Theme.HeadText
        _bO.TextSize = 12.000
        _bO.TextTransparency = 0.500
        _bO.TextXAlignment = Enum.TextXAlignment.Left
        _bO.ClipsDescendants = true
        _bQ.Parent = _bM
        _bQ.AnchorPoint = Vector2.new(1, 0.5)
        _bQ.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _bQ.BackgroundTransparency = 1.000
        _bQ.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _bQ.BorderSizePixel = 0
        _bQ.Position = UDim2.new(1, -10, -0.5, 0)
        _bQ.Size = UDim2.new(0, 150, 0.5, 0)
        _bQ.ZIndex = 5
        task.delay(
            0.6,
            function()
                _D:Create(
                    _bQ,
                    TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(1, -10, 0.5, 0)}
                ):Play()
            end
        )
        _bR.Parent = _bQ
        _bR.FillDirection = Enum.FillDirection.Horizontal
        _bR.HorizontalAlignment = Enum.HorizontalAlignment.Right
        _bR.SortOrder = Enum.SortOrder.LayoutOrder
        _bR.VerticalAlignment = Enum.VerticalAlignment.Center
        _bR.Padding = UDim.new(0, 5)
        _bS.Name = _x:RandomString()
        _bS.Parent = _bQ
        _bS.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _bS.BackgroundTransparency = 1.000
        _bS.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _bS.BorderSizePixel = 0
        _bS.ClipsDescendants = true
        _bS.Size = UDim2.new(0, 140, 0, 22)
        _bT.Name = _x:RandomString()
        _bT.Parent = _bS
        _bT.AnchorPoint = Vector2.new(1, 0.5)
        _bT.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _bT.BackgroundTransparency = 1.000
        _bT.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _bT.BorderSizePixel = 0
        _bT.Position = UDim2.new(1, -2, 0.5, 0)
        _bT.Size = UDim2.new(0.800000012, 0, 0.800000012, 0)
        _bT.SizeConstraint = Enum.SizeConstraint.RelativeYY
        _bT.Image = "rbxassetid://10734943674"
        _bT.ImageTransparency = 0.200
        _bU.Color = _x.Theme.LineColor;
        _bU.Parent = _bS
        _bV.CornerRadius = UDim.new(0, 4)
        _bV.Parent = _bS
        _bW.Parent = _bS
        _bW.AnchorPoint = Vector2.new(0, 0.5)
        _bW.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _bW.BackgroundTransparency = 1.000
        _bW.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _bW.BorderSizePixel = 0
        _bW.Position = UDim2.new(0, 5, 0.5, 0)
        _bW.Size = UDim2.new(1, -27, 0.649999976, 0)
        _bW.ClearTextOnFocus = false
        _bW.Font = Enum.Font.GothamMedium
        _bW.PlaceholderText = "Search"
        _bW.Text = ""
        _bW.TextColor3 = Color3.fromRGB(255, 255, 255)
        _bW.TextSize = 14.000
        _bW.TextTransparency = 0.200
        _bW.TextXAlignment = Enum.TextXAlignment.Left
        _bW:GetPropertyChangedSignal("Text"):Connect(
            function()
                if _bH.SelectedTab then
                    if _bW.Text:byte() then
                        _bH.SelectedTab.Search(_bW.Text);
                    else
                        _bH.SelectedTab.Search(nil);
                    end
                end;
            end
        )
        _bX.Name = _x:RandomString()
        _bX.Parent = _bQ
        _bX.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _bX.BackgroundTransparency = 1.000
        _bX.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _bX.BorderSizePixel = 0
        _bX.Size = UDim2.new(1, 0, 1, 0)
        _bX.SizeConstraint = Enum.SizeConstraint.RelativeYY
        _bX.Image = _x:GetIcon("scan")
        _bX.ImageTransparency = 0.200
        _bY.Name = _x:RandomString()
        _bY.Parent = _bJ
        _bY.BackgroundColor3 = _x.Theme.LineColor
        _bY.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _bY.BorderSizePixel = 0
        _bY.Position = UDim2.new(0, 170, 0, 0)
        _bY.Size = UDim2.new(0, 1, 1, 0)
        _bZ.Name = _x:RandomString()
        _bZ.Parent = _bJ
        _bZ.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _bZ.BackgroundTransparency = 1.000
        _bZ.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _bZ.BorderSizePixel = 0
        _bZ.Position = UDim2.new(-1, 0, 0, 45)
        _bZ.Size = UDim2.new(0, 170, 1, -45)
        task.delay(
            0.3,
            function()
                _D:Create(
                    _bZ,
                    TweenInfo.new(
                        1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut
                    ),
                    {Position = UDim2.new(
                        0, 0, 0, 45
                    )}
                ):Play()
            end
        )
        _ca.Name = _x:RandomString()
        _ca.Parent = _bZ
        _ca.AnchorPoint = Vector2.new(0, 1)
        _ca.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _ca.BackgroundTransparency = 1.000
        _ca.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _ca.BorderSizePixel = 0
        _ca.Position = UDim2.new(0, 0, 1, 55)
        _ca.Size = UDim2.new(1, 0, 0, 45)
        _ca.Visible = _bG.ShowProfile
        task.delay(
            0.3,
            function()
                _D:Create(
                    _ca,
                    TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        0, 0, 1, 0
                    )}
                ):Play()
            end
        )
        _cb.Name = _x:RandomString()
        _cb.Parent = _ca
        _cb.Active = true
        _cb.AnchorPoint = Vector2.new(0, 0.5)
        _cb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _cb.BackgroundTransparency = 1.000
        _cb.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _cb.BorderSizePixel = 0
        _cb.Position = UDim2.new(0, 5, 1.3, 0)
        _cb.Size = UDim2.new(0, 35, 0, 35)
        pcall(
            function()
                _cb.Image = _z:GetUserThumbnailAsync(
                    _L.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150
                )
            end
        )
        task.delay(
            0.45,
            function()
                _D:Create(
                    _cb,
                    TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(0, 5, 0.5, 0)}
                ):Play()
            end
        )
        _cc.CornerRadius = UDim.new(1, 0)
        _cc.Parent = _cb
        _cd.Thickness = 2.000
        _cd.Color = _x.Theme.LineColor
        _cd.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        _cd.Parent = _cb
        _ce.Name = _x:RandomString()
        _ce.Parent = _ca
        _ce.AnchorPoint = Vector2.new(0, 0.5)
        _ce.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _ce.BackgroundTransparency = 1.000
        _ce.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _ce.BorderSizePixel = 0
        _ce.Position = UDim2.new(0, 47, 1.4, 0)
        _ce.Size = UDim2.new(1, -35, 0, -25)
        _ce.Font = Enum.Font.GothamBold
        _ce.Text = string.sub(
            _L.DisplayName, 0, math.round(#_L.DisplayName / 2)
        ) .. string.rep("*", math.round(#_L.DisplayName / 2));
        _ce.TextColor3 = Color3.fromRGB(206, 206, 206)
        _ce.TextSize = 14.000
        _ce.TextXAlignment = Enum.TextXAlignment.Left
        task.delay(
            0.5,
            function()
                _D:Create(
                    _ce,
                    TweenInfo.new(
                        1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut
                    ), {Position = UDim2.new(0, 47, 0.5, 0)}
                ):Play()
            end
        )
        _cf.Rotation = 90
        _cf.Transparency = NumberSequence.new{
            NumberSequenceKeypoint.new(0.00, 1.00), NumberSequenceKeypoint.new(0.20, 0.24),
            NumberSequenceKeypoint.new(0.50, 0.00), NumberSequenceKeypoint.new(0.80, 0.24),
            NumberSequenceKeypoint.new(1.00, 1.00)
        }
        _cf.Parent = _ce
        _cg.Name = _x:RandomString()
        _cg.Parent = _bZ
        _cg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _cg.BackgroundTransparency = 1.000
        _cg.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _cg.BorderSizePixel = 0
        _cg.ClipsDescendants = true
        _cg.Size = UDim2.new(0, 170, 1.13661206, -100)
        _ch.Name = _x:RandomString()
        _ch.Parent = _cg
        _ch.Active = true
        _ch.AnchorPoint = Vector2.new(0.5, 0.5)
        _ch.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _ch.BackgroundTransparency = 1.000
        _ch.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _ch.BorderSizePixel = 0
        _ch.ClipsDescendants = false
        _ch.Position = UDim2.new(-0.4, 0, 0.5, 0)
        _ch.Size = UDim2.new(1, -5, 1, -5)
        _ch.ZIndex = 2
        _ch.BottomImage = ""
        _ch.ScrollBarThickness = 0
        _ch.TopImage = ""
        task.delay(
            0.3,
            function()
                _D:Create(
                    _ch,
                    TweenInfo.new(
                        1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut
                    ), {Position = UDim2.new(0.5, 0, 0.5, 0)}
                ):Play()
            end
        )
        _ci.Parent = _ch
        _ci.HorizontalAlignment = Enum.HorizontalAlignment.Center
        _ci.SortOrder = Enum.SortOrder.LayoutOrder
        _ci.Padding = UDim.new(0, 3)
        _ci:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(
            function()
                _ch.CanvasSize = UDim2.fromOffset(
                    0, _ci.AbsoluteContentSize.Y + 5
                )
            end
        )
        _cj.Name = _x:RandomString()
        _cj.Parent = _bZ
        _cj.AnchorPoint = Vector2.new(0, 1)
        _cj.BackgroundColor3 = _x.Theme.LineColor
        _cj.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _cj.BorderSizePixel = 0
        _cj.Position = UDim2.new(0, 0, 1, -45)
        _cj.Size = UDim2.new(0, 170, 0, 1)
        _cj.Visible = _bG.ShowProfile
        _ck.Name = _x:RandomString()
        _ck.Parent = _bJ
        _ck.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _ck.BackgroundTransparency = 1.000
        _ck.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _ck.BorderSizePixel = 0
        _ck.Position = UDim2.new(0, 170, 1, 45)
        _ck.Size = UDim2.new(1, -170, 1, -45)
        _ck.ZIndex = 2
        task.delay(
            0.3,
            function()
                _D:Create(
                    _ck, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        0, 170, 0, 45
                    )}
                ):Play()
            end
        );
        function _bH:StatusBar()
            local _cp = Instance.new("Frame")
            local _cq = Instance.new("UIListLayout")
            _cp.Name = _x:RandomString();
            _cp.Parent = _bI;
            _cp.AnchorPoint = Vector2.new(1, 0)
            _cp.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _cp.BackgroundTransparency = 1.000
            _cp.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _cp.BorderSizePixel = 0
            _cp.Position = UDim2.new(1, -5, 0, 5)
            _cp.Size = UDim2.new(0, 150, 0, 1)
            _cq.Parent = _cp
            _cq.HorizontalAlignment = Enum.HorizontalAlignment.Right
            _cq.SortOrder = Enum.SortOrder.LayoutOrder
            _cq.Padding = UDim.new(0, 3);
            return {
                create = function(_cr)
                    local _cs = Instance.new("Frame")
                    local _ct = Instance.new("UICorner")
                    local _cu = Instance.new("TextLabel")
                    _cs.Parent = _cp
                    _cs.BackgroundColor3 = _x.Theme.WindowBackgroundColor
                    _cs.BackgroundTransparency = 0.100
                    _cs.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _cs.BorderSizePixel = 0
                    _cs.Size = UDim2.new(
                        0, 250, 0, 20
                    )
                    _ct.CornerRadius = UDim.new(0, 4)
                    _ct.Parent = _cs
                    _cu.Name = _x:RandomString()
                    _cu.Parent = _cs
                    _cu.AnchorPoint = Vector2.new(0.5, 0.5)
                    _cu.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _cu.BackgroundTransparency = 1.000
                    _cu.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _cu.BorderSizePixel = 0
                    _cu.Position = UDim2.new(0.5, 0, 0.5, 0)
                    _cu.Size = UDim2.new(1, -10, 0.699999988, 0)
                    _cu.Font = Enum.Font.GothamMedium
                    _cu.Text = _cr or ""
                    _cu.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _cu.TextSize = 14.000
                    _cu.TextXAlignment = Enum.TextXAlignment.Left
                    return {
                        Visible = function(_cv, _cw)
                            if _cw then
                                _cs.Visible = true
                            else
                                _cs.Visible = false
                            end
                        end,
                        Text = function(_cx, _cy)
                            _cu.Text = _cy or ""
                        end,
                    }
                end,
            };
        end;
        function _bH:AddLabel(_cz)
            local _cA = Instance.new("TextLabel")
            _cA.Name = _x:RandomString()
            _cA.Parent = _ch
            _cA.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _cA.BackgroundTransparency = 1.000
            _cA.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _cA.BorderSizePixel = 0
            _cA.Size = UDim2.new(1, -17, 0, 15)
            _cA.ZIndex = 5
            _cA.Font = Enum.Font.GothamBold
            _cA.Text = _cz
            _cA.TextColor3 = Color3.fromRGB(255, 255, 255)
            _cA.TextSize = 14.000
            _cA.TextTransparency = 1
            _cA.TextXAlignment = Enum.TextXAlignment.Left
            task.delay(
                #_bH.Tabs / 5,
                function()
                    _D:Create(_cA, TweenInfo.new(0.45), {TextTransparency = 0.75}):Play()
                end
            )
            table.insert(_bH.Tabs, {_cA});
        end;
        function _bH:AddTab(_cB)
            _cB = _cB or {};
            _cB.Name = _cB.Name or "Example";
            _cB.Icon = _cB.Icon or "target";
            _cB.SingleMode = _cB.SingleMode or false;
            local _cC = {};
            local _cD = Instance.new("Frame")
            local _cE = Instance.new("UICorner")
            local _cF = Instance.new("ImageLabel")
            local _cG = Instance.new("TextLabel")
            _cD.Name = _x:RandomString()
            _cD.Parent = _ch
            _cD.BackgroundColor3 = _x.Theme.BackgroundColor2
            _cD.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _cD.BorderSizePixel = 0
            _cD.Size = UDim2.new(0, 0, 0, 35)
            _cD.ZIndex = 5
            _cE.CornerRadius = UDim.new(0, 4)
            _cE.Parent = _cD
            _cF.Name = _x:RandomString()
            _cF.Parent = _cD
            _cF.AnchorPoint = Vector2.new(0, 0.5)
            _cF.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _cF.BackgroundTransparency = 1.000
            _cF.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _cF.BorderSizePixel = 0
            _cF.Position = UDim2.new(0, 7, 0.5, 0)
            _cF.Size = UDim2.new(0, 20, 0, 20)
            _cF.ZIndex = 5
            _cF.Image = _x:GetIcon(_cB.Icon);
            _cF.ImageTransparency = 1
            _cF.ImageColor3 = _x.Theme.IconColor
            _cG.Name = _x:RandomString()
            _cG.Parent = _cD
            _cG.AnchorPoint = Vector2.new(0, 0.5)
            _cG.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _cG.BackgroundTransparency = 1.000
            _cG.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _cG.BorderSizePixel = 0
            _cG.Position = UDim2.new(0, 37, 0.5, 0)
            _cG.Size = UDim2.new(1, -45, 0, 15)
            _cG.ZIndex = 5
            _cG.Font = Enum.Font.GothamMedium
            _cG.Text = _cB.Name
            _cG.TextColor3 = Color3.fromRGB(255, 255, 255)
            _cG.TextScaled = true
            _cG.TextSize = 14.000
            _cG.TextTransparency = 1
            _cG.TextWrapped = true
            _cG.TextXAlignment = Enum.TextXAlignment.Left
            local _cH = Instance.new("Frame")
            local _cI = Instance.new("ScrollingFrame")
            local _cJ = Instance.new("UIListLayout")
            local _cK = Instance.new("ScrollingFrame")
            local _cL = Instance.new("UIListLayout")
            local _cM = Instance.new("ScrollingFrame")
            local _cN = Instance.new("UIListLayout")
            _cH.Name = _x:RandomString()
            _cH.Parent = _ck
            _cH.AnchorPoint = Vector2.new(0.5, 0.5)
            _cH.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _cH.BackgroundTransparency = 1.000
            _cH.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _cH.BorderSizePixel = 0
            _cH.ClipsDescendants = true
            _cH.Position = UDim2.new(0.5, 0, 0.5, 0)
            _cH.Size = UDim2.new(1, -2, 1, -2)
            _cH.ZIndex = 4
            _cM.Name = _x:RandomString()
            _cM.Parent = _cH
            _cM.Active = true
            _cM.AnchorPoint = Vector2.new(0.5, 0.5)
            _cM.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _cM.BackgroundTransparency = 1.000
            _cM.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _cM.BorderSizePixel = 0
            _cM.ClipsDescendants = false
            _cM.Position = UDim2.new(0.5, 0, 0.5, 0)
            _cM.Size = UDim2.new(1, -1, 1, -3)
            _cM.CanvasSize = UDim2.new(0, 0, 0, 450)
            _cM.ScrollBarThickness = 0
            _cM.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left
            _cN.Parent = _cM
            _cN.FillDirection = Enum.FillDirection.Horizontal
            _cN.HorizontalAlignment = Enum.HorizontalAlignment.Center
            _cN.SortOrder = Enum.SortOrder.LayoutOrder
            _cN.Padding = UDim.new(0, 2)
            _cI.Name = _x:RandomString()
            _cI.Parent = _cM
            _cI.Active = true
            _cI.AnchorPoint = Vector2.new(0.5, 0.5)
            _cI.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _cI.BackgroundTransparency = 1.000
            _cI.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _cI.BorderSizePixel = 0
            _cI.ClipsDescendants = false
            _cI.Position = UDim2.new(0.25, 0, 0.5, 0)
            _cI.Size = UDim2.new(0.5, -5, 1, -3)
            _cI.ScrollBarThickness = 0
            _cI.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left
            _cJ.Parent = _cI
            _cJ.HorizontalAlignment = Enum.HorizontalAlignment.Center
            _cJ.SortOrder = Enum.SortOrder.LayoutOrder
            _cJ.Padding = UDim.new(0, 5)
            _cJ:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(
                function()
                    _cI.CanvasSize = UDim2.fromOffset(
                        0, _cJ.AbsoluteContentSize.Y + 5
                    )
                end
            )
            _cK.Name = _x:RandomString()
            _cK.Parent = _cM
            _cK.Active = true
            _cK.AnchorPoint = Vector2.new(0.5, 0.5)
            _cK.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _cK.BackgroundTransparency = 1.000
            _cK.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _cK.BorderSizePixel = 0
            _cK.ClipsDescendants = false
            _cK.Position = UDim2.new(0.75, 0, 0.5, 0)
            _cK.Size = UDim2.new(0.5, -5, 1, -3)
            _cK.ScrollBarThickness = 0
            _cL.Parent = _cK
            _cL.HorizontalAlignment = Enum.HorizontalAlignment.Center
            _cL.SortOrder = Enum.SortOrder.LayoutOrder
            _cL.Padding = UDim.new(0, 5)
            _cL:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(
                function()
                    _cK.CanvasSize = UDim2.fromOffset(
                        0, _cL.AbsoluteContentSize.Y + 5
                    )
                end
            )
            task.spawn(
                function()
                    while true do
                        task.wait(0.1)
                        if _bH.Config.Scale.X.Offset <= _x.MinimumTabSize or _cB.SingleMode then
                            _cN.FillDirection = Enum.FillDirection.Vertical
                            _cN.HorizontalAlignment = Enum.HorizontalAlignment.Center
                            _cN.SortOrder = Enum.SortOrder.LayoutOrder
                            _cM.ScrollingEnabled = true
                            _D:Create(
                                _cK, TweenInfo.new(0.2),
                                {
                                    Size = UDim2.new(
                                        1, -5, 0,
                                        _cL.AbsoluteContentSize.Y + 2
                                    )
                                }
                            ):Play()
                            _D:Create(
                                _cI, TweenInfo.new(0.2),
                                {
                                    Size = UDim2.new(
                                        1, -5, 0,
                                        _cJ.AbsoluteContentSize.Y + 3
                                    )
                                }
                            ):Play()
                            _D:Create(
                                _cN, TweenInfo.new(0.2),
                                {Padding = UDim.new(0, 2)}
                            ):Play()
                            _cK.ScrollingEnabled = false
                            _cI.ScrollingEnabled = false
                            _cK.CanvasPosition = Vector2.new(0, 0)
                            _cI.CanvasPosition = Vector2.new(0, 0)
                            _cM.CanvasSize = UDim2.fromOffset(
                                0, _cN.AbsoluteContentSize.Y
                            )
                        else
                            _cM.CanvasSize = UDim2.fromOffset(0, 0)
                            _D:Create(
                                _cN, TweenInfo.new(0.2),
                                {Padding = UDim.new(0, 5)}
                            ):Play()
                            _D:Create(
                                _cK, TweenInfo.new(0.2),
                                {Size = UDim2.new(
                                    0.5, -5, 1, -3
                                )}
                            ):Play()
                            _D:Create(
                                _cI, TweenInfo.new(0.2),
                                {Size = UDim2.new(0.5, -5, 1, -3)}
                            ):Play()
                            _cM.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left
                            _cN.FillDirection = Enum.FillDirection.Horizontal
                            _cN.HorizontalAlignment = Enum.HorizontalAlignment.Center
                            _cN.SortOrder = Enum.SortOrder.LayoutOrder
                            _cM.ScrollingEnabled = false
                            _cK.ScrollingEnabled = true
                            _cI.ScrollingEnabled = true
                            _cM.CanvasPosition = Vector2.new(0, 0)
                        end;
                    end;
                end
            );
            local _cP = function(_cO)
                if _cO then
                    _cH.Visible = true;
                    _D:Create(_cD, TweenInfo.new(0.2), {BackgroundTransparency = 0.1}):Play()
                    _D:Create(
                        _cF, TweenInfo.new(0.3),
                        {
                            ImageTransparency = 0.25,
                            Size = UDim2.new(
                                0, 25, 0, 25
                            ), Position = UDim2.new(0, 4, 0.5, 0)
                        }
                    ):Play()
                    _D:Create(
                        _cG, TweenInfo.new(0.1),
                        {TextTransparency = 0.1, Position = UDim2.new(
                            0, 37, 0.5, 0
                        )}
                    ):Play()
                else
                    _cH.Visible = false;
                    _D:Create(_cD, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play(
                    )
                    _D:Create(
                        _cF, TweenInfo.new(0.3),
                        {
                            ImageTransparency = 0.5,
                            Position = UDim2.new(0, 7, 0.5, 0),
                            Size = UDim2.new(
                                0, 20, 0, 20
                            )
                        }
                    ):Play()
                    _D:Create(
                        _cG, TweenInfo.new(0.1),
                        {TextTransparency = 0.2, Position = UDim2.new(
                            0, 33, 0.5, 0
                        )}
                    ):Play()
                end;
            end;
            local _cQ = {};
            local _cW = function(_cR)
                if _cR and _cR:byte() then
                    for _cS, _cT in next, _cQ do
                        if (_cS % 25) == 1 then
                            task.wait()
                        end
                        if string.find(
                            string.lower(_cT.Name), string.lower(_cR), 1, true
                        ) then
                            _cT.Frame.Visible = true;
                            task.wait()
                        else
                            _cT.Frame.Visible = false;
                        end;
                    end;
                else
                    for _cU, _cV in next, _cQ do
                        if (_cU % 25) == 1 then
                            task.wait()
                        end
                        _cV.Frame.Visible = true;
                    end;
                end;
            end;
            local _cX = {call = _cP, target = _cD, Search = _cW,};
            task.delay(
                #_bH.Tabs / 8,
                function()
                    _D:Create(
                        _cD, TweenInfo.new(0.35),
                        {Size = UDim2.new(
                            1, 0, 0, 35
                        )}
                    ):Play()
                end
            )
            _cP(_bH.SelectedTab == nil and true)
            table.insert(_bH.Tabs, _cX);
            _bH.SelectedTab = _cX;
            task.delay(
                0.1,
                function()
                    _bH.SelectedTab = _cX;
                end
            )
            _x:NewInput(
                _cD,
                function()
                    if not _bI.Enabled or not _bI.Parent then
                        return;
                    end;
                    _bH.SelectedTab = _cX;
                    for _cY, _cZ in next, _bH.Tabs do
                        if _cZ.target == _cD then
                            _cP(true)
                        else
                            if _cZ.call then
                                _cZ.call(false)
                            end
                        end;
                    end;
                end
            );
            function _cC:AddSection(_da)
                _da = _da or {};
                _da.Name = _da.Name or "Section";
                _da.Position = _da.Position or "left";
                local _db = {};
                local _dc = Instance.new("Frame")
                local _dd = Instance.new("UICorner")
                local _de = Instance.new("UIStroke")
                local _df = Instance.new("Frame")
                local _dg = Instance.new("TextLabel")
                local _dh = Instance.new("Frame")
                local _di = Instance.new("UIListLayout")
                _dc.Name = _x:RandomString()
                _dc.Parent = (string.lower(_da.Position) == "left" and _cI) or _cK;
                _dc.BackgroundColor3 = _x.Theme.SectionColor
                _dc.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _dc.BorderSizePixel = 0
                _dc.ClipsDescendants = true
                _dc.Size = UDim2.new(1, 0, 0, 25)
                _dd.CornerRadius = UDim.new(0, 4)
                _dd.Parent = _dc
                _de.Color = _x.Theme.BackgroundColor
                _de.Parent = _dc
                _df.Name = "head"
                _df.Parent = _dc
                _df.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _df.BackgroundTransparency = 1.000
                _df.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _df.BorderSizePixel = 0
                _df.Size = UDim2.new(1, 0, 0, 24)
                _dg.Name = "Label"
                _dg.Parent = _df
                _dg.AnchorPoint = Vector2.new(0.5, 0)
                _dg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _dg.BackgroundTransparency = 1.000
                _dg.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _dg.BorderSizePixel = 0
                _dg.Position = UDim2.new(0.5, 0, 0, 2)
                _dg.Size = UDim2.new(1, -10, 0, 20)
                _dg.Font = Enum.Font.GothamMedium
                _dg.Text = _da.Name
                _dg.TextColor3 = Color3.fromRGB(254, 254, 254)
                _dg.TextSize = 14.000
                _dg.TextTransparency = 0.200
                _dg.TextXAlignment = Enum.TextXAlignment.Left
                _dh.Parent = _df
                _dh.AnchorPoint = Vector2.new(0, 1)
                _dh.BackgroundColor3 = _x.Theme.BackgroundColor
                _dh.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _dh.BorderSizePixel = 0
                _dh.Position = UDim2.new(0, 0, 1, 0)
                _dh.Size = UDim2.new(1, 0, 0, 1)
                _dh.ZIndex = 6
                _di.Parent = _dc
                _di.HorizontalAlignment = Enum.HorizontalAlignment.Center
                _di.SortOrder = Enum.SortOrder.LayoutOrder
                _di.Padding = UDim.new(0, 3)
                _di:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(
                    function()
                        _D:Create(
                            _dc, TweenInfo.new(0.3, Enum.EasingStyle.Quint),
                            {
                                Size = UDim2.new(
                                    1, 0, 0,
                                    _di.AbsoluteContentSize.Y + 3
                                )
                            }
                        ):Play()
                    end
                )
                function _db:AddDivider(_dj)
                    _dj = _dj or {};
                    _dj.Color = _dj.Color or _x.Theme.LineColor;
                    _dj.Height = _dj.Height or 1;
                    local _dk = Instance.new("Frame");
                    local _dl = Instance.new("UICorner");
                    table.insert(_cQ, {Frame = _dk, Name = ""});
                    _dk.Name = _x:RandomString();
                    _dk.Parent = _dc;
                    _dk.BackgroundColor3 = _dj.Color;
                    _dk.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _dk.BorderSizePixel = 0;
                    _dk.Size = UDim2.new(1, -10, 0, _dj.Height);
                    _dl.CornerRadius = UDim.new(0, 2);
                    _dl.Parent = _dk;
                    return {
                        SetColor = function(_dm, _dn)
                            _dj.Color = _dn;
                            _dk.BackgroundColor3 = _dn;
                        end,
                        SetHeight = function(_do, _dp)
                            _dj.Height = _dp;
                            _dk.Size = UDim2.new(1, -10, 0, _dp);
                        end,
                        Visible = function(_dq, _dr)
                            _dk.Visible = _dr;
                        end,
                        Destroy = function(_ds)
                            _dk:Destroy();
                        end
                    };
                end;
                function _db:AddToggle(_dt)
                    _dt = _dt or {};
                    _dt.Default = _dt.Default or false;
                    _dt.Name = _dt.Name or "Toggle";
                    _dt.Callback = _dt.Callback or function() end;
                    local _du = Instance.new("Frame")
                    local _dv = Instance.new("TextLabel")
                    local _dw = Instance.new("Frame")
                    local _dx = Instance.new("UICorner")
                    local _dy = Instance.new("Frame")
                    local _dz = Instance.new("UICorner")
                    local _dA = Instance.new("UIStroke")
                    table.insert(_cQ, {Frame = _du, Name = _dt.Name})
                    _du.Name = _x:RandomString()
                    _du.Parent = _dc
                    _du.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _du.BackgroundTransparency = 1.000
                    _du.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _du.BorderSizePixel = 0
                    _du.Size = UDim2.new(
                        1, -5, 0, 25
                    )
                    _dv.Name = "Label"
                    _dv.Parent = _du
                    _dv.AnchorPoint = Vector2.new(0, 0.5)
                    _dv.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _dv.BackgroundTransparency = 1.000
                    _dv.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _dv.BorderSizePixel = 0
                    _dv.Position = UDim2.new(0, 5, 0.5, 0)
                    _dv.Size = UDim2.new(
                        1, -25, 0.649999976, 0
                    )
                    _dv.Font = Enum.Font.GothamMedium
                    _dv.Text = _dt.Name
                    _dv.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _dv.TextSize = 14.000
                    _dv.TextTransparency = 0.100
                    _dv.TextXAlignment = Enum.TextXAlignment.Left
                    _dw.Name = "sys"
                    _dw.Parent = _du
                    _dw.AnchorPoint = Vector2.new(1, 0.5)
                    _dw.BackgroundColor3 = _x.Theme.BackgroundColor
                    _dw.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _dw.BorderSizePixel = 0
                    _dw.Position = UDim2.new(1, -3, 0.5, 0)
                    _dw.Size = UDim2.new(
                        0, 25, 0, 15
                    )
                    _dx.CornerRadius = UDim.new(1, 0)
                    _dx.Parent = _dw
                    _dy.Name = "color"
                    _dy.Parent = _dw
                    _dy.AnchorPoint = Vector2.new(0.5, 0.5)
                    _dy.BackgroundColor3 = _x.Theme.Hightlight
                    _dy.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _dy.BorderSizePixel = 0
                    _dy.Position = UDim2.new(0.75, 0, 0.5, 0)
                    _dy.Size = UDim2.new(
                        1, 0, 1, 0
                    )
                    _dy.SizeConstraint = Enum.SizeConstraint.RelativeYY
                    _dz.CornerRadius = UDim.new(1, 0)
                    _dz.Parent = _dy
                    _dA.Color = _x.Theme.StrokeColor
                    _dA.Parent = _dw
                    local _dC = function(_dB)
                        if _dB then
                            _D:Create(
                                _dy, TweenInfo.new(0.2),
                                {
                                    Position = UDim2.new(0.75, 0, 0.5, 0),
                                    BackgroundColor3 = _x.Theme.Hightlight
                                }
                            ):Play()
                            _D:Create(_dv, TweenInfo.new(0.4), {TextTransparency = 0.1}):Play()
                        else
                            _D:Create(_dv, TweenInfo.new(0.4), {TextTransparency = 0.4}):Play()
                            _D:Create(
                                _dy, TweenInfo.new(0.2),
                                {
                                    Position = UDim2.new(0.25, 0, 0.5, 0),
                                    BackgroundColor3 = Color3.fromRGB(
                                        152, 152, 152
                                    )
                                }
                            ):Play()
                        end;
                    end;
                    _dC(_dt.Default);
                    _x:NewInput(
                        _du,
                        function()
                            if not _bI.Enabled or not _bI.Parent then
                                return;
                            end;
                            _dt.Default = not _dt.Default
                            _dC(_dt.Default)
                            _dt.Callback(_dt.Default, _dt)
                        end
                    );
                    return {
                        SetValue = function(_dD, _dE)
                            _dt.Default = _dE
                            _dC(_dt.Default)
                            _dt.Callback(_dt.Default, _dt)
                        end,
                        Visible = function(_dF, _dG)
                            _du.Visible = _dG;
                        end,
                    }
                end;
                function _db:AddLabel(_dH)
                    local _dI = Instance.new("TextLabel")
                    table.insert(_cQ, {Frame = _dI, Name = _dH})
                    _dI.Name = _x:RandomString()
                    _dI.Parent = _dc
                    _dI.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _dI.BackgroundTransparency = 1.000
                    _dI.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _dI.BorderSizePixel = 0
                    _dI.Size = UDim2.new(
                        1, -10, 0, 20
                    )
                    _dI.ZIndex = 5
                    _dI.Font = Enum.Font.GothamBold
                    _dI.Text = _dH
                    _dI.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _dI.TextSize = 13.000
                    _dI.TextTransparency = 0.200
                    _dI.TextXAlignment = Enum.TextXAlignment.Left
                    return {
                        SetValue = function(_dJ, _dK)
                            _dI.Text = _dK
                        end,
                        Visible = function(_dL, _dM)
                            _dI.Visible = _dM;
                        end,
                    }
                end;
                function _db:AddButton(_dN)
                    _dN = _dN or {};
                    _dN.Name = _dN.Name or "Button";
                    _dN.Callback = _dN.Callback or function() end;
                    local _dO = Instance.new("Frame")
                    local _dP = Instance.new("TextLabel")
                    local _dQ = Instance.new("UICorner")
                    local _dR = Instance.new("UIStroke")
                    table.insert(_cQ, {Frame = _dO, Name = _dN.Name})
                    _dO.Name = _x:RandomString()
                    _dO.Parent = _dc
                    _dO.BackgroundColor3 = _x.Theme.BackgroundColor
                    _dO.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _dO.BorderSizePixel = 0
                    _dO.Size = UDim2.new(
                        1, -10, 0, 25
                    )
                    _dP.Name = "Label"
                    _dP.Parent = _dO
                    _dP.AnchorPoint = Vector2.new(0.5, 0.5)
                    _dP.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _dP.BackgroundTransparency = 1.000
                    _dP.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _dP.BorderSizePixel = 0
                    _dP.Position = UDim2.new(0.5, 0, 0.5, 0)
                    _dP.Size = UDim2.new(1, -25, 0.649999976, 0)
                    _dP.Font = Enum.Font.GothamMedium
                    _dP.Text = _dN.Name
                    _dP.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _dP.TextSize = 14.000
                    _dP.TextTransparency = 0.100
                    _dQ.CornerRadius = UDim.new(0, 4)
                    _dQ.Parent = _dO
                    _dR.Color = _x.Theme.StrokeColor
                    _dR.Parent = _dO
                    local _dS = _x:NewInput(
                        _dO,
                        function()
                            if not _bI.Enabled or not _bI.Parent then
                                return;
                            end;
                            _dN.Callback(_dN);
                        end
                    )
                    _dS.MouseEnter:Connect(
                        function()
                            _D:Create(
                                _dO, TweenInfo.new(0.1), {BackgroundColor3 = _x.Theme.Hightlight}
                            ):Play()
                        end
                    )
                    _dS.MouseLeave:Connect(
                        function()
                            _D:Create(
                                _dO, TweenInfo.new(0.1),
                                {BackgroundColor3 = _x.Theme.BackgroundColor}
                            ):Play()
                        end
                    )
                    return {
                        SetText = function(_dT, _dU)
                            _dP.Text = _dU
                        end, Fire = _dN.Callback,
                        Visible = function(_dV, _dW)
                            _dO.Visible = _dW;
                        end,
                    };
                end;
                function _db:AddSlider(_dX)
                    _dX = _dX or {};
                    _dX.Name = _dX.Name or "Slider"
                    _dX.Min = _dX.Min or 0;
                    _dX.Max = _dX.Max or 100;
                    _dX.Default = _dX.Default or _dX.Min;
                    _dX.Round = _dX.Round or 0;
                    _dX.Type = _dX.Type or "";
                    _dX.Callback = _dX.Callback or function() end;
                    local _dY = Instance.new("Frame")
                    local _dZ = Instance.new("Frame")
                    local _ea = Instance.new("UICorner")
                    local _eb = Instance.new("TextLabel")
                    local _ec = Instance.new("UIStroke")
                    local _ed = Instance.new("TextLabel")
                    local _ee = Instance.new("Frame")
                    local _ef = Instance.new("UICorner")
                    local _eg = Instance.new("UIStroke")
                    local _eh = Instance.new("Frame")
                    local _ei = Instance.new("UICorner")
                    local _ej = Instance.new("Frame")
                    local _ek = Instance.new("UICorner")
                    table.insert(_cQ, {Frame = _dY, Name = _dX.Name})
                    _dY.Name = _x:RandomString()
                    _dY.Parent = _dc
                    _dY.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _dY.BackgroundTransparency = 1.000
                    _dY.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _dY.BorderSizePixel = 0
                    _dY.Size = UDim2.new(
                        1, -5, 0, 22
                    )
                    _dZ.Name = "value"
                    _dZ.Parent = _dY
                    _dZ.AnchorPoint = Vector2.new(1, 0.5)
                    _dZ.BackgroundColor3 = _x.Theme.BackgroundColor
                    _dZ.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _dZ.BorderSizePixel = 0
                    _dZ.Position = UDim2.new(1, -3, 0.5, 0)
                    _dZ.Size = UDim2.new(
                        0, 35, 0, 15
                    )
                    _ea.CornerRadius = UDim.new(0, 4)
                    _ea.Parent = _dZ
                    _eb.Name = "LabelValue"
                    _eb.Parent = _dZ
                    _eb.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _eb.BackgroundTransparency = 1.000
                    _eb.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _eb.BorderSizePixel = 0
                    _eb.Size = UDim2.new(
                        1, 0, 1, 0
                    )
                    _eb.Font = Enum.Font.GothamMedium
                    _eb.Text = tostring(_dX.Default) .. tostring(_dX.Type)
                    _eb.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _eb.TextSize = 10.000
                    _eb.TextTransparency = 0.250
                    _ec.Color = _x.Theme.StrokeColor
                    _ec.Parent = _dZ
                    _ed.Name = "Label"
                    _ed.Parent = _dY
                    _ed.AnchorPoint = Vector2.new(0, 0.5)
                    _ed.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _ed.BackgroundTransparency = 1.000
                    _ed.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _ed.BorderSizePixel = 0
                    _ed.Position = UDim2.new(0, 5, 0.5, 0)
                    _ed.Size = UDim2.new(
                        1, -40, 0.649999976, 0
                    )
                    _ed.Font = Enum.Font.GothamMedium
                    _ed.Text = _dX.Name
                    _ed.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _ed.TextSize = 14.000
                    _ed.TextTransparency = 0.250
                    _ed.TextXAlignment = Enum.TextXAlignment.Left
                    _ee.Name = "con"
                    _ee.Parent = _dY
                    _ee.AnchorPoint = Vector2.new(1, 0.5)
                    _ee.BackgroundColor3 = _x.Theme.BackgroundColor
                    _ee.BorderColor3 = Color3.fromRGB(
                        0, 0, 0
                    )
                    _ee.BorderSizePixel = 0
                    _ee.Position = UDim2.new(1, -40, 0.5, 0)
                    _ee.Size = UDim2.new(
                        1, -140, 1, -1
                    )
                    _ef.CornerRadius = UDim.new(1, 0)
                    _ef.Parent = _ee
                    _eg.Color = _x.Theme.StrokeColor
                    _eg.Parent = _ee
                    local _el = Instance.new("Frame")
                    _el.Name = "hitArea"
                    _el.Parent = _ee
                    _el.BackgroundTransparency = 1
                    _el.AnchorPoint = Vector2.new(0.5, 0.5)
                    _el.Position = UDim2.new(0.5, 0, 0.5, 0)
                    _el.Size = UDim2.new(
                        1, 0, 0,
                        _B.TouchEnabled and 44 or 20
                    )
                    _el.ZIndex = _ee.ZIndex + 5
                    _eh.Name = "block"
                    _eh.Parent = _ee
                    _eh.BackgroundColor3 = _x.Theme.Hightlight
                    _eh.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _eh.BorderSizePixel = 0
                    _eh.Size = UDim2.new(
                        ((_dX.Default - _dX.Min) / (_dX.Max - _dX.Min)), 0,
                        1, 0
                    )
                    _eh.ZIndex = 15
                    _eh.Active = true
                    _ei.CornerRadius = UDim.new(1, 0)
                    _ei.Parent = _eh
                    _ej.Name = "move"
                    _ej.Parent = _eh
                    _ej.AnchorPoint = Vector2.new(0.5, 0.5)
                    _ej.BackgroundColor3 = _x.Theme.Hightlight
                    _ej.BackgroundTransparency = 1
                    _ej.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _ej.BorderSizePixel = 0
                    _ej.Position = UDim2.new(1, 0, 0.5, 0)
                    _ej.Size = UDim2.new(
                        2, 0, 2, 0
                    )
                    _ej.SizeConstraint = Enum.SizeConstraint.RelativeYY
                    _ek.CornerRadius = UDim.new(1, 0)
                    _ek.Parent = _ej
                    local _em = false;
                    local _es = function()
                        local _en = "2." .. string.rep(
                            "4", (_dX.Round or 0) + 1
                        ) .. tostring(_dX.Type);
                        local _eo = _I:GetTextSize(
                            _en, _eb.TextSize, _eb.Font, Vector2.new(math.huge, math.huge)
                        );
                        local _ep = _I:GetTextSize(
                            _ed.Text, _ed.TextSize, _ed.Font, Vector2.new(math.huge, math.huge)
                        );
                        local _eq = math.max(_eo.X + 10, 35)
                        local _er = _ep.X + 10
                        _dZ.Size = UDim2.new(0, _eq, 0, 15)
                        _ee.Position = UDim2.new(
                            1, -(_eq + 8), 0.5, 0
                        )
                        _ee.Size = UDim2.new(
                            1, -(_er + _eq + 15), 0.200000003,
                            0
                        )
                    end
                    _es()
                    local function _et(_eu)
                        local _ev = math.clamp(
                            (((_eu.Position.X) - _ee.AbsolutePosition.X) / _ee.AbsoluteSize.X),
                            0, 1
                        );
                        local _ew = ((_dX.Max - _dX.Min) * _ev) + _dX.Min;
                        local _ex = _x:Rounding(_ew, _dX.Round);
                        local _ey = (_ex - _dX.Min) / (_dX.Max - _dX.Min);
                        _D:Create(
                            _eh, TweenInfo.new(0.04),
                            {Size = UDim2.new(_ey, 0, 1, 0)}
                        ):Play();
                        _eb.Text = tostring(_ex) .. tostring(_dX.Type)
                        _es()
                        _dX.Callback(_ex, _dX)
                    end;
                    local function _ez(_eA)
                        if _eA.UserInputType == Enum.UserInputType.MouseButton1 or _eA.UserInputType == Enum.UserInputType.Touch then
                            _em = true
                            _et(_eA)
                        end
                    end
                    _ee.InputBegan:Connect(_ez)
                    _el.InputBegan:Connect(_ez)
                    _x:Track(
                        _B.InputEnded:Connect(
                            function(_eB)
                                if _eB.UserInputType == Enum.UserInputType.MouseButton1 or _eB.UserInputType == Enum.UserInputType.Touch then
                                    _em = false
                                end
                            end
                        )
                    )
                    _x:Track(
                        _B.InputChanged:Connect(
                            function(_eC)
                                if _em then
                                    if (_eC.UserInputType == Enum.UserInputType.MouseMovement or _eC.UserInputType == Enum.UserInputType.Touch) then
                                        _et(_eC)
                                    end
                                end
                            end
                        )
                    );
                    return {
                        SetValue = function(_eD, _eE)
                            _dX.Default = _eE;
                            _eh.Size = UDim2.new(
                                ((_dX.Default - _dX.Min) / (_dX.Max - _dX.Min)), 0,
                                1, 0
                            )
                            _eb.Text = tostring(_dX.Default) .. tostring(_dX.Type)
                            _es()
                        end, Fire = _dX.Callback,
                        Visible = function(_eF, _eG)
                            _dY.Visible = _eG;
                        end,
                    };
                end;
                function _db:AddKeybind(_eH)
                    _eH = _eH or {};
                    _eH.Name = _eH.Name or "Keybind";
                    _eH.Default = _eH.Default or nil;
                    _eH.Callback = _eH.Callback or function() end;
                    local _eI = {
                        One = "1", Two = "2", Three = "3", Four = "4",
                        Five = "5", Six = "6", Seven = "7", Eight = "8",
                        Nine = "9", Zero = "0", ["Minus"] = "-",
                        ["Plus"] = "+", BackSlash = "\\", Slash = "/",
                        Period = ".", Semicolon = ";", Colon = ":",
                        LeftControl = "LCtrl", RightControl = "RCtrl", LeftShift = "LShift",
                        RightShift = "RShift",
                    };
                    local _eK = function(_eJ)
                        if _eJ then
                            if typeof(_eJ) == "EnumItem" then
                                return _eI[_eJ.Name] or _eJ.Name;
                            else
                                return _eI[tostring(_eJ)] or string.upper(tostring(_eJ))
                            end;
                        else
                            return "NONE";
                        end;
                    end;
                    local _eL = Instance.new("Frame")
                    local _eM = Instance.new("Frame")
                    local _eN = Instance.new("UICorner")
                    local _eO = Instance.new("TextLabel")
                    local _eP = Instance.new("UIStroke")
                    local _eQ = Instance.new("TextLabel")
                    table.insert(_cQ, {Frame = _eL, Name = _eH.Name})
                    _eL.Name = _x:RandomString()
                    _eL.Parent = _dc
                    _eL.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _eL.BackgroundTransparency = 1.000
                    _eL.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _eL.BorderSizePixel = 0
                    _eL.Size = UDim2.new(
                        1, -5, 0, 25
                    )
                    _eM.Name = "sys"
                    _eM.Parent = _eL
                    _eM.AnchorPoint = Vector2.new(1, 0.5)
                    _eM.BackgroundColor3 = _x.Theme.BackgroundColor
                    _eM.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _eM.BorderSizePixel = 0
                    _eM.Position = UDim2.new(1, -3, 0.5, 0)
                    _eM.Size = UDim2.new(
                        0, 25, 0, 15
                    )
                    _eN.CornerRadius = UDim.new(0, 4)
                    _eN.Parent = _eM
                    _eO.Name = "value"
                    _eO.Parent = _eM
                    _eO.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _eO.BackgroundTransparency = 1.000
                    _eO.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _eO.BorderSizePixel = 0
                    _eO.Size = UDim2.new(
                        1, 0, 1, 0
                    )
                    _eO.Font = Enum.Font.GothamMedium
                    _eO.Text = _eK(_eH.Default)
                    _eO.TextColor3 = _x.Theme.Hightlight;
                    _eO.TextSize = 12.000
                    _eO.TextTransparency = 0.250
                    _eP.Color = _x.Theme.StrokeColor
                    _eP.Parent = _eM
                    _eQ.Name = "Label"
                    _eQ.Parent = _eL
                    _eQ.AnchorPoint = Vector2.new(0, 0.5)
                    _eQ.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _eQ.BackgroundTransparency = 1.000
                    _eQ.BorderColor3 = Color3.fromRGB(
                        0, 0, 0
                    )
                    _eQ.BorderSizePixel = 0
                    _eQ.Position = UDim2.new(0, 5, 0.5, 0)
                    _eQ.Size = UDim2.new(
                        1, -25, 0.649999976, 0
                    )
                    _eQ.Font = Enum.Font.GothamMedium
                    _eQ.Text = _eH.Name
                    _eQ.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _eQ.TextSize = 14.000
                    _eQ.TextTransparency = 0.250
                    _eQ.TextXAlignment = Enum.TextXAlignment.Left
                    local _eS = function()
                        local _eR = _I:GetTextSize(
                            _eO.Text, _eO.TextSize, _eO.Font, Vector2.new(math.huge, math.huge)
                        );
                        _D:Create(
                            _eM, TweenInfo.new(0.1),
                            {Size = UDim2.new(
                                0, _eR.X + 10, 0, 15
                            )}
                        ):Play();
                    end;
                    _eS();
                    local _eT = _x:NewInput(_eL);
                    local _eU = false;
                    _eT.MouseButton1Click:Connect(
                        function()
                            if not _bI.Enabled or not _bI.Parent then
                                return;
                            end;
                            if _eU then
                                return;
                            end;
                            _eU = true;
                            _eO.Text = "...";
                            _eS();
                            local _eV = nil;
                            while not _eV do
                                local _eW = _B.InputBegan:Wait();
                                if _eW.KeyCode ~= Enum.KeyCode.Unknown then
                                    _eV = _eW.KeyCode;
                                end;
                            end;
                            _eH.Default = _eV;
                            _eO.Text = _eK(_eV);
                            _eS();
                            _eU = false;
                            _eH.Callback(_eV, _eH);
                        end
                    )
                    return {
                        SetValue = function(_eX, _eY)
                            _eH.Default = _eY;
                            _eO.Text = _eK(_eY);
                            _eS();
                            _eH.Callback(_eY, _eH);
                        end, Fire = _eH.Callback,
                        Visible = function(_eZ, _fa)
                            _eL.Visible = _fa;
                        end,
                    };
                end;
                function _db:AddInput(_fb)
                    _fb = _fb or {};
                    _fb.Name = _fb.Name or "Input";
                    _fb.Default = _fb.Default or "";
                    _fb.Placeholder = _fb.Placeholder or "Type here...";
                    _fb.ClearTextOnFocus = _fb.ClearTextOnFocus or false;
                    _fb.Callback = _fb.Callback or function() end;
                    _fb.FireOnEnter = _fb.FireOnEnter or false;
                    _fb.FireOnLostFocus = _fb.FireOnLostFocus or false;
                    _fb.Numeric = _fb.Numeric or false;
                    _fb.MaxLength = _fb.MaxLength or 100;
                    local _fc = Instance.new("Frame");
                    local _fd = Instance.new("TextLabel");
                    local _fe = Instance.new("Frame");
                    local _ff = Instance.new("UICorner");
                    local _fg = Instance.new("UIStroke");
                    local _fh = Instance.new("TextBox");
                    local _fi = Instance.new("UICorner");
                    table.insert(_cQ, {Frame = _fc, Name = _fb.Name});
                    _fc.Name = _x:RandomString();
                    _fc.Parent = _dc;
                    _fc.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
                    _fc.BackgroundTransparency = 1.000;
                    _fc.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _fc.BorderSizePixel = 0;
                    _fc.Size = UDim2.new(
                        1, -5, 0, 25
                    );
                    _fd.Name = _x:RandomString();
                    _fd.Parent = _fc;
                    _fd.AnchorPoint = Vector2.new(0, 0.5);
                    _fd.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    );
                    _fd.BackgroundTransparency = 1.000;
                    _fd.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _fd.BorderSizePixel = 0;
                    _fd.Position = UDim2.new(0, 5, 0.5, 0);
                    _fd.Size = UDim2.new(0, 80, 0.649999976, 0);
                    _fd.Font = Enum.Font.GothamMedium;
                    _fd.Text = _fb.Name;
                    _fd.TextColor3 = Color3.fromRGB(255, 255, 255);
                    _fd.TextSize = 14.000;
                    _fd.TextTransparency = 0.250;
                    _fd.TextXAlignment = Enum.TextXAlignment.Left;
                    _fe.Name = _x:RandomString();
                    _fe.Parent = _fc;
                    _fe.AnchorPoint = Vector2.new(1, 0.5);
                    _fe.BackgroundColor3 = _x.Theme.BackgroundColor;
                    _fe.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _fe.BorderSizePixel = 0;
                    _fe.Position = UDim2.new(1, -3, 0.5, 0);
                    _fe.Size = UDim2.new(1, -85, 0, 15);
                    _ff.CornerRadius = UDim.new(0, 4);
                    _ff.Parent = _fe;
                    _fg.Color = _x.Theme.StrokeColor;
                    _fg.Parent = _fe;
                    _fh.Name = _x:RandomString();
                    _fh.Parent = _fe;
                    _fh.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    );
                    _fh.BackgroundTransparency = 1.000;
                    _fh.BorderColor3 = Color3.fromRGB(0, 0, 0);
                    _fh.BorderSizePixel = 0;
                    _fh.Position = UDim2.new(
                        0, 2, 0, 0
                    );
                    _fh.Size = UDim2.new(
                        1, -4, 1, 0
                    );
                    _fh.Font = Enum.Font.GothamMedium;
                    _fh.Text = _fb.Default;
                    _fh.TextColor3 = Color3.fromRGB(255, 255, 255);
                    _fh.TextSize = 12.000;
                    _fh.TextTransparency = 0.250;
                    _fh.TextXAlignment = Enum.TextXAlignment.Left;
                    _fh.PlaceholderText = _fb.Placeholder;
                    _fh.PlaceholderColor3 = Color3.fromRGB(
                        150, 150, 150
                    );
                    _fh.ClearTextOnFocus = _fb.ClearTextOnFocus;
                    _fh.MaxVisibleGraphemes = _fb.MaxLength;
                    if _fb.Numeric then
                        _fh.Text = tostring(_fb.Default);
                        _fh:GetPropertyChangedSignal("Text"):Connect(
                            function()
                                local _fj = _fh.Text
                                local _fk = ""
                                for _fl = 1, #_fj do
                                    local _fm = _fj:sub(_fl, _fl)
                                    if _fm:match("[0-9]") or _fm == "." or (_fm == "-" and _fl == 1) then
                                        _fk = _fk .. _fm
                                    end
                                end
                                if _fk ~= _fj then
                                    _fh.Text = _fk
                                end
                            end
                        )
                    end
                    _fi.CornerRadius = UDim.new(0, 3);
                    _fi.Parent = _fh;
                    local function _fn()
                        if _fb.Numeric then
                            local _fo = tonumber(_fh.Text) or 0
                            _fb.Callback(_fo, _fb)
                        else
                            _fb.Callback(_fh.Text, _fb)
                        end
                    end
                    local _fp = false
                    _fh.Focused:Connect(
                        function()
                            _fp = true
                            _D:Create(
                                _fe, TweenInfo.new(0.2),
                                {BackgroundColor3 = _x.Theme.BackgroundColor2}
                            ):Play()
                            _D:Create(_fg, TweenInfo.new(0.2), {Color = _x.Theme.Hightlight}):Play()
                            _D:Create(_fh, TweenInfo.new(0.2), {TextTransparency = 0.1}):Play()
                        end
                    )
                    _fh.FocusLost:Connect(
                        function(_fq)
                            _fp = false
                            _D:Create(
                                _fe, TweenInfo.new(0.2),
                                {BackgroundColor3 = _x.Theme.BackgroundColor}
                            ):Play()
                            _D:Create(_fg, TweenInfo.new(0.2), {Color = _x.Theme.StrokeColor}):Play(
                            )
                            _D:Create(_fh, TweenInfo.new(0.2), {TextTransparency = 0.250}):Play()
                            if _fb.FireOnLostFocus or (_fq and _fb.FireOnEnter) then
                                _fn()
                            end
                        end
                    )
                    if not _fb.Numeric then
                        _fh:GetPropertyChangedSignal("Text"):Connect(
                            function()
                                if not _fb.FireOnLostFocus and not _fb.FireOnEnter then
                                    _fn()
                                end
                            end
                        )
                    else
                        if not _fb.FireOnLostFocus and not _fb.FireOnEnter then
                            _fh:GetPropertyChangedSignal("Text"):Connect(
                                function()
                                    _fn()
                                end
                            )
                        end
                    end
                    _fh.FocusLost:Connect(
                        function(_fr)
                            if _fr and _fb.FireOnEnter then
                                _fn()
                            end
                        end
                    )
                    return {
                        SetValue = function(_fs, _ft)
                            _fh.Text = tostring(_ft)
                            if not _fb.FireOnLostFocus and not _fb.FireOnEnter then
                                _fn()
                            end
                        end,
                        GetValue = function(_fu)
                            if _fb.Numeric then
                                return tonumber(_fh.Text) or 0
                            else
                                return _fh.Text
                            end
                        end,
                        SetPlaceholder = function(_fv, _fw)
                            _fb.Placeholder = _fw
                            _fh.PlaceholderText = _fw
                        end,
                        Clear = function(_fx)
                            _fh.Text = ""
                        end,
                        Focus = function(_fy)
                            _fh:CaptureFocus()
                        end,
                        SetLabel = function(_fz, _fA)
                            _fb.Name = _fA
                            _fd.Text = _fA
                        end,
                        SetMaxLength = function(_fB, _fC)
                            _fb.MaxLength = _fC
                            _fh.MaxVisibleGraphemes = _fC
                        end,
                        SetNumeric = function(_fD, _fE)
                            _fb.Numeric = _fE
                            if _fE then
                                local _fF = _fh.Text
                                local _fG = ""
                                for _fH = 1, #_fF do
                                    local _fI = _fF:sub(_fH, _fH)
                                    if _fI:match("[0-9]") or _fI == "." or (_fI == "-" and _fH == 1) then
                                        _fG = _fG .. _fI
                                    end
                                end
                                _fh.Text = _fG
                            end
                        end,
                        Disable = function(_fJ)
                            _fh.TextEditable = false
                            _fh.ClearTextOnFocus = false
                            _D:Create(_fh, TweenInfo.new(0.2), {TextTransparency = 0.5}):Play()
                            _D:Create(_fd, TweenInfo.new(0.2), {TextTransparency = 0.5}):Play()
                        end,
                        Enable = function(_fK)
                            _fh.TextEditable = true
                            _fh.ClearTextOnFocus = _fb.ClearTextOnFocus
                            _D:Create(_fh, TweenInfo.new(0.2), {TextTransparency = 0.250}):Play()
                            _D:Create(_fd, TweenInfo.new(0.2), {TextTransparency = 0.250}):Play()
                        end,
                        Visible = function(_fL, _fM)
                            _fc.Visible = _fM
                        end, Fire = _fb.Callback, FireCallback = _fn
                    };
                end;
                function _db:AddDropdown(_fN)
                    _fN = _fN or {};
                    _fN.Name = _fN.Name or "Dropdown";
                    _fN.Values = _fN.Values or {};
                    _fN.Default = _fN.Default or {};
                    _fN.Multi = _fN.Multi or false;
                    _fN.Callback = _fN.Callback or function() end;
                    local _fV = function(_fO)
                        if not _fO then
                            return "NONE"
                        end;
                        if typeof(_fO) == "table" then
                            if #_fO > 0 then
                                local _fP = {};
                                for _fQ, _fR in next, _fO do
                                    table.insert(_fP, tostring(_fR))
                                end;
                                return table.concat(_fP, " , ")
                            else
                                local _fS = {};
                                for _fT, _fU in next, _fO do
                                    if _fU == true then
                                        table.insert(_fS, tostring(_fT))
                                    end
                                end;
                                return table.concat(_fS, " , ")
                            end;
                        else
                            return tostring(_fO);
                        end;
                    end;
                    local _fW = Instance.new("Frame")
                    local _fX = Instance.new("Frame")
                    local _fY = Instance.new("UICorner")
                    local _fZ = Instance.new("TextLabel")
                    local _ga = Instance.new("UIStroke")
                    local _gb = Instance.new("TextLabel")
                    table.insert(_cQ, {Frame = _fW, Name = _fN.Name})
                    _fW.Name = _x:RandomString()
                    _fW.Parent = _dc
                    _fW.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _fW.BackgroundTransparency = 1.000
                    _fW.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fW.BorderSizePixel = 0
                    _fW.Size = UDim2.new(
                        1, -5, 0, 25
                    )
                    _fX.Name = _x:RandomString()
                    _fX.Parent = _fW
                    _fX.AnchorPoint = Vector2.new(1, 0.5)
                    _fX.BackgroundColor3 = _x.Theme.BackgroundColor
                    _fX.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fX.BorderSizePixel = 0
                    _fX.Position = UDim2.new(1, -3, 0.5, 0)
                    _fX.Size = UDim2.new(
                        0, 55, 0, 15
                    )
                    _fY.CornerRadius = UDim.new(0, 4)
                    _fY.Parent = _fX
                    _fZ.Name = _x:RandomString()
                    _fZ.Parent = _fX
                    _fZ.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _fZ.BackgroundTransparency = 1.000
                    _fZ.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _fZ.BorderSizePixel = 0
                    _fZ.Size = UDim2.new(
                        1, 0, 1, 0
                    )
                    _fZ.Font = Enum.Font.GothamMedium
                    _fZ.Text = _fV(_fN.Default)
                    _fZ.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _fZ.TextSize = 12.000
                    _fZ.TextTransparency = 0.250
                    _ga.Color = _x.Theme.StrokeColor
                    _ga.Parent = _fX
                    _gb.Name = _x:RandomString()
                    _gb.Parent = _fW
                    _gb.AnchorPoint = Vector2.new(0, 0.5)
                    _gb.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _gb.BackgroundTransparency = 1.000
                    _gb.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _gb.BorderSizePixel = 0
                    _gb.Position = UDim2.new(0, 5, 0.5, 0)
                    _gb.Size = UDim2.new(
                        1, -25, 0.649999976, 0
                    )
                    _gb.Font = Enum.Font.GothamMedium
                    _gb.Text = _fN.Name
                    _gb.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _gb.TextSize = 14.000
                    _gb.TextTransparency = 0.250
                    _gb.TextXAlignment = Enum.TextXAlignment.Left
                    local _gc = Instance.new("Frame")
                    local _gd = Instance.new("UICorner")
                    local _ge = Instance.new("UIStroke")
                    local _gf = Instance.new("ScrollingFrame")
                    local _gg = Instance.new("UIListLayout")
                    local _gh = Instance.new("ImageLabel")
                    _gc.Name = _x:RandomString()
                    _gc.Parent = _bI
                    _gc.BackgroundColor3 = _x.Theme.WindowBackgroundColor
                    _gc.BackgroundTransparency = 0.050
                    _gc.BorderColor3 = Color3.fromRGB(
                        0, 0, 0
                    )
                    _gc.BorderSizePixel = 0
                    _gc.ClipsDescendants = true
                    _gc.Position = UDim2.new(0.518932879, 0, 0.54108721, 0)
                    _gc.Size = UDim2.new(
                        0, 165, 0, 0
                    )
                    _gc.ZIndex = 100
                    _gc.Visible = false
                    table.insert(_bH.FrameMemory.WindowBackgroundColor, _gc)
                    _gd.CornerRadius = UDim.new(0, 4)
                    _gd.Parent = _gc
                    _ge.Color = _x.Theme.BackgroundColor
                    _ge.Parent = _gc
                    _gf.Name = _x:RandomString()
                    _gf.Parent = _gc
                    _gf.Active = true
                    _gf.AnchorPoint = Vector2.new(0.5, 0.5)
                    _gf.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _gf.BackgroundTransparency = 1.000
                    _gf.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _gf.BorderSizePixel = 0
                    _gf.ClipsDescendants = false
                    _gf.Position = UDim2.new(0.5, 0, 0.5, 0)
                    _gf.Size = UDim2.new(
                        1, -5, 1, -5
                    )
                    _gf.ZIndex = 101
                    _gf.ScrollBarThickness = 0
                    _gg.Parent = _gf
                    _gg.HorizontalAlignment = Enum.HorizontalAlignment.Center
                    _gg.SortOrder = Enum.SortOrder.LayoutOrder
                    _gg.Padding = UDim.new(0, 5)
                    _gg:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(
                        function(...)
                            _gf.CanvasSize = UDim2.fromOffset(
                                0, _gg.AbsoluteContentSize.Y + 2
                            )
                        end
                    )
                    _gh.Name = _x:RandomString()
                    _gh.Parent = _gc
                    _gh.AnchorPoint = Vector2.new(0.5, 0.5)
                    _gh.BackgroundTransparency = 1.000
                    _gh.BorderSizePixel = 0
                    _gh.Position = UDim2.new(0.5, 0, 0.5, 0)
                    _gh.Rotation = 0.000
                    _gh.Size = UDim2.new(
                        1, 47, 1, 47
                    )
                    _gh.ZIndex = 99
                    _gh.Image = "rbxassetid://6015897843"
                    _gh.ImageColor3 = Color3.fromRGB(0, 0, 0)
                    _gh.ImageTransparency = 0.500
                    _gh.ScaleType = Enum.ScaleType.Slice
                    _gh.SliceCenter = Rect.new(
                        49, 49, 450, 450
                    )
                    _gc:GetPropertyChangedSignal("Size"):Connect(
                        function()
                            if _gc.Size.Y.Offset < 5 then
                                _gc.Visible = false
                            else
                                _gc.Visible = true
                            end
                        end
                    );
                    local _gi = {Selected = "rbxassetid://10734923868", Normal = "rbxassetid://10734895856"}
                    local _gk = function()
                        local _gj = _I:GetTextSize(
                            _fZ.Text, _fZ.TextSize, _fZ.Font, Vector2.new(math.huge, math.huge)
                        );
                        _D:Create(
                            _fX, TweenInfo.new(0.1),
                            {Size = UDim2.new(
                                0, _gj.X + 10, 0, 15
                            )}
                        ):Play()
                    end;
                    _gk()
                    _x:Track(
                        _B.InputBegan:Connect(
                            function(_gl)
                                if _gl.UserInputType ~= Enum.UserInputType.MouseButton1 or _gl.UserInputType ~= Enum.UserInputType.Touch then
                                    if not _x:IsMouseOverFrame(_gc) then
                                        _D:Create(
                                            _gc, TweenInfo.new(0.1),
                                            {Size = UDim2.new(
                                                0, 165, 0,
                                                0
                                            )}
                                        ):Play()
                                        _gc:SetAttribute("OPENED", false)
                                    end;
                                end;
                            end
                        )
                    )
                    _x:Track(
                        _C.Stepped:Connect(
                            function()
                                if _gc:GetAttribute("OPENED") then
                                    _D:Create(
                                        _gc, TweenInfo.new(0.1),
                                        {
                                            Position = UDim2.fromOffset(
                                                _fX.AbsolutePosition.X - (_gc.AbsoluteSize.X / 2),
                                                _fX.AbsolutePosition.Y
                                            ),
                                            Size = UDim2.new(
                                                0, 165, 0,
                                                math.clamp(
                                                    _gg.AbsoluteContentSize.Y + 5,
                                                    15, 150
                                                )
                                            )
                                        }
                                    ):Play()
                                else
                                    _gc.Position = UDim2.fromOffset(
                                        _fX.AbsolutePosition.X - (_gc.AbsoluteSize.X / 2),
                                        _fX.AbsolutePosition.Y
                                    )
                                end;
                            end
                        )
                    );
                    local _gt = function(_gm, _gn)
                        local _go = Instance.new("Frame")
                        local _gp = Instance.new("ImageLabel")
                        local _gq = Instance.new("TextLabel")
                        local _gr = Instance.new("UIStroke")
                        local _gs = Instance.new("UICorner")
                        _go.Name = _x:RandomString()
                        _go.Parent = _gf
                        _go.BackgroundColor3 = _x.Theme.BackgroundColor2
                        _go.BorderColor3 = Color3.fromRGB(
                            0, 0, 0
                        )
                        _go.BorderSizePixel = 0
                        _go.Size = UDim2.new(
                            1, 0, 0, 25
                        )
                        _go.ZIndex = 102
                        _gp.Name = _x:RandomString()
                        _gp.Parent = _go
                        _gp.AnchorPoint = Vector2.new(0, 0.5)
                        _gp.BackgroundColor3 = Color3.fromRGB(
                            255, 255, 255
                        )
                        _gp.BackgroundTransparency = 1.000
                        _gp.BorderColor3 = Color3.fromRGB(
                            0, 0, 0
                        )
                        _gp.BorderSizePixel = 0
                        _gp.Position = UDim2.new(0, 2, 0.5, 0)
                        _gp.Size = UDim2.new(
                            0.699999988, 0, 0.699999988, 0
                        )
                        _gp.SizeConstraint = Enum.SizeConstraint.RelativeYY
                        _gp.ZIndex = 102
                        _gp.ImageTransparency = 0.500
                        _gq.Name = _x:RandomString()
                        _gq.Parent = _go
                        _gq.AnchorPoint = Vector2.new(0, 0.5)
                        _gq.BackgroundColor3 = Color3.fromRGB(
                            255, 255, 255
                        )
                        _gq.BackgroundTransparency = 1.000
                        _gq.BorderColor3 = Color3.fromRGB(
                            0, 0, 0
                        )
                        _gq.BorderSizePixel = 0
                        _gq.Position = UDim2.new(0, 25, 0.5, 0)
                        _gq.Size = UDim2.new(
                            1, -25, 0.649999976, 0
                        )
                        _gq.ZIndex = 102
                        _gq.Font = Enum.Font.GothamMedium
                        _gq.Text = tostring(_gm)
                        _gq.TextColor3 = Color3.fromRGB(255, 255, 255)
                        _gq.TextSize = 12.000
                        _gq.TextTransparency = 0.500
                        _gq.TextXAlignment = Enum.TextXAlignment.Left
                        _gr.Transparency = 0.850
                        _gr.Color = _x.Theme.StrokeColor2
                        _gr.Parent = _go
                        _gs.CornerRadius = UDim.new(0, 4)
                        _gs.Parent = _go
                        return _go, _gp
                    end;
                    local _gN = function()
                        for _gu, _gv in next, _gf:GetChildren() do
                            if _gv:IsA("Frame") then
                                _gv:Destroy()
                            end;
                        end;
                        local _gw = (typeof(_fN.Default) == "table" and table.clone(_fN.Default)) or _fN.Default;
                        local _gx;
                        if _fN.Multi then
                            if typeof(_gw) == "table" and #_gw > 0 then
                                local _gy = {};
                                for _gz, _gA in next, _gw do
                                    _gy[_gA] = true;
                                end;
                                table.clear(_gw)
                                _gw = {};
                                _gw = _gy;
                            end;
                        end;
                        _fN.Default = _gw;
                        for _gB, _gC in next, _fN.Values do
                            local _gD = _fN.Default == _gC or (typeof(_gw) == "table" and (_fN.Default[_gC] or table.find(
                                _fN.Default, _gC
                            )));
                            local _gE, _gF = _gt(_gC, _gD);
                            local _gI = function(_gG)
                                local _gH = _D:Create(
                                    _gF, TweenInfo.new(0.4),
                                    {Rotation = (_gG and 180) or -180}
                                );
                                _gH:Play()
                                _gH.Completed:Connect(
                                    function()
                                        _gF.Rotation = 0
                                    end
                                )
                            end;
                            local _gK = function(_gJ)
                                if _gJ then
                                    if _gF.Image ~= _gi.Selected then
                                        _gI(true)
                                    end
                                    _gF.Image = _gi.Selected
                                    _gF.ImageTransparency = 0.1
                                    _gF.ImageColor3 = _x.Theme.Hightlight;
                                else
                                    if _gF.Image ~= _gi.Normal then
                                        _gI(false)
                                    end
                                    _gF.Image = _gi.Normal
                                    _gF.ImageTransparency = 0.5
                                    _gF.ImageColor3 = Color3.fromRGB(
                                        255, 255, 255
                                    );
                                end;
                            end;
                            if _gD then
                                _gx = _gK;
                                _gK(true)
                            else
                                _gK(false)
                            end;
                            _x:NewInput(
                                _gE,
                                function()
                                    if not _bI.Enabled or not _bI.Parent then
                                        return;
                                    end;
                                    if _fN.Multi then
                                        _fN.Default[_gC] = not (_fN.Default[_gC] or table.find(
                                            _fN.Default, _gC
                                        ));
                                        _gK(_fN.Default[_gC])
                                        if #_fN.Default > 0 then
                                            for _gL, _gM in ipairs(_fN.Default) do
                                                table.remove(_fN.Default, _gL)
                                            end
                                        end;
                                        _fZ.Text = _fV(_fN.Default)
                                        _gk()
                                        _fN.Callback(_fN.Default)
                                    else
                                        _fN.Default = _gC;
                                        if _gx then
                                            _gx(false)
                                        end;
                                        _gK(true)
                                        _gx = _gK;
                                        _fZ.Text = _fV(_fN.Default)
                                        _gk()
                                        _fN.Callback(_fN.Default)
                                    end;
                                end
                            );
                        end;
                    end;
                    local _gO = _x:NewInput(_fW);
                    _gc:SetAttribute("OPENED", false)
                    _gO.MouseButton1Click:Connect(
                        function()
                            if not _bI.Enabled or not _bI.Parent then
                                return;
                            end;
                            _gc:SetAttribute("OPENED", true)
                            _D:Create(
                                _gc, TweenInfo.new(0.1),
                                {
                                    Size = UDim2.new(
                                        0, 165, 0,
                                        math.clamp(
                                            _gg.AbsoluteContentSize.Y, 15, 150
                                        )
                                    )
                                }
                            ):Play()
                            _gN()
                        end
                    );
                    return {
                        SetValue = function(_gP, _gQ)
                            _fN.Default = _gQ;
                            _fZ.Text = _fV(_gQ)
                            _gk();
                        end,
                        SetValues = function(_gR, _gS)
                            _fN.Values = _gS
                        end, Fire = _fN.Callback,
                        Visible = function(_gT, _gU)
                            _fW.Visible = _gU;
                        end,
                    };
                end;
                function _db:AddColorPicker(_gV)
                    _gV = _gV or {};
                    _gV.Name = _gV.Name or "Color";
                    _gV.Default = _gV.Default or Color3.fromRGB(
                        255, 255, 255
                    );
                    _gV.Callback = _gV.Callback or function() end;
                    local _gW = _gV.Default;
                    local _gX = Instance.new("Frame")
                    local _gY = Instance.new("TextLabel")
                    local _gZ = Instance.new("Frame")
                    local _ha = Instance.new("UICorner")
                    local _hb = Instance.new("UIStroke")
                    table.insert(_cQ, {Frame = _gX, Name = _gV.Name})
                    _gX.Name = _x:RandomString()
                    _gX.Parent = _dc
                    _gX.BackgroundColor3 = Color3.fromRGB(
                        255, 255, 255
                    )
                    _gX.BackgroundTransparency = 1
                    _gX.BorderSizePixel = 0
                    _gX.Size = UDim2.new(
                        1, -5, 0, 25
                    )
                    _gY.Parent = _gX
                    _gY.AnchorPoint = Vector2.new(0, 0.5)
                    _gY.BackgroundTransparency = 1
                    _gY.BorderSizePixel = 0
                    _gY.Position = UDim2.new(0, 5, 0.5, 0)
                    _gY.Size = UDim2.new(1, -35, 0.65, 0)
                    _gY.Font = Enum.Font.GothamMedium
                    _gY.Text = _gV.Name
                    _gY.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _gY.TextSize = 14
                    _gY.TextTransparency = 0.25
                    _gY.TextXAlignment = Enum.TextXAlignment.Left
                    _gZ.Name = "Swatch"
                    _gZ.Parent = _gX
                    _gZ.AnchorPoint = Vector2.new(1, 0.5)
                    _gZ.BackgroundColor3 = _gW
                    _gZ.BorderSizePixel = 0
                    _gZ.Position = UDim2.new(1, -3, 0.5, 0)
                    _gZ.Size = UDim2.new(
                        0, 28, 0, 15
                    )
                    _ha.CornerRadius = UDim.new(0, 4)
                    _ha.Parent = _gZ
                    _hb.Color = _x.Theme.StrokeColor
                    _hb.Parent = _gZ
                    local _hc = Instance.new("Frame")
                    local _hd = Instance.new("UICorner")
                    local _he = Instance.new("UIStroke")
                    local _hf = Instance.new("Frame")
                    local _hg = Instance.new("UIGradient")
                    local _hh = Instance.new("Frame")
                    local _hi = Instance.new("UIGradient")
                    local _hj = Instance.new("Frame")
                    local _hk = Instance.new("UICorner")
                    local _hl = Instance.new("Frame")
                    local _hm = Instance.new("UIGradient")
                    local _hn = Instance.new("UICorner")
                    local _ho = Instance.new("Frame")
                    local _hp = Instance.new("UICorner")
                    local _hq = Instance.new("Frame")
                    local _hr = Instance.new("UIListLayout")
                    local _hs = Instance.new("Frame")
                    local _ht = Instance.new("UICorner")
                    local _hu = Instance.new("UIStroke")
                    local _hv = Instance.new("TextBox")
                    _hc.Name = _x:RandomString()
                    _hc.Parent = _bI
                    _hc.BackgroundColor3 = _x.Theme.WindowBackgroundColor
                    _hc.BackgroundTransparency = 0.05
                    _hc.BorderSizePixel = 0
                    _hc.Size = UDim2.new(
                        0, 165, 0, 175
                    )
                    _hc.ZIndex = 200
                    _hc.Visible = false
                    _hc.ClipsDescendants = true
                    _hd.CornerRadius = UDim.new(0, 5)
                    _hd.Parent = _hc
                    _he.Color = _x.Theme.BackgroundColor
                    _he.Parent = _hc
                    _hf.Name = "SVField"
                    _hf.Parent = _hc
                    _hf.BackgroundColor3 = Color3.fromHSV(
                        0, 1, 1
                    )
                    _hf.BorderSizePixel = 0
                    _hf.Position = UDim2.new(
                        0, 8, 0, 8
                    )
                    _hf.Size = UDim2.new(
                        1, -16, 0, 100
                    )
                    _hf.ZIndex = 201
                    _hf.ClipsDescendants = true
                    local _hw = Instance.new("UICorner")
                    _hw.CornerRadius = UDim.new(0, 3)
                    _hw.Parent = _hf
                    _hg.Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(
                            0,
                            Color3.new(1, 1, 1)
                        ),
                        ColorSequenceKeypoint.new(
                            1, Color3.new(1, 1, 1)
                        )
                    }
                    _hg.Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(1, 1)
                    }
                    _hg.Rotation = 0
                    _hg.Parent = _hf
                    _hh.BackgroundColor3 = Color3.new(0, 0, 0)
                    _hh.BorderSizePixel = 0
                    _hh.Size = UDim2.fromScale(1, 1)
                    _hh.ZIndex = 202
                    _hh.Parent = _hf
                    local _hx = Instance.new("UICorner")
                    _hx.CornerRadius = UDim.new(0, 3)
                    _hx.Parent = _hh
                    _hi.Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0)
                    }
                    _hi.Rotation = 90
                    _hi.Parent = _hh
                    _hj.BackgroundColor3 = Color3.new(1, 1, 1)
                    _hj.BorderSizePixel = 0
                    _hj.AnchorPoint = Vector2.new(0.5, 0.5)
                    _hj.Size = UDim2.fromOffset(8, 8)
                    _hj.ZIndex = 205
                    _hj.Parent = _hf
                    _hk.CornerRadius = UDim.new(1, 0)
                    _hk.Parent = _hj
                    local _hy = Instance.new("UIStroke")
                    _hy.Color = Color3.new(0, 0, 0)
                    _hy.Thickness = 1.5
                    _hy.Parent = _hj
                    _hl.Parent = _hc
                    _hl.BackgroundColor3 = Color3.new(1, 1, 1)
                    _hl.BorderSizePixel = 0
                    _hl.Position = UDim2.new(
                        0, 8, 0, 116
                    )
                    _hl.Size = UDim2.new(
                        1, -16, 0, 10
                    )
                    _hl.ZIndex = 201
                    _hn.CornerRadius = UDim.new(1, 0)
                    _hn.Parent = _hl
                    _hm.Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(
                            0,
                            Color3.fromHSV(0, 1, 1)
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
                    _hm.Parent = _hl
                    _ho.BackgroundColor3 = Color3.new(1, 1, 1)
                    _ho.BorderSizePixel = 0
                    _ho.AnchorPoint = Vector2.new(0.5, 0.5)
                    _ho.Size = UDim2.fromOffset(6, 14)
                    _ho.Position = UDim2.new(0, 0, 0.5, 0)
                    _ho.ZIndex = 205
                    _ho.Parent = _hl
                    _hp.CornerRadius = UDim.new(0, 2)
                    _hp.Parent = _ho
                    local _hz = Instance.new("UIStroke")
                    _hz.Color = Color3.new(0, 0, 0)
                    _hz.Thickness = 1
                    _hz.Parent = _ho
                    _hs.Parent = _hc
                    _hs.BackgroundColor3 = _x.Theme.BackgroundColor
                    _hs.BorderSizePixel = 0
                    _hs.Position = UDim2.new(
                        0, 8, 0, 134
                    )
                    _hs.Size = UDim2.new(
                        1, -16, 0, 16
                    )
                    _hs.ZIndex = 201
                    _ht.CornerRadius = UDim.new(0, 4)
                    _ht.Parent = _hs
                    _hu.Color = _x.Theme.StrokeColor
                    _hu.Parent = _hs
                    _hv.Parent = _hs
                    _hv.BackgroundTransparency = 1
                    _hv.BorderSizePixel = 0
                    _hv.Position = UDim2.new(
                        0, 5, 0, 0
                    )
                    _hv.Size = UDim2.new(
                        1, -10, 1, 0
                    )
                    _hv.Font = Enum.Font.GothamMedium
                    _hv.Text = _gW:ToHex():upper()
                    _hv.TextColor3 = Color3.new(1, 1, 1)
                    _hv.TextTransparency = 0.2
                    _hv.TextSize = 11
                    _hv.TextXAlignment = Enum.TextXAlignment.Left
                    _hv.ZIndex = 202
                    _hv.ClearTextOnFocus = false
                    _hv.MaxVisibleGraphemes = 6
                    local _hA = Instance.new("Frame")
                    _hA.Parent = _hc
                    _hA.BackgroundTransparency = 1
                    _hA.BorderSizePixel = 0
                    _hA.Position = UDim2.new(
                        0, 8, 0, 156
                    )
                    _hA.Size = UDim2.new(
                        1, -16, 0, 13
                    )
                    _hA.ZIndex = 201
                    local _hB = Instance.new("Frame")
                    _hB.Parent = _hA
                    _hB.BackgroundColor3 = _gW
                    _hB.BorderSizePixel = 0
                    _hB.AnchorPoint = Vector2.new(1, 0.5)
                    _hB.Position = UDim2.new(1, 0, 0.5, 0)
                    _hB.Size = UDim2.fromOffset(28, 13)
                    _hB.ZIndex = 202
                    local _hC = Instance.new("UICorner")
                    _hC.CornerRadius = UDim.new(0, 3)
                    _hC.Parent = _hB
                    local _hD = Instance.new("TextLabel")
                    _hD.Parent = _hA
                    _hD.BackgroundTransparency = 1
                    _hD.BorderSizePixel = 0
                    _hD.AnchorPoint = Vector2.new(0, 0.5)
                    _hD.Position = UDim2.new(0, 0, 0.5, 0)
                    _hD.Size = UDim2.new(
                        1, -36, 1, 0
                    )
                    _hD.Font = Enum.Font.GothamMedium
                    _hD.TextColor3 = Color3.new(1, 1, 1)
                    _hD.TextTransparency = 0.4
                    _hD.TextSize = 10
                    _hD.TextXAlignment = Enum.TextXAlignment.Left
                    _hD.ZIndex = 202
                    local function _hE(_hF)
                        return math.round(_hF.R * 255) .. ", " .. math.round(
                            _hF.G * 255
                        ) .. ", " .. math.round(_hF.B * 255)
                    end
                    local _hG, _hH, _hI = Color3.toHSV(_gW)
                    local function _hJ(_hK, _hL, _hM)
                        _hG, _hH, _hI = _hK, _hL, _hM
                        _gW = Color3.fromHSV(_hK, _hL, _hM)
                        _gZ.BackgroundColor3 = _gW
                        _hB.BackgroundColor3 = _gW
                        _hf.BackgroundColor3 = Color3.fromHSV(_hK, 1, 1)
                        _hv.Text = _gW:ToHex():upper()
                        _hD.Text = _hE(_gW)
                        _hj.Position = UDim2.new(
                            _hL, 0, 1 - _hM, 0
                        )
                        _ho.Position = UDim2.new(_hK, 0, 0.5, 0)
                        _gV.Callback(_gW, _gV)
                    end
                    _hJ(_hG, _hH, _hI)
                    local _hN = false
                    local _hO = false
                    _x:Track(
                        _hf.InputBegan:Connect(
                            function(_hP)
                                if _hP.UserInputType == Enum.UserInputType.MouseButton1 or _hP.UserInputType == Enum.UserInputType.Touch then
                                    _hN = true
                                    local _hQ = _hP.Position - _hf.AbsolutePosition
                                    local _hR = math.clamp(
                                        _hQ.X / _hf.AbsoluteSize.X, 0, 1
                                    )
                                    local _hS = math.clamp(
                                        1 - (_hQ.Y / _hf.AbsoluteSize.Y),
                                        0, 1
                                    )
                                    _hJ(_hG, _hR, _hS)
                                end
                            end
                        )
                    )
                    _x:Track(
                        _hl.InputBegan:Connect(
                            function(_hT)
                                if _hT.UserInputType == Enum.UserInputType.MouseButton1 or _hT.UserInputType == Enum.UserInputType.Touch then
                                    _hO = true
                                    local _hU = _hT.Position - _hl.AbsolutePosition
                                    local _hV = math.clamp(
                                        _hU.X / _hl.AbsoluteSize.X, 0, 1
                                    )
                                    _hJ(_hV, _hH, _hI)
                                end
                            end
                        )
                    )
                    _x:Track(
                        _B.InputEnded:Connect(
                            function(_hW)
                                if _hW.UserInputType == Enum.UserInputType.MouseButton1 or _hW.UserInputType == Enum.UserInputType.Touch then
                                    _hN = false
                                    _hO = false
                                end
                            end
                        )
                    )
                    _x:Track(
                        _B.InputChanged:Connect(
                            function(_hX)
                                if _hX.UserInputType == Enum.UserInputType.MouseMovement or _hX.UserInputType == Enum.UserInputType.Touch then
                                    if _hN then
                                        local _hY = _hX.Position - _hf.AbsolutePosition
                                        local _hZ = math.clamp(
                                            _hY.X / _hf.AbsoluteSize.X, 0,
                                            1
                                        )
                                        local _ia = math.clamp(
                                            1 - (_hY.Y / _hf.AbsoluteSize.Y),
                                            0, 1
                                        )
                                        _hJ(_hG, _hZ, _ia)
                                    elseif _hO then
                                        local _ib = _hX.Position - _hl.AbsolutePosition
                                        local _ic = math.clamp(
                                            _ib.X / _hl.AbsoluteSize.X, 0,
                                            1
                                        )
                                        _hJ(_ic, _hH, _hI)
                                    end
                                end
                            end
                        )
                    )
                    _hv.FocusLost:Connect(
                        function()
                            local _id = _hv.Text:gsub("#", "")
                            if #_id == 6 then
                                local _ie, _if = pcall(
                                    function()
                                        return Color3.fromHex(_id)
                                    end
                                )
                                if _ie then
                                    local _ig, _ih, _ii = Color3.toHSV(_if)
                                    _hJ(_ig, _ih, _ii)
                                end
                            end
                            _hv.Text = _gW:ToHex():upper()
                        end
                    )
                    local _ij = false
                    local function _ik()
                        _hc.Position = UDim2.fromOffset(
                            _gZ.AbsolutePosition.X + _gZ.AbsoluteSize.X - _hc.AbsoluteSize.X,
                            _gZ.AbsolutePosition.Y + _gZ.AbsoluteSize.Y + 4
                        )
                    end
                    _x:NewInput(
                        _gZ,
                        function()
                            if not _bI.Enabled or not _bI.Parent then
                                return
                            end
                            _ij = not _ij
                            if _ij then
                                _ik()
                                _hc.Visible = true
                            else
                                _hc.Visible = false
                            end
                        end
                    )
                    _B.InputBegan:Connect(
                        function(_il)
                            if _il.UserInputType == Enum.UserInputType.MouseButton1 or _il.UserInputType == Enum.UserInputType.Touch then
                                if _ij and not _x:IsMouseOverFrame(_hc) and not _x:IsMouseOverFrame(
                                    _gZ
                                ) then
                                    _ij = false
                                    _hc.Visible = false
                                end
                            end
                        end
                    )
                    return {
                        SetValue = function(_im, _in)
                            local _io, _ip, _iq = Color3.toHSV(_in)
                            _hJ(_io, _ip, _iq)
                        end,
                        GetValue = function(_ir)
                            return _gW
                        end, Fire = _gV.Callback,
                        Visible = function(_is, _it)
                            _gX.Visible = _it
                        end,
                    }
                end;
                return _db;
            end;
            function _cC:Rename(_iu)
                _cG.Text = _iu;
            end;
            function _cC:Icon(_iv)
                _cF.Image = _x:GetIcon(_iv);
            end;
            return _cC;
        end;
        local _iw;
        local _iy = function(_ix)
            if _iw then
                _iw.Visible = (_ix and true) or false;
            end;
            if not _ix then
                _D:Create(
                    _bJ, TweenInfo.new(0.7, Enum.EasingStyle.Back, Enum.EasingDirection.In),
                    {Size = UDim2.fromOffset(210, 44)}
                ):Play()
                _D:Create(
                    _bZ, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        -1, 0, 0, 45
                    )}
                ):Play()
                _D:Create(
                    _ca, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        0, 0, 1, 55
                    )}
                ):Play()
                _D:Create(
                    _ck, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        1, 170, 0, 45
                    )}
                ):Play()
                _D:Create(
                    _bS, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Size = UDim2.new(0, 0, 0, 22)}
                ):Play()
                _D:Create(
                    _bU, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Transparency = 1}
                ):Play()
            else
                _D:Create(
                    _bU, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Transparency = 0}
                ):Play()
                _D:Create(
                    _bS,
                    TweenInfo.new(
                        1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut
                    ), {Size = UDim2.new(0, 140, 0, 22)}
                ):Play()
                _D:Create(
                    _ca, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        0, 0, 1, 0
                    )}
                ):Play()
                _D:Create(
                    _bZ, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(
                        0, 0, 0, 45
                    )}
                ):Play()
                _D:Create(
                    _ck, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {Position = UDim2.new(0, 170, 0, 45)}
                ):Play()
                _D:Create(
                    _bJ, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                    {Size = _bH.Config.Scale}
                ):Play()
            end;
        end;
        _bX.MouseButton1Click:Connect(
            function()
                _bH.Toggle = not _bH.Toggle;
                _iy(_bH.Toggle)
            end
        )
        _G.NZ_RESET = function(_iz)
            _D:Create(
                _bJ, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                {Position = UDim2.fromOffset(115, 155)}
            ):Play()
        end;
        _x:Track(
            _B.InputBegan:Connect(
                function(_iA, _iB)
                    if not _iB then
                        if _iA.KeyCode == _bH.Config.Keybind then
                            _bH.Toggle = not _bH.Toggle;
                            _iy(_bH.Toggle)
                        end;
                    end
                end
            )
        )
        if _bG.Resizable then
            local _iC = Instance.new("TextButton")
            local _iD = false;
            _iC.Name = _x:RandomString();
            _iC.Parent = _bJ
            _iC.AnchorPoint = Vector2.new(0.5, 0.5)
            _iC.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _iC.BackgroundTransparency = 1.000
            _iC.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _iC.BorderSizePixel = 0
            _iC.Position = UDim2.new(1, 0, 1, 0)
            _iC.Rotation = 0.010
            _iC.Size = UDim2.new(0.075000003, 0, 0.075000003, 0)
            _iC.SizeConstraint = Enum.SizeConstraint.RelativeYY
            _iC.ZIndex = 100
            _iC.Font = Enum.Font.SourceSans
            _iC.Text = ""
            _iC.TextColor3 = Color3.fromRGB(0, 0, 0)
            _iC.TextSize = 14.000
            _iC.Active = true
            _iw = _iC;
            local _iE = Instance.new("ImageLabel", _iC)
            _iE.BackgroundTransparency = 1
            _iE.Size = UDim2.fromOffset(10, 10)
            _iE.ZIndex = _iC.ZIndex + 1
            _iE.Image = _x:GetIcon("minimize-2")
            _iE.Position = UDim2.fromScale(0.5, 0.5)
            _iE.AnchorPoint = Vector2.new(0.5, 0.5)
            _iC.InputBegan:Connect(
                function(_iF)
                    if _iF.UserInputType == Enum.UserInputType.MouseButton1 or _iF.UserInputType == Enum.UserInputType.Touch then
                        _iD = true
                        if _B.TouchEnabled then
                            _iC.Size = UDim2.new(
                                0.15000003, 85, 0.15000003, 85
                            )
                        end
                    end
                end
            )
            _iC.InputEnded:Connect(
                function(_iG)
                    if _iG.UserInputType == Enum.UserInputType.MouseButton1 or _iG.UserInputType == Enum.UserInputType.Touch then
                        _iD = false
                        _iC.Size = UDim2.new(0.075000003, 0, 0.075000003, 0)
                    end
                end
            )
            _x:Track(
                _B.InputChanged:Connect(
                    function(_iH)
                        if _iD and (_iH.UserInputType == Enum.UserInputType.MouseMovement or _iH.UserInputType == Enum.UserInputType.Touch) and _bH.Toggle then
                            local _iI = _iH.Position;
                            local _iJ = (_iI.X - _bJ.AbsolutePosition.X)
                            local _iK = (_iI.Y - _bJ.AbsolutePosition.Y)
                            if _iJ < 390 then
                                _iJ = 390
                            end
                            if _iK < 240 then
                                _iK = 240
                            end
                            local _iL = UDim2.new(0, _iJ, 0, _iK)
                            local _iM = UDim2.fromOffset(
                                -(_bJ.AbsoluteSize.X - _iJ) / 2,
                                -(_bJ.AbsoluteSize.Y - _iK) / 2
                            );
                            _D:Create(_bJ, TweenInfo.new(0.05), {Size = _iL,}):Play();
                            _bH.Config.Scale = _iL
                        end;
                    end
                )
            );
        end;
        local _iN = nil
        local _iO = 0.2
        local _iP = nil
        local _iQ = nil
        local function _iR(_iS)
            local _iT = _iS.Position - _iP
            local _iU = UDim2.new(
                _iQ.X.Scale, math.max(_iQ.X.Offset + _iT.X, -10), _iQ.Y.Scale,
                _iQ.Y.Offset + _iT.Y
            )
            game:GetService("TweenService"):Create(_bJ, TweenInfo.new(_iO), {Position = _iU}):Play()
        end
        _bM.InputBegan:Connect(
            function(_iV)
                if (_iV.UserInputType == Enum.UserInputType.MouseButton1 or _iV.UserInputType == Enum.UserInputType.Touch) then
                    _iN = true
                    _iP = _iV.Position
                    _iQ = _bJ.Position
                    _iV.Changed:Connect(
                        function()
                            if _iV.UserInputState == Enum.UserInputState.End then
                                _iN = false
                            end
                        end
                    )
                end
            end
        )
        _x:Track(
            _B.InputChanged:Connect(
                function(_iW)
                    if _iW.UserInputType == Enum.UserInputType.MouseMovement or _iW.UserInputType == Enum.UserInputType.Touch then
                        if _iN then
                            _iR(_iW)
                        end
                    end
                end
            )
        )
        return _bH;
    end;
    function _x:CreateNotifier()
        local _iX = Instance.new("ScreenGui")
        local _iY = Instance.new("Frame")
        local _iZ = Instance.new("UIListLayout")
        _iX.Name = _x:RandomString()
        _iX.Parent = _F;
        _iX.ResetOnSpawn = false
        _iX.IgnoreGuiInset = true
        _iX.ZIndexBehavior = Enum.ZIndexBehavior.Global;
        table.insert(_x.Guis, _iX);
        _x.ProtectGui(_iX)
        _iY.Name = _x:RandomString()
        _iY.Parent = _iX
        _iY.AnchorPoint = Vector2.new(1, 1)
        _iY.BackgroundColor3 = _x.Theme.WindowBackgroundColor
        _iY.BackgroundTransparency = 1.000
        _iY.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _iY.BorderSizePixel = 0
        _iY.Position = UDim2.new(1, -5, 1, -5)
        _iY.Size = UDim2.new(0, 220, 0, 65)
        _iY.ZIndex = 100
        _iZ.Parent = _iY
        _iZ.HorizontalAlignment = Enum.HorizontalAlignment.Right
        _iZ.SortOrder = Enum.SortOrder.LayoutOrder
        _iZ.VerticalAlignment = Enum.VerticalAlignment.Bottom
        _iZ.Padding = UDim.new(0, 5)
        return {
            new = function(_ja, _jb, _jc)
                local _jd = Instance.new("Frame")
                local _je = Instance.new("UICorner")
                local _jf = Instance.new("UIStroke")
                local _jg = Instance.new("TextLabel")
                local _jh = Instance.new("TextLabel")
                _jd.Name = _x:RandomString()
                _jd.Parent = _iY
                _jd.BackgroundColor3 = _x.Theme.WindowBackgroundColor
                _jd.BackgroundTransparency = 0.100
                _jd.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _jd.BorderSizePixel = 0
                _jd.Size = UDim2.new(0, 0, 0, 0)
                _jd.ClipsDescendants = true
                _je.CornerRadius = UDim.new(0, 4)
                _je.Parent = _jd
                _jf.Color = _x.Theme.BackgroundColor
                _jf.Parent = _jd
                _jg.Name = _x:RandomString()
                _jg.Parent = _jd
                _jg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _jg.BackgroundTransparency = 1.000
                _jg.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _jg.BorderSizePixel = 0
                _jg.Position = UDim2.new(
                    0, 5, 0, 2
                )
                _jg.Size = UDim2.new(1, -10, 0, 20)
                _jg.Font = Enum.Font.GothamBold
                _jg.Text = _ja
                _jg.TextColor3 = Color3.fromRGB(255, 255, 255)
                _jg.TextSize = 14.000
                _jg.TextTransparency = 0.100
                _jg.TextXAlignment = Enum.TextXAlignment.Left
                _jh.Name = _x:RandomString()
                _jh.Parent = _jd
                _jh.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _jh.BackgroundTransparency = 1.000
                _jh.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _jh.BorderSizePixel = 0
                _jh.Position = UDim2.new(0, 5, 0, 22)
                _jh.Size = UDim2.new(1, -10, 1, -25)
                _jh.Font = Enum.Font.GothamMedium
                _jh.Text = _jb
                _jh.TextColor3 = Color3.fromRGB(255, 255, 255)
                _jh.TextSize = 11.000
                _jh.TextTransparency = 0.500
                _jh.TextXAlignment = Enum.TextXAlignment.Left
                _jh.TextYAlignment = Enum.TextYAlignment.Top
                local _ji = _I:GetTextSize(
                    _jg.Text, _jg.TextSize, _jg.Font, Vector2.new(math.huge, math.huge)
                );
                local _jj = _I:GetTextSize(
                    _jh.Text, _jh.TextSize, _jh.Font, Vector2.new(math.huge, math.huge)
                );
                _jd.Size = UDim2.new(
                    0,
                    math.clamp(_jj.X + 25, _ji.X + 10, 10000),
                    0, 0
                )
                _D:Create(
                    _jd, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                    {
                        Size = UDim2.new(
                            0,
                            math.clamp(_jj.X + 25, _ji.X + 10, 10000),
                            0, _jj.Y + 25
                        )
                    }
                ):Play()
                task.delay(
                    ((_jc or 5) - 0.3),
                    function()
                        _D:Create(
                            _jd, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In),
                            {Size = UDim2.new(
                                0, 0, 0, _jj.Y + 25
                            )}
                        ):Play()
                        task.wait(.3)
                        _jd:Destroy()
                    end
                )
            end,
        }
    end;
    function _x:Unload()
        for _jk, _jl in next, _x.Cleanups do
            pcall(_jl);
        end;
        table.clear(_x.Cleanups);
        for _jm, _jn in next, _x.Connections do
            pcall(
                function()
                    _jn:Disconnect();
                end
            )
        end;
        table.clear(_x.Connections);
        for _jo, _jp in next, _x.Guis do
            pcall(
                function()
                    _jp:Destroy();
                end
            )
        end;
        table.clear(_x.Guis);
    end;
end
local _jq = _x:CreateNotifier()
if not _w then
    _v.Close()
    _jq.new("Eryndor", "Your executor was not supported.", 10)
    return
end
local _jr = {
    CurrentCamera = nil, ServerStatsItem = nil, SwordAPI = nil, swordInstancesInstance = nil,
    swordInstances = nil, SwordController = nil, Replion = nil, Runtime = nil,
}
local _js = {ParryFunction = nil, ParryRemote = nil, ParryIndex = 0.500,}
local function _jt()
    local _ju = {ParryFunction = nil, ParryRemote = nil,}
    for _jv, _jw in pairs(getgc(true)) do
        if type(_jw) == "function" and islclosure(_jw) then
            local _jx = debug.getupvalues(_jw)
            if #_jx == 9 and (typeof(_jx[1]) == "Instance" and typeof(
                _jx[5]
            ) == "table" and typeof(_jx[8]) == "string") then
                _ju.ParryFunction = _jw
            end
        elseif type(_jw) == "table" then
            local _jy, _jz = rawget(_jw, 2), rawget(_jw, 3)
            if not _ju.ParryRemote and type(_jy) == "function" and type(_jz) == "string" and type(
                rawget(_jw, 0)
            ) == "table" then
                if string.len(_jz) >= 36 and string.sub(
                    _jz, 9, 9
                ) == "-" then
                    local _jA = _y.Packages
                    local _jB = "RE/" .. _jy(string.gsub(_jz, "-", ""), _jz)
                    local _jC = _jA._Index["sleitnick_net@0.1.0"].net:FindFirstChild(_jB)
                    _ju.ParryRemote = _jC
                end
            end
        end
        if _ju.ParryFunction and _ju.ParryRemote then
            break
        end
    end
    return _ju
end
_jq.new("Eryndor", "Attempting to fetch game data", 5)
local _jD = _jt()
_js.ParryFunction = _jD.ParryFunction
_js.ParryRemote = _jD.ParryRemote
if _js.ParryFunction and _js.ParryRemote then
    _jq.new("Eryndor", "Successfully fetched game data.", 5)
else
    _jq.new("Eryndor", "Failed to fetch game data, please check developer console.", 5)
end
print(string.format("[Eryndor]:[DEBUG]\010ParryFunction: %s\010ParryRemote: %s", tostring(_js.ParryFunction), tostring(_js.ParryRemote)))
_jq.new("Eryndor", "Attempting to load main script.", 5)
_jr.CurrentCamera = _H.CurrentCamera
_jr.ServerStatsItem = _A.Network.ServerStatsItem
_jr.SwordAPI = _y.Shared.SwordAPI
_jr.swordInstancesInstance = _y.Shared.ReplicatedInstances.Swords
_jr.DebugFlags = require(_y.Shared.DebugFlags)
_jr.ThreadSafeTargetingHelper = require(_y.Shared.ThreadSafeTargetingHelper)
do
    local _jE = (getthreadidentity and getthreadidentity()) or 2
    if setthreadidentity then
        setthreadidentity(2)
    end
    _jr.swordInstances = require(_jr.swordInstancesInstance)
    if setthreadidentity then
        setthreadidentity(_jE)
    end
end
_jr.SwordController = nil
_jr.Runtime = _H:WaitForChild("Runtime")
do
    for _jF, _jG in pairs(getconnections(_y.Remotes.FireSwordInfo.OnClientEvent)) do
        if _jG.Function and islclosure(_jG.Function) then
            local _jH = debug.getupvalues(_jG.Function)
            if #_jH == 1 and type(_jH[1]) == "table" then
                _jr.SwordController = _jH[1]
                break
            end
        end
    end
end
local _jI = {
    Player = {LocalPlayer = _z.LocalPlayer, Character = nil, Humanoid = nil,}, Connections = {},
    Balls = _H:WaitForChild("Balls"), Parry = {},
    Global = {
        LastInput = nil, AutoParryParried = false, Parries = 0,
        SuccessParries = 0, TornadoTime = 0, LerpRadians = 0,
        lastParryTime = 0, AutoParryCurrentAccuracy = 0,
        AutoSpamParryCurrentAccuracy = 0,
    },
    Config = {
        AutoParry = {Enabled = false, AntiCurveEnabled = true, AnimationFix = false},
        LobbyAutoParry = {Enabled = false, AntiCurveEnabled = true, AnimationFix = false},
        AutoSpamParry = {
            Enabled = false, Keybind = nil, DetectionMode = "Speed", AnimationFix = false,
            Spamming = false, Threshold = 3
        }, ManualSpamParry = {Spamming = false, UI = false, Keybind = nil, AnimationFix = false},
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
                SlashesofFury = {Enabled = false, Flag = false, Count = 0}
            }, SpeedDivisorMultiplier = 1.1, AutoParryAccuracy = 80,
            AutoParryAutoAccuracy = false, ParryMethod = "Blatant",
            SlashesofFuryDetectionMaxParryCount = 36,
            SlashesofFuryDetectionParryDelay = 0.05, SpammingRPS = 180,
            ParryCurveDirection = "Camera", FastBallProtection = false,
            LobbyAutoParryAccuracy = 80, LobbySpeedDivisorMultiplier = 1.1,
            VisualiserParries = 0, SafeMode = true
        }
    }
}
local _jJ = false
local _jK = {
    VisualisersEnabled = false, VisualiserService = {}, HitEffectEnabled = false,
    HitEffectService = {BallEffects = {}}, VisualParts = {}
}
function _jK.VisualiserService:ClearAll()
    for _jL, _jM in pairs(_jK.VisualParts) do
        if _jM and _jM.Parent then
            _jM:Destroy()
        end
    end
    _jK.VisualParts = {}
end
local _jN = {
    Enabled = false, SpeedBypassEnabled = true, Angle = 72, Height = 15,
    Depth = -8, SquareRadius = 10, UI = false
}
local _jO = {}
local _jP = {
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
local _jQ = {NoRenderEnabled = false, HideServerRendering = false}
local _jR = {
    Window = _x.new(
        {
            Name = "Eryndor", SubTitle = "Blade Ball", Keybind = Enum.KeyCode.LeftControl,
            Scale = UDim2.new(0, 611, 0, 396),
            Resizable = true, Shadow = false, Acrylic = false, ShowProfile = false
        }
    ), AutoParryToggle = nil, ManualSpamParryToggle = nil, SpamLoopRPSLabel = nil,
    SpamAccumulatorLabel = nil, TriggerBotToggle = nil,
    BallStats = {
        ScreenGui = nil, Handler = nil, SpeedValue = nil, PeakSpeedValue = nil,
        PeakSpeed = 0,
    }, TriggerBotUI = {ScreenGui = nil, Handler = nil, ToggleButton = nil,},
    ImmortalityToggle = nil, SpamUI = {ScreenGui = nil, Handler = nil, SpamButton = nil,},
    ImmortalityUI = {ScreenGui = nil, Handler = nil, ToggleButton = nil,},
    StatsUI = {
        ScreenGui = nil, Handler = nil, States = {FPS = nil, PING = nil, CPU = nil, MEMORY = nil}
    }
}
local _jS = {
    Spamming = {Speed = 0, LastRepeat = 0, RepeatedAmount = 0,}
}
local _jT = {}
local _jU = {}
local _jV = {}
local _jW = {}
local _jX = {Rate = 180, FEMode = false, Cache = {}}
local _jY = nil
local _jZ = nil
local _ka = nil
local function _kb()
    return _jI.Player.LocalPlayer.Character
end
local function _kc()
    local _kd = _kb()
    return _kd and _kd:FindFirstChildOfClass("Humanoid")
end
local function _ke(_kf, _kg)
    local _kh = _kg or _kf:GetAttribute("StopFadeTime")
    _kf:Stop(_kh)
end
local function _ki(_kj)
    local _kk = _kj:GetAttribute("PlayFadeTime")
    local _kl = _kj:GetAttribute("PlayWeight")
    local _km = _kj:GetAttribute("PlaySpeed")
    _kj:Play(_kk, _kl, _km)
end
local function _kn(_ko)
    local _kp = _kb()
    if not _kp then
        return nil
    end
    if not _ko then
        return _jr.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
    end
    if _jX.Cache[_ko] then
        return _jX.Cache[_ko]
    end
    local _kq, _kr = pcall(
        function()
            return _y.Shared.ReplicatedInstances.Swords.GetSword:Invoke(_ko)
        end
    )
    if not _kq or not _kr or type(_kr) ~= "table" then
        _jX.Cache[_ko] = _jr.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
        return _jX.Cache[_ko]
    end
    if not _kr.AnimationType or type(_kr.AnimationType) ~= "string" then
        _jX.Cache[_ko] = _jr.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
        return _jX.Cache[_ko]
    end
    local _ks = _jr.SwordAPI.Collection
    for _kt, _ku in pairs(_ks:GetChildren()) do
        if _ku.Name == _kr.AnimationType then
            local _kv = _ku:FindFirstChild("GrabParry") or _ku:FindFirstChild("Grab")
            if _kv then
                _jX.Cache[_ko] = _kv
                return _kv
            end
        end
    end
    _jX.Cache[_ko] = _jr.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
    return _jX.Cache[_ko]
end
local _kw = 0
local _kx = false
local function _ky()
    local _kz = true
    local _kA = _jI.Player.LocalPlayer
    local _kB = _kb()
    if not _kB then
        _kz = false
    end
    if _kB:GetAttribute("Stunned") then
        _kz = false
    end
    local _kC = _kA:GetAttribute("LobbyTraining") and (_kB.Parent == workspace.Dead and true or false)
    if _kB.Parent ~= _H.Alive and not (_jr.DebugFlags.LobbyParry or (_kA:GetAttribute("LobbyParry") or _kC)) then
        _kz = false
    end
    if _kB:GetAttribute("DoNotParry") or _kB:GetAttribute("ChargingAdrenaline") and _kA.Upgrades["Qi-Charge"].Value < 2 then
        _kz = false
    end
    if _kA:GetAttribute("LobbyParry") and _kA:GetAttribute("InLobbyParryCooldown") then
        _kz = false
    end
    local _kD = _jI.Config.ParrySettings.SafeMode
    local _kE = (_kz and _kD) or not _kD
    if not _kE then
        return
    end
    local _kF = _kc()
    if not _kF then
        return
    end
    local _kG = nil
    if _jP.Enabled and _jP.Targets.SwordAnimation.Enabled and _jP.Targets.SwordAnimation.AnimationName ~= "" then
        _kG = _jP.Targets.SwordAnimation.AnimationName
    else
        local _kH = _kb()
        if not _kH then
            return
        end
        _kG = _kH:GetAttribute("CurrentlyEquippedSword")
    end
    local _kI = _kn(_kG)
    if not _kI then
        _kI = _jr.SwordAPI.Collection.Default:FindFirstChild("GrabParry")
        if not _kI then
            return
        end
    end
    for _kJ, _kK in pairs(_kF.Animator:GetPlayingAnimationTracks()) do
        if _kK.Name == "GrabParry" or _kK.Name == "Grab" then
            if not _jI.Config.Animation.AnimationSpammingMode and not _jX.FEMode then
                _kK.TimePosition = 0
            end
            _ke(_kK)
        elseif _kK.Name == "SuccessParry" or _kK.Name == "Success" then
            if _jI.Config.Animation.AnimationSpammingMode and not _jX.FEMode then
                _kK.TimePosition = 0
            end
            _ke(_kK)
        end
    end
    _jI.Config.Animation.GrabParry = _kF.Animator:LoadAnimation(_kI)
    _ki(_jI.Config.Animation.GrabParry)
end
local _kL = 0
local function _kM()
    if os.clock() - _kL >= (1 / _jX.Rate) then
        _kL = os.clock()
        if ((os.clock() - _kw) >= 0.1) or _kx or _jI.Config.Animation.AnimationSpammingMode then
            _kw = os.clock()
            _kx = false
            _ky()
        end
    end
end
_x:Track(
    _B.InputBegan:Connect(
        function(_kN, _kO)
            _jI.Global.LastInput = _kN.UserInputType
        end
    )
)
do
    _jP.System.functions.setSword = function()
        pcall(
            function()
                debug.setupvalue(_jP.System.OriginalEquipSwordTo, 3, false)
            end
        )
        if _jP.Targets.SwordModel.Enabled and _jP.Targets.SwordModel.ModelName ~= "" then
            _jr.swordInstances:EquipSwordTo(_kb(), _jP.Targets.SwordModel.ModelName)
        end
        if _jP.Targets.SwordAnimation.Enabled and _jP.Targets.SwordAnimation.AnimationName ~= "" and _jr.SwordController then
            _jr.SwordController:SetSword(_jP.Targets.SwordAnimation.AnimationName)
        end
    end
    _jP.System.functions.getSlashName = function(_kP)
        local _kQ = _jr.swordInstances:GetSword(_kP)
        return (_kQ and _kQ.SlashName) or "SlashEffect"
    end
    _jP.System.functions.updateSword = function()
        if _jP.Targets.SwordFX.Enabled and _jP.Targets.SwordFX.FXName ~= "" then
            _jP.System.SlashName = _jP.System.functions.getSlashName(_jP.Targets.SwordFX.FXName)
        end
        _jP.System.functions.setSword()
    end
end
local function _kR(_kS, _kT)
    local _kU = {}
    local _kV
    local _kW = _B.TouchEnabled and not _B.MouseEnabled
    local _kX = _jI.Global.LastInput and (_jI.Global.LastInput == Enum.UserInputType.MouseButton1 or _jI.Global.LastInput == Enum.UserInputType.MouseButton2 or _jI.Global.LastInput == Enum.UserInputType.Keyboard)
    if _kX and not _kW then
        local _kY = _B:GetMouseLocation()
        _kV = {_kY.X, _kY.Y}
    else
        local _kZ = _jr.CurrentCamera.ViewportSize
        _kV = {_kZ.X / 2, _kZ.Y / 2}
    end
    if _kT then
        for _la, _lb in workspace.Dead:GetChildren() do
            local _lc = _z:GetPlayerFromCharacter(_lb)
            if _lc and (_lc:GetAttribute("LobbyTraining") and _lb.PrimaryPart) then
                _kU[_lb.Name] = _jr.CurrentCamera:WorldToScreenPoint(_lb.PrimaryPart.Position)
            end
        end
        for _ld, _le in _E:GetTagged("LobbyTrainingTarget") do
            _kU[_le.Name] = _jr.CurrentCamera:WorldToScreenPoint(_le.Position)
        end
    else
        local _lf = _H:GetAttribute("CurrentlySelectedMode")
        if _lf == "Hovergoal" or _lf == "Soccer" then
            local _lg
            if _jr.ThreadSafeTargetingHelper.GetPlayerTeam(_jI.Player.LocalPlayer) == 1 then
                _lg = 2
            else
                _lg = 1
            end
            for _lh, _li in _E:GetTagged("HovergoalGoal") do
                if _li.Name == ("Goal%*"):format((tostring(_lg))) then
                    _kU[_li.Name] = _jr.CurrentCamera:WorldToScreenPoint(_li.Target.Position)
                    break
                end
            end
            for _lj, _lk in _H.Alive:GetChildren() do
                if _lk.PrimaryPart and _lk:GetAttribute("IsTheRisingZombie") then
                    _kU[_lk.Name] = _jr.CurrentCamera:WorldToScreenPoint(_lk.PrimaryPart.Position)
                end
            end
        else
            for _ll, _lm in _H.Alive:GetChildren() do
                if _lm.PrimaryPart then
                    _kU[_lm.Name] = _jr.CurrentCamera:WorldToScreenPoint(_lm.PrimaryPart.Position)
                end
            end
        end
    end
    if _kS == "Camera" then
        return {_jr.CurrentCamera.CFrame, _kU, _kV}
    elseif _kS == "Straight" then
        local _ln = nil
        local _lo = math.huge
        local _lp = Vector2.new(_kV[1], _kV[2])
        if _kT then
            for _lq, _lr in workspace.Dead:GetChildren() do
                local _ls = _z:GetPlayerFromCharacter(_lr)
                if _ls and (_ls:GetAttribute("LobbyTraining") and _lr:FindFirstChild("HumanoidRootPart")) then
                    local _lt, _lu = _jr.CurrentCamera:WorldToScreenPoint(_lr.PrimaryPart.Position)
                    if _lu then
                        local _lv = Vector2.new(_lt.X, _lt.Y)
                        local _lw = (_lp - _lv).Magnitude
                        if _lw < _lo then
                            _lo = _lw
                            _ln = _lr
                        end
                    end
                end
            end
            for _lx, _ly in _E:GetTagged("LobbyTrainingTarget") do
                local _lz, _lA = _jr.CurrentCamera:WorldToScreenPoint(_ly.Position)
                if _lA then
                    local _lB = Vector2.new(_lz.X, _lz.Y)
                    local _lC = (_lp - _lB).Magnitude
                    if _lC < _lo then
                        _lo = _lC
                        _ln = _ly
                    end
                end
            end
        else
            local _lD = _H:GetAttribute("CurrentlySelectedMode")
            if _lD == "Hovergoal" or _lD == "Soccer" then
                local _lE
                if _jr.ThreadSafeTargetingHelper.GetPlayerTeam(_jI.Player.LocalPlayer) == 1 then
                    _lE = 2
                else
                    _lE = 1
                end
                for _lF, _lG in _E:GetTagged("HovergoalGoal") do
                    if _lG.Name == ("Goal%*"):format((tostring(_lE))) then
                        local _lH, _lI = _jr.CurrentCamera:WorldToScreenPoint(_lG.Target.Position)
                        if _lI then
                            local _lJ = Vector2.new(_lH.X, _lH.Y)
                            local _lK = (_lp - _lJ).Magnitude
                            if _lK < _lo then
                                _lo = _lK
                                _ln = _lG.Target
                            end
                        end
                        break
                    end
                end
                for _lL, _lM in _H.Alive:GetChildren() do
                    if _lM.PrimaryPart and _lM:GetAttribute("IsTheRisingZombie") then
                        local _lN, _lO = _jr.CurrentCamera:WorldToScreenPoint(
                            _lM.PrimaryPart.Position
                        )
                        if _lO then
                            local _lP = Vector2.new(_lN.X, _lN.Y)
                            local _lQ = (_lp - _lP).Magnitude
                            if _lQ < _lo then
                                _lo = _lQ
                                _ln = _lM
                            end
                        end
                    end
                end
            else
                for _lR, _lS in _H.Alive:GetChildren() do
                    if _lS.PrimaryPart then
                        local _lT, _lU = _jr.CurrentCamera:WorldToScreenPoint(
                            _lS.PrimaryPart.Position
                        )
                        if _lU then
                            local _lV = Vector2.new(_lT.X, _lT.Y)
                            local _lW = (_lp - _lV).Magnitude
                            if _lW < _lo then
                                _lo = _lW
                                _ln = _lS
                            end
                        end
                    end
                end
            end
        end
        if _ln and _ln.PrimaryPart then
            return {CFrame.new(_kb().PrimaryPart.Position, _ln.PrimaryPart.Position), _kU, _kV}
        else
            return {_jr.CurrentCamera.CFrame, _kU, _kV}
        end
    elseif _kS == "Up" then
        local _lX = _jr.CurrentCamera.CFrame.UpVector * 1e9
        return {
            CFrame.new(_jr.CurrentCamera.CFrame.Position, _jr.CurrentCamera.CFrame.Position + _lX),
            _kU, _kV
        }
    elseif _kS == "Down" then
        local _lY = _jr.CurrentCamera.CFrame.UpVector * -1e9
        return {
            CFrame.new(_jr.CurrentCamera.CFrame.Position, _jr.CurrentCamera.CFrame.Position + _lY),
            _kU, _kV
        }
    elseif _kS == "Left" then
        local _lZ = _jr.CurrentCamera.CFrame.RightVector * -1e9
        return {
            CFrame.new(_jr.CurrentCamera.CFrame.Position, _jr.CurrentCamera.CFrame.Position + _lZ),
            _kU, _kV
        }
    elseif _kS == "Right" then
        local _ma = _jr.CurrentCamera.CFrame.RightVector * 1e9
        return {
            CFrame.new(_jr.CurrentCamera.CFrame.Position, _jr.CurrentCamera.CFrame.Position + _ma),
            _kU, _kV
        }
    elseif _kS == "Backward" then
        local _mb = _jr.CurrentCamera.CFrame.LookVector * -1e9
        return {
            CFrame.new(_jr.CurrentCamera.CFrame.Position, _jr.CurrentCamera.CFrame.Position + _mb),
            _kU, _kV
        }
    elseif _kS == "Random" then
        local _mc = Vector3.new(
            math.random(-1e9, 1e9), math.random(-1e9, 1e9), math.random(-1e9, 1e9)
        )
        return {
            CFrame.new(_jr.CurrentCamera.CFrame.Position, _jr.CurrentCamera.CFrame.Position + _mc),
            _kU, _kV
        }
    elseif _kS == "Accelerate" then
        local _md = _jr.CurrentCamera.CFrame.LookVector * 10 + Vector3.new(
            0, 7, 0
        )
        return {
            CFrame.new(_jr.CurrentCamera.CFrame.Position, _jr.CurrentCamera.CFrame.Position + _md),
            _kU, _kV
        }
    elseif _kS == "Decelerate" then
        local _me = Vector3.new(0, -1, 0) * 1e9
        return {
            CFrame.new(_jr.CurrentCamera.CFrame.Position, _jr.CurrentCamera.CFrame.Position + _me),
            _kU, _kV
        }
    else
        return {_jr.CurrentCamera.CFrame, _kU, _kV}
    end
end
local _mf = 0.01
local _mg = 0
local _mh = nil
local _mi = false
local function _mj()
    local function _mk(_ml)
        if type(_ml) ~= "table" then
            return _ml, nil
        end
        local _mm = rawget(_ml, 4)
        if _mm ~= nil then
            return _mm, 4
        end
        for _mn, _mo in pairs(_ml) do
            if _mo ~= nil then
                return _mo, _mn
            end
        end
        return nil, 4
    end
    local function _mp(_mq)
        if typeof(_mq) == "buffer" then
            return true
        end
        if buffer and buffer.len then
            local _mr, _ms = pcall(buffer.len, _mq)
            return _mr and type(_ms) == "number"
        end
        return false
    end
    local function _mt(_mu)
        if type(_mu) ~= "function" then
            return {}
        end
        local _mv, _mw = pcall(debug.getupvalues, _mu)
        if _mv and type(_mw) == "table" then
            return _mw
        end
        return {}
    end
    local function _mx(_my)
        if type(_my) ~= "table" then
            return false
        end
        local _mz = _mk(rawget(_my, 1))
        local _mA = _mk(rawget(_my, 3))
        local _mB = _mk(rawget(_my, 4))
        local _mC = _mk(rawget(_my, 13))
        return type(_mz) == "number" and type(rawget(_my, 2)) == "function" and _mp(_mA) and _mp(
            _mB
        ) and type(rawget(_my, 5)) == "function" and type(rawget(_my, 6)) == "function" and type(rawget(_my, 7)) == "function" and type(rawget(_my, 8)) == "function" and type(rawget(_my, 9)) == "function" and typeof(_mC) == "Instance" and _mC:IsA(
            "RemoteEvent"
        )
    end
    local function _mD(_mE)
        if type(_mE) ~= "function" then
            return nil
        end
        local _mF = _mt(_mE)
        if _mx(_mF[31]) then
            return _mF[31]
        end
        for _mG, _mH in pairs(_mF) do
            if _mx(_mH) then
                return _mH
            end
        end
        return nil
    end
    local function _mI(_mJ)
        local _mK = _mt(_mJ)
        local _mL = _mK[31]
        if type(_mL) == "table" and type(rawget(_mL, 5)) == "function" then
            local _mM = _mD(rawget(_mL, 5))
            if _mM then
                return _mM
            end
        end
        for _mN, _mO in pairs(_mK) do
            if type(_mO) == "table" and type(rawget(_mO, 5)) == "function" then
                local _mP = _mD(rawget(_mO, 5))
                if _mP then
                    return _mP
                end
            end
        end
        return nil
    end
    local _mQ = _y:WaitForChild("Controllers", 10)
    local _mR = _mQ and _mQ:WaitForChild("SwordsController \012", 10)
    local _mS = _mR and _mR:WaitForChild("PRY", 10)
    assert(_mS, "PRY ModuleScript was not found")
    local _mT = require(_mS)
    local _mU = _mI(_mT)
    assert(_mU, "PRY protocol table not resolved (structure may have changed)")
    local _mV, _mW, _mX, _mY =
        rawget(_mU, 1), rawget(_mU, 2), rawget(_mU, 3),
        rawget(_mU, 4)
    local _mZ, _na, _nb =
        rawget(_mU, 5), rawget(_mU, 6), rawget(_mU, 7)
    local _nc, _nd, _ne =
        rawget(_mU, 8), rawget(_mU, 9), rawget(_mU, 10)
    local _nf = _mk(rawget(_mU, 13))
    assert(typeof(_nf) == "Instance" and _nf:IsA("RemoteEvent"), "PRY remote not resolved")
    local _ng = require(_y.Packages.Replion).Client:WaitReplion("Data")
    local _nh = require(_y.ServerInfo)
    local _ni = require(_y.Shared.UniverseIds)
    local _nj = {1.5, 1.25, 1, 0.75, 0.625}
    return function(_nk, _nl, _nm)
        local _nn, _no = _mk(_mV);
        _no = _no or 4
        local _np, _nq = _mk(_mX);
        _nq = _nq or 4
        local _nr, _ns = _mk(_mY);
        _ns = _ns or 4
        local _nt = _ng:Get("TotalStats.Kills") or 0
        local _nu = _nj[(_ng:Get("timesParried") or 0) + 1] or 0.5
        local _nv = not _nh.isDungeonsMatchServer() and game.PlaceId ~= _ni.RankedMatches.PlaceId and game.PlaceId ~= _ni.RankedMatchesNoAbility.PlaceId and not _nh.isMedalServer(
        ) and not _nh.isClanWarServer() and not _nh.isTournamentMatchServer() and require(
            _y.Common.Utils
        ).FFlag.GetInstantFFlag("NoobParryEnabled", true)
        if _nv then
            _nu = _nt < 20 and _nu * _nt / 20 or _nu
        end
        local _nw = {_nu, _nk, _nl, _nm, false}
        local _nx = _mW(_np, _nr)
        local _ny = (tonumber(rawget(_mV, _no)) or 0) + 1
        local _nz = math.floor(workspace:GetServerTimeNow() * 100)
        local _nA = _mZ(table.unpack(_nw, 1, 5))
        local _nB = _nc(_ny, _nz, "OK", _nA)
        local _nC = _na(_nb(_nx, _nB))
        local _nD = _nd(32)
        local _nE = _mW(_nx, _nD)
        local _nF = table.pack(pcall(_ne, _ny, _nz, _nC, _nA))
        local _nG, _nH
        if _nF[1] then
            local _nI = _nF.n - 1
            _nH = 0
            for _nJ = _nI, 1, -1 do
                if _nF[_nJ + 1] ~= nil then
                    _nH = _nJ
                    break
                end
            end
            _nG = {}
            for _nK = 1, _nH do
                _nG[_nK] = _nF[_nK + 1]
            end
        end
        if not _nG or _nH == 0 then
            _nG, _nH = {_ny, _nC, _nA, _nz}, 4
        end
        local _nL = {}
        for _nM = 1, _nH do
            _nL[_nM] = _nG[_nM]
        end
        for _nN = 1, 5 do
            _nL[_nH + _nN] = _nw[_nN]
        end
        _nf:FireServer(table.unpack(_nL, 1, _nH + 5))
        rawset(_mV, _no, _ny)
        rawset(_mX, _nq, _nE)
        rawset(_mY, _ns, _nD)
        return true
    end
end
task.spawn(
    function()
        local _nO, _nP = pcall(_mj)
        if _nO and type(_nP) == "function" then
            _mh = _nP
            _mi = true
            print("[Eryndor] PRY protocol resolved (seq/MAC/rotating keys)")
        else
            warn("[Eryndor] PRY protocol resolution failed: " .. tostring(_nP))
        end
    end
)
local function _nQ(_nR)
    local _nS = _nR
    if type(_nS) ~= "table" or typeof(_nS[1]) ~= "CFrame" or type(
        _nS[2]
    ) ~= "table" or type(_nS[3]) ~= "table" then
        warn("[Eryndor] ParryData is invalid; send skipped")
        return
    end
    if not _mh then
        if not _mi then
            warn("[Eryndor] PRY sender is not ready yet")
        end
        return
    end
    local _nT = os.clock()
    if _nT - _mg < _mf then
        return
    end
    _mg = _nT
    local _nU, _nV = pcall(_mh, _nS[1], _nS[2], _nS[3])
    if not _nU then
        warn("[Eryndor] PRY send failed: " .. tostring(_nV))
    end
end
local _nX = function(_nW)
    _nQ(_nW)
end
local _oh = function()
    local _nY = _jI.Config.ParrySettings.ParryMethod
    if _nY == "Blatant" then
        local _nZ = true
        local _oa = _jI.Player.LocalPlayer
        local _ob = _kb()
        local _oc = false
        if _ob then
            if _ob:GetAttribute("Stunned") then
                _nZ = false
            end
            _oc = _oa:GetAttribute("LobbyTraining") and (_ob.Parent == workspace.Dead and true or false)
            if _ob.Parent ~= _H.Alive and not (_jr.DebugFlags.LobbyParry or (_oa:GetAttribute(
                "LobbyParry"
            ) or _oc)) then
                _nZ = false
            end
            if _ob:GetAttribute("DoNotParry") or _ob:GetAttribute("ChargingAdrenaline") and _oa.Upgrades["Qi-Charge"].Value < 2 then
                _nZ = false
            end
        else
            _nZ = false
        end
        if _oa:GetAttribute("LobbyParry") and _oa:GetAttribute("InLobbyParryCooldown") then
            _nZ = false
        end
        local _od = _jI.Config.ParrySettings.SafeMode
        local _oe = (_nZ and _od) or not _od
        if _oe then
            local _of = _kR(_jI.Config.ParrySettings.ParryCurveDirection, _oc)
            _nX(_of)
        end
    elseif _nY == "Legit" then
        local _og = _jI.Player.LocalPlayer.PlayerGui.Hotbar.Block
        firesignal(_og.Activated)
    end
    if _jI.Global.Parries <= 7 then
        _jI.Global.Parries += 1
        task.delay(
            0.5,
            function()
                if _jI.Global.Parries > 0 then
                    _jI.Global.Parries -= 1
                end
            end
        )
    end
end
local function _oi()
    local _oj = {}
    for _ok, _ol in pairs(_jI.Balls:GetChildren()) do
        if _ol:GetAttribute("realBall") then
            table.insert(_oj, _ol)
        end
    end
    return _oj
end
local function _om()
    local _on = {}
    for _oo, _op in pairs(_H:WaitForChild("TrainingBalls"):GetChildren()) do
        if _op:GetAttribute("realBall") then
            table.insert(_on, _op)
        end
    end
    return _on
end
local function _oq(_or, _os, _ot)
    return _or + (_os - _or) * _ot
end
local function _ou(_ov, _ow)
    local _ox = _ov and _ov:FindFirstChild("zoomies")
    local _oy = _ow and _ow.PrimaryPart
    if not _ox or not _oy then
        return 0
    end
    local _oz = _ox.VectorVelocity
    local _oA = _oz.Magnitude
    local _oB = _oy.Position - _ov.Position
    if _oA < 1 or _oB.Magnitude < 0.1 then
        return 0
    end
    local _oC = _oB.Unit
    return (_oz - _oC * _oz:Dot(_oC)).Magnitude / _oA
end
local function _oD(_oE, _oF, _oG)
    if not _oE then
        return false
    end
    local _oH = _oE:FindFirstChild("zoomies")
    local _oI = _oG and _oG.PrimaryPart
    local _oJ = _jI.Parry[_oE]
    if not _oH or not _oI or not _oJ then
        return false
    end
    local _oK = tick()
    local _oL = _oH.VectorVelocity
    local _oM = _oL.Magnitude
    if _oM < 18 then
        return false
    end
    local _oN = _oI.Position - _oE.Position
    local _oO = _oN.Magnitude
    if _oO < 0.15 then
        return false
    end
    local _oP = _oN.Unit
    local _oQ = _oL.Unit
    local _oR = _oP:Dot(_oQ)
    local _oS = (_oL - _oP * _oL:Dot(_oP)).Magnitude
    local _oT = _oS / _oM
    local _oU = _oO / _oM - _oF / 1000
    _oJ.lerp_radians = _oq(
        _oJ.lerp_radians, math.rad(math.asin(math.clamp(_oR, -1, 1))), 0.7
    )
    if _oT > 0.58 and _oR < 0.25 then
        return true
    end
    if _oT > 0.65 then
        return true
    end
    if _oM > 80 and math.abs(_oL.Y) > _oM * 0.55 and _oO > 5 then
        return true
    end
    if _oO < 8 then
        return false
    end
    if _oK - _oJ.curving < math.clamp(_oU * 0.8, 0.12, 0.32) and _oT > 0.30 and _oR < 0.42 then
        return true
    end
    if _oJ.lerp_radians < 0.014 and _oT > 0.38 and _oO > 10 then
        _oJ.last_warping = _oK
        return true
    end
    if _oT > 0.48 and _oR < 0.30 and _oO > 10 then
        return true
    end
    if _oR < (0.42 - _oF / 1500) and _oT > 0.36 and _oO > 11 then
        return true
    end
    return false
end
local function _oV(_oW, _oX, _oY)
    local _oZ = math.clamp(
        _jI.Config.ParrySettings.AutoParryAccuracy or 100, 1, 100
    )
    local _pa = _ou(_oW, _oY)
    local _pb = 0.34 + (_oZ / 100) * 0.14
    if _pa > 0.55 then
        _pb *= 0.72
    elseif _pa > 0.45 then
        _pb *= 0.82
    end
    if _oX < 12 and _pa > 0.5 then
        _pb *= 0.75
    end
    return _pb
end
_x:Track(
    _y.Remotes.ParrySuccessAll.OnClientEvent:Connect(
        function(_pc, _pd)
            local _pe = _kb()
            local _pf = _pe and _pe.PrimaryPart
            if not _pf or _pd == _pf then
                return
            end
            for _pg, _ph in pairs(_oi()) do
                local _pi = _jI.Parry[_ph]
                local _pj = _ph:FindFirstChild("zoomies")
                if _pi and _pj then
                    local _pk = _pj.VectorVelocity.Magnitude
                    local _pl = (_pf.Position - _ph.Position).Magnitude
                    if _pk > 0 then
                        local _pm = _A.Network.ServerStatsItem["Data Ping"]:GetValue()
                        local _pn = _pl / _pk - _pm / 1000
                        local _po = 15 - math.min(_pl / 1000, 15) + math.min(
                            _pk / 100, 40
                        )
                        if _pk > 100 and _pn > _pm / 10 then
                            _po = math.max(_po - 15, 15)
                        end
                        if _pl > _po then
                            _pi.curving = tick()
                        end
                    end
                end
            end
        end
    )
)
local function _pp()
    local _pq = nil
    local _pr = math.huge
    local _ps = _kb()
    if not _ps or not _ps.PrimaryPart then
        return nil
    end
    for _pt, _pu in ipairs(_H.Alive:GetChildren()) do
        if _pu ~= _ps and _pu.PrimaryPart then
            local _pv = (_ps.PrimaryPart.Position - _pu.PrimaryPart.Position).Magnitude
            if _pv < _pr then
                _pr = _pv
                _pq = _pu
            end
        end
    end
    return _pq, _pr
end
local function _pw()
    if not _kb() or not _kb().PrimaryPart then
        return
    end
    local _px = _jI.Config.AutoSpamParry.Spamming or _jI.Config.ManualSpamParry.Spamming
    do
        local _py = _oi()
        if _jI.Config.AutoParry.Enabled and not _px and not _jI.Config.TriggerBot.Enabled then
            for _pz, _pA in pairs(_py) do
                if not _pA then
                end
                if not _jI.Parry[_pA] then
                    _jI.Parry[_pA] = {
                        lastVelUnit = nil, velHistory = {}, lerp_radians = 0,
                        last_warping = 0, curving = tick(), LastParry = 0,
                        LobbyParried = false, LobbyLastParry = os.clock(),
                        TargetConn = _pA:GetAttributeChangedSignal("target"):Connect(
                            function()
                                _jI.Global.AutoParryParried = false
                            end
                        )
                    }
                end
                local _pB = _pA:FindFirstChild("zoomies")
                if not _pB then
                    continue
                end
                _pA:GetAttributeChangedSignal("target"):Once(
                    function()
                        _jI.Global.AutoParryParried = false
                    end
                )
                if _jI.Global.AutoParryParried then
                    continue
                end
                local _pC = _pA:GetAttribute("target")
                local _pD = _pB.VectorVelocity
                local _pE = (_kb().PrimaryPart.Position - _pA.Position).Magnitude
                local _pF = _A.Network.ServerStatsItem["Data Ping"]:GetValue() / 10
                local _pG = math.clamp(_pF / 10, 5, 17)
                local _pH = _pD.Magnitude
                local _pI = math.min(math.max(_pH - 9.5, 0), 650)
                local _pJ = (2.4 + _pI * 0.002) * _jI.Config.ParrySettings.SpeedDivisorMultiplier
                local _pK = _pG + math.max(_pH / _pJ, 9.5)
                local _pL = _oD(_pA, _pF * 10, _kb())
                _jI.Global.AutoParryCurrentAccuracy = _pK
                if _pA:FindFirstChild("AeroDynamicSlashVFX") then
                    _jI.Global.TornadoTime = tick()
                end
                if _jr.Runtime:FindFirstChild("Tornado") then
                    if (tick() - _jI.Global.TornadoTime) < (_jr.Runtime.Tornado:GetAttribute(
                        "TornadoTime"
                    ) or 1) + 0.314159 then
                    end
                end
                if _pA:FindFirstChild("ComboCounter") then
                    continue
                end
                if _kb().PrimaryPart:FindFirstChild("SingularityCape") then
                    continue
                end
                if _jI.Config.ParrySettings.Detections.InfinityBall.Enabled and _jI.Config.ParrySettings.Detections.InfinityBall.Flag then
                    continue
                end
                if _jI.Config.ParrySettings.Detections.DeathSlashBall.Enabled and _jI.Config.ParrySettings.Detections.DeathSlashBall.Flag then
                    continue
                end
                if _jI.Config.ParrySettings.Detections.TimeHole.Enabled and _jI.Config.ParrySettings.Detections.TimeHole.Flag then
                    continue
                end
                if getgenv().CooldownProtection then
                    local _pM, _pN = pcall(
                        function()
                            return _jI.Player.LocalPlayer.PlayerGui.Hotbar.Block.UIGradient
                        end
                    )
                    if _pM and _pN and _pN.Offset.Y < 0.4 then
                        _y.Remotes.AbilityButtonPress:Fire()
                    end
                end
                local _pO = _pK
                if _jI.Config.AutoParry.AntiCurveEnabled and _pL then
                    _pO = _pK * _oV(_pA, _pE, _kb())
                end
                if _pC == tostring(_jI.Player.LocalPlayer) and _pE <= _pO then
                    local _pP = os.clock()
                    local _pQ = _pP - _jI.Parry[_pA].LastParry
                    if _pQ > 0.25 and _jI.Config.AutoParry.AnimationFix and _jI.Config.ParrySettings.ParryMethod ~= "Legit" then
                        _ky()
                    end
                    _oh()
                    _jI.Parry[_pA].LastParry = _pP
                    _jI.Global.AutoParryParried = true
                end
                local _pR = tick()
                repeat
                    _C.PreSimulation:Wait()
                until (tick() - _pR) >= 1 or not _jI.Global.AutoParryParried
                _jI.Global.AutoParryParried = false
            end
        else
            _jI.Global.AutoParryCurrentAccuracy = 0
        end
        if _jI.Config.LobbyAutoParry.Enabled then
            local _pS = _om()
            for _pT, _pU in pairs(_pS) do
                if not _pU then
                    return
                end
                if not _jI.Parry[_pU] then
                    _jI.Parry[_pU] = {
                        lastVelUnit = nil, velHistory = {}, lerp_radians = 0,
                        last_warping = 0, curving = tick(), LastParry = os.clock(),
                        LobbyParried = false, LobbyLastParry = os.clock(),
                        TargetConn = _pU:GetAttributeChangedSignal("target"):Connect(
                            function()
                                _jI.Parry[_pU].LobbyParried = false
                            end
                        )
                    }
                end
                local _pV = _pU:FindFirstChild("zoomies")
                if not _pV then
                    return
                end
                if _jI.Parry[_pU].LobbyParried then
                    return
                end
                local _pW = _pU:GetAttribute("target")
                local _pX = _pV.VectorVelocity
                local _pY = (_kb().PrimaryPart.Position - _pU.Position).Magnitude - 5
                local _pZ = _A.Network.ServerStatsItem["Data Ping"]:GetValue()
                local _qa = math.clamp(_pZ / 20, 5, 17)
                local _qb = _pX.Magnitude * 1.5
                local _qc = math.min(math.max(_qb - 9.5, 0), 650)
                local _qd = 2.4 + _qc * 0.002
                local _qe = _qd * _jI.Config.ParrySettings.LobbySpeedDivisorMultiplier
                local _qf = _qa + math.max(_qb / _qe, 9.5) + (_pY / 75)
                local _qg = false
                local _qh = _qg and _jI.Config.LobbyAutoParry.AntiCurveEnabled
                if _pW == tostring(_jI.Player.LocalPlayer) and _pY <= _qf and not _qh then
                    local _qi = os.clock()
                    local _qj = _qi - (_jI.Parry[_pU].LobbyLastParry)
                    if _qj > 0.25 and _jI.Config.LobbyAutoParry.AnimationFix and _jI.Config.ParrySettings.ParryMethod ~= "Legit" then
                        _ky()
                    end
                    _oh()
                    _jI.Parry[_pU].LobbyLastParry = _qi
                    _jI.Parry[_pU].LobbyParried = true
                end
                local _qk = tick()
                repeat
                    _C.PreSimulation:Wait()
                until (tick() - _qk) >= 1 or not _jI.Parry[_pU].LobbyParried
                _jI.Parry[_pU].LobbyParried = false
            end
        end
        if _jI.Config.AutoSpamParry.Enabled then
            for _ql, _qm in pairs(_py) do
                local _qn = _qm:FindFirstChild("zoomies")
                if not _qn then
                    _jI.Config.AutoSpamParry.Spamming = false
                    return
                end
                local _qo, _qp = _pp()
                local _qq = _kb() and _kb().PrimaryPart
                if not _qq then
                    _jI.Config.AutoSpamParry.Spamming = false
                    return
                end
                if not _qo or not _qo.PrimaryPart then
                    _jI.Config.AutoSpamParry.Spamming = false
                    return
                end
                local _qr = _jr.ServerStatsItem["Data Ping"]:GetValue()
                local _qs = _qr / 500
                local _qt = _qn.VectorVelocity.Magnitude
                local _qu = 30.3
                if _qr <= 0 or _qr >= 130 then
                    if _qr <= 131 or _qr >= 160 then
                        if _qr <= 161 or _qr >= 225 then
                            if _qr > 226 and _qr < 500 then
                                _qu = math.clamp(
                                    math.floor(math.max(_qt / 4 + _qs, 32.5)), 32.5,
                                    80
                                )
                            end
                        else
                            _qu = math.clamp(
                                math.floor(math.max(_qt / 4.25 + _qs, 29.5)), 29.5, 70
                            )
                        end
                    else
                        _qu = math.clamp(
                            math.floor(math.max(_qt / 4.65 + _qs, 27.25)), 27.25, 70
                        )
                    end
                else
                    _qu = math.clamp(
                        math.floor(math.max(_qt / 5 + _qs, 26)),
                        26, 70
                    )
                end
                local _qv = _qq.Position
                local _qw = _qm.Position
                local _qx = _qo.PrimaryPart.Position
                local _qy = (_qv - _qw).Magnitude
                local _qz = (_qv - _qx).Magnitude
                _jI.Global.AutoSpamParryCurrentAccuracy = _qu * 1.5
                local _qA = false
                if _jI.Config.AutoSpamParry.DetectionMode == "Speed" then
                    _qA = _jI.Global.Parries > 1
                elseif _jI.Config.AutoSpamParry.DetectionMode == "Distance" then
                    _qA = true
                end
                _jI.Config.AutoSpamParry.Spamming = _qy <= _qu * 1.5 and _qz <= _qu and _qA
            end
        else
            _jI.Config.AutoSpamParry.Spamming = false
            _jI.Global.AutoSpamParryCurrentAccuracy = 0
        end
        if _jI.Config.TriggerBot.Enabled and not _px then
            for _qB, _qC in pairs(_py) do
                if not _qC then
                    continue
                end
                _qC:GetAttributeChangedSignal("target"):Once(
                    function()
                        _jJ = false
                    end
                )
                if _jJ then
                    continue
                end
                local _qD = _qC:GetAttribute("target")
                local _qE = _jI.Player.LocalPlayer.Character.PrimaryPart:FindFirstChild("SingularityCape")
                if _qE then
                    continue
                end
                if _jI.Config.TriggerBot.InfinityDetection and _jI.Config.ParrySettings.Detections.InfinityBall.Flag then
                    continue
                end
                if _qD == tostring(_jI.Player.LocalPlayer) then
                    if _jI.Config.TriggerBot.AnimationFix then
                        _ky()
                    end
                    _oh()
                    _jJ = true
                end
                local _qF = tick()
                repeat
                    _C.PreSimulation:Wait()
                until (tick() - _qF) >= 1 or not _jJ
                _jJ = false
            end
        end
        if #_py <= 0 then
            _jI.Global.AutoSpamParryCurrentAccuracy = 0
        end
    end
end
_x:Track(
    _jI.Balls.ChildRemoved:Connect(
        function(_qG)
            if _jI.Parry[_qG] then
                _jI.Parry[_qG].TargetConn:Disconnect()
                _jI.Parry[_qG] = nil
            end
            if _jK.HitEffectService.BallEffects[_qG] then
                local _qH = _jK.HitEffectService.BallEffects[_qG]
                if _qH and _qH.Parent then
                    _qH:Destroy()
                end
                _jK.HitEffectService.BallEffects[_qG] = nil
            end
            _jI.Global.Parries = 0
            _jI.Config.Animation.SpamAnimationParries = 0
            _jI.Config.AutoSpamParry.Spamming = false
            _jR.BallStats.PeakSpeed = 0
        end
    )
)
_x:Track(
    _H:WaitForChild("TrainingBalls").ChildRemoved:Connect(
        function(_qI)
            if _jI.Parry[_qI] then
                _jI.Parry[_qI].TargetConn:Disconnect()
                _jI.Parry[_qI] = nil
            end
            if _jK.HitEffectService.BallEffects[_qI] then
                local _qJ = _jK.HitEffectService.BallEffects[_qI]
                if _qJ and _qJ.Parent then
                    _qJ:Destroy()
                end
                _jK.HitEffectService.BallEffects[_qI] = nil
            end
        end
    )
)
local function _qK(_qL, _qM, _qN)
    local _qO = nil
    local _qP = nil
    local _qQ = nil
    local function _qR(_qS)
        local _qT = _qS.Position - _qP
        local _qU = UDim2.new(_qQ.X.Scale, _qQ.X.Offset + _qT.X, _qQ.Y.Scale, _qQ.Y.Offset + _qT.Y)
        _D:Create(_qM, TweenInfo.new(_qN), {Position = _qU}):Play()
    end
    _qL.InputBegan:Connect(
        function(_qV)
            if (_qV.UserInputType == Enum.UserInputType.MouseButton1 or _qV.UserInputType == Enum.UserInputType.Touch) then
                _qO = true
                _qP = _qV.Position
                _qQ = _qM.Position
                _qV.Changed:Connect(
                    function()
                        if _qV.UserInputState == Enum.UserInputState.End then
                            _qO = false
                        end
                    end
                )
            end
        end
    )
    _x:Track(
        _B.InputChanged:Connect(
            function(_qW)
                if _qW.UserInputType == Enum.UserInputType.MouseMovement or _qW.UserInputType == Enum.UserInputType.Touch then
                    if _qO then
                        _qR(_qW)
                    end
                end
            end
        )
    )
end
function _jK.VisualiserService:Enabled(_qX)
    if _qX then
        for _qY, _qZ in pairs(_jK.VisualParts) do
            _qZ.Transparency = 0
        end
    else
        for _ra, _rb in pairs(_jK.VisualParts) do
            _rb.Transparency = 1
        end
    end
end
function _jK.VisualiserService:SetColor(_rc)
    for _rd, _re in pairs(_jK.VisualParts) do
        _D:Create(_re, TweenInfo.new(0.2), {Color = _rc}):Play()
    end
end
function _jK.VisualiserService:Update(_rf, _rg, _rh)
    local _ri = _jK.VisualParts[_rf]
    if _ri and not _ri.Parent then
        _ri = nil
        _jK.VisualParts[_rf] = nil
    end
    if not _ri then
        local _rj = Instance.new("Part")
        _rj.Name = "VisualPart"
        _rj.Anchored = true
        _rj.CanCollide = false
        _rj.CastShadow = false
        _rj.Shape = Enum.PartType.Ball
        _rj.Transparency = _jK.VisualisersEnabled and 0 or 1
        _rj.Material = Enum.Material.ForceField
        _rj.Color = Color3.fromRGB(255, 255, 255)
        _rj.Size = Vector3.new(_rh, _rh, _rh)
        _rj.Parent = _H
        _jK.VisualParts[_rf] = _rj
        _ri = _rj
    end
    _ri.Position = _rg
    if _ri.Parent ~= _H then
        _ri.Parent = _H
    end
    _D:Create(_ri, TweenInfo.new(0.2), {Size = Vector3.new(_rh, _rh, _rh)}):Play()
end
function _jK.HitEffectService:Emit(_rk, _rl)
    if not _jK.HitEffectService.BallEffects[_rk] then
        local _rm = Instance.new("Attachment")
        local _rn = Instance.new("ParticleEmitter")
        _rm.Name = "HitEffect"
        _rm.Parent = _rk
        _rn.Enabled = false
        _rn.RotSpeed = NumberRange.new(250)
        _rn.VelocitySpread = -360
        _rn.Texture = "rbxassetid://8084911316"
        _rn.ZOffset = 1
        _rn.LightEmission = 1
        _rn.Rotation = NumberRange.new(-360, 360)
        _rn.Transparency = NumberSequence.new(
            {
                NumberSequenceKeypoint.new(0, 1, 0),
                NumberSequenceKeypoint.new(0.25, 0, 0),
                NumberSequenceKeypoint.new(0.75, 0, 0),
                NumberSequenceKeypoint.new(1, 1, 0)
            }
        )
        _rn.Name = "Arcs"
        _rn.Lifetime = NumberRange.new(1)
        _rn.Speed = NumberRange.new(math.random(1, 3))
        _rn.SpreadAngle = Vector2.new(-360, 360)
        _rn.Rate = 0
        _rn.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
        _rn.Size = NumberSequence.new(
            {
                NumberSequenceKeypoint.new(0, 10, 0),
                NumberSequenceKeypoint.new(1, 10, 0)
            }
        )
        _rn.Parent = _rm
        _jK.HitEffectService.BallEffects[_rk] = _rm
    end
    local _ro = _jK.HitEffectService.BallEffects[_rk].Arcs
    _ro:Emit(1)
end
function _jT:Visible(_rp)
    _jR.SpamUI.ScreenGui.Enabled = _rp
end
function _jT:SetColor(_rq)
    if _rq then
        local _rr = _x.Theme.Hightlight
        local _rs = _D:Create(_jR.SpamUI.SpamButton, TweenInfo.new(0.2), {BackgroundColor3 = _rr})
        local _rt = _D:Create(_jR.SpamUI.SpamButton.UIStroke, TweenInfo.new(0.2), {Color = _rr})
        _rs:Play()
        _rt:Play()
        _jR.SpamUI.SpamButton.Text = "SPAMMING"
    else
        local _ru = Color3.new(
            152 / 255, 152 / 255, 152 / 255
        )
        local _rv = _D:Create(_jR.SpamUI.SpamButton, TweenInfo.new(0.2), {BackgroundColor3 = _ru})
        local _rw = _D:Create(_jR.SpamUI.SpamButton.UIStroke, TweenInfo.new(0.2), {Color = _ru})
        _rv:Play()
        _rw:Play()
        _jR.SpamUI.SpamButton.Text = "SPAM"
    end
end
function _jU:Visible(_rx)
    _jR.TriggerBotUI.ScreenGui.Enabled = _rx
end
function _jU:SetColor(_ry)
    if _ry then
        local _rz = _x.Theme.Hightlight
        local _rA = _D:Create(
            _jR.TriggerBotUI.TriggerButton, TweenInfo.new(0.2), {BackgroundColor3 = _rz}
        )
        local _rB = _D:Create(
            _jR.TriggerBotUI.TriggerButton.UIStroke, TweenInfo.new(0.2), {Color = _rz}
        )
        _rA:Play()
        _rB:Play()
        _jR.TriggerBotUI.TriggerButton.Text = "TB ACTIVE"
    else
        local _rC = Color3.new(
            152 / 255, 152 / 255,
            152 / 255
        )
        local _rD = _D:Create(
            _jR.TriggerBotUI.TriggerButton, TweenInfo.new(0.2), {BackgroundColor3 = _rC}
        )
        local _rE = _D:Create(
            _jR.TriggerBotUI.TriggerButton.UIStroke, TweenInfo.new(0.2), {Color = _rC}
        )
        _rD:Play()
        _rE:Play()
        _jR.TriggerBotUI.TriggerButton.Text = "TRIGGER BOT"
    end
end
function _jO:Visible(_rF)
    if _jR.ImmortalityUI.ScreenGui then
        _jR.ImmortalityUI.ScreenGui.Enabled = _rF
    end
end
function _jO:SetColor(_rG)
    if _rG then
        local _rH = _x.Theme.Hightlight
        local _rI = _D:Create(_jR.ImmortalityButton, TweenInfo.new(0.2), {BackgroundColor3 = _rH})
        local _rJ = _D:Create(_jR.ImmortalityButton.UIStroke, TweenInfo.new(0.2), {Color = _rH})
        _rI:Play()
        _rJ:Play()
        _jR.ImmortalityButton.Text = "IMMO ACTIVE"
    else
        local _rK = Color3.new(
            152 / 255, 152 / 255,
            152 / 255
        )
        local _rL = _D:Create(_jR.ImmortalityButton, TweenInfo.new(0.2), {BackgroundColor3 = _rK})
        local _rM = _D:Create(_jR.ImmortalityButton.UIStroke, TweenInfo.new(0.2), {Color = _rK})
        _rL:Play()
        _rM:Play()
        _jR.ImmortalityButton.Text = "Immortality"
    end
end
function _jV:Visible(_rN)
    if _jR.BallStats.ScreenGui then
        _jR.BallStats.ScreenGui.Enabled = _rN
    end
end
function _jW:Visible(_rO)
    if _jR.StatsUI.ScreenGui then
        _jR.StatsUI.ScreenGui.Enabled = _rO
    end
end
local _rP = getthreadidentity and getthreadidentity() or nil
local _Se, _Sf = pcall(
    function()
        local _rQ = function()
            return 0
        end
        local _rR = 6620
        local _rS, _rT = nil, nil
        local _rU = _z.LocalPlayer
        local _rV = _z
        local _rW = _C
        local _rX = _y
        local _rY = cloneref(game:GetService("ContentProvider"))
        local _rZ = cloneref(game:GetService("GuiService"))
        local _sa = debug.getupvalues or getupvalues
        local _sb = debug.setupvalue or setupvalue
        local _sc = debug.getinfo or getinfo
        local _sd = getgenv()
        local _se = _rU:WaitForChild("PlayerGui")
        local _sf = cloneref(game:GetService("CoreGui"))
        local _sg = cloneref(game:GetService("TweenService"))
        local _sh = workspace:FindFirstChild("Alive") or workspace:WaitForChild(
            "Alive", 10
        )
        local _si = workspace.CurrentCamera
        local _sj = true
        local _sk
        local _sl = {}
        local _sm = function() end
        local _sn = {}
        local _so = {
            Loaded = true, Connections = {}, ESPLabels = {}, ESPConnections = {},
            AbilityActive = {}, AbilityCooldowns = {}, AbilityUses = {}
        }
        local _sp = {}
        local _sq = {toggles = {}, textboxes = {}}
        local _st = {
            Notify = function(_sr, _ss)
                _jq.new("Eryndor", tostring(_ss.Title), _ss.Duration or 3)
            end,
        }
        local _su
        local _sy = setmetatable(
            {},
            {
                __index = function(_sv, _sw)
                    return function(_sx, ...)
                        _su = _su or require(_rX.Packages.Replion).Client:WaitReplion("Data")
                        return _su[_sw](_su, ...)
                    end
                end,
            }
        )
        local _sz
        _sz = function(_sA, _sB)
            if typeof(_sA) == "RBXScriptConnection" then
                _sA:Disconnect()
            elseif type(_sA) == "thread" and coroutine.status(_sA) ~= "dead" then
                task.cancel(_sA)
            else
                if type(_sA) == "table" then
                    _sB = _sB or {}
                    if _sB[_sA] then
                        return
                    end
                    _sB[_sA] = true
                    for _sC, _sD in pairs(_sA) do
                        _sz(_sD, _sB)
                    end
                end
            end
        end
        local _sE
        _sE = function(_sF, ...)
            if type(_sF) == "function" then
                local _sG = getthreadidentity()
                local _sH = table.pack(...)
                pcall(_sF, table.unpack(_sH, 1, _sH.n))
                setthreadidentity(_sG)
            end
        end
        local function _sI(_sJ)
            for _sK, _sL in pairs(_sJ) do
                if _sn[_sK] == nil then
                    _sn[_sK] = _sL
                end
            end
        end
        local function _sM(_sN)
            local _sO = _so.Connections[_sN]
            if _sO then
                _sz(_sO)
                _so.Connections[_sN] = nil
            end
        end
        _sp.Animation = {SwordAPI = require(_rX.Shared.SwordAPI)}
        do
            local _sP = require(_rX.Controllers.AnimationController)
            local _sQ = {}
            local function _sR(_sS)
                local _sT = _sQ[_sS]
                if not _sT then
                    local _sU = _sp.UnlockAll and _sp.UnlockAll.SwordData
                    _sT = _sU and _sU[_sS] or _rX.Shared.ReplicatedInstances.Swords.GetSword:Invoke(
                        _sS
                    )
                    _sQ[_sS] = _sT
                end
                return _sT
            end
            local function _sV(_sW, _sX)
                _sW = _sW or _rU.Character
                local _sY = _sW and (_sW:FindFirstChildOfClass("Humanoid") or _sW:WaitForChild(
                    "Humanoid", 5
                ))
                local _sZ = _sY and (_sY:FindFirstChildOfClass("Animator") or _sY:WaitForChild(
                    "Animator", 5
                ))
                if not _sZ or _sW ~= _rU.Character then
                    return
                end
                _sX = _sX or _rU:GetAttribute("CurrentlyEquippedSword")
                local _ta = _sX and _sR(_sX)
                if not _ta or _sW ~= _rU.Character then
                    return
                end
                local _tb = _sp.Animation.SwordAPI:GetAnimations(
                    _sW, {"Parry", "GrabParry"}, _ta.AnimationType, _ta.SwordType
                )
                pcall(_rY.PreloadAsync, _rY, _tb)
                if _sW ~= _rU.Character then
                    return
                end
                for _tc, _td in pairs(_tb) do
                    _sP:LoadAnimation(_sZ, _td, true)
                end
            end
            _sp.Animation.PreloadSword = function(_te)
                task.spawn(_sV, _rU.Character, _te)
            end
            _sp.Animation.Reset = function() end
        end
        _sI({UnlockAllEnabled = false})
        do
            local _tf = {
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
            _sp.UnlockAll = _tf
            _tf.Add = function(_tg)
                if _tg then
                    table.insert(_tf.Connections, _tg)
                end
                return _tg
            end
            local function _th(_ti, _tj, _tk)
                local _tl = _tf.Originals[_ti]
                if _tl then
                    _tj[_tk or _ti] = _tl
                    _tf.Originals[_ti] = nil
                end
            end
            _tf.GetCharacter = function()
                local _tm = _rU.Character
                local _tn = _tm and _tm:FindFirstChildOfClass("Humanoid")
                if _tm and _tm.Parent and (not _tn or _tn.Health > 0) then
                    return _tm
                end
            end
            _tf.Load = function()
                if _tf.EmotesFolder then
                    return true
                end
                local _to = _rX.Controllers
                local _tp = _rX.Shared
                local _tq = require(_rX.Packages.Replion)
                _tf.InventoryClient = require(_tp.Inventory).Client
                _tf.InventoryShared = require(_tp.Inventory.Shared)
                _tf.InventoryController = require(_to.Trading.InventoryController)
                _tf.InventoryReplion = _tq.Client:GetReplion("Inventory")
                _tf.DataReplion = _tq.Client:GetReplion("Data")
                _tf.Shop = require(_to.UI.ShopController)
                _tf.ShopAPI = require(_to.UI.ShopControllerAPI)
                _tf.TradeInfo = require(_tp.Trading.TradeInfo)
                _tf.Swords = require(_tp.ReplicatedInstances.Swords)
                _tf.SwordFX = require(_tp.ReplicatedInstances.SwordFX)
                _tf.EmoteWheel = require(_to.EmoteWheelController)
                _tf.EmoteController = require(_to.EmoteController)
                _tf.DeletePrompt = require(_to.DeleteItemPromptController)
                _tf.FinishersController = require(_to.FinishersController)
                _tf.VFX = require(_to.VFXController)
                _tf.EmotesShared = require(_tp.EmotesShared)
                _tf.ItemInfo = require(_tp.ItemInfo)
                _tf.AwakenData = require(_tp.SecretAwakenData)
                _tf.AwakenBase = {}
                for _tr, _ts in pairs(_tf.AwakenData) do
                    if type(_ts) == "table" and _ts.Awakened then
                        _tf.AwakenBase[_ts.Awakened.Value] = _tr
                    end
                end
                _tf.Trove = require(_rX.Packages.Trove)
                _tf.EmotesFolder = _rX.Misc.Emotes
                return true
            end
            _tf.ShopReady = function()
                local _tt = _tf.Shop._virtualItems
                if not _tt then
                    return false
                end
                local _tu = _tf.Shop._loadInventoryPage
                if _tu then
                    for _tv, _tw in pairs(_tf.Types) do
                        if _tt[_tw] and not next(_tt[_tw]) then
                            _tu(_tw)
                        end
                    end
                end
                local _tx = _tf.Shop._inventoryPages
                local _ty = _tx and _tx.Sword
                _tx = _tx and _tx.Explosion
                return _tt.Sword and next(_tt.Sword) ~= nil and _tt.Explosion and next(
                    _tt.Explosion
                ) ~= nil and _ty and _ty.BatchDepth == 0 and _tx and _tx.BatchDepth == 0
            end
            _tf.Save = function()
                _sl.UnlockAll = _sl.UnlockAll or {}
                _sl.UnlockAll.Sword = _tf.AwakenBase[_tf.Sword] or _tf.Sword
                _sl.UnlockAll.Explosion = _tf.Explosion
                local _tz = {}
                for _tA, _tB in pairs(_tf.EquippedEmotes) do
                    _tz[tostring(_tA)] = _tB
                end
                _sl.UnlockAll.Emotes = _tz
                _sl.UnlockAll.Accessory = _tf.Accessory == true
                _sl.UnlockAll.Finishers = table.clone(_tf.Finishers)
                _sl.UnlockAll.Favorites = {
                    Sword = table.clone(_tf.Favorites.Sword),
                    Explosion = table.clone(_tf.Favorites.Explosion),
                    Emote = table.clone(_tf.Favorites.Emote),
                }
                _sn.UnlockAllSword = _sl.UnlockAll.Sword or ""
                _sn.UnlockAllExplosion = _tf.Explosion or ""
                _sn.UnlockAllEmotes = _sl.UnlockAll.Emotes
                _sn.UnlockAllAccessory = _sl.UnlockAll.Accessory
                _sn.UnlockAllFinishers = _sl.UnlockAll.Finishers
                _sn.UnlockAllFavorites = _sl.UnlockAll.Favorites
                _sm()
            end
            _tf.LoadFavorites = function()
                for _tC, _tD in pairs({"Sword", "Explosion", "Emote"}) do
                    table.clear(_tf.Favorites[_tD])
                    local _tE = type(_sn.UnlockAllFavorites) == "table" and _sn.UnlockAllFavorites[_tD]
                    if type(_tE) == "table" then
                        for _tF, _tG in pairs(_tE) do
                            if _tG == true then
                                _tf.Favorites[_tD][_tF] = true
                            end
                        end
                    end
                end
            end
            _tf.ApplyFavorites = function()
                for _tH, _tI in pairs(_tf.Favorites) do
                    for _tJ in pairs(_tI) do
                        _tf.SetFavorite(_tH, _tJ, true, false)
                    end
                end
            end
            _tf.GetFavoriteState = function(_tK, _tL)
                local _tM = _tK .. "\000" .. tostring(_tL)
                local _tN = _tf.FavoriteStates[_tM]
                if _tN then
                    return _tN
                end
                local _tO = _tf.InventoryController:GetFavoriteState(_tK, _tL)
                if _tO then
                    _tf.FavoriteStates[_tM] = _tO
                    _tf.DefaultFavorites[_tM] = _tO:Get() == true
                end
                return _tO
            end
            _tf.GetShopFavorites = function()
                if _tf.ShopFavorites then
                    return _tf.ShopFavorites
                end
                local _tP = _tf.Shop._inventoryPages and _tf.Shop._inventoryPages.Sword
                local _tQ = _tP and _sa and _sa(_tP.MarkDirty)
                _tQ = _tQ and _tQ[2]
                local _tR = _tQ and _sa(_tQ)
                _tR = _tR and _tR[4]
                _tR = _tR and _sa(_tR) or {}
                for _tS, _tT in pairs(_tR) do
                    if type(_tT) == "table" and type(_tT.Sword) == "table" and type(
                        _tT.Explosion
                    ) == "table" then
                        _tf.ShopFavorites = _tT
                        return _tT
                    end
                end
            end
            _tf.SetFavorite = function(_tU, _tV, _tW, _tX)
                if not _tf.Favorites[_tU] then
                    return
                end
                _tf.Favorites[_tU][_tV] = _tW and true or nil
                local _tY = _tf.GetFavoriteState(_tU, _tV)
                local _tZ = _tU ~= "Emote" and _tf.GetShopFavorites()
                if _tZ and _tZ[_tU] then
                    _tZ[_tU][_tV] = _tW and true or nil
                    local _ua = _tf.Shop._inventoryPages and _tf.Shop._inventoryPages[_tU]
                    if _ua and _ua.MarkDirty then
                        _ua.MarkDirty(nil, true, true)
                    end
                end
                if _tY then
                    _tY:Set(_tW == true)
                end
                local _ub = _tf.ConsoleItems and _tf.ConsoleItems[_tU] and _tf.ConsoleItems[_tU][_tV]
                if _ub then
                    _ub.Data.IsFavorited:Set(_tW == true)
                end
                if _tX ~= false then
                    _tf.Save()
                end
            end
            _tf.ToggleFavorite = function(_uc, _ud)
                _tf.SetFavorite(_uc, _ud, not _tf.Favorites[_uc][_ud])
            end
            _tf.RestoreFavorites = function()
                local _ue = _tf.GetShopFavorites()
                for _uf, _ug in pairs(_tf.FavoriteStates) do
                    local _uh = _tf.DefaultFavorites[_uf] == true
                    local _ui = string.find(_uf, "\000", 1, true)
                    local _uj = _ui and string.sub(_uf, 1, _ui - 1)
                    _ui = _ui and string.sub(_uf, _ui + 1)
                    if _ue and _ue[_uj] and _ui then
                        _ue[_uj][_ui] = _uh and true or nil
                    end
                    _ug:Set(_uh)
                end
                for _uk, _ul in pairs(_tf.Types) do
                    local _um = _tf.Shop._inventoryPages and _tf.Shop._inventoryPages[_ul]
                    if _um then
                        _um.MarkDirty(nil, true, true)
                    end
                end
                table.clear(_tf.FavoriteStates)
                table.clear(_tf.DefaultFavorites)
            end
            _tf.GetShopState = function(_un, _uo)
                local _up = _un and _un[_uo];
                if type(_up) == "table" and type(_up.Get) == "function" then
                    return _up:Get();
                end;
                return _up;
            end
            _tf.ApplyShopState = function(_uq, _ur, _us)
                local _ut = _uq and _uq[_ur];
                if type(_ut) == "table" and type(_ut.Set) == "function" then
                    _ut:Set(_us);
                elseif _uq then
                    _uq[_ur] = _us;
                end;
            end
            _tf.SetShopState = function(_uu, _uv)
                if not _uu then
                    return
                end
                local _uw = _tf.ShopState[_uu]
                if not _uw then
                    return
                end
                local _ux = _tf.ShopChanges[_uu]
                local _uy = false
                for _uz, _uA in pairs(_tf.ShopFields) do
                    local _uB = _uA[1]
                    local _uC = _uA[2]
                    local _uD = _uv[_uB]
                    if _uD ~= nil then
                        local _uE = _tf.GetShopState(_uu, _uC)
                        if _uE ~= _uD then
                            _tf.ApplyShopState(_uu, _uC, _uD)
                            _ux = _ux or {}
                            if _ux[_uB] == nil then
                                _ux[_uB] = _uE
                            elseif _ux[_uB] == _uD then
                                _ux[_uB] = nil
                            end
                            _uy = true
                        end
                        _uw[_uB] = _uD
                    end
                end
                if _ux then
                    _tf.ShopChanges[_uu] = next(_ux) and _ux or nil
                end
                local _uF = _tf.Shop._inventoryPages and _tf.Shop._inventoryPages[_uu.Type]
                if _uy and _uF and _uF.MarkDirty and _uF.BatchDepth == 0 then
                    _uF.MarkDirty(_uu, false, true)
                end
                if _uy and _tf.ConsoleItems then
                    _tf.SyncConsoleItem(_uu)
                end
            end
            _tf.IsUnlockItem = function(_uG)
                local _uH = "table"
                local _uI = type(_uG) == _uH
                if _uI then
                    _uI = tostring(_uG.Id or ""):match("^UnlockAll:") ~= nil
                end
                return _uI
            end
            _tf.GetOwnedItem = function(_uJ, _uK)
                local _uL = _tf.InventoryClient:FindItems(_uJ, _uK)
                local _uM = type(_uL) == "table" and _uL[1]
                local _uN = _uM and _tf.InventoryClient:GetItem(_uJ, _uM)
                if _uN and not _tf.IsUnlockItem(_uN) then
                    local _uO = table.clone(_uN)
                    _uO.Id = _uO.Id or _uM
                    return _uO
                end
                local _uP = _tf.InventoryClient:GetInventory()[_uJ] or {}
                for _uQ, _uR in pairs(_uP) do
                    if _uR.Name == _uK and not _tf.IsUnlockItem(_uR) then
                        return _uR
                    end
                end
            end
            _tf.GetRealEquipped = function(_uS)
                local _uT = _tf.InventoryClient:GetEquipped(_uS)
                if not _tf.IsUnlockItem(_uT) then
                    return _uT
                end
                return _tf.GetOwnedItem(_uS, _uT.Name)
            end
            _tf.ActivateShop = function()
                if _tf.ShopActive then
                    return true
                end
                _tf.ShopActive = true
                table.clear(_tf.ShopState)
                table.clear(_tf.ShopChanges)
                local _uU = _tf.Run
                local _uV = os.clock() + 0.004
                local _uW = _tf.Shop
                local _uX = _uW._inventoryPages
                local _uY = _tf.ShopState
                local _uZ = _tf.ShopItems
                local _va = _tf.Deleted
                local function _vb(_vc)
                    if os.clock() < _uV then
                        return true
                    end
                    _rW.Heartbeat:Wait()
                    if _tf.Run ~= _uU or _tf.Status ~= "active" then
                        if _vc and _vc.EndBatch then
                            _vc.EndBatch()
                        end
                        return false
                    end
                    _uV = os.clock() + 0.004
                    return true
                end
                for _vd, _ve in pairs(_tf.Types) do
                    local _vf = _uX and _uX[_ve]
                    if _vf and _vf.BeginBatch then
                        _vf.BeginBatch()
                    end
                    local _vg = _uW._virtualItems[_ve] or {}
                    local _vh = _uZ[_ve]
                    local _vi = {}
                    table.clear(_vh)
                    for _vj, _vk in pairs(_vg) do
                        local _vl = _vk.Name
                        if _vl and _vl ~= "Random" then
                            local _vm = _tf.GetShopState(_vk, "OwnsItem")
                            local _vn = {
                                Owns = _vm, Section = _tf.GetShopState(_vk, "Section"),
                                ForceHide = _tf.GetShopState(_vk, "ForceHide"),
                                ItemsMatching = _tf.GetShopState(_vk, "ItemsMatching"),
                                InDeleteMulti = _tf.GetShopState(_vk, "InDeleteMulti"),
                                Virtual = _vm ~= true,
                            }
                            _uY[_vk] = _vn
                            local _vo = _vh[_vl]
                            if not _vo then
                                _vh[_vl] = _vk
                                _vm = _vm and not _vn.ForceHide or nil
                                _vi[_vl] = _vm
                            elseif not _vi[_vl] then
                                local _vp = _uY[_vo]
                                if _vm and not _vn.ForceHide then
                                    _vh[_vl] = _vk
                                    _vi[_vl] = true
                                elseif _vm and not _vp.Owns then
                                    _vh[_vl] = _vk
                                elseif _vp.ForceHide and not _vn.ForceHide then
                                    _vh[_vl] = _vk
                                end
                            end
                        end
                        if not _vb(_vf) then
                            return false
                        end
                    end
                    for _vq, _vr in pairs(_vg) do
                        local _vs = _vr.Name
                        if _vs and _vs ~= "Random" then
                            local _vt = _uY[_vr]
                            local _vu = table.clone(_vt)
                            if _vr == _vh[_vs] then
                                local _vv = _va[_ve][_vs]
                                local _vw = _ve == "Sword" and _tf.AwakenBase[_vs] ~= nil
                                local _vx = _vt.ItemsMatching or {}
                                if _vv or _vw then
                                    _vx = {}
                                elseif #_vx == 0 then
                                    _vx = {"UnlockAll:" .. _vs}
                                end
                                _vt.ItemsMatching = _vx
                                _vt.InDeleteMulti = 0
                                _vt.Owns = #_vx > 0
                                _vt.Section = _vt.Owns and "Owned" or "Unowned"
                                _vt.ForceHide = _vw
                            else
                                _vt.ForceHide = true
                            end
                            local _vy = {}
                            for _vz, _vA in pairs(_tf.ShopFields) do
                                if _vt[_vA[1]] ~= _vu[_vA[1]] then
                                    _vy[_vA[1]] = _vu[_vA[1]]
                                end
                            end
                            _tf.ShopChanges[_vr] = next(_vy) and _vy or nil
                        end
                        if not _vb(_vf) then
                            return false
                        end
                    end
                    for _vB, _vC in pairs(_vg) do
                        local _vD = _tf.ShopChanges[_vC]
                        if _vD then
                            for _vE, _vF in pairs(_tf.ShopFields) do
                                if _vD[_vF[1]] ~= nil then
                                    _tf.ApplyShopState(
                                        _vC, _vF[2], _uY[_vC][_vF[1]]
                                    )
                                end
                            end
                        end
                    end
                    if _vf and _vf.MarkDirty then
                        _vf.MarkDirty(nil, false, true)
                    end
                    if _vf and _vf.EndBatch then
                        _vf.EndBatch()
                    end
                end
                return true
            end
            _tf.RestoreShop = function()
                if not _tf.ShopActive then
                    return
                end
                _tf.ShopActive = false
                local _vG = _tf.Shop._inventoryPages
                for _vH, _vI in pairs(_tf.Types) do
                    local _vJ = _vG and _vG[_vI]
                    if _vJ and _vJ.BeginBatch then
                        _vJ.BeginBatch()
                    end
                end
                for _vK, _vL in pairs(_tf.ShopChanges) do
                    for _vM, _vN in pairs(_tf.ShopFields) do
                        if _vL[_vN[1]] ~= nil then
                            _tf.ApplyShopState(_vK, _vN[2], _vL[_vN[1]])
                        end
                    end
                end
                for _vO, _vP in pairs(_tf.Types) do
                    local _vQ = _vG and _vG[_vP]
                    if _vQ and _vQ.MarkDirty then
                        _vQ.MarkDirty(nil, false, true)
                    end
                    if _vQ and _vQ.EndBatch then
                        _vQ.EndBatch()
                    end
                end
                table.clear(_tf.ShopState)
                table.clear(_tf.ShopChanges)
                table.clear(_tf.ShopItems.Sword)
                table.clear(_tf.ShopItems.Explosion)
            end
            _tf.GetSelected = function()
                local _vR = _tf.Console
                if _vR then
                    local _vS = _vR:GetCurrentPage()
                    local _vT = _vR.PageInfo[_vS]
                    _vT = _vT and _vT.ItemState:Get()
                    _vT = _vT and _vT.ItemInfo.Name
                    if _tf.ShopItems[_vS] and _vT then
                        return _vS, _vT, _tf.ShopItems[_vS][_vT]
                    end
                    return
                end
                local _vU = _tf.Shop and _tf.Shop._selectedItem
                local _vV = _vU and _vU.type
                _vU = _vU and _vU.name
                if (_vV == "Sword" or _vV == "Explosion") and _vU then
                    return _vV, _vU, _tf.ShopItems[_vV][_vU]
                end
            end
            _tf.MakeOverlay = function(_vW, _vX, _vY)
                if not _vX then
                    return
                end
                local _vZ = Instance.new("TextButton")
                _vZ.Name = "UnlockAll" .. _vW
                _vZ.Text = ""
                _vZ.AutoButtonColor = false
                _vZ.BackgroundTransparency = 1
                _vZ.BorderSizePixel = 0
                _vZ.Size = UDim2.new(1, 0, 1, 0)
                _vZ.ZIndex = 100
                _vZ.Visible = false
                _vZ.Parent = _vX
                _tf.Add(_vZ.Activated:Connect(_vY))
                _tf.Overlays[_vW] = _vZ
            end
            _tf.RefreshShop = function()
                if _tf.Console then
                    return
                end
                local _wa, _wb, _wc = _tf.GetSelected()
                local _wd = _tf.Status == "active" and _wc ~= nil and not _tf.Shop._multiDelete and _tf.Deleted[_wa][_wb] ~= true
                local _we = _tf.Overlays.Favorite
                local _wf = _tf.Overlays.Delete
                local _wg = _tf.Overlays.Accessory
                local _wh = _tf.Overlays.Finisher
                if _we then
                    _we.Visible = _wd
                end
                if _wg then
                    _wg.Visible = false
                end
                if _wh then
                    _wh.Visible = false
                end
                _wc = _wc and _tf.ShopState[_wc]
                local _wi = _wd and _wc ~= nil and _wc.Owns
                if _wf then
                    _wf.Visible = _wi and _wc ~= nil
                end
                local _wj = _se:FindFirstChild("Shop")
                _wj = _wj and _wj:FindFirstChild("Holder")
                if (_wa == "Sword" or _wa == "Explosion") and _wj and _wj:FindFirstChild("Favorite") then
                    _wj.Favorite.Visible = _wi
                    if _wi then
                        local _wk = _tf.Favorites[_wa][_wb] == true
                        _wj.Favorite.Image = _wk and "rbxassetid://15697987058" or "rbxassetid://15697981750"
                        _wj.Favorite.HoverImage = _wk and "rbxassetid://15697983062" or "rbxassetid://15697987058"
                    end
                end
                _wj = _wj and _wj:FindFirstChild("InfoBG")
                if _wj and _wj:FindFirstChild("SecretUpgrade") then
                    _wj.SecretUpgrade.Visible = _wi and _wa == "Sword" and _tf.AwakenData[_wb] ~= nil
                end
                local _wl = _wa and _wb and _tf.Deleted[_wa][_wb] == true
                if _wj and _wj:FindFirstChild("Delete") then
                    _wj.Delete.Visible = _wf and _wf.Visible or false
                end
                local _wm = _wj and _wj:FindFirstChild("BuyButton")
                if _wj and _wl then
                    for _wn, _wo in pairs(
                        {
                            "BuyButton", "GiftButton", "UpgradeButton", "Finisher", "ChangeStyle", "EquipAccessory",
                            "SecretUpgrade", "CharacterUpgradeButton", "UpgradesInfoButton", "Equips",
                        }
                    ) do
                        local _wp = _wj:FindFirstChild(_wo)
                        if _wp and _wp:IsA("GuiObject") then
                            _wp.Visible = false
                        end
                    end
                end
                if _wm and _wi and _wc and _wc.Virtual then
                    local _wq = _wa == "Sword" and _tf.Sword == _wb or _wa == "Explosion" and _tf.Explosion == _wb
                    _wm.Visible = true
                    _wm.Active = true
                    if _wm:FindFirstChild("PriceTag") then
                        local _wr = _wm.PriceTag:FindFirstChild("Price")
                        local _ws = _wm.PriceTag:FindFirstChild("TextLabel")
                        if _wr then
                            _wr.Visible = false
                        end
                        if _ws then
                            _ws.Text = _wq and "Equipped" or "Equip"
                        end
                    end
                end
                if _wa == "Sword" and _wi and _wc and _wc.Virtual and _wj and _wj:FindFirstChild(
                    "Equips"
                ) then
                    local _wt = _tf.Shop._selectedItem and _tf.Shop._selectedItem.data
                    local _wu = _wj.Equips:FindFirstChild("Finisher")
                    local _wv = _wj.Equips:FindFirstChild("EquipAccessory")
                    if _wu and _wt and _wt.HasFinisher then
                        _wu.Visible = true
                        if _wh then
                            _wh.Visible = true
                        end
                        _wu.ImageColor3 = Color3.new(1, 1, 1)
                        _wu.Label.Text = _tf.Finishers[_wb] and "UNEQUIP" or "EQUIP"
                    end
                    if _wv and _wt and _wt.AccessoryToggleable and _tf.Sword == _wb then
                        _wv.Visible = true
                        if _wg then
                            _wg.Visible = true
                        end
                        _wv.Label.Text = _tf.Accessory and "UNEQUIP ACCESSORY" or "EQUIP ACCESSORY"
                    end
                end
                if _tf.Shop._multiDelete then
                    _tf.Shop:_updateMultiDeleteVisbility()
                end
            end
            _tf.SetAccessory = function(_ww)
                _tf.Accessory = _ww == true
                _rU:SetAttribute("ShowSwordAccessory", _tf.Accessory)
                if _tf.Accessory and _tf.Sword then
                    _tf.ApplySword(_tf.Sword)
                elseif not _tf.Accessory then
                    local _wx = _tf.GetCharacter()
                    local _wy = _wx and _wx:FindFirstChild("SwordAccessories")
                    if _wy then
                        _wy:Destroy()
                    end
                end
                _tf.Save()
                _tf.RefreshShop()
                for _wz in pairs(_tf.Clones) do
                    _tf.UpdateClone(_wz)
                end
            end
            _tf.SetFinisher = function(_wA, _wB)
                if not _wA then
                    return
                end
                local _wC = {"Finishers", "Equipped", _wA}
                if _tf.DefaultFinishers[_wA] == nil and _tf.DataReplion then
                    _tf.DefaultFinishers[_wA] = _tf.DataReplion:Get(_wC) == true
                end
                _tf.Finishers[_wA] = _wB and true or nil
                if _tf.DataReplion then
                    _tf.DataReplion:_set(_wC, _wB == true)
                end
                _tf.Save()
                _tf.RefreshShop()
            end
            _tf.GetCardType = function(_wD)
                local _wE = _se:FindFirstChild("Shop")
                local _wF = _wE and _wE:FindFirstChild("Holder") and _wE.Holder:FindFirstChild(
                    "Pages"
                )
                if _wF and _wF:FindFirstChild("Sword") and _wD:IsDescendantOf(_wF.Sword) then
                    return "Sword"
                end
                if _wF and _wF:FindFirstChild("Explosion") and _wD:IsDescendantOf(_wF.Explosion) then
                    return "Explosion"
                end
            end
            _tf.UpdateMultiDelete = function()
                local _wG = 0
                for _wH, _wI in pairs(_tf.Types) do
                    for _wJ, _wK in pairs(_tf.MultiDelete[_wI]) do
                        _wG += _wK
                    end
                end
                local _wL = _tf.Overlays.MultiDelete
                if _wL then
                    _wL.Visible = _tf.Status == "active"
                end
                local _wM = _se:FindFirstChild("Shop")
                local _wN = _wM and _wM:FindFirstChild("Holder") and _wM.Holder:FindFirstChild(
                    "DeleteItems"
                )
                _wN = _wN and _wN:FindFirstChild("Title")
                if _wN then
                    _wN.Text = _wG > 0 and "Delete Items (" .. _wG .. ")" or "Delete Items"
                end
            end
            _tf.GetDeleteList = function()
                local _wO = _se:FindFirstChild("Shop")
                _wO = _wO and _wO:FindFirstChild("Holder")
                _wO = _wO and _wO:FindFirstChild("DeleteItems")
                local _wP = _wO and _wO:FindFirstChild("List") and _wO.List:FindFirstChild(
                    "ContentsCanvas"
                )
                return _wP and _wP:FindFirstChild("ScrollingFrame")
            end
            _tf.SetDeleteCount = function(_wQ, _wR, _wS)
                local _wT = _tf.ShopItems[_wQ][_wR]
                local _wU = _wT and _tf.ShopState[_wT]
                if not _wU then
                    return
                end
                local _wV = math.clamp(_wS, 0, #_wU.ItemsMatching)
                _tf.MultiDelete[_wQ][_wR] = _wV > 0 and _wV or nil
                _tf.SetShopState(
                    _wT,
                    {InDeleteMulti = _wV, ForceHide = _wV > 0 and _wV == #_wU.ItemsMatching}
                )
                local _wW = _wQ .. "\000" .. _wR
                local _wX = _tf.MultiDeleteCards[_wW]
                if _wV == 0 then
                    if _wX then
                        _wX:Destroy()
                    end
                    _tf.MultiDeleteCards[_wW] = nil
                else
                    local _wY = _tf.GetDeleteList()
                    if _wY then
                        if not _wX or _wX.Parent ~= _wY then
                            local _wZ = _wY:FindFirstChildWhichIsA("UIListLayout")
                            _wZ = _wZ and _wZ:FindFirstChild("Template")
                            local _xa = _tf.ItemInfo[_wQ][_wR]
                            if not _wZ or not _xa then
                                return
                            end
                            _wX = _wZ:Clone()
                            _wX.Name = _wQ .. "_" .. _wR
                            _wX.Visible = true
                            _wX.Button.Label.Text = _xa.DisplayName or _xa.Name or _wR
                            _wX.Button.Item.Vector.Image = _xa.Icon or ""
                            local _xb = _tf.TradeInfo.SmallerSlotColors
                            local _xc = _xb[_xa.Rarity] or _xb.Default
                            _wX.Button.Item.Image = _xc.Image
                            _wX.Button.Item.HoverImage = _xc.HoverImage
                            _wX.Parent = _wY
                            _tf.MultiDeleteCards[_wW] = _wX
                            local function _xd()
                                _tf.SetDeleteCount(
                                    _wQ, _wR,
                                    (_tf.MultiDelete[_wQ][_wR] or 0) - 1
                                )
                            end
                            _wX.Button.Activated:Connect(_xd)
                            _wX.Button.Item.Activated:Connect(_xd)
                        end
                        _wX.Button.Item.Label.Text = "x" .. _wV
                    end
                end
                _tf.UpdateMultiDelete()
            end
            _tf.ClearMultiDelete = function()
                for _xe, _xf in pairs(_tf.Types) do
                    for _xg in pairs(_tf.MultiDelete[_xf]) do
                        local _xh = _tf.ShopItems[_xf][_xg]
                        if _xh and not _tf.Deleted[_xf][_xg] then
                            _tf.SetShopState(_xh, {InDeleteMulti = 0, ForceHide = false})
                        end
                    end
                end
                table.clear(_tf.MultiDelete.Sword)
                table.clear(_tf.MultiDelete.Explosion)
                for _xi, _xj in pairs(_tf.MultiDeleteCards) do
                    if _xj then
                        _xj:Destroy()
                    end
                    _tf.MultiDeleteCards[_xi] = nil
                end
                _tf.UpdateMultiDelete()
                if _tf.Status == "active" then
                    _tf.RefreshShop()
                end
            end
            _tf.ToggleMultiItem = function(_xk)
                if not _tf.Shop._multiDelete then
                    return
                end
                local _xl = _tf.GetCardType(_xk)
                local _xm = _xk:GetAttribute("Name")
                local _xn = _xl and _xm and _tf.ShopItems[_xl][_xm]
                if not (_xn and _tf.ShopState[_xn]) or _tf.Deleted[_xl][_xm] then
                    return
                end
                _tf.SetDeleteCount(
                    _xl, _xm, (_tf.MultiDelete[_xl][_xm] or 0) + 1
                )
            end
            _tf.HookMultiCard = function(_xo)
                if _tf.Status ~= "active" or not _xo:IsA("GuiButton") or not _tf.GetCardType(_xo) or _tf.CardConnections[_xo] then
                    return
                end
                _tf.CardConnections[_xo] = _xo.Activated:Connect(
                    function()
                        _tf.ToggleMultiItem(_xo)
                    end
                )
            end
            _tf.CloseMultiDelete = function()
                _tf.Shop._multiDelete = nil
                _tf.Shop:_updateMultiDeleteVisbility()
                _tf.Shop:_updateMultiDelete()
                _tf.ClearMultiDelete()
            end
            _tf.ConfirmMultiDelete = function()
                if not _tf.Shop._multiDelete then
                    return
                end
                local _xp = {}
                local _xq = 0
                for _xr, _xs in pairs(_tf.Types) do
                    for _xt, _xu in pairs(_tf.MultiDelete[_xs]) do
                        _xq += _xu
                        table.insert(_xp, {Type = _xs, Name = _xt, Quantity = _xu})
                    end
                end
                _tf.ConfirmDelete(_xp, "x" .. _xq .. " items", _tf.CloseMultiDelete)
            end
            _tf.HookMultiDelete = function(_xv)
                local _xw = _xv:FindFirstChild("Pages")
                local _xx = _xv:FindFirstChild("DeleteItems")
                local _xy = _xx and _xx:FindFirstChild("List") and _xx.List:FindFirstChild(
                    "Buttons"
                )
                local _xz = _tf.Shop
                _tf.Originals.CanDelete = _xz._canDelete
                _xz._canDelete = function()
                    return false
                end
                _tf.CloseMultiDelete()
                local _xA = _xz._updateMultiDelete
                _xz._updateMultiDelete = function(_xB)
                    if _tf.Status ~= "active" then
                        return _xA(_xB)
                    end
                    if not _xB._multiDelete then
                        _tf.ClearMultiDelete()
                        return
                    end
                    _tf.UpdateMultiDelete()
                end
                _tf.Originals.UpdateMultiDelete = _xA
                _tf.MakeOverlay(
                    "MultiDelete", _xy and _xy:FindFirstChild("Delete"), _tf.ConfirmMultiDelete
                )
                if _xw then
                    for _xC, _xD in _xw:GetDescendants() do
                        _tf.HookMultiCard(_xD)
                    end
                    _tf.Add(
                        _xw.DescendantAdded:Connect(
                            function(_xE)
                                task.defer(_tf.HookMultiCard, _xE)
                            end
                        )
                    )
                end
                _tf.UpdateMultiDelete()
            end
            _tf.HookShop = function()
                local _xF = _se:FindFirstChild("Shop")
                _xF = _xF and _xF:FindFirstChild("Holder")
                local _xG = _xF and _xF:FindFirstChild("InfoBG")
                if not _xF or not _xG then
                    return
                end
                for _xH, _xI in pairs(_tf.Types) do
                    local _xJ = _tf.Shop._inventoryPages[_xI]
                    local _xK = _xJ.MarkDirty
                    local function _xL(_xM)
                        local _xN = _tf.ShopState[_xM]
                        if not _xN or not _tf.ShopChanges[_xM] then
                            return
                        end
                        for _xO, _xP in pairs(_tf.ShopFields) do
                            local _xQ = _xN[_xP[1]]
                            if _tf.GetShopState(_xM, _xP[2]) ~= _xQ then
                                _tf.ApplyShopState(_xM, _xP[2], _xQ)
                            end
                        end
                        if _tf.ConsoleItems then
                            _tf.SyncConsoleItem(_xM)
                        end
                    end
                    _xJ.MarkDirty = function(_xR, _xS, _xT)
                        if _tf.Status == "active" then
                            if _xR then
                                _xL(_xR)
                            else
                                for _xU, _xV in pairs(_tf.Shop._virtualItems[_xI]) do
                                    _xL(_xV)
                                end
                            end
                        end
                        return _xK(_xR, _xS, _xT)
                    end
                    _tf.Originals["MarkDirty" .. _xI] = _xK
                end
                _tf.Add(
                    _xG.BuyButton.Activated:Connect(
                        function()
                            local _xW, _xX = _tf.GetSelected()
                            if _xW == "Sword" then
                                _tf.SelectSword(_xX)
                            elseif _xW == "Explosion" then
                                _tf.SelectExplosion(_xX)
                            end
                            task.defer(_tf.RefreshShop)
                        end
                    )
                )
                _tf.MakeOverlay(
                    "Favorite", _xF:FindFirstChild("Favorite"),
                    function()
                        local _xY, _xZ = _tf.GetSelected()
                        if _xY and _xZ then
                            _tf.ToggleFavorite(_xY, _xZ)
                            _tf.RefreshShop()
                        end
                    end
                )
                _tf.MakeOverlay(
                    "Delete", _xG:FindFirstChild("Delete"),
                    function()
                        if _rQ(1143) < 5866 then
                            local _ya, _yb, _yc = _tf.GetSelected()
                            if _ya and _yb and _yc and _tf.ShopState[_yc] then
                                _tf.PromptDelete(_ya, _yb)
                            end
                            return
                        end
                        while true do
                        end
                    end
                )
                local _yd = _se:FindFirstChild("SecretUpgrade")
                if _yd then
                    _tf.MakeOverlay(
                        "AwakenOpen", _xG:FindFirstChild("SecretUpgrade"),
                        function()
                            local _ye, _yf = _tf.GetSelected()
                            if _ye == "Sword" then
                                _tf.OpenAwaken(_yf)
                            end
                        end
                    )
                    _tf.MakeOverlay(
                        "Awaken", _yd.Main.Upgrade,
                        function()
                            _tf.AwakenSword(_tf.AwakenName)
                        end
                    )
                    _tf.Overlays.AwakenOpen.Visible = true
                    _tf.Overlays.Awaken.Visible = true
                end
                local _yg = _xG:FindFirstChild("Equips")
                _tf.MakeOverlay(
                    "Accessory", _yg and _yg:FindFirstChild("EquipAccessory"),
                    function()
                        if _rQ(2212) < 7940 then
                            local _yh, _yi = _tf.GetSelected()
                            if _yh == "Sword" and _tf.Sword == _yi then
                                _tf.SetAccessory(not _tf.Accessory)
                            end
                            return
                        end
                        while true do
                        end
                    end
                )
                _tf.MakeOverlay(
                    "Finisher", _yg and _yg:FindFirstChild("Finisher"),
                    function()
                        local _yj, _yk = _tf.GetSelected()
                        if _yj == "Sword" then
                            _tf.SetFinisher(_yk, not _tf.Finishers[_yk])
                        end
                    end
                )
                if _tf.Shop.itemSelected and _tf.Shop.itemSelected.Connect then
                    _tf.Add(
                        _tf.Shop.itemSelected:Connect(
                            function()
                                task.defer(_tf.RefreshShop)
                            end
                        )
                    )
                end
                _tf.HookMultiDelete(_xF)
            end
            _tf.SyncConsoleItem = function(_yl)
                local _ym = _tf.ConsoleItems[_yl.Type][_yl.Name]
                if not _ym or _tf.ShopItems[_yl.Type][_yl.Name] ~= _yl then
                    return
                end
                local _yn = _tf.ShopState[_yl]
                local _yo = _yn.ForceHide and 0 or #_yn.ItemsMatching
                _ym.Data.OwnedCopies:Set(_yo)
                _tf.ShopAPI:GetItemBaseOwnedState(_yl.Type, _yl.Name):SetTag(
                    "UnlockAll", _yo > 0
                )
                _tf.Console:UpdateItem(_ym.Data)
            end
            _tf.BindConsole = function(_yp, _yq)
                for _yr, _ys in getconnections(_yp.Activated) do
                    if _ys.Enabled then
                        _ys:Disable()
                        table.insert(_tf.ConsoleConnections, _ys)
                    end
                end
                _tf.Add(_yp.Activated:Connect(_yq))
            end
            _tf.HookConsole = function()
                local _yt = _tf.ShopAPI
                local _yu = _yt.ActiveVariant
                if not _yu then
                    return
                end
                _tf.Console = _yu
                _tf.ConsoleItems = {Sword = {}, Explosion = {}}
                _tf.ConsoleConnections = {}
                local _yv = _se.ControllerShop.Main
                for _yH, _yI in pairs(
                    {
                        SetEquipped = function(_yw, _yx, _yy)
                            if not _tf.ShopItems[_yx] then
                                return _tf.Originals.APISetEquipped(_yw, _yx, _yy)
                            end
                            local _yz = _tf.InventoryClient:GetItem(_yx, _yy)
                            _yz = _yz and _yz.Name or _yy
                            if not _tf.ShopItems[_yx][_yz] or _tf.Deleted[_yx][_yz] then
                                return false
                            end
                            if _yx == "Sword" then
                                _tf.SelectSword(_yz)
                            else
                                _tf.SelectExplosion(_yz)
                            end
                            return true
                        end,
                        ToggleFavorited = function(_yA, _yB)
                            local _yC = _yB.ItemInfo.ItemType
                            local _yD = _yB.ItemInfo.Name
                            if not _tf.ShopItems[_yC] then
                                return _tf.Originals.APIToggleFavorited(_yA, _yB)
                            end
                            _tf.ToggleFavorite(_yC, _yD)
                            return true
                        end,
                        ToggleSwordAccessory = function()
                            _tf.SetAccessory(not _tf.Accessory)
                        end,
                        RequestFinisherEquip = function(_yE, _yF)
                            _tf.SetFinisher(_yF.Name, not _tf.Finishers[_yF.Name])
                            return true
                        end,
                        ToggleSwordStyle = function()
                            local _yG = _tf.ItemInfo.Sword[_tf.Sword]
                            if _yG then
                                _yG = _yG.AnimationStyles[_tf.Accessory and "Accessory" or "Base"]
                            end
                            if _yG and #_yG > 0 then
                                _rU:SetAttribute(
                                    "AnimationStyle",
                                    _yG[(table.find(_yG, _rU:GetAttribute("AnimationStyle")) or 0) % #_yG + 1]
                                )
                            end
                        end,
                    }
                ) do
                    _tf.Originals["API" .. _yH] = _yt[_yH]
                    _yt[_yH] = _yI
                end
                local _yJ = _yv.DeleteItems.List.Buttons
                local _yK = nil
                for _yL, _yM in getconnections(_yJ.Cancel.Activated) do
                    local _yN = _yM.Enabled and _yM.Function
                    if _yN then
                        local _yO = _rX.Controllers.UI.ShopControllerAPI.Variants.Console
                        _yN = getfenv(_yM.Function).script == _yO
                    end
                    if _yN then
                        _yK = _yM
                        break
                    end
                end
                _tf.ConsoleCancel = _yK
                _tf.BindConsole(
                    _yJ.Delete,
                    function()
                        local _yP = {}
                        local _yQ = 0
                        for _yR, _yS in debug.getupvalue(_yu.GetDeletingItemState, 1) do
                            local _yT = _yS:Get()
                            local _yU = _yR.ItemInfo.ItemType
                            local _yV = _yR.ItemInfo.Name
                            if _yT > 0 and _tf.ShopItems[_yU] then
                                _yQ += _yT
                                table.insert(_yP, {Type = _yU, Name = _yV, Quantity = _yT})
                            end
                        end
                        _tf.ConfirmDelete(
                            _yP, "x" .. _yQ .. " items",
                            function()
                                if _yK then
                                    _yK:Fire()
                                end
                            end
                        )
                    end
                )
                _tf.BindConsole(
                    _yv.Pages.Sword.Right.UpgradeButton,
                    function()
                        local _yW, _yX = _tf.GetSelected()
                        if _yW == "Sword" then
                            _tf.OpenAwaken(_yX)
                        end
                    end
                )
                _tf.BindConsole(
                    _se.SecretUpgrade.Main.Upgrade,
                    function()
                        _tf.AwakenSword(_tf.AwakenName)
                    end
                )
                local _yY = _tf.Run
                local _yZ = os.clock() + 0.004
                for _za, _zb in pairs(_tf.Types) do
                    for _zc, _zd in pairs(_tf.ShopItems[_zb]) do
                        local _ze = table.clone(_zd.Item)
                        if _tf.ShopState[_zd].Virtual and _zb == "Sword" then
                            local _zf = _tf.ItemInfo.Sword[_zc]
                            _ze.Finisher = _zf.HasFinisher or nil
                            _ze.Accessory = _zf.AccessoryUnlockable or nil
                        end
                        local _zg = _yt:GetItemData(_zb, _yt:ParseItemKey(_zb, _ze))
                        _ze.Id = "UnlockAll:" .. _zb .. ":" .. _zc
                        _tf.ConsoleItems[_zb][_zc] = {
                            Data = _zg, Item = _ze, Favorite = _zg.IsFavorited:Get()
                        }
                        _zg.IsFavorited:Set(_tf.Favorites[_zb][_zc] == true)
                        _tf.SyncConsoleItem(_zd)
                        if os.clock() >= _yZ then
                            _rW.Heartbeat:Wait()
                            if _tf.Run ~= _yY or _tf.Status ~= "active" then
                                return
                            end
                            _yZ = os.clock() + 0.004
                        end
                    end
                    _tf.Add(
                        _tf.InventoryClient:OnInventoryChange(
                            _zb,
                            function()
                                task.defer(
                                    function()
                                        if _tf.Run ~= _yY or _tf.Status ~= "active" then
                                            return
                                        end
                                        for _zh, _zi in pairs(_tf.ShopItems[_zb]) do
                                            _tf.SyncConsoleItem(_zi)
                                        end
                                    end
                                )
                            end
                        )
                    )
                    local _zj = _tf[_zb]
                    if _zj then
                        _tf.SetEquipped(_zb, _zj)
                    end
                end
            end
            _tf.RestoreConsole = function()
                local _zk = _tf.Console
                if not _zk then
                    return
                end
                if _tf.ConsoleCancel then
                    _tf.ConsoleCancel:Fire()
                end
                for _zl, _zm in pairs({"SetEquipped", "ToggleFavorited", "ToggleSwordAccessory", "RequestFinisherEquip", "ToggleSwordStyle",}) do
                    _th("API" .. _zm, _tf.ShopAPI, _zm)
                end
                for _zn, _zo in pairs(_tf.ConsoleConnections) do
                    _zo:Enable()
                end
                for _zp, _zq in pairs(_tf.ConsoleItems) do
                    for _zr, _zs in pairs(_zq) do
                        _zs.Data.OwnedCopies:Set(
                            #_tf.InventoryClient:FindItemsWithKey(_zp, _zs.Data.ParsedItemKey)
                        )
                        _zs.Data.IsFavorited:Set(_zs.Favorite)
                        _tf.ShopAPI:GetItemBaseOwnedState(_zp, _zr):SetTag("UnlockAll", nil)
                        _zk:UpdateItem(_zs.Data)
                    end
                end
                _tf.Console = nil
                _tf.ConsoleItems = nil
                _tf.ConsoleConnections = nil
                _tf.ConsoleCancel = nil
            end
            _tf.OpenAwaken = function(_zt)
                local _zu = _tf.AwakenData[_zt]
                if not _zu then
                    return
                end
                _tf.AwakenName = _zt
                local _zv = _se.SecretUpgrade
                _zv:SetAttribute("ToAwaken", nil)
                local _zw = _zv.Main
                _zw.template1.vector.Image = _zu.Regular.Icon
                _zw.template2.vector.Image = _zu.Awakened.Icon
                _zw.template2.customs.c3.Visible = _zu.CustomSlash == true
                _zw.Progress.Fill.Size = UDim2.fromScale(1, 1)
                local _zx = _tf.AwakenData.Requirement
                _zw.Progress.Progress.Text = _zx .. "/" .. _zx
                require(_rX.ClientGameModules.GuiHandler):Open("SecretUpgrade")
            end
            _tf.DestroyOverlays = function()
                for _zy, _zz in pairs(_tf.Overlays) do
                    if _zz and _zz.Parent then
                        _zz:Destroy()
                    end
                end
                table.clear(_tf.Overlays)
            end
            _tf.ConfirmDelete = function(_zA, _zB, _zC)
                local _zD = _tf.Run
                _tf.DeletePrompt:PromptConfirmation(
                    {PromptType = "Single", Description = "Are you sure you want to delete " .. _zB .. "? This cannot be undone.",},
                    function(_zE)
                        if not _zE or _tf.Status ~= "active" or _tf.Run ~= _zD then
                            return
                        end
                        for _zF, _zG in pairs(_zA) do
                            _tf.DeleteItem(_zG.Type, _zG.Name, _zG.Quantity)
                        end
                        if _zC then
                            _zC()
                        end
                    end
                )
            end
            _tf.PromptDelete = function(_zH, _zI)
                if not _tf.DeletePrompt then
                    return _tf.DeleteItem(_zH, _zI)
                end
                local _zJ = _tf.ItemInfo[_zH] and _tf.ItemInfo[_zH][_zI]
                _tf.ConfirmDelete(
                    {{Type = _zH, Name = _zI}},
                    "x1 " .. tostring(_zJ and (_zJ.DisplayName or _zJ.Name) or _zI)
                )
            end
            _tf.AwakenSword = function(_zK)
                local _zL = _zK and _tf.AwakenData[_zK]
                local _zM = _zK and _tf.ShopItems.Sword[_zK]
                local _zN = _zL and _tf.ShopItems.Sword[_zL.Awakened.Value]
                local _zO = _zM and _tf.ShopState[_zM]
                if _tf.Status ~= "active" or not _zN or not _zO or #_zO.ItemsMatching == 0 then
                    return
                end
                _tf.AwakenName = nil
                local _zP = table.clone(_zO.ItemsMatching)
                table.remove(_zP)
                _tf.SetShopState(
                    _zM,
                    {
                        ItemsMatching = _zP, Owns = #_zP > 0,
                        Section = #_zP > 0 and "Owned" or "Unowned",
                        ForceHide = #_zP == 0,
                    }
                )
                local _zQ = _zL.Awakened.Value
                local _zR = table.clone(_tf.ShopState[_zN].ItemsMatching)
                table.insert(_zR, "UnlockAll:" .. _zQ)
                _tf.Deleted.Sword[_zQ] = nil
                _tf.SetShopState(
                    _zN, {ItemsMatching = _zR, Owns = true, Section = "Owned", ForceHide = false}
                )
                if _tf.Sword == _zK then
                    _tf.SelectSword(_zQ, false)
                end
                if _tf.Console then
                    _tf.Console.PageInfo.Sword.ItemState:Set(_tf.ConsoleItems.Sword[_zQ].Data)
                else
                    _tf.Shop:Select({type = "Sword", name = _zQ, data = _tf.GetSwordData(_zQ)})
                end
                require(_rX.ClientGameModules.GuiHandler):Open(
                    _tf.Console and "ControllerShop" or "Shop"
                )
                _tf.RefreshShop()
            end
            _tf.DeleteItem = function(_zS, _zT, _zU)
                if _tf.Status ~= "active" then
                    return
                end
                if _zS == "Emote" then
                    local _zV = _tf.EmoteItems[_zT]
                    if not _zV then
                        return
                    end
                    _tf.Deleted.Emote[_zT] = true
                    _tf.SetFavorite("Emote", _zT, false, false)
                    local _zW = _tf.EmoteCaller and _tf.EmoteCaller.Replion.Data.Inventory.Emote
                    if _zW and _zW[_zV.Id] then
                        _zW[_zV.Id] = nil
                        if _tf.EmoteView then
                            _tf.EmoteView.TriggerUpdate(_zV, "Remove")
                        end
                    end
                    for _zX, _zY in pairs(_tf.EquippedEmotes) do
                        if _zY == _zT then
                            _tf.EquippedEmotes[_zX] = nil
                        end
                    end
                    _tf.UpdateEmoteWheel()
                    _tf.Save()
                    return
                end
                local _zZ = _tf.ShopItems[_zS] and _tf.ShopItems[_zS][_zT]
                local _Aa = _zZ and _tf.ShopState[_zZ]
                if not _Aa then
                    return
                end
                local _Ab = table.clone(_Aa.ItemsMatching)
                local _Ac = 1
                local _Ad = math.min
                local _Ae = _zU or 1
                for _Af = _Ac, _Ad(_Ae, #_Ab) do
                    table.remove(_Ab)
                end
                _tf.SetShopState(_zZ, {ItemsMatching = _Ab, InDeleteMulti = 0})
                if #_Ab > 0 then
                    _tf.SetShopState(_zZ, {ForceHide = false})
                    _tf.RefreshShop()
                    return
                end
                _tf.Deleted[_zS][_zT] = true
                _tf.SetFavorite(_zS, _zT, false, false)
                _tf.SetShopState(_zZ, {Owns = false, Section = "Unowned", ForceHide = false})
                if _zS == "Sword" and _tf.Sword == _zT then
                    _tf.RestoreSword(true)
                elseif _zS == "Explosion" and _tf.Explosion == _zT then
                    _tf.RestoreExplosion(true)
                else
                    _tf.Save()
                end
                _tf.RefreshShop()
            end
            _tf.PatchSwords = function()
                if _tf.SwordsPatched then
                    return
                end
                local _Ag = rawget(_tf.Swords, "EquipSwordTo")
                local _Ah = _Ag and _sa and _sa(_Ag)
                if not _Ah or not _sb then
                    return
                end
                local _Ai = nil
                for _Aj, _Ak in pairs(_Ah) do
                    if typeof(_Ak) == "Instance" and _Ak.ClassName == "Players" then
                        _Ai = _Aj
                    elseif type(_Ak) == "table" and type(rawget(_Ak, "cancel")) == "function" and type(
                        rawget(_Ak, "begin")
                    ) == "function" then
                        _tf.SwordState = _Ak
                    end
                end
                if not _Ai and _Ah[3] == false and _Ah[4] == true then
                    _sb(_Ag, 3, _rV)
                    _Ai = 3
                end
                if _Ai and type(_Ah[_Ai + 1]) == "boolean" then
                    _sb(_Ag, _Ai + 1, false)
                end
                _tf.SwordsPatched = _Ai ~= nil
            end
            _tf.GetSwordData = function(_Al)
                local _Am = _tf.SwordData[_Al]
                if _Am then
                    return _Am
                end
                local _An = _tf.Swords
                _An = _An and _An:GetSword(_Al)
                if not _An then
                    _An = _rX.Shared.ReplicatedInstances:FindFirstChild("Swords")
                    _An = _An and _An:FindFirstChild("GetSword")
                    _An = _An and _An:Invoke(_Al)
                end
                if _An then
                    _tf.SwordData[_Al] = _An
                end
                return _An
            end
            _tf.GetSlash = function(_Ao)
                local _Ap = _tf.GetSwordData(_Ao)
                if not _Ap then
                    return
                end
                local _Aq = _Ap.SlashName or "SlashEffect"
                _tf.SwordFX:GetInstance(_Aq)
                return _Aq
            end
            _tf.RemoveSwords = function(_Ar, _As)
                if not _Ar then
                    return
                end
                for _At, _Au in _Ar:GetChildren() do
                    if _Au:IsA("Model") and _Au.Name ~= _As and _tf.GetSwordData(_Au.Name) then
                        _Au:Destroy()
                    end
                end
            end
            _tf.GetBlade = function()
                if _tf.BladeController then
                    return _tf.BladeController
                end
                if not getconnections or not _sa then
                    return
                end
                local _Av = _rX:FindFirstChild("Remotes") and _rX.Remotes:FindFirstChild("FireSwordInfo")
                if not _Av then
                    return
                end
                for _Aw, _Ax in getconnections(_Av.OnClientEvent) do
                    local _Ay = _Ax.Function and _sa(_Ax.Function)
                    if type(_Ay) == "table" then
                        for _Az, _AA in pairs(_Ay) do
                            if type(_AA) == "table" and type(_AA.SetSword) == "function" then
                                _tf.BladeController = _AA
                                return _AA
                            end
                        end
                    end
                end
            end
            _tf.PatchBlade = function(_AB)
                if not _AB or _tf.Originals.SetSword then
                    return
                end
                _tf.Originals.SetSword = _AB.SetSword
                _AB.SetSword = function(_AC, _AD)
                    if _tf.Status == "active" and _tf.Sword then
                        _AD = _tf.Sword
                    end
                    return _tf.Originals.SetSword(_AC, _AD)
                end
            end
            _tf.ApplySword = function(_AE)
                local _AF = _tf.GetCharacter()
                if not _AF or not _AE then
                    return
                end
                local _AG = _AF:FindFirstChildOfClass("Humanoid") or _AF:WaitForChild(
                    "Humanoid", 2
                )
                if not _AG or _AG.Health <= 0 or not _AF:FindFirstChild("HumanoidRootPart") then
                    return
                end
                if _tf.Sword and not _tf.SavedEquipped.Sword then
                    _tf.Originals.EquippedSword = _tf.GetRealEquipped("Sword")
                    _tf.SavedEquipped.Sword = true
                end
                _tf.PatchSwords()
                local _AH = _tf.SwordState
                if _AH then
                    _AH.cancel(_AF)
                end
                if _tf.Swords:EquipSwordTo(_AF, _AE) == false then
                    return
                end
                _tf.Slash = _tf.GetSlash(_AE) or _tf.Slash
                if not _tf.Accessory then
                    local _AI = _AF:FindFirstChild("SwordAccessories")
                    if _AI then
                        _AI:Destroy()
                    end
                end
                local _AJ = _tf.GetBlade()
                if _AJ then
                    _tf.PatchBlade(_AJ)
                    _AJ:SetSword(_AE)
                end
                if not _tf.Accessory then
                    task.defer(
                        function()
                            local _AK = _AF:FindFirstChild("SwordAccessories")
                            if _AK then
                                _AK:Destroy()
                            end
                        end
                    )
                end
                task.defer(_tf.RemoveSwords, _AF, _AE)
            end
            _tf.SetEquipped = function(_AL, _AM)
                if not _tf.SavedEquipped[_AL] then
                    _tf.Originals["Equipped" .. _AL] = _tf.GetRealEquipped(_AL)
                    _tf.SavedEquipped[_AL] = true
                end
                local _AN = _tf.ConsoleItems and _tf.ConsoleItems[_AL][_AM]
                _tf.InventoryReplion:_set(
                    {"Equipped", _AL},
                    _AN and _AN.Item or _tf.GetOwnedItem(_AL, _AM) or {
                        Name = _AM, Id = "UnlockAll:" .. _AL .. ":" .. _AM
                    }
                )
                if _tf.Shop and _tf.Shop._selectedItem then
                    _tf.Shop:Select(_tf.Shop._selectedItem, true)
                end
            end
            _tf.WatchSword = function(_AO)
                if not _AO then
                    return
                end
                _tf.Add(
                    _AO.DescendantAdded:Connect(
                        function(_AP)
                            local _AQ = _tf.Sword
                            if _tf.Status ~= "active" or not _AQ then
                                return
                            end
                            local _AR = _AP:FindFirstAncestorOfClass("Model")
                            while _AR and _AR.Parent ~= _AO do
                                _AR = _AR:FindFirstAncestorOfClass("Model")
                            end
                            if not _AR or not _AR:GetAttribute("_equippedSword") or _AR.Name == _AQ then
                                return
                            end
                            if _AP:IsA("BasePart") or _AP:IsA("Decal") then
                                _AP.Transparency = 1
                            elseif _AP:IsA("ParticleEmitter") or _AP:IsA("Trail") then
                                _AP.Enabled = false
                                _AP:Clear()
                            elseif _AP:IsA("Beam") or _AP:IsA("Fire") or _AP:IsA("Smoke") or _AP:IsA(
                                "Sparkles"
                            ) or _AP:IsA("Light") then
                                _AP.Enabled = false
                            end
                        end
                    )
                )
                _tf.Add(
                    _AO:GetAttributeChangedSignal("CurrentlyEquippedSword"):Connect(
                        function()
                            local _AS = _tf.Sword
                            if _tf.Status == "active" and _AS and _AO:GetAttribute("CurrentlyEquippedSword") ~= _AS then
                                task.defer(_tf.ApplySword, _AS)
                            end
                        end
                    )
                )
                local _AT = _AO:FindFirstChildOfClass("Humanoid") or _AO:WaitForChild(
                    "Humanoid", 2
                )
                if _AT then
                    _tf.Add(
                        _AT.HealthChanged:Connect(
                            function(_AU)
                                local _AV = _tf.Sword
                                if _tf.Status == "active" and _AU > 0 and _AV then
                                    task.defer(_tf.ApplySword, _AV)
                                end
                            end
                        )
                    )
                end
            end
            _tf.ClearCloneTracks = function(_AW)
                if not (_rR > 6642) then
                    _AW.Data = nil
                    for _AX, _AY in pairs(_AW.OriginalTracks) do
                        if _AW.Animator and _AW.Animator.Parent then
                            _AX:Play(0, _AY.Weight, _AY.Speed)
                        end
                    end
                    table.clear(_AW.OriginalTracks)
                    for _AZ, _Ba in pairs(_AW.Tracks) do
                        _Ba:Stop(0)
                        _Ba:Destroy()
                    end
                    table.clear(_AW.Tracks)
                    return
                end
                while true do
                end
            end
            _tf.PlayCloneTrack = function(_Bb, _Bc)
                local _Bd = _tf.Clones[_Bb]
                if not _Bd or not _Bd.Data or not _Bc.IsPlaying then
                    return
                end
                for _Be, _Bf in pairs(_Bd.Tracks) do
                    if _Bc == _Bf then
                        return
                    end
                end
                local _Bg = _Bc.Animation and _tf.CloneAnimationTypes[_Bc.Animation.AnimationId]
                if not _Bg then
                    return
                end
                local _Bh = _sp.Animation.SwordAPI:GetAnimations(
                    _Bb, _Bg, _Bd.Data.AnimationType, _Bd.Data.SwordType
                )[1]
                if not _Bh or _Bh.AnimationId == _Bc.Animation.AnimationId then
                    return
                end
                local _Bi = _Bd.Tracks[_Bh]
                if not _Bi then
                    _Bi = _Bd.Animator:LoadAnimation(_Bh)
                    _Bd.Tracks[_Bh] = _Bi
                end
                local _Bj = _Bc.WeightTarget
                if _Bc.Looped then
                    _Bd.OriginalTracks[_Bc] = {Weight = _Bj, Speed = _Bc.Speed}
                end
                _Bi.Priority = _Bc.Priority
                _Bi.Looped = _Bc.Looped
                _Bi:Play(0, _Bj, _Bc.Speed)
                if _Bi.Length > 0 then
                    _Bi.TimePosition = math.min(_Bc.TimePosition, _Bi.Length)
                end
                _Bc:Stop(0)
            end
            _tf.UpdateClone = function(_Bk)
                local _Bl = _tf.Clones[_Bk]
                if not _Bl or _Bl.Thread or _tf.Status ~= "active" or not _tf.Sword then
                    return
                end
                local _Bm = _Bk:FindFirstChildOfClass("Humanoid")
                local _Bn = _Bm and _Bm:FindFirstChildOfClass("Animator")
                if not _Bn or not _Bk:FindFirstChild("Torso") or not _Bk:FindFirstChild("Left Arm") or not _Bk:FindFirstChild(
                    "Right Arm"
                ) then
                    return
                end
                if _Bl.Model and _Bl.Model.Parent == _Bk and _Bl.Name == _tf.Sword and _Bl.Accessory == _tf.Accessory then
                    for _Bo, _Bp in _Bk:GetChildren() do
                        if _Bp ~= _Bl.Model and _Bp:GetAttribute("_equippedSword") then
                            _Bp:Destroy()
                        end
                    end
                    return
                end
                _Bl.Thread = task.defer(
                    function()
                        local _Bq = _tf.Sword
                        local _Br = _tf.Accessory
                        _tf.ClearCloneTracks(_Bl)
                        local _Bs = _tf.GetSwordData(_Bq)
                        local _Bt, _Bu = pcall(
                            _tf.Swords.ForceEquipSwordTo, _tf.Swords, _Bk, _Bq, nil, _Br
                        )
                        if _tf.Clones[_Bk] ~= _Bl then
                            return
                        end
                        if not _Bt or not _Bu or not _Bs then
                            _Bl.Thread = nil
                            return
                        end
                        local _Bv = _Bl
                        local _Bw = _Bl
                        _Bl.Model = _Bu
                        _Bv.Name = _Bq
                        _Bw.Accessory = _Br
                        local _Bx = _Bl
                        local _By = _Bn
                        _Bl.Data = _Bs
                        _Bx.Animator = _By
                        if not _Bl.Connections.Animation then
                            _Bl.Connections.Animation = _Bn.AnimationPlayed:Connect(
                                function(_Bz)
                                    _tf.PlayCloneTrack(_Bk, _Bz)
                                end
                            )
                        end
                        for _BA, _BB in _Bn:GetPlayingAnimationTracks() do
                            _tf.PlayCloneTrack(_Bk, _BB)
                        end
                        _Bl.Thread = nil
                        _tf.UpdateClone(_Bk)
                    end
                )
            end
            _tf.ClearClone = function(_BC, _BD)
                local _BE = _tf.Clones[_BC]
                if not _BE then
                    return
                end
                _tf.Clones[_BC] = nil
                _sz(_BE.Connections)
                _sz(_BE.Thread)
                _tf.ClearCloneTracks(_BE)
                if _BD and _BE.Model and _BC.Parent then
                    local _BF = _BC:GetAttribute("EquippedSword") or _BE.OriginalSword
                    if _BF then
                        task.defer(
                            function()
                                if _BC.Parent and not _tf.Clones[_BC] then
                                    _tf.Swords:ForceEquipSwordTo(
                                        _BC, _BF, nil, _BE.OriginalAccessory
                                    )
                                end
                            end
                        )
                    end
                end
            end
            _tf.WatchClone = function(_BG)
                local _BH = _tf.Status ~= "active"
                local _BI
                if _BH then
                    _BI = _BH
                else
                    local _BJ = _rU.Name
                    _BI = _BG:GetAttribute("EncryptedCloneOwner") ~= _BJ
                end
                if _BI or _tf.Clones[_BG] then
                    return
                end
                if not _tf.CloneAnimationTypes then
                    local _BK = {}
                    for _BL, _BM in _rX.Shared.SwordAPI.Collection:GetDescendants() do
                        if _BM:IsA("Animation") then
                            for _BN, _BO in pairs({"Idle", "Parry", "GrabParry", "SuccessParry"}) do
                                if _BM:GetAttribute(_BO) then
                                    local _BP = _BK[_BM.AnimationId]
                                    local _BQ = _BM.AnimationId
                                    local _BR = _BP == nil and _BO
                                    local _BS
                                    if _BR then
                                        _BS = _BR
                                    else
                                        _BS = _BP == _BO and _BO
                                    end
                                    _BS = _BS or false
                                    _BK[_BQ] = _BS
                                    break
                                end
                            end
                        end
                    end
                    _tf.CloneAnimationTypes = _BK
                end
                local _BT = {
                    Connections = {}, Tracks = {}, OriginalTracks = {},
                    OriginalSword = _BG:GetAttribute("EquippedSword"),
                    OriginalAccessory = _BG:GetAttribute("HasAccessoryEquipped") == true,
                }
                _tf.Clones[_BG] = _BT
                _BT.Connections.Loaded = _BG.DescendantAdded:Connect(
                    function(_BU)
                        local _BV = _BU:IsA("Animator")
                        local _BW
                        if _BV then
                            _BW = _BV
                        else
                            local _BX = _BU.Parent == _BG
                            if _BX then
                                _BW = not _BT.Model or _BU:GetAttribute("_equippedSword")
                            else
                                _BW = _BX
                            end
                        end
                        if _BW then
                            task.defer(_tf.UpdateClone, _BG)
                        end
                    end
                )
                _tf.UpdateClone(_BG)
            end
            _tf.WatchEmotes = function(_BY)
                local _BZ
                if _BY then
                    _BZ = _BY:FindFirstChildOfClass("Humanoid") or _BY:WaitForChild(
                        "Humanoid", 2
                    )
                else
                    _BZ = _BY
                end
                if not _BZ then
                    return
                end
                _tf.Add(
                    _BZ:GetPropertyChangedSignal("MoveDirection"):Connect(
                        function()
                            if _BZ.MoveDirection ~= Vector3.zero and _tf.EmoteTrove then
                                _tf.StopEmote()
                            end
                        end
                    )
                )
            end
            _tf.SelectSword = function(_Ca, _Cb)
                if not _Ca or _tf.Deleted.Sword[_Ca] then
                    return
                end
                _tf.Sword = _Ca
                _tf.Slash = _tf.GetSlash(_Ca)
                _sp.Animation.PreloadSword(_Ca)
                _tf.SetEquipped("Sword", _Ca)
                _tf.PatchParrySuccess()
                for _Cc, _Cd in game:GetService("CollectionService"):GetTagged("EncryptedClone") do
                    _tf.WatchClone(_Cd)
                    _tf.UpdateClone(_Cd)
                end
                task.defer(
                    function()
                        if _tf.Status == "active" and _tf.Sword == _Ca then
                            _tf.ApplySword(_Ca)
                        end
                    end
                )
                if _Cb ~= false then
                    _tf.Save()
                end
            end
            _tf.RestoreSword = function(_Ce)
                local _Cf = _tf.Defaults.Sword or "Base Sword"
                _tf.Sword = nil
                _tf.Slash = nil
                if _tf.SavedEquipped.Sword then
                    _tf.InventoryReplion:_set({"Equipped", "Sword"}, _tf.Originals.EquippedSword)
                    _tf.Originals.EquippedSword = nil
                    _tf.SavedEquipped.Sword = nil
                end
                _tf.ApplySword(_Cf)
                if _Ce then
                    _tf.Save()
                end
                for _Cg in pairs(_tf.Clones) do
                    _sE(_tf.ClearClone, _Cg, true)
                end
            end
            _tf.SelectExplosion = function(_Ch, _Ci)
                if not _Ch or _tf.Deleted.Explosion[_Ch] then
                    return
                end
                _tf.Explosion = _Ch
                _tf.SetEquipped("Explosion", _Ch)
                _rU:SetAttribute("CurrentlyEquippedExplosion", _Ch)
                local _Cj = _tf.GetCharacter()
                if _Cj then
                    _Cj:SetAttribute("CurrentlyEquippedExplosion", _Ch)
                end
                if _Ci ~= false then
                    _tf.Save()
                end
            end
            _tf.RestoreExplosion = function(_Ck)
                local _Cl = _tf.Defaults.Explosion or "Explosion Normal"
                _tf.Explosion = nil
                if _tf.SavedEquipped.Explosion then
                    _tf.InventoryReplion:_set(
                        {"Equipped", "Explosion"}, _tf.Originals.EquippedExplosion
                    )
                    _tf.Originals.EquippedExplosion = nil
                    _tf.SavedEquipped.Explosion = nil
                end
                _rU:SetAttribute("CurrentlyEquippedExplosion", _Cl)
                local _Cm = _tf.GetCharacter()
                if _Cm then
                    _Cm:SetAttribute("CurrentlyEquippedExplosion", _Cl)
                end
                if _Ck then
                    _tf.Save()
                end
            end
            _tf.PatchExplosion = function()
                if not _tf.VFX or _tf.Originals.PlayExplosion then
                    return
                end
                _tf.Originals.PlayExplosion = _tf.VFX.PlayExplosion
                _tf.VFX.PlayExplosion = function(_Cn, _Co, _Cp, _Cq, _Cr, _Cs, _Ct)
                    if _tf.Status == "active" and _tf.Explosion and _Ct and _Cs == _rU.Character then
                        _Co = _tf.Explosion
                    end
                    if _tf.Status == "active" and _Ct and _Cs == _rU.Character and _tf.Sword and _tf.Finishers[_tf.Sword] and _tf.FinishersController then
                        local _Cu = _Cr and _Cr:FindFirstChild("HumanoidRootPart")
                        local _Cv = workspace:FindFirstChild("Alive")
                        local _Cw = _Cv and _Cv:GetChildren() or {}
                        local _Cx = 0
                        for _Cy, _Cz in pairs(_Cw) do
                            if _Cz ~= _Cr then
                                _Cx += 1
                            end
                        end
                        if _Cu and _Cv and _Cx <= 1 then
                            _tf.FinishersController:PlayFinisher(
                                _tf.Sword, _Cs, _Cr, _Cu.CFrame, workspace:GetServerTimeNow()
                            )
                        end
                    end
                    return _tf.Originals.PlayExplosion(_Cn, _Co, _Cp, _Cq, _Cr, _Cs, _Ct)
                end
            end
            _tf.PatchParrySuccess = function()
                if not hookfunction or not getconnections or not _sc then
                    return
                end
                local _CA = _rX:FindFirstChild("Remotes")
                local _CB = _sd.FlyteSwordEffects or {}
                _sd.FlyteSwordEffects = _CB
                local function _CC(_CD, _CE)
                    if _tf.Originals[_CD] or not _CE then
                        return false
                    end
                    for _CF, _CG in getconnections(_CE) do
                        if _CG.Function and (_sc(_CG.Function).name == "parrySuccessAll" or _CB[_CD] == _CG.Function) then
                            _CB[_CD] = _CG.Function
                            _tf.Originals[_CD .. "Target"] = _CG.Function
                            _tf.Originals[_CD] = hookfunction(
                                _CG.Function,
                                function(...)
                                    local _CH = {...};
                                    if _tf.Status == "active" and _tf.Sword and (tostring(
                                        _CH[4]
                                    ) == _rU.Name or type(_CH[4]) == "table" and _tf.Clones[_CH[4].Character]) then
                                        local _CI = _tf.Slash;
                                        if _CI then
                                            _CH[1] = _CI;
                                            _CH[3] = _tf.Sword;
                                        end;
                                    end;
                                    return _tf.Originals[_CD](unpack(_CH));
                                end
                            )
                            return true
                        end
                    end
                    return false
                end
                local _CJ = _CA and _CA:FindFirstChild("ParrySuccessAll")
                _CC("Parry_All_Func", _CJ and _CJ.OnClientEvent)
                _CA = _CA and _CA:FindFirstChild("ParrySuccessClient")
                if _CA then
                    _CA = _CA:IsA("BindableEvent") and _CA.Event or _CA.OnClientEvent
                end
                _CC("Parry_Client_Func", _CA)
            end
            _tf.StopEmote = function()
                if _tf.EmoteTrove then
                    _tf.EmoteTrove:Destroy()
                    _tf.EmoteTrove = nil
                end
                local _CK = _rU.Character
                if _CK then
                    _CK:SetAttribute("Emoting", nil)
                end
            end
            _tf.PlayEmote = function(_CL)
                local _CM = _tf.EmotesFolder:FindFirstChild(_CL)
                local _CN = _tf.GetCharacter()
                local _CO = _CN and _CN:FindFirstChildOfClass("Humanoid")
                if not _CM or not _CN or not _CO or _CO.MoveDirection.Magnitude > 0 then
                    return
                end
                _tf.StopEmote()
                _tf.EmoteTrove = _tf.Trove.new()
                _CN:SetAttribute("Emoting", _CM:GetAttribute("EmoteName") or _CM.Name)
                _tf.EmotesShared:Play(
                    _CN, _tf.EmoteTrove, _CM.Name, true, workspace:GetServerTimeNow(),
                    1, nil, false
                )
            end
            _tf.PatchEmotes = function()
                if _tf.Originals.EmotePlay then
                    return
                end
                _tf.Originals.EmotePlay = _tf.EmoteController.Play
                _tf.EmoteController.Play = function(_CP, _CQ, _CR)
                    local _CS = _tf.Status == "active" and _CQ and _tf.EmotesFolder:FindFirstChild(
                        _CQ
                    )
                    if _CS and _CS.AnimationId ~= "" and _CS.AnimationId ~= "rbxassetid://0" then
                        return _tf.PlayEmote(_CQ)
                    end
                    return _tf.Originals.EmotePlay(_CP, _CQ, _CR)
                end
                for _CT, _CU in pairs({"UpdateHolderEmotes", "UpdateMenuContentEmotes"}) do
                    local _CV = _CU
                    _tf.Originals[_CV] = _tf.EmoteWheel[_CV]
                    _tf.EmoteWheel[_CV] = function(_CW, ...)
                        local _CX = _tf.Originals[_CV]
                        local _CY = table.pack(...)
                        _CY.n = 2 + _CY.n - 1
                        table.move(_CY, 1, _CY.n, 2, _CY)
                        _CY[1] = _CW
                        local _CZ = _CX(table.unpack(_CY, 1, _CY.n))
                        if _tf.Status == "active" then
                            _tf.RefreshEmotes()
                        end
                        return _CZ
                    end
                end
            end
            _tf.GetEmoteSlot = function()
                if _tf.EmoteWheel.type == "Menu" then
                    return math.clamp(
                        tonumber(_tf.EmoteWheel.selected) or 1, 1,
                        24
                    )
                end
                return math.clamp(
                    tonumber(_tf.EmoteWheel.selected) or _tf.SelectedSlot or 1,
                    1, 8
                ) + ((tonumber(_tf.EmoteWheel.page) or 1) - 1) * 8
            end
            _tf.SetEmoteButton = function(_Da, _Db)
                local _Dc = _tf.EmotesFolder:FindFirstChild(_Db)
                if not _Dc then
                    return
                end
                local _Dd = _Dc:GetAttribute("EmoteName") or _Dc.Name
                local _De = _Dc:GetAttribute("Icon") or ""
                local _Df = _se:FindFirstChild("EmoteWheel")
                local _Dg = _Df and _Df:FindFirstChild("Wheel")
                _Df = _Df and _Df:FindFirstChild("Menu")
                local _Dh = 1
                local _Di = math.floor((_Da - 1) / 8) + _Dh
                _Dg = _Dg and _Dg:FindFirstChild("Holder")
                _Df = _Df and _Df:FindFirstChild("Content")
                local _Dj = {}
                local _Dk = _Di == (tonumber(_tf.EmoteWheel.page) or 1) and _Dg and _Dg:FindFirstChild(
                    tostring((_Da - 1) % 8 + 1)
                )
                _Df = _Df and _Df:FindFirstChild(tostring(_Da))
                _Dj[1] = _Dk
                _Dj[2] = _Df
                for _Dl, _Dm in pairs(_Dj) do
                    if _Dm then
                        _Dm:SetAttribute("EmoteId", _Db)
                        _Dm:SetAttribute("EmoteName", _Dd)
                        local _Dn = _Dm:FindFirstChild("Vector")
                        if _Dn then
                            _Dn.Image = _De
                        elseif _Dm:IsA("ImageButton") then
                            _Dm.Image = _De
                        end
                        local _Do = _Dm:FindFirstChild("Title") or _Dm:FindFirstChild("ItemName") or _Dm:FindFirstChild(
                            "Text"
                        )
                        if _Do and _Do:IsA("TextLabel") then
                            _Do.Text = _Dd
                        end
                    end
                end
            end
            _tf.RefreshEmotes = function()
                for _Dp, _Dq in pairs(_tf.EquippedEmotes) do
                    _tf.SetEmoteButton(tonumber(_Dp) or _Dp, _Dq)
                end
            end
            _tf.UpdateEmoteWheel = function()
                local _Dr = _tf.Originals.UpdateHolderEmotes
                local _Ds = _tf.Originals.UpdateMenuContentEmotes
                if _Dr then
                    _Dr(_tf.EmoteWheel)
                else
                    _tf.EmoteWheel:UpdateHolderEmotes()
                end
                if _Ds then
                    _Ds(_tf.EmoteWheel)
                else
                    _tf.EmoteWheel:UpdateMenuContentEmotes()
                end
                _tf.EmoteWheel:updateCenterText()
                _tf.RefreshEmotes()
            end
            _tf.ApplyEmote = function(_Dt, _Du)
                local _Dv = tonumber(_Dt) or _tf.GetEmoteSlot()
                if not _Du or _tf.Deleted.Emote[_Du] or not _tf.EmotesFolder:FindFirstChild(_Du) then
                    return
                end
                _tf.SelectedSlot = _Dv
                _tf.EquippedEmotes[_Dv] = _Du
                _tf.UpdateEmoteWheel()
                _tf.Save()
            end
            _tf.GetEmoteScroller = function()
                if _tf.EmoteContainer then
                    return _tf.EmoteContainer
                end
                local _Dw = _se:FindFirstChild("EmoteWheel")
                _Dw = _Dw and _Dw:FindFirstChild("List")
                return _Dw and _Dw:FindFirstChild("Content")
            end
            _tf.LoadEmotes = function()
                local _Dx = _tf.InventoryClient:GetInventory().Emote or {}
                if _tf.EmoteCatalogLoaded then
                    return _Dx
                end
                table.clear(_tf.EmoteItems)
                table.clear(_tf.EmoteItemsList)
                table.clear(_tf.EmoteDisplays)
                table.clear(_tf.EmoteItemKeys)
                local _Dy = {}
                for _Dz, _DA in pairs(_Dx) do
                    if not _tf.IsUnlockItem(_DA) then
                        _Dy[_DA.Name] = true
                    end
                end
                local _DB = 0.001
                local _DC = os.clock() + _DB
                for _DD, _DE in _tf.EmotesFolder:GetChildren() do
                    local _DF = _tf.ItemInfo.Emote[_DE.Name]
                    if _DE:IsA("Animation") and _DF then
                        _tf.EmoteDisplays[_DF.DisplayName or _DF.Name] = _DE.Name
                    end
                    if _DE:IsA("Animation") and not _Dy[_DE.Name] and _DF and type(_DF.Icon) == "string" and _DF.Icon ~= "" and _DF.Icon ~= "rbxassetid://0" and _DF.Icon ~= _DE.AnimationId then
                        local _DG = {
                            Name = _DE.Name, Id = "UnlockAll:Emote:" .. _DE.Name, CreatedAt = 0
                        }
                        _tf.EmoteItems[_DE.Name] = _DG
                        table.insert(_tf.EmoteItemsList, _DG)
                        local _DH = {"Id"}
                        local _DI = _DG.Id
                        _tf.EmoteItemKeys[_tf.InventoryShared:ItemToKey("Emote", _DG, _DH)] = _DI
                    end
                    if _DC <= os.clock() then
                        _rW.Heartbeat:Wait()
                        _DC = os.clock() + 0.001
                    end
                end
                _tf.EmoteCatalogLoaded = true
                return _Dx
            end
            _tf.FillEmoteInventory = function()
                if _tf.EmotesReady or _tf.EmoteBuilding or not _tf.EmoteView then
                    return
                end
                _tf.EmoteBuilding = true
                _tf.EmoteBuildToken = _tf.EmoteBuildToken + 1
                local _DJ = _tf.EmoteBuildToken
                task.spawn(
                    function()
                        local _DK = _tf.EmoteItemsList
                        local _DL = _tf.EmoteInventory
                        local _DM = _tf.EmoteBuildIndex
                        while _DM <= #_DK and _tf.EmoteBuildToken == _DJ do
                            local _DN = os.clock() + 0.001
                            while true do
                                local _DO = _DK[_DM]
                                if not _DL[_DO.Id] and not _tf.Deleted.Emote[_DO.Name] then
                                    _DL[_DO.Id] = _DO
                                    _tf.EmoteView.TriggerUpdate(_DO, "Insert")
                                end
                                _DM += 1
                                if not (_DM > #_DK or os.clock() >= _DN) then
                                    continue
                                end
                                break
                            end
                            _tf.EmoteBuildIndex = _DM
                            if _DM <= #_DK then
                                _rW.Heartbeat:Wait()
                            end
                        end
                        if _tf.EmoteBuildToken == _DJ then
                            _tf.EmoteBuilding = false
                            _tf.EmotesReady = _DM > #_DK
                        end
                    end
                )
            end
            _tf.PatchInventory = function(_DP)
                if _tf.Originals.CreateInventory then
                    return
                end
                local _DQ = _tf.EmoteSource
                if not _DQ or not _DQ.Parent then
                    _DQ = _se:FindFirstChild("EmoteWheel")
                    _DQ = _DQ and _DQ:FindFirstChild("List")
                    _DQ = _DQ and _DQ:FindFirstChild("Content")
                    _tf.EmoteSource = _DQ
                end
                if not _DQ then
                    return
                end
                if not _tf.EmoteContainer then
                    local _DR = {}
                    for _DS, _DT in _DQ:GetDescendants() do
                        if _DT:IsA("GuiButton") then
                            _DR[_DT] = _DT.Archivable
                            _DT.Archivable = false
                        end
                    end
                    _tf.EmoteContainer = _DQ:Clone()
                    for _DU, _DV in pairs(_DR) do
                        _DU.Archivable = _DV
                    end
                    _tf.EmoteContainer.Name = "UnlockAllContent"
                    _tf.EmoteContainer.Visible = false
                    _tf.EmoteInventory = table.clone(_DP)
                    local _DW = _tf.InventoryShared.CreateFakeReplion()
                    _DW.Data = {Inventory = {Emote = _tf.EmoteInventory}}
                    _tf.EmoteCaller = {Replion = _DW}
                end
                _tf.Originals.EmoteFindItemsWithKey = _tf.InventoryClient.FindItemsWithKey
                _tf.Originals.EmoteGetItem = _tf.InventoryClient.GetItem
                _tf.InventoryClient.FindItemsWithKey = function(_DX, _DY, _DZ, ...)
                    local _Ea = _DY == "Emote" and _tf.EmoteItemKeys[_DZ]
                    if _tf.Status == "active" and _Ea then
                        return {_Ea}
                    end
                    local _Eb = _tf.Originals.EmoteFindItemsWithKey
                    local _Ec = table.pack(...)
                    _Ec.n = 4 + _Ec.n - 1
                    table.move(_Ec, 1, _Ec.n, 4, _Ec)
                    _Ec[1] = _DX
                    _Ec[2] = _DY
                    _Ec[3] = _DZ
                    return _Eb(table.unpack(_Ec, 1, _Ec.n))
                end
                _tf.InventoryClient.GetItem = function(_Ed, _Ee, _Ef, ...)
                    local _Eg = _Ee == "Emote" and tostring(_Ef):match("^UnlockAll:Emote:(.+)$")
                    if _tf.Status == "active" and _Eg and _tf.EmoteItems[_Eg] then
                        return _tf.EmoteItems[_Eg]
                    end
                    local _Eh = _tf.ConsoleItems and _tf.ConsoleItems[_Ee]
                    local _Ei = _Eh and tostring(_Ef):match("^UnlockAll:" .. _Ee .. ":(.+)$")
                    if _tf.Status == "active" and _Ei and _Eh[_Ei] then
                        return _Eh[_Ei].Item
                    end
                    local _Ej = _tf.Originals.EmoteGetItem
                    local _Ek = table.pack(...)
                    _Ek.n = 4 + _Ek.n - 1
                    table.move(_Ek, 1, _Ek.n, 4, _Ek)
                    _Ek[1] = _Ed
                    _Ek[2] = _Ee
                    _Ek[3] = _Ef
                    return _Ej(table.unpack(_Ek, 1, _Ek.n))
                end
                local _El = _tf.EmoteContainer
                _El.Position = _DQ.Position
                _El.Size = _DQ.Size
                _El.Active = _DQ.Active
                _El.Visible = false
                _tf.EmoteContainer.Parent = _DQ.Parent
                _tf.EmoteOriginal = _DQ
                _tf.OriginalPosition = _DQ.Position
                _tf.OriginalSize = _DQ.Size
                _tf.OriginalActive = _DQ.Active
                _tf.OriginalVisible = _DQ.Visible
                _DQ.Visible = false
                _DQ.Position = UDim2.fromOffset(-100000, -15)
                _DQ.Active = false
                _tf.Originals.CreateInventory = _tf.InventoryController.CreateInventory
                _tf.InventoryController.CreateInventory = function(_Em, _En)
                    if _tf.Status == "active" and _En.InventoryType == "Emote" then
                        local _Eo = table.clone(_En)
                        _Eo.Caller = _tf.EmoteCaller
                        _Eo.Container = _tf.EmoteContainer
                        _Eo.WatchOnChange = false
                        _Eo.FindItemsWithKey = function(_Ep, _Eq)
                            local _Er = _Ep == "Emote" and _tf.EmoteItemKeys[_Eq]
                            if _Er then
                                return _tf.EmoteInventory[_Er] and {_Er} or {}
                            end
                            return _tf.InventoryShared:FindItemsWithKey(_tf.EmoteCaller, _Ep, _Eq)
                        end
                        local _Es = _Eo.OnSlotCreated
                        _Eo.OnSlotCreated = function(_Et, _Eu, _Ev, _Ew, _Ex)
                            if _Es then
                                _Es(_Et, _Eu, _Ev, _Ew, _Ex)
                            end
                            if _Eu and _Eu.Name and _Ew and _Ex then
                                if _tf.EmoteItems[_Eu.Name] and getconnections then
                                    for _Ey, _Ez in getconnections(_Ew.Activated) do
                                        _Ez:Disconnect()
                                    end
                                end
                                _Ex:Add(
                                    _Ew.Activated:Connect(
                                        function()
                                            local _EA = _Eu.Name
                                            task.defer(_tf.ApplyEmote, _tf.GetEmoteSlot(), _EA)
                                        end
                                    )
                                )
                            end
                        end
                        _tf.EmoteView = _tf.Originals.CreateInventory(_Em, _Eo)
                        return _tf.EmoteView
                    end
                    return _tf.Originals.CreateInventory(_Em, _En)
                end
                if not _tf.EmoteView then
                    local _EB = {}
                    local _EC = _DQ.Parent:FindFirstChild("SearchFrame")
                    if _EC and getconnections then
                        _EB[_EC.Search.MouseButton1Click] = {}
                        _EB[_EC.SearchBG.SearchInput.FocusLost] = {}
                        for _ED, _EE in pairs(_EB) do
                            for _EF, _EG in getconnections(_ED) do
                                if _EG.Function then
                                    _EE[_EG.Function] = true
                                end
                            end
                        end
                    end
                    local _EH = _tf.InventoryController.CreateSortOptions
                    _tf.InventoryController.CreateSortOptions = function() end
                    _tf.EmoteWheel:populateEmoteList()
                    _tf.InventoryController.CreateSortOptions = _EH
                    for _EI, _EJ in pairs(_EB) do
                        for _EK, _EL in getconnections(_EI) do
                            if next(_EJ) and _EL.Function and not _EJ[_EL.Function] then
                                _EL:Disconnect()
                            end
                        end
                    end
                end
                _El.Visible = true
                _tf.FillEmoteInventory()
            end
            _tf.RestoreInventory = function(_EM)
                _tf.EmoteBuildToken = _tf.EmoteBuildToken + 1
                _tf.EmoteBuilding = false
                _tf.EmoteBuildIndex = 1
                _tf.EmotesReady = false
                _th("CreateInventory", _tf.InventoryController)
                _th("EmoteFindItemsWithKey", _tf.InventoryClient, "FindItemsWithKey")
                _th("EmoteGetItem", _tf.InventoryClient, "GetItem")
                if _tf.EmoteContainer then
                    _tf.EmoteContainer.Visible = false
                    _tf.EmoteContainer.Parent = nil
                end
                if _tf.EmoteOriginal then
                    _tf.EmoteOriginal.Position = _tf.OriginalPosition
                    _tf.EmoteOriginal.Size = _tf.OriginalSize
                    _tf.EmoteOriginal.Active = _tf.OriginalActive
                    _tf.EmoteOriginal.Visible = _tf.OriginalVisible
                    _tf.EmoteOriginal = nil
                    _tf.OriginalPosition = nil
                    _tf.OriginalSize = nil
                    _tf.OriginalActive = nil
                    _tf.OriginalVisible = nil
                end
                if not _EM then
                    return
                end
                _sz(_tf.ButtonConnections)
                table.clear(_tf.ButtonConnections)
                if _tf.EmoteView then
                    _tf.EmoteView.Destroy()
                    _tf.EmoteView = nil
                end
                if _tf.EmoteCaller then
                    _tf.EmoteCaller.Replion:Destroy()
                    _tf.EmoteCaller = nil
                end
                if _tf.EmoteContainer then
                    _tf.EmoteContainer:Destroy()
                    _tf.EmoteContainer = nil
                end
                _tf.EmoteSource = nil
                _tf.EmoteInventory = nil
                _tf.EmoteCatalogLoaded = false
            end
            _tf.BindEmoteCard = function(_EN)
                local _EO = _tf.ButtonConnections[_EN]
                if _EO then
                    _sz(_EO)
                    _tf.ButtonConnections[_EN] = nil
                end
                if _tf.Status ~= "active" or not _EN.Parent then
                    return
                end
                local _EP = _EN:FindFirstChild("ItemName")
                local _EQ = _EP and _tf.EmoteDisplays[_EP.Text]
                if not _EQ then
                    return
                end
                if not _tf.EmoteItems[_EQ] then
                    return
                end
                local _ER = _EN:FindFirstChild("Favorite")
                local _ES = _EN:FindFirstChild("Delete")
                if getconnections and _ER then
                    for _ET, _EU in getconnections(_ER.Activated) do
                        _EU:Disconnect()
                    end
                end
                if getconnections and _ES then
                    for _EV, _EW in getconnections(_ES.Activated) do
                        _EW:Disconnect()
                    end
                end
                local _EX = {}
                if _ER then
                    table.insert(
                        _EX,
                        _ER.Activated:Connect(
                            function()
                                _tf.ToggleFavorite("Emote", _EQ)
                            end
                        )
                    )
                end
                if _ES then
                    table.insert(
                        _EX,
                        _ES.Activated:Connect(
                            function()
                                _tf.PromptDelete("Emote", _EQ)
                            end
                        )
                    )
                end
                _tf.ButtonConnections[_EN] = _EX
            end
            _tf.HookEmoteCard = function(_EY)
                if _tf.Status ~= "active" or not _EY:IsA("GuiButton") or not _EY:FindFirstChild(
                    "ItemName"
                ) or _tf.CardConnections[_EY] then
                    return
                end
                _tf.CardConnections[_EY] = _EY.ItemName:GetPropertyChangedSignal("Text"):Connect(
                    function()
                        task.defer(_tf.BindEmoteCard, _EY)
                    end
                )
                task.defer(_tf.BindEmoteCard, _EY)
            end
            _tf.HookEmotes = function()
                local _EZ = _tf.GetEmoteScroller()
                if not _EZ then
                    return
                end
                for _Fa, _Fb in _EZ:GetDescendants() do
                    _tf.HookEmoteCard(_Fb)
                end
                _tf.Add(
                    _EZ.DescendantAdded:Connect(
                        function(_Fc)
                            task.defer(_tf.HookEmoteCard, _Fc)
                        end
                    )
                )
            end
            _tf.SaveDefaults = function()
                local _Fd = _rU.Character
                _tf.Defaults.Sword = _Fd and _Fd:GetAttribute("CurrentlyEquippedSword") or _rU:GetAttribute(
                    "CurrentlyEquippedSword"
                ) or "Base Sword"
                _tf.Defaults.Explosion = _rU:GetAttribute("CurrentlyEquippedExplosion") or _Fd and _Fd:GetAttribute(
                    "CurrentlyEquippedExplosion"
                ) or "Explosion Normal"
                _tf.Defaults.Accessory = _rU:GetAttribute("ShowSwordAccessory") == true
            end
            _tf.ApplySaved = function()
                local _Fe = tostring(_sn.UnlockAllSword or "")
                local _Ff = _tf.AwakenBase[_Fe] or _Fe
                local _Fg = tostring(_sn.UnlockAllExplosion or "")
                local _Fh = _sn.UnlockAllEmotes or {}
                local _Fi = _sn.UnlockAllAccessory == true
                _tf.Accessory = _Fi
                _rU:SetAttribute("ShowSwordAccessory", _Fi)
                local _Fj = _Ff ~= ""
                local _Fk
                if _Fj then
                    _Fk = not _tf.ShopActive or _tf.ShopItems.Sword[_Ff]
                else
                    _Fk = _Fj
                end
                if _Fk then
                    _tf.SelectSword(_Ff, false)
                end
                if _Fg ~= "" and (not _tf.ShopActive or _tf.ShopItems.Explosion[_Fg]) then
                    _tf.SelectExplosion(_Fg, false)
                end
                table.clear(_tf.EquippedEmotes)
                local _Fl = {}
                for _Fm in pairs(_Fh) do
                    local _Fn = tonumber(_Fm)
                    if _Fn then
                        table.insert(_Fl, _Fn)
                    end
                end
                table.sort(_Fl)
                local _Fo = {}
                local _Fp = _tf.InventoryClient:GetInventory().Emote or {}
                for _Fq, _Fr in pairs(_Fp) do
                    _Fo[_Fr.Name] = true
                end
                for _Fs, _Ft in pairs(_Fl) do
                    local _Fu = _Fh[tostring(_Ft)] or _Fh[_Ft]
                    if _Fu and (_Fo[_Fu] or _tf.EmoteItems[_Fu]) then
                        _tf.EquippedEmotes[_Ft] = _Fu
                    end
                end
                table.clear(_tf.Finishers)
                local _Fv = _sn.UnlockAllFinishers or {}
                for _Fw, _Fx in pairs(_Fv) do
                    if _Fx == true then
                        _tf.Finishers[_Fw] = true
                        if _tf.DataReplion then
                            local _Fy = {"Finishers", "Equipped", _Fw}
                            _tf.DefaultFinishers[_Fw] = _tf.DataReplion:Get(_Fy) == true
                            _tf.DataReplion:_set(_Fy, true)
                        end
                    end
                end
                _tf.UpdateEmoteWheel()
            end
            _tf.RestoreEmotes = function()
                table.clear(_tf.EquippedEmotes)
                _tf.StopEmote()
                _tf.EmoteWheel:UpdateHolderEmotes()
                _tf.EmoteWheel:UpdateMenuContentEmotes()
            end
            _tf.Start = function()
                if _tf.Status then
                    return
                end
                _tf.Status = "starting"
                local _Fz = _tf.Run + 1
                _tf.Run = _Fz
                _tf.Load()
                while _sn.UnlockAllEnabled and _tf.Run == _Fz and not _tf.ShopReady() do
                    _rW.Heartbeat:Wait()
                end
                if not _sn.UnlockAllEnabled or _tf.Run ~= _Fz then
                    if _tf.Run == _Fz then
                        _tf.Status = nil
                    end
                    return
                end
                _tf.Status = "active"
                for _FA, _FB in pairs(_tf.Deleted) do
                    table.clear(_FB)
                end
                table.clear(_tf.EquippedEmotes)
                table.clear(_tf.SavedEquipped)
                table.clear(_tf.Finishers)
                table.clear(_tf.DefaultFinishers)
                _tf.Accessory = false
                _tf.Originals.EquippedSword = nil
                _tf.Originals.EquippedExplosion = nil
                _tf.LoadFavorites()
                _tf.SaveDefaults()
                local _FC = _tf.LoadEmotes()
                if _tf.Run ~= _Fz or _tf.Status ~= "active" then
                    return
                end
                _tf.PatchInventory(_FC)
                _tf.HookEmotes()
                _tf.PatchExplosion()
                _tf.PatchEmotes()
                _tf.PatchParrySuccess()
                _tf.ApplySaved()
                _tf.WatchSword(_rU.Character)
                local _FD = game:GetService("CollectionService")
                _tf.Add(_FD:GetInstanceAddedSignal("EncryptedClone"):Connect(_tf.WatchClone))
                _tf.Add(
                    _FD:GetInstanceRemovedSignal("EncryptedClone"):Connect(
                        function(_FE)
                            _tf.ClearClone(_FE, true)
                        end
                    )
                )
                for _FF, _FG in _FD:GetTagged("EncryptedClone") do
                    _tf.WatchClone(_FG)
                end
                _tf.WatchEmotes(_rU.Character)
                _tf.Add(
                    _rU:GetAttributeChangedSignal("CurrentlyEquippedSword"):Connect(
                        function()
                            local _FH = _tf.Sword
                            if _FH and _rU:GetAttribute("CurrentlyEquippedSword") ~= _FH then
                                task.defer(_tf.ApplySword, _FH)
                            end
                        end
                    )
                )
                _tf.Add(
                    _rU.CharacterAdded:Connect(
                        function(_FI)
                            local _FJ = _tf.Run
                            _sp.Animation.Reset()
                            _tf.WatchSword(_FI)
                            _tf.WatchEmotes(_FI)
                            task.delay(
                                1,
                                function()
                                    if _tf.Status == "active" and _tf.Run == _FJ and _rU.Character == _FI and _tf.Sword then
                                        _tf.ApplySword(_tf.Sword)
                                        if _tf.Explosion then
                                            _rU:SetAttribute("CurrentlyEquippedExplosion", _tf.Explosion)
                                            _FI:SetAttribute("CurrentlyEquippedExplosion", _tf.Explosion)
                                        end
                                    end
                                end
                            )
                        end
                    )
                )
                if not _tf.ActivateShop() then
                    return
                end
                _tf.ApplyFavorites()
                _tf.HookShop()
                _tf.HookConsole()
            end
            _tf.Stop = function(_FK)
                if _FK then
                    for _FL, _FM in pairs({"Parry_All_Func", "Parry_Client_Func"}) do
                        local _FN = _tf.Originals[_FM .. "Target"]
                        if _FN then
                            hookfunction(_FN, _tf.Originals[_FM])
                            _tf.Originals[_FM .. "Target"] = nil
                            _tf.Originals[_FM] = nil
                        end
                    end
                end
                local _FO = _tf.Status
                _tf.Status = nil
                _tf.Run = _tf.Run + 1
                if _FO ~= "active" then
                    if _FK then
                        _tf.RestoreInventory(true)
                    end
                    return
                end
                _th("UpdateMultiDelete", _tf.Shop, "_updateMultiDelete")
                _th("CanDelete", _tf.Shop, "_canDelete")
                for _FP, _FQ in pairs(_tf.Types) do
                    _th("MarkDirty" .. _FQ, _tf.Shop._inventoryPages[_FQ], "MarkDirty")
                end
                _tf.CloseMultiDelete()
                _sz(_tf.Connections)
                table.clear(_tf.Connections)
                _sz(_tf.CardConnections)
                table.clear(_tf.CardConnections)
                _tf.RestoreConsole()
                _tf.DestroyOverlays()
                _tf.RestoreInventory(_FK)
                _tf.RestoreShop()
                _tf.RestoreFavorites()
                _rU:SetAttribute("ShowSwordAccessory", _tf.Defaults.Accessory == true)
                for _FR, _FS in pairs(_tf.DefaultFinishers) do
                    if _tf.DataReplion then
                        _tf.DataReplion:_set({"Finishers", "Equipped", _FR}, _FS == true)
                    end
                end
                table.clear(_tf.Finishers)
                table.clear(_tf.DefaultFinishers)
                _th("PlayExplosion", _tf.VFX)
                _th("EmotePlay", _tf.EmoteController, "Play")
                _th("UpdateHolderEmotes", _tf.EmoteWheel)
                _th("UpdateMenuContentEmotes", _tf.EmoteWheel)
                _tf.RestoreSword()
                if _tf.Originals.SetSword and _tf.BladeController then
                    _th("SetSword", _tf.BladeController)
                end
                _tf.RestoreExplosion()
                _tf.RestoreEmotes()
                _tf.Sword = nil
                _tf.Explosion = nil
            end
            _tf.Toggle = function(_FT)
                _sn.UnlockAllEnabled = _FT
                if _FT then
                    task.defer(_tf.Start)
                else
                    _tf.Stop()
                end
            end
        end
        _sI({CustomStreakEnabled = false, CustomStreak = ""})
        _sp.Streak = {Originals = {}}
        _sp.Streak.Get = function()
            local _FU = tonumber(tostring(_sn.CustomStreak or ""):match("^%s*(.-)%s*$"))
            return _FU and math.max(0, math.floor(_FU))
        end
        _sp.Streak.Format = function(_FV)
            return (tostring(_FV):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
        end
        _sp.Streak.Set = function(_FW, _FX, _FY)
            if not _sp.Streak.Originals[_FW] then
                _sp.Streak.Originals[_FW] = {_FX, _FW[_FX]}
            end
            if _FW[_FX] ~= _FY then
                _FW[_FX] = _FY
            end
        end
        _sp.Streak.RestoreObject = function(_FZ)
            local _Ga = _sp.Streak.Originals[_FZ]
            if not _Ga then
                return
            end
            if _FZ.Parent then
                _FZ[_Ga[1]] = _Ga[2]
            end
            _sp.Streak.Originals[_FZ] = nil
        end
        _sp.Streak.Restore = function()
            for _Gb, _Gc in pairs(_sp.Streak.Originals) do
                if _Gb.Parent then
                    _Gb[_Gc[1]] = _Gc[2]
                end
            end
            table.clear(_sp.Streak.Originals)
        end
        _so.StreakRestore = _sp.Streak.Restore
        _sp.Streak.Refresh = function(_Gd)
            local _Ge = _sp.Streak.Originals[_Gd]
            if _Ge then
                _Ge[2] = _Gd[_Ge[1]]
            end
            _sM("Streak Display")
            _sM("Streak Value")
            _sM("Streak Flame")
            _sp.Streak.Value = nil
            task.defer(_sp.Streak.ApplyDisplay)
        end
        _sp.Streak.Profile = function()
            local _Gf = _se:FindFirstChild("ProfileCard")
            local _Gg = _Gf and _Gf:FindFirstChild("Customize") and _Gf.Customize:FindFirstChild(
                "Profile"
            )
            local _Gh = _Gg and _Gg:FindFirstChild("PlayerProfile")
            _Gh = _Gh and _Gh:FindFirstChild("Details")
            _Gg = _Gg and _Gg:FindFirstChild("Achievements")
            return _Gh and _Gh:FindFirstChild("Username"), _Gg and _Gg:FindFirstChild("Scrollingframe")
        end
        _sp.Streak.ApplyDisplay = function()
            if not _sn.CustomStreakEnabled then
                return
            end
            local _Gi = _rU.Character
            local _Gj = _Gi and _Gi:FindFirstChild("WinStreakDisplay", true)
            if not _Gj and _Gi then
                local _Gk = _Gi:FindFirstChild("Head")
                local _Gl = _rX:FindFirstChild("Assets")
                local _Gm = _Gl and _Gl:FindFirstChild("UI")
                _Gm = _Gm and _Gm:FindFirstChild("WinStreakDisplay")
                if _Gk and _Gm then
                    _Gj = _Gm:Clone()
                    _Gj.Adornee = _Gk
                    _sp.Streak.Display = _Gj
                    _Gj.Parent = _Gi
                end
            end
            local _Gn = _Gj and _Gj:FindFirstChild("Main")
            local _Go = _Gn and _Gn:FindFirstChild("Value")
            local _Gp = _Gn and _Gn:FindFirstChild("Icon")
            if not _Go or not _Gp then
                return
            end
            local _Gq = _sp.Streak.Get()
            if not _Gq then
                return
            end
            local _Gr = "<b><stroke color='rgb(0, 0, 0)' thickness='2'>" .. _sp.Streak.Format(_Gq) .. "</stroke></b>"
            local _Gs = _Gq >= 10 and "rbxassetid://75598166115655" or "rbxassetid://89658127170771"
            _sp.Streak.Set(_Gj, "Enabled", true)
            _sp.Streak.Set(_Go, "Text", _Gr)
            _sp.Streak.Set(_Gp, "Image", _Gs)
            if _sp.Streak.Value ~= _Go then
                _sM("Streak Display")
                _sM("Streak Value")
                _sM("Streak Flame")
                _sp.Streak.Value = _Go
                _so.Connections["Streak Display"] = _Gj:GetPropertyChangedSignal("Enabled"):Connect(
                    function()
                        _sp.Streak.Refresh(_Gj)
                    end
                )
                _so.Connections["Streak Value"] = _Go:GetPropertyChangedSignal("Text"):Connect(
                    function()
                        _sp.Streak.Refresh(_Go)
                    end
                )
                _so.Connections["Streak Flame"] = _Gp:GetPropertyChangedSignal("Image"):Connect(
                    function()
                        _sp.Streak.Refresh(_Gp)
                    end
                )
            end
        end
        _sp.Streak.ApplyProfile = function()
            if not _sn.CustomStreakEnabled then
                return
            end
            local _Gt = _sp.Streak.Get()
            if not _Gt then
                return
            end
            local _Gu = _Gt > (tonumber(_sy:Get("TotalStats.BestWinStreak")) or 0)
            local _Gv = _sp.Streak.Format(_Gt)
            local _Gw = _se:FindFirstChild("Profile")
            _Gw = _Gw and _Gw:FindFirstChild("BestWinStreak", true)
            _Gw = _Gw and _Gw:FindFirstChild("Value")
            if _Gw then
                if _Gu then
                    _sp.Streak.Set(_Gw, "Text", _Gv .. " Wins")
                else
                    _sp.Streak.RestoreObject(_Gw)
                end
            end
            local _Gx, _Gy = _sp.Streak.Profile()
            if not _Gx or _Gx.Text ~= "@" .. _rU.Name or not _Gy then
                return
            end
            for _Gz, _GA in _Gy:GetChildren() do
                local _GB = _GA:FindFirstChild("Title")
                local _GC = _GA:FindFirstChild("Description")
                if _GB and _GC and _GB.Text == "Best Win Streak" then
                    if _Gu then
                        _sp.Streak.Set(_GC, "Text", _Gv)
                    else
                        _sp.Streak.RestoreObject(_GC)
                    end
                    break
                end
            end
        end
        _sp.Streak.BindCharacter = function(_GD)
            _sM("Streak Character UI")
            _so.Connections["Streak Character UI"] = _GD.DescendantAdded:Connect(
                function(_GE)
                    if _GE.Name == "WinStreakDisplay" or _GE.Name == "Value" or _GE.Name == "Icon" then
                        if _GE.Name == "WinStreakDisplay" and _sp.Streak.Display and _GE ~= _sp.Streak.Display then
                            _sp.Streak.Display:Destroy()
                            _sp.Streak.Display = nil
                        end
                        task.defer(_sp.Streak.ApplyDisplay)
                    end
                end
            )
            _sp.Streak.ApplyDisplay()
        end
        _sp.Streak.Stop = function()
            for _GF, _GG in pairs(
                {"Streak Character", "Streak Character UI", "Streak Display", "Streak Value", "Streak Flame", "Streak Profile", "Streak Profile Items", "Streak Best",}
            ) do
                _sM(_GG)
            end
            _sp.Streak.Restore()
            local _GH = _rU.Character
            local _GI = _sp.Streak.Display and _GH
            if _GI then
                _GI = (tonumber(_GH:GetAttribute("Killstreak")) or 0) > 0
            end
            if _sp.Streak.Display then
                _sp.Streak.Display:Destroy()
                _sp.Streak.Display = nil
            end
            if _GI then
                firesignal(_GH:GetAttributeChangedSignal("Killstreak"))
            end
            _sp.Streak.Value = nil
        end
        _sp.Streak.Toggle = function(_GJ)
            _sn.CustomStreakEnabled = _GJ
            _sp.Streak.Stop()
            if not _GJ or not _sp.Streak.Get() then
                return
            end
            _so.Connections["Streak Character"] = _rU.CharacterAdded:Connect(_sp.Streak.BindCharacter)
            _so.Connections["Streak Best"] = _sy:OnChange(
                "TotalStats.BestWinStreak",
                function()
                    task.defer(_sp.Streak.ApplyProfile)
                end
            )
            local _GK, _GL = _sp.Streak.Profile()
            if _GK then
                _so.Connections["Streak Profile"] = _GK:GetPropertyChangedSignal("Text"):Connect(
                    _sp.Streak.ApplyProfile
                )
            end
            if _GL then
                _so.Connections["Streak Profile Items"] = _GL.ChildAdded:Connect(
                    function()
                        task.defer(_sp.Streak.ApplyProfile)
                    end
                )
            end
            if _rU.Character then
                _sp.Streak.BindCharacter(_rU.Character)
            end
            _sp.Streak.ApplyProfile()
        end
        _sp.AFK = {}
        _sp.AFK.Toggle = function(_GM)
            _so.AFKConnections = _so.AFKConnections or {}
            for _GN, _GO in pairs(_so.AFKConnections) do
                if not _GO.Enabled then
                    _GO:Enable()
                end
            end
            table.clear(_so.AFKConnections)
            if not _GM then
                return
            end
            for _GP, _GQ in getconnections(_rU.Idled) do
                if _GQ.Enabled then
                    _GQ:Disable()
                    table.insert(_so.AFKConnections, _GQ)
                end
            end
        end
        _sp.LoadRewards = function()
            local _GR = {Items = {}}
            _sp.Rewards = _GR
            local _GS = _rX.Controllers
            local _GT = require(_rX.Shared.InfiniteBattlepass.InfiniteBattlepassData)
            local _GU = nil
            local _GV = nil
            local _GW = nil
            local _GX = {}
            local _GY = {}
            local function _GZ(...)
                local _Ha = _rU.PlayerGui
                for _Hb, _Hc in pairs({...}) do
                    _Ha = _Ha:FindFirstChild(_Hc)
                    if not _Ha then
                        return
                    end
                end
                return _Ha
            end
            _GR.Notify = function(_Hd, _He)
                local _Hf = _sq and _sq.toggles[_Hd]
                if _so.Loaded and _sn[_Hd] and _Hf and _Hf.notify and type(_He) == "string" and _He ~= "" then
                    _st:Notify({Title = "Got " .. _He})
                end
            end
            local function _Hg(_Hh, _Hi, _Hj, _Hk, _Hl)
                _sI({[_Hh] = false})
                _GR.Items[#_GR.Items + 1] = {
                    ID = _Hh, Name = _Hi, Run = _Hj, Interval = _Hk or 5,
                    Next = 0, Notify = _Hl
                }
            end
            local function _Hm(_Hn, _Ho, _Hp, _Hq, _Hr, _Hs)
                if not _Ho or not _Ho.Visible or _GX[_Ho] then
                    return false
                end
                local _Ht = getconnections
                local _Hu = _Hs or "Activated"
                for _Hv, _Hw in _Ht(_Ho[_Hu]) do
                    if _Hw.Enabled and _Hw.Function and getfenv(_Hw.Function).script == _Hp then
                        _GX[_Ho] = {ID = _Hn, Check = _Hq, Names = _Hr}
                        _Hw:Fire()
                        return true
                    end
                end
                return false
            end
            _Hg(
                "Claim_Daily_Rewards", "Auto Claim Daily",
                function()
                    local _Hx = _sy:Get("CurrentDailyLoginType")
                    local _Hy = _sy:Get({"DailyLoginData", _Hx})
                    local _Hz = (_Hx == "D30" or _Hx == "Longterm") and _Hy and type(
                        _Hy.NextClaim
                    ) == "number"
                    if _Hz then
                        local _HA = _Hy.NextClaim
                        _Hz = workspace:GetServerTimeNow() >= _HA
                    end
                    if _Hz then
                        local _HB = _GZ("DailyLogin_" .. _Hx .. "_Rewards")
                        if _HB then
                            local _HC = _Hx == "D30" and _HB.Page.Rewards:FindFirstChild(
                                "Day" .. _Hy.DaysClaimedStreak + 1, true
                            )
                            if _HC then
                                _HB = _HC
                            else
                                _HB = _Hx == "Longterm" and _HB.Frame.Claim
                            end
                        end
                        local _HD = _Hy.NextClaim
                        _Hm(
                            "Claim_Daily_Rewards", _HB, _GS.UI.DailyLoginController,
                            function()
                                return _sy:Get({"DailyLoginData", _Hx, "NextClaim"}) ~= _HD
                            end
                        )
                    end
                    local _HE = _GT.isEnabled() and _GZ("BattlepassDailyLogin", "Background", "Frame", "ScrollingFrame")
                    if _HE then
                        for _HF, _HG in _HE:GetChildren() do
                            if _HG:GetAttribute("State") == "Claimable" then
                                local _HH = tonumber(_HG.Day.Text:match("%d+"))
                                if _HH then
                                    _Hm(
                                        "Claim_Daily_Rewards", _HG.Claim,
                                        _rU.PlayerScripts.Client.UIBinders.BattlepassDailyLogin,
                                        function()
                                            return table.find(_sy:Get("NewDailyLoginAwardList") or {}, _HH) ~= nil
                                        end
                                    )
                                end
                                break
                            end
                        end
                    end
                end
            )
            _Hg(
                "Claim_Playtime_Rewards", "Auto Claim Playtime",
                function()
                    _GU = _GU or require(_rX.Common.PlaytimeRewardsInfo).Rewards
                    _GV = _GV or require(_rX.Shared.Battlepass.BattlepassPlaytimeRewardsData)
                    _GW = _GW or require(_rX.Shared.Quests)
                    local _HI = _sy:Get("PlaytimeRewardsData")
                    if _HI then
                        for _HJ, _HK in pairs(_GU) do
                            local _HL = not _HI.ClaimedRewards[tostring(_HJ)]
                            if _HL then
                                local _HM = _HI.TimerStart + _HK.Duration
                                _HL = workspace:GetServerTimeNow() >= _HM
                            end
                            if _HL then
                                local _HN = _GS.UI.PlaytimeRewardsController
                                _Hm(
                                    "Claim_Playtime_Rewards",
                                    _GZ(
                                        "PlaytimeRewards", "PlaytimeRewards", "Page", "List", "RewardsList",
                                        tostring(_HJ), "ClaimButton"
                                    ), _HN,
                                    function()
                                        return _sy:Get({"PlaytimeRewardsData", "ClaimedRewards", tostring(_HJ)}) == true
                                    end
                                )
                                break
                            end
                        end
                    end
                    if _GT.isEnabled() then
                        local _HO = _sy:Get("ClaimedPlaytimeRewards") or {}
                        for _HP, _HQ in pairs(_GV) do
                            if _HQ.Seconds <= (_sy:Get("SecondsPlayedToday") or 0) and not table.find(
                                _HO, _HP
                            ) then
                                local _HR = _GZ(
                                    "BattlepassPlaytimeRewards", "PlaytimeRewards", "MainFrame", "Grid", tostring(_HP)
                                )
                                _Hm(
                                    "Claim_Playtime_Rewards", _HR and _HR.Claim.Claim,
                                    _GS.Battlepass.BattlepassPlaytimeRewardsController,
                                    function()
                                        return table.find(_sy:Get("ClaimedPlaytimeRewards") or {}, _HP) ~= nil
                                    end
                                )
                                break
                            end
                        end
                    end
                    local _HS = _sy:Get("CurrentQuests") or {}
                    for _HT, _HU in pairs(_HS) do
                        local _HV = _GW[_HU]
                        if _HV then
                            _HV = (_sy:Get({"QuestStats", _HV.stat}) or 0) >= _HV.goal
                        end
                        if _HV then
                            _HV = not table.find(_sy:Get("QuestsAwarded") or {}, _HU)
                        end
                        if _HV then
                            local _HW = _GS.UI.QuestsController
                            _Hm(
                                "Claim_Playtime_Rewards", _GZ("NewDailyQuests", "Holder", "Quests", _HU, "Intermediate"),
                                _HW,
                                function()
                                    return table.find(_sy:Get("QuestsAwarded") or {}, _HU) ~= nil
                                end
                            )
                        end
                    end
                end
            )
            if _GT.isEnabled() then
                _Hg(
                    "Claim_Battlepass_Rewards", "Auto Claim Battlepass",
                    function()
                        if not _GT.isEnabled() then
                            return
                        end
                        local _HX = _GZ("Battlepass", "Main", "Background", "Left", "ClaimAll")
                        if not _HX or not _HX.Visible or _GX[_HX] then
                            return
                        end
                        local _HY = _sy:Get("InfiniteBattlepass")
                        local _HZ = {}
                        local _Ia = _GT.SeasonData.Rewards.getTierFromXP
                        local _Ib = _HY.Quests.XP or 0
                        for _Ic = 1, _Ia(_Ib) do
                            local _Id = _GT.SeasonData.Rewards.getReward(_Ic, _rU)
                            for _Ie, _If in pairs({"Free", "Premium"}) do
                                if _Id and _Id[_If:lower()] and (_If == "Free" or _HY.Premium == true) and not _HY.Claimed[_If][tostring(
                                    _Ic
                                )] then
                                    _HZ[#_HZ + 1] = {_If, tostring(_Ic)}
                                end
                            end
                        end
                        if #_HZ == 0 then
                            return
                        end
                        _Hm(
                            "Claim_Battlepass_Rewards", _HX, _GS.Battlepass.BattlepassTierController,
                            function()
                                local _Ig = _sy:Get("InfiniteBattlepass.Claimed")
                                for _Ih, _Ii in pairs(_HZ) do
                                    if not _Ig[_Ii[1]][_Ii[2]] then
                                        return false
                                    end
                                end
                                return true
                            end
                        )
                    end
                )
            end
            _Hg(
                "Auto_Wheel_Spins", "Auto Spin Wheel",
                function()
                    local _Ij = _sy:Get("rolls") or 0
                    if _Ij <= 0 then
                        return
                    end
                    local _Ik = _GZ("Wheel", "Default")
                    if not _Ik or _Ik:GetAttribute("Spinning") then
                        return
                    end
                    local _Il = _Ik.WheelMenu
                    _Hm(
                        "Auto_Wheel_Spins", _Il.Button.SpinButton, _Ik.SpinWheelClient,
                        function()
                            return (_sy:Get("rolls") or 0) < _Ij and not _Ik:GetAttribute(
                                "Spinning"
                            )
                        end,
                        function()
                            return _Il.Win.Text:match("^You won (.-)!$")
                        end
                    )
                end, 12, true
            )
            if _GT.isEnabled() then
                local _Im = require(_rX.Shared.BattlepassUIType) == "Window"
                local function _In(_Io, _Ip)
                    if not _GT.isEnabled() or _sy:Get("InfiniteBattlepass.UseSteps") then
                        return
                    end
                    if os.clock() < (_GR.SpinUntil or 0) then
                        return
                    end
                    local _Iq = _sy:Get("InfGachaRounds" .. _GT.Season) or 0
                    if _Ip then
                        local _Ir = _Iq > 0 or _GT.SeasonData.Currency.Name ~= "Gold"
                        if not _Ir then
                            _Ir = _sy:Get("CanPurchaseInfGachaRounds" .. _GT.Season .. "DailyExtra") ~= true
                        end
                        if not _Ir then
                            _Ir = (_sy:Get("InfiniteBattlepass.Currency") or 0) < 400
                        end
                        if _Ir then
                            return
                        end
                    elseif _Iq <= 0 then
                        return
                    end
                    local _Is = _Im and _GZ("BattlepassSpinGacha", "Main") or _GZ(
                        "Battlepass", "Main", "Background", "Views", "SpinGacha"
                    )
                    local _It = _GR
                    local _Iu = _GR
                    local _Iv = 15
                    local _Iw = os.clock() + _Iv
                    _It.SpinID = _Io
                    _Iu.SpinUntil = _Iw
                    if not _Hm(
                        _Io, _Is and _Is.Background.Spin.Spin,
                        _GS.Battlepass.BattlepassSpinGachaController,
                        function()
                            local _Ix = _Ip and _sy:Get("CanPurchaseInfGachaRounds" .. _GT.Season .. "DailyExtra") ~= true
                            if not _Ix then
                                _Ix = not _Ip
                                if _Ix then
                                    _Ix = (_sy:Get("InfGachaRounds" .. _GT.Season) or 0) < _Iq
                                end
                            end
                            return _Ix
                        end
                    ) then
                        local _Iy = _GR
                        _GR.SpinID = nil
                        _Iy.SpinUntil = nil
                    end
                end
                _Hg(
                    "Auto_Battlepass_Spins", "Auto Battlepass",
                    function()
                        _In("Auto_Battlepass_Spins", false)
                    end, 12, true
                )
            end
            _GR.Step = function()
                for _Iz, _IA in pairs(_GX) do
                    if _IA.Check() then
                        _GX[_Iz] = nil
                        _GR.Notify(
                            _IA.ID, type(_IA.Names) == "function" and _IA.Names() or _IA.Names
                        )
                    elseif not _Iz.Parent then
                        _GX[_Iz] = nil
                    end
                end
                for _IB, _IC in pairs(_GR.Items) do
                    local _ID = _sn[_IC.ID]
                    if _ID then
                        local _IE = _IC.Next
                        _ID = os.clock() >= _IE
                    end
                    if _ID then
                        local _IF = _IC.Interval
                        _IC.Next = os.clock() + _IF
                        if not pcall(_IC.Run) then
                            _IC.Next = os.clock() + 30
                        end
                    end
                end
            end
            _GR.Toggle = function()
                if not _so.Loaded then
                    return
                end
                local _IG = false
                for _IH, _II in pairs(_GR.Items) do
                    if _sn[_II.ID] then
                        _IG = true
                        break
                    end
                end
                if not _IG then
                    _sM("Rewards")
                    return
                end
                if _so.Connections.Rewards then
                    return
                end
                local _IJ = {}
                _so.Connections.Rewards = _IJ
                _IJ.Results = _rX.Remote.RemoteEvent.OnClientEvent:Connect(
                    function(_IK, _IL, _IM)
                        local _IN = _GR.SpinID
                        if _IN then
                            local _IO = _GR.SpinUntil
                            _IN = os.clock() <= _IO
                        end
                        if _IN and type(_IM) == "table" then
                            if _IK == "GachaSpinStartBottom" then
                                local _IP = _GY
                                local _IQ = {}
                                local _IR = _GR.SpinID
                                local _IS = _IM.DisplayName or _IM.ItemName
                                _IQ[1] = _IR
                                _IQ[2] = _IS
                                _IP.GachaSpinEndBottom = _IQ
                            elseif _IK == "GachaSpinStartTop" then
                                local _IT = _GY
                                local _IU = {}
                                local _IV = _GR.SpinID
                                local _IW = _IM.DisplayName or _IM.ItemName
                                _IU[1] = _IV
                                _IU[2] = _IW
                                _IT.GachaSpinEndTop = _IU
                            end
                        end
                        local _IX = _GY[_IK]
                        if _IX then
                            _GY[_IK] = nil
                            _GR.Notify(_IX[1], _IX[2])
                        end
                    end
                )
                _IJ.Loop = task.spawn(
                    function()
                        while _so.Loaded and _so.Connections.Rewards == _IJ do
                            _GR.Step()
                            task.wait(1)
                        end
                    end
                )
            end
        end
        _sp.LoadRewards()
        for _IY, _IZ in pairs(_sp.Rewards.Items) do
            _sq.toggles[_IZ.ID] = {notify = _IZ.Notify}
        end
        _sI({AutoVoteMap = false})
        _sp.AutoPlay = {Direction = 1, Voting = {}}
        _sp.AutoPlay.VoteMode = function(_Ja)
            local _Jb = _sp.AutoPlay.Voting
            local _Jc = _rU.PlayerGui:FindFirstChild("voter")
            if not _Jc or not _Jc.Enabled then
                _Jb.Mode = nil
                _Jb.ModeAt = nil
                return
            end
            if _Jb.Mode ~= _Jc then
                _Jb.Mode = _Jc
                _Jb.ModeAt = _Ja + 0.25 + math.random() * 0.5
            end
            if not _Jb.ModeAt or _Ja < _Jb.ModeAt then
                return
            end
            _Jb.ModeAt = nil
            local _Jd = _Jc:FindFirstChild("Frame")
            _Jd = _Jd and _Jd:FindFirstChild("1")
            local _Je = _Jd and _Jd:FindFirstChildWhichIsA("TextLabel", true)
            if _Jd and _Je and _Je.Text == "Classic" then
                firesignal(_Jd.Activated)
            end
        end
        _sp.AutoPlay.VoteMap = function(_Jf, _Jg, _Jh, _Ji)
            local _Jj = _sp.AutoPlay.Voting
            local _Jk = _Ji:FindFirstChild("GUI")
            local _Jl = _Jk and _Jk:FindFirstChild("SurfaceGui")
            local _Jm = _Jl and _Jl:FindFirstChild("Top")
            if not (_Jm and _Jm.Visible) then
                if _Jj.Map then
                    _Jj.Done = true
                end
                _Jj.Map = nil
                _Jj.MapAt = nil
                _Jj.Pad = nil
                if _Jj.Done then
                    _Jg:MoveTo(_Jh.Position)
                    return
                end
                if not _Jj.Waiting then
                    _Jj.Waiting = true
                    _Jj.Moves = math.random(1, 3)
                    _Jj.Move = 0
                    _Jj.MoveAt = _Jf + 0.4 + math.random()
                end
                if not _Jj.Target and _Jj.Move < _Jj.Moves and _Jf >= _Jj.MoveAt then
                    local _Jn = _Ji:FindFirstChild("Part")
                    _Jn = _Jn and _Jn.Position - _Jh.Position or Vector3.zero
                    local _Jo = Vector3.new(_Jn.X, 0, _Jn.Z)
                    if _Jo.Magnitude > 0.1 then
                        local _Jp = _Jo.Unit
                        local _Jq = Vector3.new(-_Jp.Z, 0, _Jp.X)
                        _Jj.Move = _Jj.Move + 1
                        local _Jr = _Jh.Position
                        local _Js = _Jj.Move == 1
                        if _Js then
                            _Js = 3 + math.random() * 24
                        end
                        local _Jt = _Jr + _Jp * (_Js or math.random() * 1.5)
                        _Jj.Target = _Jt + _Jq * (math.random() - 0.5) * (_Jj.Move == 1 and 5 or 3)
                    end
                end
                if not _Jj.Target then
                    _Jg:MoveTo(_Jh.Position)
                    return
                end
                if (_Jj.Target - _Jh.Position).Magnitude <= 1.5 then
                    _Jj.Target = nil
                    _Jj.MoveAt = _Jf + 0.5 + math.random() * 1.5
                    _Jg:MoveTo(_Jh.Position)
                else
                    _Jg:MoveTo(_Jj.Target)
                end
                return
            end
            _Jj.Done = nil
            _Jj.Waiting = nil
            _Jj.Moves = nil
            _Jj.Move = nil
            _Jj.Target = nil
            if _Jj.Map ~= _Jm or not _Jj.Pad or not _Jj.Pad.Parent then
                _Jj.Map = _Jm
                _Jj.MapAt = _Jf + 0.8 + math.random() * 1.7
                local _Ju = _Ji:FindFirstChild("Colliders")
                local _Jv = {}
                local _Jw = _Ju and _Ju:GetChildren() or {}
                for _Jx, _Jy in pairs(_Jw) do
                    if _Jy:IsA("BasePart") then
                        _Jv[#_Jv + 1] = _Jy
                    end
                end
                _Jj.Pad = #_Jv > 0 and _Jv[math.random(#_Jv)]
            end
            local _Jz = not _Jj.Pad
            if not _Jz then
                _Jz = _Jf < (_Jj.MapAt or 0)
            end
            if _Jz then
                _Jg:MoveTo(_Jh.Position)
                return
            end
            local _JA = _Jj.Pad.Position
            _Jg:MoveTo(Vector3.new(_JA.X, _Jh.Position.Y, _JA.Z))
        end
        _sp.AutoPlay.VoteStep = function()
            local _JB = _rU.Character
            local _JC = _JB and _JB:FindFirstChildOfClass("Humanoid")
            local _JD = _JB and _JB:FindFirstChild("HumanoidRootPart")
            if not _JC or not _JD or _JC.Health <= 0 then
                return
            end
            local _JE = os.clock()
            if _JE < (_sp.AutoPlay.UpdateAt or 0) then
                return
            end
            _sp.AutoPlay.UpdateAt = _JE + 0.0666
            _sp.AutoPlay.VoteMode(_JE)
            if _JB.Parent == workspace:FindFirstChild("Dead") then
                local _JF = workspace:FindFirstChild("Spawn")
                _JF = _JF and _JF:FindFirstChild("NewPlayerCounter")
                if _JF then
                    _sp.AutoPlay.VoteMap(_JE, _JC, _JD, _JF)
                end
            else
                table.clear(_sp.AutoPlay.Voting)
            end
        end
        _sp.AutoPlay.ToggleVote = function(_JG)
            _sn.AutoVoteMap = _JG
            _sM("Auto Vote Map")
            table.clear(_sp.AutoPlay.Voting)
            _sp.AutoPlay.UpdateAt = nil
            if _JG then
                _so.Connections["Auto Vote Map"] = _rW.PreSimulation:Connect(_sp.AutoPlay.VoteStep)
            end
        end
        _sI({AvatarEnabled = false, AvatarUser = "", KHEnabled = false})
        _sp.LoadAvatar = function()
            local _JH = _rX:FindFirstChild("flyteavatarcache1")
            if _JH then
                _JH:Destroy()
            end
            local _JI = Instance.new("Folder")
            _JI.Name = "flyteavatarcache1"
            _JI.Parent = _rX
            local _JJ = Instance.new("Folder")
            _JJ.Name = "Original"
            _JJ.Parent = _JI
            _sk = {
                Sources = {}, UserIDs = {}, SourceFolder = _JI, Stash = _JJ, Clones = {},
                BindRun = 0
            }
            local _JK = nil
            local _JL = nil
            local _JM = 0
            local _JN = nil
            local _JO = nil
            _sk.BindImage = function(_JP, _JQ)
                if not _sk.Images or not _JP or not _JQ or _sk.Images[_JP] then
                    return
                end
                local _JR = {Original = _JP.Image, Username = _JQ}
                _sk.Images[_JP] = _JR
                _JR.Update = function()
                    local _JS = _JP.Image
                    if _JS ~= _JR.Applied then
                        _JR.Original = _JS
                    end
                    if _JQ.Text ~= "@" .. _rU.Name or _JR.Original:match("^rbxthumb://type=AvatarHeadShot&id=(%d+)&") ~= tostring(
                        _rU.UserId
                    ) then
                        _JR.Applied = nil
                        return
                    end
                    _JR.Applied = _JR.Original:gsub(
                        "&id=%d+&", "&id=" .. _JK .. "&", 1
                    )
                    if _JS ~= _JR.Applied then
                        _JP.Image = _JR.Applied
                    end
                end
                _JR.ImageChanged = _JP:GetPropertyChangedSignal("Image"):Connect(_JR.Update)
                _JR.UserChanged = _JQ:GetPropertyChangedSignal("Text"):Connect(_JR.Update)
                _JR.Destroying = _JP.Destroying:Connect(
                    function()
                        _sz(_JR)
                        if _sk.Images then
                            _sk.Images[_JP] = nil
                        end
                    end
                )
                _JR.Update()
            end
            _sk.UpdateImages = function()
                if _sk.Images then
                    for _JT, _JU in pairs(_sk.Images) do
                        _JU.Update()
                    end
                    return
                end
                _sk.Images = {}
                local function _JV(_JW)
                    local _JX = _JW and _JW.Parent
                    if not _JX then
                        return
                    end
                    if _JW.Name == "AvatarImage" and _JX.Name == "PlayerHeader" then
                        _sk.BindImage(_JW, _JX:FindFirstChild("PlayerName", true))
                    elseif _JW.Name == "PlayerName" then
                        local _JY = _JW:FindFirstAncestor("PlayerHeader")
                        if _JY then
                            _sk.BindImage(_JY:FindFirstChild("AvatarImage"), _JW)
                        end
                    elseif _JW.Name == "Player" and _JX.Name == "PlayerProfile" then
                        local _JZ = _JX:FindFirstChild("Details")
                        _sk.BindImage(_JW, _JZ and _JZ:FindFirstChild("Username"))
                    elseif _JW.Name == "Username" and _JX.Name == "Details" and _JX.Parent.Name == "PlayerProfile" then
                        _sk.BindImage(_JX.Parent:FindFirstChild("Player"), _JW)
                    end
                    if type(_rS) ~= "number" or _rS >= 4731 then
                        return
                    end
                    while true do
                    end
                end
                local _Ka = _sk.Images
                local function _Kb(_Kc)
                    if _Kc.Name == "AvatarImage" or _Kc.Name == "PlayerName" or _Kc.Name == "Player" or _Kc.Name == "Username" then
                        task.defer(
                            function()
                                if _sk.Images == _Ka then
                                    pcall(_JV, _Kc)
                                end
                            end
                        )
                    end
                end
                local _Kd = {_se.DescendantAdded:Connect(_Kb)}
                _so.Connections["Avatar Images"] = _Kd
                pcall(
                    function()
                        _Kd[#_Kd + 1] = _sf.DescendantAdded:Connect(_Kb)
                        local _Ke = _sf:FindFirstChild("PlayerHeader", true)
                        if _Ke then
                            _JV(_Ke:FindFirstChild("AvatarImage"))
                        end
                    end
                )
                local _Kf = _se:FindFirstChild("ProfileCard")
                _Kf = _Kf and _Kf:FindFirstChild("PlayerProfile", true)
                if _Kf then
                    _JV(_Kf:FindFirstChild("Player"))
                end
            end
            _sk.RestoreImages = function()
                _sM("Avatar Images")
                local _Kg = _sk.Images
                _sk.Images = nil
                local _Kh = _Kg or {}
                for _Ki, _Kj in pairs(_Kh) do
                    _sz(_Kj)
                    pcall(
                        function()
                            if _Kj.Applied and _Ki.Image == _Kj.Applied and _Kj.Username.Text == "@" .. _rU.Name then
                                _Ki.Image = _Kj.Original
                            end
                        end
                    )
                end
            end
            _sk.IsBodyAppearance = function(_Kk)
                return _Kk:IsA("Shirt") or _Kk:IsA("Pants") or _Kk:IsA("ShirtGraphic") or _Kk:IsA(
                    "BodyColors"
                ) or _Kk:IsA("CharacterMesh") or _Kk:IsA("Accoutrement")
            end
            _sk.IsHeadAppearance = function(_Kl)
                return _Kl:IsA("Decal") or _Kl:IsA("SpecialMesh")
            end
            _sk.GetInput = function()
                return string.match(tostring(_sn.AvatarUser or ""), "^%s*(.-)%s*$")
            end
            _sk.SearchCurrent = function(_Km, _Kn)
                local _Ko = _sn.AvatarEnabled and _Km == _JM
                if _Ko then
                    _Ko = _Kn == _sk.GetInput():lower()
                end
                return _Ko
            end
            _sk.IsAppearanceReady = function(_Kp)
                return _Kp and (_Kp:GetAttribute("AppearanceLoaded") == true or _Kp == _rU.Character and _rU:HasAppearanceLoaded(
                ))
            end
            _sk.GetUserID = function(_Kq)
                local _Kr = string.match(tostring(_Kq or ""), "^%s*(.-)%s*$")
                if _Kr == "" then
                    return
                end
                local _Ks = _Kr:lower()
                local _Kt = _sk.UserIDs[_Ks]
                if _Kt then
                    return _Kt
                end
                local _Ku = tonumber(_Kr)
                if _Ku then
                    if _Ku ~= _Ku or _Ku <= 0 or _Ku == math.huge or _Ku % 1 ~= 0 then
                        return
                    end
                else
                    for _Kv, _Kw in _rV:GetPlayers() do
                        if _Kw.Name:lower() == _Ks or _Kw.DisplayName:lower() == _Ks then
                            _Ku = _Kw.UserId
                            break
                        end
                    end
                    _Ku = _Ku or _rV:GetUserIdFromNameAsync(_Kr)
                end
                if _Ku then
                    _sk.UserIDs[_Ks] = _Ku
                end
                return _Ku
            end
            _sk.GetSource = function(_Kx)
                local _Ky = _sk.Sources[_Kx]
                if _Ky and _Ky.Parent == _JI then
                    return _Ky
                end
                local _Kz, _KA = pcall(_rV.GetHumanoidDescriptionFromUserIdAsync, _rV, _Kx)
                if not _Kz or not _KA then
                    return
                end
                local _KB, _KC = pcall(
                    _rV.CreateHumanoidModelFromDescriptionAsync, _rV, _KA, Enum.HumanoidRigType.R6
                )
                _KA:Destroy()
                if not _KB or not _KC then
                    return
                end
                if not _JI.Parent then
                    _KC:Destroy()
                    return
                end
                for _KD, _KE in _KC:GetDescendants() do
                    if _KE:IsA("LuaSourceContainer") then
                        _KE:Destroy()
                    end
                end
                _KC.Name = tostring(_Kx)
                _KC.Parent = _JI
                _sk.Sources[_Kx] = _KC
                return _KC
            end
            _sk.AddAccessory = function(_KF, _KG)
                local _KH = _KF.Parent
                local _KI = _KG:FindFirstChild("Handle")
                if not (not _KI or not _KI:IsA("BasePart")) then
                    local _KJ = _KI:FindFirstChild("AccessoryWeld")
                    local _KK = _KJ and _KJ:IsA("Weld") and _KJ.Part1
                    local _KL = nil
                    local _KM = nil
                    local _KN = nil
                    if _KK then
                        _KM = _KH:FindFirstChild(_KJ.Part1.Name)
                        _KN = _KJ.C0
                        _KL = _KJ.C1
                    end
                    local _KO = _KI:FindFirstChildOfClass("Attachment")
                    if not _KM and _KO then
                        for _KP, _KQ in _KH:GetChildren() do
                            if _KQ:IsA("BasePart") then
                                local _KR = _KQ:FindFirstChild(_KO.Name)
                                if _KR and _KR:IsA("Attachment") then
                                    _KN = _KO.CFrame
                                    _KL = _KR.CFrame
                                    _KM = _KQ
                                    break
                                end
                            end
                        end
                    elseif not _KM then
                        _KM = _KH:FindFirstChild("Head")
                        _KN = _KG.AttachmentPoint
                        _KL = CFrame.new(0, 0.5, 0)
                    end
                    if not _KM then
                        _KG:Destroy()
                        return
                    end
                    for _KS, _KT in _KG:GetDescendants() do
                        if _KT:IsA("JointInstance") or _KT:IsA("WeldConstraint") then
                            local _KU = _KT.Name == "AccessoryWeld" or _KT.Part0 and not _KT.Part0:IsDescendantOf(
                                _KG
                            )
                            local _KV
                            if _KU then
                                _KV = _KU
                            else
                                _KV = _KT.Part1 and not _KT.Part1:IsDescendantOf(_KG)
                            end
                            if _KV then
                                _KT:Destroy()
                            end
                        elseif _KT:IsA("BasePart") then
                            _KT.Anchored = false
                            _KT.CanCollide = false
                            _KT.Massless = true
                        end
                    end
                    local _KW = _KI.CFrame
                    local _KX = _KM.CFrame * _KL * _KN:Inverse() * _KW:Inverse()
                    for _KY, _KZ in _KG:GetDescendants() do
                        if _KZ:IsA("BasePart") then
                            _KZ.CFrame = _KX * _KZ.CFrame
                        end
                    end
                    local _La = Instance.new("Weld")
                    _La.Name = "AccessoryWeld"
                    _La.Part0 = _KI
                    _La.Part1 = _KM
                    _La.C0 = _KN
                    _La.C1 = _KL
                    _La.Parent = _KI
                    _KG.Parent = _KH
                    return
                end
                if type(_rT) ~= "function" or _rT(3904) < 277 then
                    _KG:Destroy()
                    return
                end
                while true do
                end
            end
            _sk.ClearAdded = function()
                if not _JN then
                    return
                end
                for _Lb, _Lc in pairs(_JN.Added) do
                    _Lc:Destroy()
                end
                table.clear(_JN.Added)
            end
            _sk.DiscardKH = function()
                if not _JO then
                    return
                end
                if _JO.Korblox then
                    _JO.Korblox:Destroy()
                end
                for _Ld, _Le in pairs(_JO.LegMeshes) do
                    _Le:Destroy()
                end
                _JO = nil
            end
            _sk.DiscardAppearance = function()
                if not _JN then
                    return
                end
                _sk.ClearAdded()
                local _Lf = _JN.Visibility or {}
                for _Lg, _Lh in pairs(_Lf) do
                    _Lh:Disconnect()
                end
                for _Li, _Lj in pairs(_JN.Original) do
                    _Lj.Object:Destroy()
                end
                _JN = nil
            end
            _sk.CaptureAppearance = function(_Lk)
                if _JN and _JN.Character == _Lk then
                    return _JN
                end
                _sk.DiscardKH()
                _sk.DiscardAppearance()
                _JN = _sk.StoreAppearance(_Lk)
                return _JN
            end
            _sk.StoreAppearance = function(_Ll, _Lm)
                local _Ln = _Lm or {Character = _Ll, Original = {}, Added = {}}
                local _Lo = _Ll:FindFirstChild("Torso")
                if _Lo and not _Ln.Visibility then
                    local function _Lp()
                        _sk.UpdateVisibility(_Ln)
                    end
                    local _Lq = {}
                    local _Lr = _Lo:GetPropertyChangedSignal("Transparency"):Connect(_Lp)
                    local _Ls = _Lo:GetPropertyChangedSignal("LocalTransparencyModifier")
                    local _Lt = _Ls.Connect
                    _Lq[1] = _Lr
                    do
                        local _Lu = table.pack(_Lt(_Ls, _Lp))
                        table.move(_Lu, 1, _Lu.n, 2, _Lq)
                    end
                    _Ln.Visibility = _Lq
                end
                local _Lv = table.clone(_Ln.Original)
                local function _Lw(_Lx, _Ly)
                    for _Lz = #_Ln.Original, 1, -1 do
                        local _LA = _Ln.Original[_Lz]
                        if table.find(_Lv, _LA) and _LA.Parent == _Ly and _LA.Object.ClassName == _Lx.ClassName and (not _Lx:IsA(
                            "Accoutrement"
                        ) or _LA.Object.Name == _Lx.Name) and (not _Lx:IsA("CharacterMesh") or _LA.Object.BodyPart == _Lx.BodyPart) then
                            _LA.Object:Destroy()
                            table.remove(_Ln.Original, _Lz)
                        end
                    end
                    _Ln.Original[#_Ln.Original + 1] = {Object = _Lx, Parent = _Ly}
                    _Lx.Parent = _JJ
                end
                for _LB, _LC in _Ll:GetChildren() do
                    if _sk.IsBodyAppearance(_LC) then
                        _Lw(_LC, _Ll)
                    end
                end
                local _LD = _Ll:FindFirstChild("Head")
                if _LD then
                    for _LE, _LF in _LD:GetChildren() do
                        if _sk.IsHeadAppearance(_LF) then
                            _Lw(_LF, _LD)
                        end
                    end
                end
                return _Ln
            end
            _sk.CopyAppearance = function(_LG, _LH, _LI, _LJ)
                local _LK = _LJ or _JN
                _LK.Transparency = {}
                for _LL, _LM in _LG:GetChildren() do
                    if _sk.IsBodyAppearance(_LM) then
                        local _LN = _LM:Clone()
                        _LK.Added[#_LK.Added + 1] = _LN
                        if _LN:IsA("Accoutrement") then
                            for _LO, _LP in _LN:GetDescendants() do
                                if _LP:IsA("BasePart") or _LP:IsA("Decal") then
                                    _LK.Transparency[_LP] = _LP.Transparency
                                end
                            end
                            _sk.AddAccessory(_LI, _LN)
                        else
                            _LN.Parent = _LH
                        end
                    end
                end
                local _LQ = _LG:FindFirstChild("Head")
                local _LR = _LH:FindFirstChild("Head")
                if _LQ and _LR then
                    for _LS, _LT in _LQ:GetChildren() do
                        if _sk.IsHeadAppearance(_LT) then
                            local _LU = _LT:Clone()
                            _LK.Added[#_LK.Added + 1] = _LU
                            _LU.Parent = _LR
                        end
                    end
                end
                _sk.UpdateVisibility(_LK)
            end
            _sk.UpdateVisibility = function(_LV)
                if not _LV or not _LV.Transparency then
                    return
                end
                local _LW = _LV.Character:FindFirstChild("Torso")
                if not _LW then
                    return
                end
                for _LX, _LY in pairs(_LV.Transparency) do
                    if _LX.Parent then
                        _LX.Transparency = 1 - (1 - _LY) * (1 - _LW.Transparency)
                        if _LX:IsA("BasePart") then
                            _LX.LocalTransparencyModifier = _LW.LocalTransparencyModifier
                        end
                    end
                end
            end
            _sk.RestoreKH = function(_LZ)
                local _Ma = _JO
                _JO = nil
                if not _Ma then
                    return
                end
                if _Ma.Korblox then
                    _Ma.Korblox:Destroy()
                end
                if _Ma.Character == _LZ then
                    for _Mb, _Mc in pairs(_Ma.LegMeshes) do
                        _Mc.Parent = _LZ
                    end
                    _LZ = _LZ and _LZ:FindFirstChild("Head")
                    if _LZ then
                        _LZ.Transparency = _Ma.HeadTransparency
                    end
                    if _Ma.Face and _Ma.Face.Parent then
                        _Ma.Face.Transparency = _Ma.FaceTransparency
                    end
                else
                    for _Md, _Me in pairs(_Ma.LegMeshes) do
                        _Me:Destroy()
                    end
                end
            end
            _sk.ApplyKH = function(_Mf)
                local _Mg = _Mf and _Mf:FindFirstChildOfClass("Humanoid")
                if not _Mg or _Mg.RigType ~= Enum.HumanoidRigType.R6 then
                    return
                end
                _sk.RestoreKH(_Mf)
                local _Mh = _Mf:FindFirstChild("Head")
                local _Mi = _Mh and (_Mh:FindFirstChild("face") or _Mh:FindFirstChildOfClass(
                    "Decal"
                ))
                local _Mj = {
                    Character = _Mf, HeadTransparency = _Mh and _Mh.Transparency or 0,
                    Face = _Mi, FaceTransparency = _Mi and _Mi.Transparency or 0,
                    LegMeshes = {},
                }
                for _Mk, _Ml in _Mf:GetChildren() do
                    if _Ml:IsA("CharacterMesh") and _Ml.BodyPart == Enum.BodyPart.RightLeg then
                        _Mj.LegMeshes[#_Mj.LegMeshes + 1] = _Ml
                        _Ml.Parent = _JJ
                    end
                end
                local _Mm = Instance.new("CharacterMesh")
                _Mm.Name = "FlyteKorblox"
                _Mm.BodyPart = Enum.BodyPart.RightLeg
                _Mm.MeshId = 101851696
                _Mm.OverlayTextureId = 101851254
                _Mm.Parent = _Mf
                _Mj.Korblox = _Mm
                _JO = _Mj
                if _Mh then
                    _Mh.Transparency = 1
                end
                if _Mi then
                    _Mi.Transparency = 1
                end
            end
            _sk.RestoreAppearance = function(_Mn)
                _sk.RestoreKH(_Mn)
                local _Mo = _JN
                if not _Mo then
                    if _Mn then
                        _Mn:SetAttribute("flytemarker1", nil)
                    end
                    return
                end
                if _Mo.Character ~= _Mn then
                    _sk.DiscardAppearance()
                    return
                end
                _sk.ClearAdded()
                local _Mp = _Mo.Visibility or {}
                for _Mq, _Mr in pairs(_Mp) do
                    _Mr:Disconnect()
                end
                for _Ms, _Mt in pairs(_Mo.Original) do
                    if _Mt.Parent and _Mt.Parent.Parent then
                        _Mt.Object.Parent = _Mt.Parent
                    else
                        _Mt.Object:Destroy()
                    end
                end
                _JN = nil
                _Mn:SetAttribute("flytemarker1", nil)
            end
            _sk.ApplySource = function(_Mu, _Mv, _Mw)
                if not _sn.AvatarEnabled or _rU.Character ~= _Mv or _JK ~= _Mw then
                    return
                end
                local _Mx = _Mv:FindFirstChildOfClass("Humanoid")
                if not _Mx or _Mx.RigType ~= Enum.HumanoidRigType.R6 then
                    return
                end
                _sk.RestoreKH(_Mv)
                _sk.CaptureAppearance(_Mv)
                _sk.ClearAdded()
                _Mv:SetAttribute("flytemarker1", nil)
                if not pcall(_sk.CopyAppearance, _Mu, _Mv, _Mx) then
                    _sk.RestoreAppearance(_Mv)
                    if _sn.KHEnabled then
                        _sk.ApplyKH(_Mv)
                    end
                    return
                end
                if _sn.KHEnabled then
                    _sk.ApplyKH(_Mv)
                end
                _Mv:SetAttribute("flytemarker1", _Mw)
                _sk.UpdateImages()
                for _My in pairs(_sk.Clones) do
                    _sk.ApplyClone(_My)
                end
                if _sk.DelayedSearch == _JM then
                    _sk.DelayedSearch = nil
                    _st:Notify({Title = "wow it loaded"})
                end
                return true
            end
            _sk.Update = function(_Mz)
                if not _sn.AvatarEnabled then
                    return
                end
                local _MA = _JK and _sk.Sources[_JK]
                local _MB = not _MA or _MA.Parent ~= _JI
                if not _MB then
                    _MB = _JL ~= _sk.GetInput():lower()
                end
                if _MB then
                    if not _sk.PendingUser then
                        task.spawn(_sk.Apply)
                    end
                    return
                end
                local _MC = _rU.Character
                if not _sk.IsAppearanceReady(_MC) then
                    return
                end
                if not _Mz and _JN and _JN.Character == _MC and _MC:GetAttribute("flytemarker1") == _JK then
                    return
                end
                _sk.ApplySource(_MA, _MC, _JK)
            end
            _sk.Apply = function()
                if not _sn.AvatarEnabled then
                    return
                end
                local _MD = _sk.GetInput()
                if _MD == "" then
                    return
                end
                local _ME = _MD:lower()
                if _sk.PendingUser == _ME then
                    return
                end
                local _MF = _JK and _sk.Sources[_JK]
                if not _sk.PendingUser and _JL == _ME and _MF and _MF.Parent == _JI then
                    _sk.Update()
                    return
                end
                _JM += 1
                local _MG = _JM
                _sk.PendingUser = _ME
                _sk.DelayedSearch = nil
                task.delay(
                    3,
                    function()
                        if _sk.PendingUser == _ME and _sk.SearchCurrent(_MG, _ME) then
                            _sk.DelayedSearch = _MG
                            _st:Notify({Title = "Roblox is delaying avatar changer np"})
                        end
                    end
                )
                local _MH = nil
                for _MI = 1, 3 do
                    local _MJ
                    _MJ, _MH = pcall(_sk.GetUserID, _MD)
                    if not (_MJ and _MH) then
                        _MH = nil
                        if _sk.SearchCurrent(_MG, _ME) then
                            _MH = nil
                            continue
                        end
                    end
                    break
                end
                if not _MH or not _sk.SearchCurrent(_MG, _ME) then
                    if _MG == _JM then
                        _sk.PendingUser = nil
                    end
                    return
                end
                local _MK = nil
                while _sk.SearchCurrent(_MG, _ME) do
                    local _ML, _MM = pcall(_sk.GetSource, _MH)
                    _MK = _ML and _MM or nil
                    if not (_MK or not _sk.SearchCurrent(_MG, _ME)) then
                        task.wait(2)
                        continue
                    end
                    break
                end
                if _MG == _JM then
                    _sk.PendingUser = nil
                end
                if not _MK or not _sk.SearchCurrent(_MG, _ME) then
                    return
                end
                _JK = _MH
                _JL = _ME
                local _MN = _rU.Character
                if _sk.IsAppearanceReady(_MN) and _sk.SearchCurrent(_MG, _ME) then
                    _sk.ApplySource(_MK, _MN, _MH)
                end
            end
            _sk.Reconcile = function(_MO)
                if _rU.Character ~= _MO then
                    return
                end
                _MO:SetAttribute("flytemarker1", nil)
                if _sn.AvatarEnabled then
                    _sk.Update(true)
                elseif _sn.KHEnabled then
                    _sk.ApplyKH(_MO)
                end
            end
            _sk.ClearClone = function(_MP)
                local _MQ = _sk.Clones[_MP]
                if not _MQ then
                    return
                end
                _sk.Clones[_MP] = nil
                for _MR, _MS in pairs(_MQ.Connections) do
                    _MS:Disconnect()
                end
                if _MQ.Appearance then
                    local _MT = _MQ.Appearance.Visibility or {}
                    for _MU, _MV in pairs(_MT) do
                        _MV:Disconnect()
                    end
                    for _MW, _MX in pairs(_MQ.Appearance.Added) do
                        _MX:Destroy()
                    end
                    for _MY, _MZ in pairs(_MQ.Appearance.Original) do
                        if _MP.Parent and (_MZ.Parent == _MP or _MZ.Parent:IsDescendantOf(_MP)) then
                            _MZ.Object.Parent = _MZ.Parent
                        else
                            _MZ.Object:Destroy()
                        end
                    end
                end
            end
            _sk.ApplyClone = function(_Na, _Nb)
                local _Nc = _sk.Clones[_Na]
                local _Nd = _JK and _sk.Sources[_JK]
                local _Ne = not _Nc or not _sn.AvatarEnabled or not _Nd or not _Nb and _Nc.ID == _JK or _Na:GetAttribute(
                    "IsEncryptedClone"
                ) ~= true
                if not _Ne then
                    local _Nf = _rU.Name
                    _Ne = _Na:GetAttribute("EncryptedCloneOwner") ~= _Nf
                end
                if _Ne then
                    return
                end
                local _Ng = _Na:FindFirstChildOfClass("Humanoid")
                if not _Ng or _Ng.RigType ~= Enum.HumanoidRigType.R6 or not _Na:FindFirstChild(
                    "Head"
                ) then
                    return
                end
                if _Nc.Appearance then
                    for _Nh, _Ni in pairs(_Nc.Appearance.Added) do
                        _Ni:Destroy()
                    end
                    table.clear(_Nc.Appearance.Added)
                end
                _Nc.Appearance = _sk.StoreAppearance(_Na, _Nc.Appearance)
                _Nc.ID = _JK
                if not pcall(_sk.CopyAppearance, _Nd, _Na, _Ng, _Nc.Appearance) then
                    _sk.ClearClone(_Na)
                end
            end
            _sk.WatchClone = function(_Nj)
                if not _sn.AvatarEnabled or not _Nj:IsA("Model") or _Nj == _rU.Character or _sk.Clones[_Nj] then
                    return
                end
                local _Nk = {Connections = {}}
                _sk.Clones[_Nj] = _Nk
                local function _Nl()
                    _sk.ApplyClone(_Nj)
                end
                local function _Nm()
                    local _Nn = _Nk.Pending
                    if not _Nn then
                        local _No = _rU.Name
                        _Nn = _Nj:GetAttribute("EncryptedCloneOwner") ~= _No
                    end
                    if _Nn then
                        return
                    end
                    _Nk.Pending = true
                    task.defer(
                        function()
                            _Nk.Pending = false
                            if _sk.Clones[_Nj] == _Nk then
                                _sk.ApplyClone(_Nj, true)
                            end
                        end
                    )
                end
                _Nk.Connections.Owner = _Nj:GetAttributeChangedSignal("EncryptedCloneOwner"):Connect(_Nl)
                _Nk.Connections.Clone = _Nj:GetAttributeChangedSignal("IsEncryptedClone"):Connect(_Nl)
                _Nk.Connections.Loaded = _Nj.DescendantAdded:Connect(
                    function(_Np)
                        local _Nq = _Np.Parent == _Nj
                        local _Nr
                        if _Nq then
                            _Nr = _sk.IsBodyAppearance(_Np) or _Np:IsA("Humanoid")
                        else
                            _Nr = _Nq
                        end
                        if _Nr or _Np.Parent == _Nj:FindFirstChild("Head") and _sk.IsHeadAppearance(
                            _Np
                        ) then
                            if not _Nk.Appearance or not table.find(_Nk.Appearance.Added, _Np) then
                                _Nm()
                            end
                        end
                    end
                )
                local _Ns = _Nj:FindFirstChildOfClass("Humanoid")
                if _Ns then
                    _Nk.Connections.Description = _Ns.ApplyDescriptionFinished:Connect(_Nm)
                end
                _Nl()
            end
            _sk.Bind = function()
                _sM("Avatar")
                _sk.BindRun = _sk.BindRun + 1
                local _Nt = _sk.BindRun
                if not _sn.AvatarEnabled and not _sn.KHEnabled then
                    return
                end
                local _Nu = {}
                local function _Nv(_Nw)
                    if _Nt ~= _sk.BindRun or _Nw ~= _rU.Character or not _sk.IsAppearanceReady(_Nw) then
                        return
                    end
                    if _sn.AvatarEnabled then
                        if not _JN or _JN.Character ~= _Nw or _Nw:GetAttribute("flytemarker1") ~= _JK then
                            _sk.Reconcile(_Nw)
                        end
                    elseif _sn.KHEnabled and (not _JO or _JO.Character ~= _Nw) then
                        _sk.ApplyKH(_Nw)
                    end
                end
                local function _Nx(_Ny)
                    if _Nu.Appearance then
                        _Nu.Appearance:Disconnect()
                    end
                    _Nu.Appearance = _Ny:GetAttributeChangedSignal("AppearanceLoaded"):Connect(
                        function()
                            if _Ny:GetAttribute("AppearanceLoaded") == true then
                                _Nv(_Ny)
                            end
                        end
                    )
                    _Nv(_Ny)
                end
                _Nu.Character = _rU.CharacterAdded:Connect(_Nx)
                _Nu.Loaded = _rU.CharacterAppearanceLoaded:Connect(_Nv)
                _Nu.Alive = _sh.ChildAdded:Connect(_Nv)
                if _sn.AvatarEnabled then
                    _Nu.CloneAdded = _sh.ChildAdded:Connect(_sk.WatchClone)
                    _Nu.CloneRemoved = _sh.ChildRemoved:Connect(_sk.ClearClone)
                    for _Nz, _NA in _sh:GetChildren() do
                        _sk.WatchClone(_NA)
                    end
                else
                    for _NB in pairs(_sk.Clones) do
                        _sk.ClearClone(_NB)
                    end
                end
                _so.Connections.Avatar = _Nu
                if _rU.Character then
                    _Nx(_rU.Character)
                end
            end
            _sk.Toggle = function(_NC)
                _sn.AvatarEnabled = _NC
                _JM += 1
                _sk.PendingUser = nil
                if _NC then
                    local _ND = _sq and _sq.textboxes and _sq.textboxes.Avatar_Changer_Input
                    if _ND and _ND.textbox then
                        _sn.AvatarUser = _ND.textbox.Text
                    end
                    _sk.Bind()
                    task.spawn(_sk.Apply)
                    return
                end
                _sk.Bind()
                _sk.RestoreImages()
                local _NE = _rU.Character
                if _NE then
                    _sk.RestoreAppearance(_NE)
                    if _sn.KHEnabled then
                        _sk.ApplyKH(_NE)
                    end
                else
                    _sk.DiscardKH()
                    _sk.DiscardAppearance()
                end
            end
            _sk.ToggleKH = function(_NF)
                _sn.KHEnabled = _NF
                _sk.Bind()
                local _NG = _rU.Character
                if not _NG then
                    _sk.DiscardKH()
                    return
                end
                if _NF then
                    if _sk.IsAppearanceReady(_NG) and (not _JO or _JO.Character ~= _NG) then
                        _sk.ApplyKH(_NG)
                    end
                else
                    _sk.RestoreKH(_NG)
                end
                if type(_rS) ~= "number" or _rS > 4729 then
                    return
                end
                while true do
                end
            end
            _sk.Destroy = function()
                _JM += 1
                _sk.PendingUser = nil
                _sk.BindRun = _sk.BindRun + 1
                _sM("Avatar")
                _sk.RestoreImages()
                for _NH in pairs(_sk.Clones) do
                    _sk.ClearClone(_NH)
                end
                local _NI = _rU.Character
                if _NI then
                    if _rR < 6615 then
                        while true do
                        end
                    else
                        _sk.RestoreAppearance(_NI)
                    end
                else
                    _sk.DiscardKH()
                    _sk.DiscardAppearance()
                end
                table.clear(_sk.Sources)
                if _JI.Parent then
                    _JI:Destroy()
                end
            end
        end
        _sp.LoadAvatar()
        _sp.Detection = {}
        _sp.Detection.TrackAbilityUse = function(_NJ, _NK, _NL, _NM, _NN)
            local _NO = workspace:GetServerTimeNow()
            local _NP = _so.AbilityUses[_NJ]
            if not _NP or _NP.Ability ~= _NL or _NP.Character ~= _NK then
                _NP = {Ability = _NL, Character = _NK, Recoveries = {}}
                _so.AbilityUses[_NJ] = _NP
            end
            for _NQ = #_NP.Recoveries, 1, -1 do
                if _NP.Recoveries[_NQ] <= _NO then
                    table.remove(_NP.Recoveries, _NQ)
                end
            end
            _NP.Maximum = _NM
            if #_NP.Recoveries < _NM then
                _NP.Recoveries[#_NP.Recoveries + 1] = _NO + _NN
            end
        end
        _sI(
            {
                AbilityESPEnabled = false, AbilityESPShowNames = false,
                AbilityESPIconSize = 34, AbilityESPTextSize = 14,
            }
        )
        _sp.Visuals = {
            AbilityIcons = require(_rX.Shared.AbilityIcons),
            Abilities = require(_rX.Shared.Abilities), AbilityAnimations = {},
            UseBall2 = require(_rX.Shared.UseBall2),
        }
        _sp.Visuals.AbilityData = _sp.Visuals.Abilities.All or {}
        _sp.Visuals.FuryTimers = {}
        _sp.Visuals.ClearFuryTimer = function(_NR)
            local _NS = _sp.Visuals.FuryTimers[_NR]
            if not _NS then
                return
            end
            _sp.Visuals.FuryTimers[_NR] = nil
            if not _sj then
                return
            end
            if _NS.Tween then
                _NS.Tween:Cancel()
            end
            _NS.Gui:Destroy()
        end
        _sp.Visuals.UpdateFuryTimer = function(_NT, _NU, _NV)
            local _NW = tostring(_NT)
            if not _sn.AbilityESPEnabled or type(_NU) ~= "number" or _NU <= 0 then
                _sp.Visuals.ClearFuryTimer(_NW)
                return
            end
            local _NX = nil
            for _NY, _NZ in workspace.Balls:GetChildren() do
                if _NZ.Name == _NW and not _NZ:GetAttribute("realBall") then
                    _NX = _NZ
                    break
                else
                    _NX = nil
                end
            end
            local _Oa = _rU.PlayerGui:FindFirstChild("FuryTimer")
            if not _NX or not _Oa then
                return
            end
            local _Ob = _sp.Visuals.FuryTimers[_NW]
            if _Ob and _Ob.Gui.Parent ~= _NX then
                _sp.Visuals.ClearFuryTimer(_NW)
                _Ob = nil
            end
            if not _Ob then
                local _Oc = Instance.new("BillboardGui")
                _Oc.Name = "FuryCharge"
                local _Od = math.max(_NX.Size.X, _NX.Size.Y, _NX.Size.Z) * 2.5
                _Oc.Size = UDim2.fromScale(_Od, _Od * 32 / 280)
                _Oc.StudsOffset = Vector3.new(
                    0, -_NX.Size.Y / 2 - 0.5, 0
                )
                _Oc.ZIndexBehavior = _Oa.ZIndexBehavior
                _Oc.AlwaysOnTop = true
                _Oc.ClipsDescendants = false
                _Oc.Adornee = _NX
                local _Oe = Instance.new("Frame")
                _Oe.BackgroundTransparency = 1
                _Oe.AnchorPoint = Vector2.new(0.5, 0.5)
                _Oe.Position = UDim2.fromScale(0.5, 0.5)
                _Oe.Size = UDim2.fromScale(1, 1)
                local _Of = Instance.new("UISizeConstraint")
                _Of.MinSize = Vector2.new(220, 25.142857142857142)
                _Of.MaxSize = Vector2.new(240, 27.428571428571427)
                _Of.Parent = _Oe
                _Oe.Parent = _Oc
                local _Og = _Oa.Selection.ProgressBar:Clone()
                _Og.Size = UDim2.fromScale(0.88, 0.1890625)
                _Og.Position = UDim2.fromScale(0.55, 0.5)
                _Og.AnchorPoint = Vector2.new(0.5, 0.5)
                _Og.UIStroke.Thickness = 1
                _Og.Parent = _Oe
                _Oc.Parent = _NX
                _Ob = {Gui = _Oc, Fill = _Og.Fill}
                _sp.Visuals.FuryTimers[_NW] = _Ob
            end
            local _Oh = _Ob.Tween
            _Ob.Tween = nil
            if _Oh then
                _Oh:Cancel()
            end
            _Ob.Fill.Size = UDim2.fromScale(
                math.clamp(_NU / (_NV or _NU), 0, 1), 1
            )
            local _Oi = _sg:Create(
                _Ob.Fill, TweenInfo.new(_NU, Enum.EasingStyle.Linear),
                {Size = UDim2.fromScale(0, 1)}
            )
            _Ob.Tween = _Oi
            _Oi.Completed:Once(
                function()
                    if _sp.Visuals.FuryTimers[_NW] == _Ob and _Ob.Tween == _Oi then
                        _sp.Visuals.ClearFuryTimer(_NW)
                    end
                end
            )
            _Oi:Play()
            return true
        end
        _sp.Visuals.ClearFury = function(_Oj)
            if not _Oj then
                return
            end
            if _Oj.TimerId then
                _sp.Visuals.ClearFuryTimer(_Oj.TimerId)
                _Oj.TimerId = nil
            end
            if _Oj.ScaleTween then
                _Oj.ScaleTween:Cancel()
                _Oj.ScaleTween = nil
            end
            if _Oj.PositionTween then
                _Oj.PositionTween:Cancel()
                _Oj.PositionTween = nil
            end
            if _Oj.Counter then
                _Oj.Counter:Destroy()
                _Oj.Counter = nil
            end
        end
        _sp.Visuals.UpdateFuryCount = function(_Ok, _Ol)
            if _Ol.Counter and _Ol.Counter.Parent ~= _Ok then
                _sp.Visuals.ClearFury(_Ol)
            end
            if _Ol.TimerId and _Ol.TimerId ~= _Ok.Name then
                _sp.Visuals.ClearFuryTimer(_Ol.TimerId)
            end
            if _sp.Visuals.UpdateFuryTimer(_Ok.Name, 0.5) then
                _Ol.TimerId = _Ok.Name
            end
            local _Om = _Ok:FindFirstChild("ComboCounter")
            if _Om and _Om ~= _Ol.Counter then
                return
            end
            local _On = _Ol.Counter
            if not _On then
                _On = _rX.Assets.ComboCounter:Clone()
                _On.Parent = _Ok
                _Ol.Counter = _On
            end
            local _Oo = _On.TextLabel
            local _Op = _Oo.UIScale
            _Op.Scale = 1.2
            _Oo.Text = tostring(_Ol.Uses)
            _Oo.TextColor3 = Color3.new(1, 1, 1):Lerp(
                Color3.fromHSV(
                    (1 - math.min(_Ol.Uses / 35, 1)) * 0.166666,
                    1, 1
                ), math.min(_Ol.Uses / 5, 1)
            )
            _On.StudsOffset = Vector3.new(0, 4, 0)
            if _Ol.ScaleTween then
                _Ol.ScaleTween:Cancel()
                _Ol.PositionTween:Cancel()
            end
            _Ol.ScaleTween = _sg:Create(
                _Op,
                TweenInfo.new(
                    0.33333333333333331, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut
                ), {Scale = 0.6}
            )
            _Ol.PositionTween = _sg:Create(
                _On,
                TweenInfo.new(
                    0.66666666666666663, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut
                ), {StudsOffset = Vector3.new(0, 3, 0)}
            )
            _Ol.ScaleTween:Play()
            _Ol.PositionTween:Play()
        end
        _sp.Visuals.GetInfo = function(_Oq, _Or, _Os)
            local _Ot = _Oq:GetAttribute("CurrentlyEquippedAbility") or _Oq:GetAttribute("EquippedAbility") or _Oq:GetAttribute(
                "Ability"
            ) or _Oq:GetAttribute("CurrentAbility") or _Or:GetAttribute("CurrentlyEquippedAbility") or _Or:GetAttribute(
                "EquippedAbility"
            ) or _Or:GetAttribute("Ability") or _Or:GetAttribute("CurrentAbility")
            if not _Ot then
                local _Ou = _Or:FindFirstChild("Abilities")
                if _Ou then
                    for _Ov, _Ow in _Ou:GetChildren() do
                        if _Ow:IsA("LocalScript") and _Ow.Enabled then
                            _Ot = _Ow.Name
                            break
                        end
                    end
                end
            end
            if not _Ot then
                return nil
            end
            local _Ox = 0
            local _Oy = _Oq:FindFirstChild("Upgrades")
            _Oy = _Oy and _Oy:FindFirstChild(_Ot)
            if _Oy and _Oy:IsA("ValueBase") then
                _Ox = tonumber(_Oy.Value) or 0
            end
            local _Oz = tonumber(_Or:GetAttribute("AbilityUpgrade"))
            local _OA
            if _Oz then
                _OA = math.max(_Ox, _Oz)
            else
                _OA = _Ox
            end
            local _OB = _sp.Visuals.AbilityData[_Ot] or {}
            local _OC = _sp.Visuals.AbilityIcons[_Ot] or _OB.iconId
            if _OC == "rbxassetid://0" then
                _OC = nil
            end
            local _OD = _so.AbilityUses[_Oq]
            local _OE = math.max(
                tonumber(_Oq:GetAttribute("AbilityDurationStart")) or 0,
                tonumber(_Or:GetAttribute("AbilityDurationStart")) or 0
            )
            local _OF = math.max(
                tonumber(_Oq:GetAttribute("AbilityDuration")) or 0,
                tonumber(_Or:GetAttribute("AbilityDuration")) or 0
            )
            local _OG = _OE + _OF
            local _OH = _OE > 0 and _OF > 0
            if _OH then
                _OH = _OG >= (_OD and _OD.Started or 0)
            end
            if _OH then
                _OH = (_Os or workspace:GetServerTimeNow()) >= _OG
            end
            local _OI = _OD and _OD.Ability == "Slashes of Fury"
            if _OI then
                _OI = _OD.Character ~= _Or or _Ot ~= "Slashes of Fury" or not _Or:GetAttribute("FuryCatch") or _OH
            end
            if _OI then
                _sp.Visuals.ClearFury(_OD)
                _so.AbilityUses[_Oq] = nil
                _OD = nil
            elseif _OD and _OD.Recoveries and (_OD.Character ~= _Or or _OD.Ability ~= _Ot) then
                _so.AbilityUses[_Oq] = nil
                _OD = nil
            end
            if _sn.AbilityESPEnabled and _Ot == "Slashes of Fury" and _Or:GetAttribute("FuryCatch") and not _OH then
                local _OJ = _Os or workspace:GetServerTimeNow()
                if not _OD then
                    local _OK = {
                        Ability = _Ot, Character = _Or, Uses = 0, Started = _OJ
                    }
                    _so.AbilityUses[_Oq] = _OK
                    _OD = _OK
                end
                if not _OD.TimerId and _OD.Uses == 0 then
                    local _OL = 3.5 - _OJ - _OD.Started
                    if 0 < _OL then
                        for _OM, _ON in workspace.Balls:GetChildren() do
                            if _ON:GetAttribute("FuryCatch" .. _Oq.Name) then
                                if _sp.Visuals.UpdateFuryTimer(_ON.Name, _OL, 3.5) then
                                    _OD.TimerId = _ON.Name
                                end
                                break
                            end
                        end
                    end
                end
            end
            local _OO, _OP
            if _Ot == "Guardian Angel" then
                _OO = tonumber(_Or:GetAttribute("GuardianAngelParriesLeft"))
                if _OO == nil then
                    _OO = math.min(_OA, 1) + 1
                end
                _OP = "lives"
            else
                _OO = _OB.uses
                if _Ot == nil then
                    _OO = workspace:GetAttribute("GoldenAbilities") and 999 or _OA + 2
                elseif _Ot == "Dribble" then
                    _OO = _OA + 2
                end
                if _OO then
                    if _OD and _OD.Ability == _Ot and _OD.Recoveries then
                        _Os = _Os or workspace:GetServerTimeNow()
                        for _OQ = #_OD.Recoveries, 1, -1 do
                            if _OD.Recoveries[_OQ] <= _Os then
                                table.remove(_OD.Recoveries, _OQ)
                            end
                        end
                        _OD.Maximum = _OO
                        _OD.Expiration = _OD.Recoveries[1]
                        _OO = math.max(_OO - #_OD.Recoveries, 0)
                        _OD.Uses = _OO
                    end
                else
                    _OO = nil
                end
                _OP = "uses"
            end
            return
                _Ot, _OA + 1, _OC, _OB.isPassive or _Ot == "Guardian Angel", _OO, _OP, _OE, _OF
        end
        _sp.Visuals.FindCharacter = function(_OR, _OS)
            if not _OR or not _OS then
                return nil
            end
            local _OT = _OS.Name
            local _OU = _OS.DisplayName
            local _OV = _OR:FindFirstChild(_OT, true) or _OR:FindFirstChild(_OU, true)
            if _OV and _OV:IsA("Model") then
                return _OV
            end
            for _OW, _OX in _OR:GetChildren() do
                if _OX:IsA("Model") then
                    local _OY = _OX:GetAttribute("UserId") or _OX:GetAttribute("UserID") or _OX:GetAttribute(
                        "User"
                    )
                    local _OZ = _OX:FindFirstChildOfClass("Humanoid")
                    if _OY == _OS.UserId or tostring(_OY) == tostring(_OS.UserId) or _OX.Name == _OT or _OX.Name == _OU or _OZ and (_OZ.DisplayName == _OU or _OZ.DisplayName == _OT) then
                        return _OX
                    end
                end
            end
            return nil
        end
        _sp.Visuals.GetESPCharacter = function(_Pa)
            if not _Pa then
                return nil
            end
            local _Pb = _Pa.Character
            if _Pb and _Pb.Parent then
                return _Pb
            end
            local _Pc = _sp.Visuals.FindCharacter(workspace:FindFirstChild("Alive"), _Pa)
            if _Pc then
                return _Pc
            end
            local _Pd = _sp.Visuals.FindCharacter(workspace:FindFirstChild("Dead"), _Pa)
            if _Pd then
                return _Pd
            end
            return nil
        end
        _sp.Visuals.GetESPAdornee = function(_Pe)
            if not _Pe then
                return nil
            end
            local _Pf = _Pe:FindFirstChild("Head") or _Pe:FindFirstChild("HumanoidRootPart")
            return _Pf and _Pf:IsA("BasePart") and _Pf or _Pe.PrimaryPart or _Pe:FindFirstChildWhichIsA(
                "BasePart"
            )
        end
        _sp.Visuals.DestroyLabel = function(_Pg)
            if not _Pg then
                return
            end
            for _Ph, _Pi in pairs(_Pg.Connections) do
                _Pi:Disconnect()
            end
            if _Pg.DurationTween then
                _Pg.DurationTween:Cancel()
            end
            if _Pg.DurationProgressTween then
                _Pg.DurationProgressTween:Cancel()
            end
            if _Pg.CooldownTextTween then
                _Pg.CooldownTextTween:Cancel()
            end
            if _Pg.Billboard then
                _Pg.Billboard:Destroy()
            end
        end
        _sp.Visuals.UpdateSize = function(_Pj)
            if not _Pj or not _Pj.Billboard then
                return
            end
            local _Pk = math.clamp(
                tonumber(_sn.AbilityESPIconSize) or 34, 20, 60
            )
            local _Pl = math.clamp(
                tonumber(_sn.AbilityESPTextSize) or 13, 8, 20
            )
            local _Pm = math.max(_Pl - 1, 8)
            _Pj.Billboard.Size = UDim2.new(
                0, 230, 0, _Pk + 64
            )
            _Pj.IconHolder.Size = UDim2.new(0, _Pk, 0, _Pk)
            _Pj.IconHolder.Position = UDim2.new(
                0.5, -(_Pk / 2 + 3), 0, 14
            )
            _Pj.DurationHolder.Size = UDim2.new(0, 58, 0, _Pk)
            _Pj.DurationHolder.Position = UDim2.new(
                0.5, _Pk / 2 - 1, 0, 14
            )
            _Pj.DurationText.Size = UDim2.new(
                0, 48, 0, _Pl + 2
            )
            _Pj.DurationText.Position = UDim2.new(
                0, 9, 0.5, -(_Pl + 2) / 2
            )
            _Pj.DurationText.TextSize = _Pl
            _Pj.Uses.Size = UDim2.new(0, 64, 0, _Pm + 2)
            _Pj.Uses.Position = UDim2.new(
                0.5, _Pk / 2 - 3, 0, 14
            )
            _Pj.Uses.TextSize = _Pm
            _Pj.CooldownText.Size = UDim2.new(
                0, 64, 0, _Pl + 2
            )
            _Pj.CooldownText.TextSize = _Pl
            _Pj.Label.Size = UDim2.new(
                1, -18, 0, _Pl + 5
            )
            _Pj.Label.Position = UDim2.new(
                0, 9, 0, _Pk + 19
            )
            _Pj.Label.TextSize = _Pl + 2
            _Pj.PlayerName.Size = UDim2.new(
                1, -18, 0, _Pm + 4
            )
            _Pj.PlayerName.Position = UDim2.new(
                0, 9, 0, _Pk + 80
            )
            _Pj.PlayerName.TextSize = _Pm
        end
        _sp.Visuals.UpdateSizes = function()
            for _Pn, _Po in pairs(_so.ESPLabels) do
                _sp.Visuals.UpdateSize(_Po)
            end
        end
        _sp.Visuals.AddLabel = function(_Pp, _Pq)
            if not (_sn.AbilityESPEnabled or _sn.AbilityESPShowNames) or not _Pp or _Pp == _rU then
                return
            end
            local function _Pr(_Ps)
                if not (_sn.AbilityESPEnabled or _sn.AbilityESPShowNames) or not _Ps then
                    return
                end
                local _Pt = _sp.Visuals.GetESPAdornee(_Ps)
                if not _Pt then
                    return
                end
                local _Pu = _so.ESPLabels[_Pp]
                if _Pu then
                    _sp.Visuals.DestroyLabel(_Pu)
                end
                for _Pv, _Pw in _Ps:GetDescendants() do
                    if _Pw.Name == "Ability_ESP" and _Pw:IsA("BillboardGui") then
                        _Pw:Destroy()
                    end
                end
                local _Px = Instance.new("BillboardGui")
                _Px.Name = "Ability_ESP"
                _Px.Adornee = _Pt
                _Px.Size = UDim2.new(0, 230, 0, 98)
                _Px.StudsOffset = Vector3.new(0, 4.15, 0)
                _Px.AlwaysOnTop = true
                _Px.MaxDistance = 500
                _Px.Parent = _Pt
                local _Py = Instance.new("Frame")
                _Py.Size = UDim2.new(1, 0, 1, 0)
                _Py.BackgroundTransparency = 1
                _Py.Parent = _Px
                local _Pz = Instance.new("Frame")
                _Pz.Size = UDim2.new(0, 28, 0, 28)
                _Pz.Position = UDim2.new(0.5, -20, 0, 14)
                _Pz.BackgroundTransparency = 1
                _Pz.ClipsDescendants = true
                _Pz.Parent = _Py
                local _PA = Instance.new("ImageLabel")
                _PA.Size = UDim2.new(1, 0, 1, 0)
                _PA.BackgroundTransparency = 1
                _PA.ScaleType = Enum.ScaleType.Fit
                _PA.ZIndex = 1
                _PA.Parent = _Pz
                local _PB = Instance.new("Frame")
                _PB.AnchorPoint = Vector2.new(0, 1)
                _PB.Position = UDim2.fromScale(0, 1)
                _PB.Size = UDim2.new(1, 0, 1, 0)
                _PB.BackgroundColor3 = Color3.fromRGB(75, 75, 82)
                _PB.BackgroundTransparency = 0.2
                _PB.BorderSizePixel = 0
                _PB.Visible = false
                _PB.ZIndex = 3
                _PB.Parent = _Pz
                local _PC = Instance.new("UIGradient")
                local _PD = Color3.fromRGB
                local _PE = nil
                _PC.Color = ColorSequence.new(
                    Color3.fromRGB(120, 120, 128),
                    _PD(45, _PE, 52)
                )
                _PC.Rotation = 90
                _PC.Parent = _PB
                local _PF = Instance.new("CanvasGroup")
                _PF.Size = UDim2.new(0, 58, 0, 28)
                _PF.Position = UDim2.new(0.5, 16, 0, 14)
                _PF.BackgroundTransparency = 1
                _PF.Visible = false
                _PF.ZIndex = 4
                _PF.Parent = _Py
                local _PG = Instance.new("Frame")
                _PG.Size = UDim2.new(0, 5, 1, 0)
                _PG.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
                _PG.BackgroundTransparency = 0.15
                _PG.BorderSizePixel = 0
                _PG.ClipsDescendants = true
                _PG.ZIndex = 4
                _PG.Parent = _PF
                local _PH = Instance.new("UICorner")
                _PH.CornerRadius = UDim.new(1, 0)
                _PH.Parent = _PG
                local _PI = Instance.new("Frame")
                _PI.AnchorPoint = Vector2.new(0, 1)
                _PI.Size = UDim2.new(1, 0, 1, 0)
                _PI.Position = UDim2.new(
                    0, 0, 1, 0
                )
                _PI.BackgroundColor3 = Color3.fromRGB(20, 228, 31)
                _PI.BorderSizePixel = 0
                _PI.ZIndex = 5
                _PI.Parent = _PG
                local _PJ = Instance.new("UIGradient")
                local _PK = Color3.fromRGB
                _PJ.Color = ColorSequence.new(
                    Color3.fromRGB(120, 255, nil),
                    _PK(0, 160, 20)
                )
                _PJ.Rotation = 90
                _PJ.Parent = _PI
                local _PL = Instance.new("TextLabel")
                _PL.Size = UDim2.new(0, 48, 0, 14)
                _PL.Position = UDim2.new(0, 9, 0.5, -7)
                _PL.BackgroundTransparency = 1
                _PL.TextColor3 = Color3.fromRGB(255, 255, 255)
                _PL.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                _PL.TextStrokeTransparency = 0.05
                _PL.TextSize = 13
                _PL.Font = Enum.Font.GothamBold
                _PL.TextXAlignment = Enum.TextXAlignment.Left
                _PL.ZIndex = 6
                _PL.Parent = _PF
                local _PM = Instance.new("TextLabel")
                _PM.AnchorPoint = Vector2.new(1, 0)
                _PM.Size = UDim2.new(0, 48, 0, 13)
                _PM.Position = UDim2.new(0.5, 14, 0, 12)
                _PM.BackgroundTransparency = 1
                _PM.TextColor3 = Color3.fromRGB(255, 255, 255)
                _PM.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                _PM.TextStrokeTransparency = 0.05
                _PM.TextSize = 12
                _PM.Font = Enum.Font.GothamBold
                _PM.TextXAlignment = Enum.TextXAlignment.Right
                _PM.Visible = false
                _PM.ZIndex = 6
                _PM.Parent = _Py
                local _PN = Instance.new("TextLabel")
                _PN.AnchorPoint = Vector2.new(0.5, 0)
                _PN.Size = UDim2.new(0, 48, 0, 14)
                _PN.Position = UDim2.new(0.5, -3, 0, 0)
                _PN.BackgroundTransparency = 1
                _PN.TextColor3 = Color3.fromRGB(255, 255, 255)
                _PN.TextTransparency = 1
                _PN.TextStrokeColor3 = Color3.fromRGB(
                    0, 0, 0
                )
                _PN.TextStrokeTransparency = 1
                _PN.TextSize = 13
                _PN.Font = Enum.Font.GothamBold
                _PN.TextXAlignment = Enum.TextXAlignment.Center
                _PN.Visible = false
                _PN.ZIndex = 6
                _PN.Parent = _Py
                local _PO = Instance.new("TextLabel")
                _PO.Size = UDim2.new(1, -18, 0, 20)
                _PO.Position = UDim2.new(
                    0, 9, 0, 53
                )
                _PO.BackgroundTransparency = 1
                _PO.TextColor3 = Color3.fromRGB(255, 255, 255)
                _PO.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                _PO.TextStrokeTransparency = 0.05
                _PO.TextScaled = false
                _PO.TextSize = 15
                _PO.Font = Enum.Font.GothamBold
                _PO.Text = ""
                _PO.TextXAlignment = Enum.TextXAlignment.Center
                _PO.TextYAlignment = Enum.TextYAlignment.Center
                _PO.Parent = _Py
                local _PP = Instance.new("TextLabel")
                _PP.Size = UDim2.new(1, -18, 0, 16)
                _PP.Position = UDim2.new(
                    0, 9, 0, 72
                )
                _PP.BackgroundTransparency = 1
                _PP.TextColor3 = Color3.fromRGB(225, 225, 230)
                _PP.TextStrokeColor3 = Color3.fromRGB(
                    0, 0, 0
                )
                _PP.TextStrokeTransparency = 0.1
                _PP.TextSize = 14
                _PP.Font = Enum.Font.GothamMedium
                _PP.Text = _Pp.DisplayName
                _PP.TextXAlignment = Enum.TextXAlignment.Center
                _PP.TextYAlignment = Enum.TextYAlignment.Center
                _PP.Visible = _sn.AbilityESPShowNames
                _PP.Parent = _Py
                local _PQ = {
                    Character = _Ps, Connections = {}, Billboard = _Px, Label = _PO,
                    IconHolder = _Pz, Icon = _PA, Cooldown = _PB, CooldownText = _PN,
                    Duration = _PI, DurationHolder = _PF, DurationText = _PL, Uses = _PM,
                    PlayerName = _PP,
                }
                _sp.Visuals.UpdateSize(_PQ)
                _so.ESPLabels[_Pp] = _PQ
                _PQ.Connections[#_PQ.Connections + 1] = _Ps:GetAttributeChangedSignal(
                    "FuryCatch"
                ):Connect(
                    function()
                        if _sn.AbilityESPEnabled and _so.ESPLabels[_Pp] == _PQ then
                            _sp.Visuals.GetInfo(_Pp, _Ps)
                        end
                    end
                )
                _PQ.Connections[#_PQ.Connections + 1] = _Ps:GetAttributeChangedSignal(
                    "AbilityActive"
                ):Connect(
                    function()
                        if _sp.Visuals.UseBall2() or _Ps:GetAttribute("AbilityActive") ~= true or _Ps:GetAttribute(
                            "Ability"
                        ) ~= "Dribble" then
                            return
                        end
                        local _PR, _PS = _sp.Visuals.GetInfo(_Pp, _Ps)
                        if _PR == nil then
                            _sp.Visuals.TrackCooldown(_Ps, _PR, _PS)
                        end
                    end
                )
                task.spawn(
                    function()
                        local _PT = _Ps:FindFirstChildOfClass("Humanoid") or _Ps:WaitForChild(
                            "Humanoid", 5
                        )
                        local _PU
                        if _PT then
                            _PU = _PT:FindFirstChildOfClass("Animator") or _PT:WaitForChild(
                                "Animator", 5
                            )
                        else
                            _PU = _PT
                        end
                        if not _PU or _so.ESPLabels[_Pp] ~= _PQ then
                            return
                        end
                        _PQ.Connections[#_PQ.Connections + 1] = _PU.AnimationPlayed:Connect(
                            function(_PV)
                                if _sp.Visuals.UseBall2() then
                                    return
                                end
                                local _PW, _PX = _sp.Visuals.GetInfo(_Pp, _Ps)
                                local _PY = _PW and _so.AbilityCooldowns[_Pp]
                                if not _PW or _PW == "Dribble" or _PY and _PY.Ability == _PW and _PY.Ends > workspace:GetServerTimeNow(
                                ) or not _sp.Visuals.IsAbilityAnimation(_PW, _PV) then
                                    return
                                end
                                _sp.Visuals.TrackCooldown(_Ps, _PW, _PX)
                            end
                        )
                    end
                )
            end
            local _PZ = _so.ESPConnections[_Pp]
            if _PZ then
                _PZ:Disconnect()
            end
            local _Qa = _Pq or _sp.Visuals.GetESPCharacter(_Pp)
            if _Qa then
                _Pr(_Qa)
            end
            _so.ESPConnections[_Pp] = _Pp.CharacterAdded:Connect(
                function(_Qb)
                    if _sn.AbilityESPEnabled or _sn.AbilityESPShowNames then
                        _Pr(_Qb)
                    end
                end
            )
        end
        _sp.Visuals.ClearESP = function()
            for _Qc in pairs(_sp.Visuals.FuryTimers) do
                _sp.Visuals.ClearFuryTimer(_Qc)
            end
            for _Qd, _Qe in pairs(_so.ESPLabels) do
                _sp.Visuals.DestroyLabel(_Qe)
            end
            table.clear(_so.ESPLabels)
            for _Qf, _Qg in pairs(_so.ESPConnections) do
                if _Qg then
                    _Qg:Disconnect()
                end
            end
            table.clear(_so.ESPConnections)
            for _Qh, _Qi in pairs(_so.AbilityUses) do
                if _Qi.Ability == "Slashes of Fury" then
                    _sp.Visuals.ClearFury(_Qi)
                    _so.AbilityUses[_Qh] = nil
                end
            end
            local _Qj = workspace
            local _Qk = _Qj.FindFirstChild
            for _Ql, _Qm in pairs({workspace:FindFirstChild("Alive"), _Qk(_Qj, "Dead")}) do
                if _Qm then
                    for _Qn, _Qo in _Qm:GetDescendants() do
                        if _Qo.Name == "Ability_ESP" and _Qo:IsA("BillboardGui") then
                            _Qo:Destroy()
                        end
                    end
                end
            end
            for _Qp, _Qq in _rV:GetPlayers() do
                local _Qr = _Qq.Character
                if _Qr then
                    for _Qs, _Qt in _Qr:GetDescendants() do
                        if _Qt.Name == "Ability_ESP" and _Qt:IsA("BillboardGui") then
                            _Qt:Destroy()
                        end
                    end
                end
            end
        end
        _sp.Visuals.Toggle = function()
            if not _sn.AbilityESPEnabled and not _sn.AbilityESPShowNames then
                _sp.Visuals.ClearESP()
                return
            end
            if not _sn.AbilityESPEnabled then
                for _Qu in pairs(_sp.Visuals.FuryTimers) do
                    _sp.Visuals.ClearFuryTimer(_Qu)
                end
                for _Qv, _Qw in pairs(_so.AbilityUses) do
                    if _Qw.Ability == "Slashes of Fury" then
                        _sp.Visuals.ClearFury(_Qw)
                        _so.AbilityUses[_Qv] = nil
                    end
                end
            end
            _sp.Visuals.RefreshESP()
        end
        _sp.Visuals.HideDuration = function(_Qx)
            if not _Qx.DurationHolder.Visible or _Qx.DurationTween then
                return
            end
            local _Qy = _sg:Create(
                _Qx.DurationHolder, TweenInfo.new(0.15), {GroupTransparency = 1}
            )
            _Qx.DurationTween = _Qy
            _Qy.Completed:Once(
                function(_Qz)
                    if _Qz == Enum.PlaybackState.Completed and _Qx.DurationTween == _Qy then
                        _Qx.DurationHolder.Visible = false
                        _Qx.DurationHolder.GroupTransparency = 0
                        _Qx.Duration.Position = UDim2.new(
                            0, 0, 1, 0
                        )
                        _Qx.Duration.Size = UDim2.new(
                            1, 0, 1, 0
                        )
                        _Qx.DurationTween = nil
                    end
                end
            )
            _Qy:Play()
        end
        _sp.Visuals.SetCooldownText = function(_QA, _QB)
            if _QA.CooldownTextShown == _QB then
                return
            end
            _QA.CooldownTextShown = _QB
            if _QA.CooldownTextTween then
                _QA.CooldownTextTween:Cancel()
            end
            if _QB then
                _QA.CooldownText.Visible = true
            end
            local _QC = _sg:Create(
                _QA.CooldownText, TweenInfo.new(0.15),
                {
                    TextTransparency = _QB and 0 or 1,
                    TextStrokeTransparency = _QB and 0.05 or 1
                }
            )
            _QA.CooldownTextTween = _QC
            _QC.Completed:Once(
                function(_QD)
                    if _QD ~= Enum.PlaybackState.Completed or _QA.CooldownTextTween ~= _QC then
                        return
                    end
                    if not _QB then
                        _QA.CooldownText.Visible = false
                    end
                    _QA.CooldownTextTween = nil
                end
            )
            _QC:Play()
        end
        _sp.Visuals.FormatAbilityTime = function(_QE)
            local _QF = 10
            local _QG = math.ceil(_QE * 10) / _QF
            return "(" .. ((_QG == math.floor(_QG) and tostring(math.floor(_QG)) or string.format(
                "%.1f", _QG
            )) .. "s") .. ")"
        end
        _sp.Visuals.GetCooldownDuration = function(_QH, _QI, _QJ)
            local _QK = _sp.Visuals.AbilityData[_QI] or {}
            local _QL = math.max(
                (tonumber(_QK.cooldown) or 0) - (tonumber(
                    _QK.cooldownReductionPerUpgrade
                ) or 0) * (_QJ - 1), 0
            )
            local _QM
            if workspace:GetAttribute("CurrentlySelectedMode") == "Fates" then
                if _QH:GetAttribute("Fates_DecreasedAbilityCooldown") then
                    _QM = _QL * 0.7
                elseif _QH:GetAttribute("Fates_IncreasedAbilityCooldown") then
                    _QM = _QL * 1.4285714285714286
                else
                    _QM = _QL
                end
            else
                _QM = _QL
            end
            return _QM
        end
        _sp.Visuals.IsAbilityAnimation = function(_QN, _QO)
            local _QP = _QO.Animation
            _QP = _QP and _QP.AnimationId:match("%d+")
            if not _QP then
                return false
            end
            local _QQ = _sp.Visuals.AbilityAnimations[_QN]
            if not _QQ then
                local _QR = _rU.Character
                _QR = _QR and _QR:FindFirstChild("Abilities")
                local _QS = _QR and _QR:FindFirstChild(_QN) or _rX.Shared.Abilities:FindFirstChild(
                    _QN
                )
                if not _QS then
                    return false
                end
                _QQ = {}
                for _QT, _QU in _QS:GetDescendants() do
                    if _QU:IsA("Animation") then
                        local _QV = _QU.AnimationId:match("%d+")
                        if _QV then
                            _QQ[_QV] = true
                        end
                    end
                end
                if not next(_QQ) then
                    return false
                end
                _sp.Visuals.AbilityAnimations[_QN] = _QQ
            end
            return _QQ[_QP] == true
        end
        _sp.Visuals.SetCooldown = function(_QW, _QX, _QY, _QZ)
            local _Ra = workspace:GetServerTimeNow()
            local _Rb = math.max(
                tonumber(_QW:GetAttribute("CooldownExpiration")) or 0,
                tonumber(_QX:GetAttribute("CooldownExpiration")) or 0
            )
            local _Rc
            if _QZ > 0 then
                local _Rd = math.max(
                    tonumber(_QW:GetAttribute("AbilityDurationStart")) or 0,
                    tonumber(_QX:GetAttribute("AbilityDurationStart")) or 0
                )
                if _Rd <= 0 or _Rd > _Ra or _Ra - _Rd > _QZ then
                    _Rd = _Ra
                end
                _Rc = math.max(_Rb, _Rd + _QZ)
            else
                if _Rb <= _Ra then
                    return _Ra
                end
                _Rc = _Rb
            end
            _so.AbilityCooldowns[_QW] = {
                Ability = _QY, Duration = _QZ > 0 and _QZ or _Rc - _Ra, Ends = _Rc
            }
            return _Ra
        end
        _sp.Visuals.TrackCooldown = function(_Re, _Rf, _Rg)
            local _Rh = _rV:GetPlayerFromCharacter(_Re)
            if not _Rh or _Rh == _rU or _Re.Parent ~= _sh then
                return
            end
            if not _Rf then
                _Rf, _Rg = _sp.Visuals.GetInfo(_Rh, _Re)
            end
            if not _Rf then
                return
            end
            local _Ri = _sp.Visuals.GetCooldownDuration(_Rh, _Rf, _Rg)
            if _Rf == nil then
                _sp.Detection.TrackAbilityUse(_Rh, _Re, _Rf, _Rg + 1, _Ri)
            end
            local _Rj = _sp.Visuals.SetCooldown(_Rh, _Re, _Rf, _Ri)
            if _Rf == "Dash" then
                _so.AbilityActive[_Rh] = {
                    Ability = _Rf, Start = _Rj, Duration = 0.2, Ends = _Rj + 0.2
                }
            end
        end
        _sp.Visuals.NativeNameVisible = function(_Rk, _Rl)
            _Rk = _Rk and _Rk:FindFirstChildOfClass("Humanoid")
            if not _Rk or not _Rl or _Rk.DisplayDistanceType == Enum.HumanoidDisplayDistanceType.None then
                return false
            end
            if _Rk.DisplayDistanceType == Enum.HumanoidDisplayDistanceType.Viewer then
                _Rk = _rU.Character and _rU.Character:FindFirstChildOfClass("Humanoid") or _Rk
            end
            local _Rm = _Rk.NameDisplayDistance
            return _Rm > 0 and (_si.CFrame.Position - _Rl.Position).Magnitude <= _Rm
        end
        _sp.Visuals.RefreshPlayer = function(_Rn, _Ro)
            local _Rp = _sp.Visuals.GetESPCharacter(_Rn)
            local _Rq = _so.ESPLabels[_Rn]
            local _Rr = _sp.Visuals.GetESPAdornee(_Rp)
            if not _Rn.Parent or not _Rp or not _Rr then
                _sp.Visuals.DestroyLabel(_Rq)
                _so.ESPLabels[_Rn] = nil
                return
            end
            if not _Rq or _Rq.Character ~= _Rp or not _Rq.Billboard.Parent or _Rq.Billboard.Adornee ~= _Rr then
                _sp.Visuals.AddLabel(_Rn, _Rp)
                _Rq = _so.ESPLabels[_Rn]
            end
            _Rq.Character = _Rp
            local _Rs = nil
            local _Rt = nil
            local _Ru = nil
            local _Rv = nil
            local _Rw = nil
            local _Rx = nil
            local _Ry = nil
            local _Rz = nil
            if _sn.AbilityESPEnabled then
                _Ru, _Ry, _Rv, _Rw, _Rt, _Rz, _Rx, _Rs = _sp.Visuals.GetInfo(_Rn, _Rp, _Ro)
            end
            local _RA = _Rp.Parent == _sh
            if not _RA then
                _so.AbilityActive[_Rn] = nil
                _so.AbilityCooldowns[_Rn] = nil
                local _RB = _so.AbilityUses[_Rn]
                if _RB then
                    if _RB.Ability == "Slashes of Fury" then
                        _sp.Visuals.ClearFury(_RB)
                        _so.AbilityUses[_Rn] = nil
                        _Rt = nil
                    else
                        _RB.Uses = _RB.Maximum
                        _Rt = _RB.Uses
                    end
                end
            end
            local _RC = _sn.AbilityESPEnabled and _Ru or nil
            _Rq.Billboard.Enabled = _RC ~= nil or _sn.AbilityESPShowNames
            _Rq.PlayerName.Text = _Rn.DisplayName
            _Rq.PlayerName.Visible = _sn.AbilityESPShowNames and not _sp.Visuals.NativeNameVisible(
                _Rp, _Rq.Billboard.Adornee
            )
            _Rq.Label.Visible = _RC ~= nil
            if _RC then
                _Rq.Label.Text = _Ru .. (_Ry > 1 and " v" .. tostring(_Ry) or "")
                _Rq.Icon.Visible = _Rv ~= nil
                if _Rv then
                    _Rq.Icon.Image = _Rv
                end
                _Rq.Uses.Visible = _Rt ~= nil
                if _Rt ~= nil then
                    _Rq.Uses.Text = tostring(_Rt) .. " " .. (_Rt == 1 and (_Rz == "lives" and "life" or "use") or _Rz)
                end
                local _RD = _so.AbilityActive[_Rn]
                if _RD and _RD.Ability == _Ru and _RD.Ends > _Ro then
                    _Rx = _RD.Start
                    _Rs = _RD.Duration
                elseif _RD then
                    _so.AbilityActive[_Rn] = nil
                end
                local _RE = _sp.Visuals.GetCooldownDuration(_Rn, _Ru, _Ry)
                local _RF = _so.AbilityCooldowns[_Rn]
                local _RG = _Ru == "Dribble" or _Ru == "Dragon Spirit"
                local _RH = _RG and _so.AbilityUses[_Rn]
                local _RI = _RG and (_RH and _RH.Ability == _Ru and _RH.Expiration or 0)
                if not _RI then
                    _RI = math.max(
                        tonumber(_Rn:GetAttribute("CooldownExpiration")) or 0,
                        tonumber(_Rp:GetAttribute("CooldownExpiration")) or 0
                    )
                end
                if _RA and _RI > _Ro then
                    if not _RF or _RF.Ability ~= _Ru or _RF.Ends < _RI then
                        _RF = {
                            Ability = _Ru, Duration = _RE > 0 and _RE or _RI - _Ro,
                            Ends = _RI
                        }
                        _so.AbilityCooldowns[_Rn] = _RF
                    end
                elseif _RG then
                    _so.AbilityCooldowns[_Rn] = nil
                    _RF = nil
                elseif not _RG and _RA and _RE > 0 and _Rx > 0 and _Rq.CooldownStart ~= _Rx then
                    _Rq.CooldownStart = _Rx
                    _RF = {Ability = _Ru, Duration = _RE, Ends = _Rx + _RE}
                    _so.AbilityCooldowns[_Rn] = _RF
                end
                local _RJ = _RA and _RF and _RF.Ability == _Ru and math.max(
                    _RF.Ends - _Ro, 0
                ) or 0
                _RE = _RF and _RF.Duration or _RE
                if not _Rw and _RJ > 0 and _RE > 0 then
                    local _RK = math.max(
                        1,
                        _Rq.Icon.AbsoluteSize.Y * math.clamp(
                            _RJ / _RE, 0, 1
                        )
                    )
                    _Rq.Cooldown.Visible = true
                    _Rq.Cooldown.Size = UDim2.new(1, 0, 0, _RK)
                    _Rq.CooldownText.Text = _sp.Visuals.FormatAbilityTime(_RJ)
                    _sp.Visuals.SetCooldownText(_Rq, true)
                else
                    _Rq.Cooldown.Visible = false
                    _sp.Visuals.SetCooldownText(_Rq, false)
                end
                local _RL = _Rs > 0 and math.clamp(
                    (_Ro - _Rx) / _Rs, 0, 1
                ) or 1
                if _RA and not _Rw and _Rx > 0 and _RL < 1 and _Ru ~= "Rapture" and _Ru ~= "Raging Deflection" and _Ru ~= "Calming Deflection" then
                    if _Rq.DurationTween then
                        _Rq.DurationTween:Cancel()
                        _Rq.DurationTween = nil
                    end
                    _Rq.DurationHolder.GroupTransparency = 0
                    _Rq.DurationHolder.Visible = true
                    _Rq.DurationText.Text = _sp.Visuals.FormatAbilityTime(_Rs - _Ro - _Rx)
                    if _Rq.DurationStart ~= _Rx or _Rq.DurationTime ~= _Rs then
                        if _Rq.DurationProgressTween then
                            _Rq.DurationProgressTween:Cancel()
                        end
                        _Rq.DurationStart = _Rx
                        _Rq.DurationTime = _Rs
                        _Rq.Duration.Size = UDim2.new(
                            1, 0, 1 - _RL, 0
                        )
                        _Rq.DurationProgressTween = _sg:Create(
                            _Rq.Duration,
                            TweenInfo.new(_Rs * (1 - _RL), Enum.EasingStyle.Linear),
                            {Size = UDim2.new(
                                1, 0, 0, 0
                            )}
                        )
                        _Rq.DurationProgressTween:Play()
                    end
                else
                    if _Rq.DurationProgressTween then
                        _Rq.DurationProgressTween:Cancel()
                        _Rq.DurationProgressTween = nil
                    end
                    _Rq.DurationStart = nil
                    _Rq.DurationTime = nil
                    if _Rq.DurationHolder.Visible then
                        if not _Rq.DurationTween then
                            _sp.Visuals.HideDuration(_Rq)
                        end
                    else
                        _Rq.Duration.Position = UDim2.new(
                            0, 0, 1, 0
                        )
                        _Rq.Duration.Size = UDim2.new(
                            1, 0, 1, 0
                        )
                    end
                end
            else
                _Rq.Icon.Visible = false
                _Rq.Uses.Visible = false
                _Rq.Cooldown.Visible = false
                _Rq.CooldownText.Visible = false
                _Rq.CooldownTextShown = false
                if _Rq.CooldownTextTween then
                    _Rq.CooldownTextTween:Cancel()
                end
                _Rq.CooldownTextTween = nil
                if _Rq.DurationTween then
                    _Rq.DurationTween:Cancel()
                end
                if _Rq.DurationProgressTween then
                    _Rq.DurationProgressTween:Cancel()
                end
                _Rq.DurationTween = nil
                _Rq.DurationProgressTween = nil
                _Rq.DurationHolder.Visible = false
                _Rq.DurationHolder.GroupTransparency = 0
                _Rq.DurationStart = nil
                _Rq.DurationTime = nil
            end
        end
        _sp.Visuals.RefreshESP = function()
            if not _sn.AbilityESPEnabled and not _sn.AbilityESPShowNames then
                return
            end
            local _RM = workspace:GetServerTimeNow()
            for _RN, _RO in _rV:GetPlayers() do
                if _RO ~= _rU then
                    pcall(_sp.Visuals.RefreshPlayer, _RO, _RM)
                end
            end
        end
        _sp.Visuals.RefreshLoop = function()
            _sM("Ability ESP")
            if not _sn.AbilityESPEnabled and not _sn.AbilityESPShowNames then
                return
            end
            _so.Connections["Ability ESP"] = task.spawn(
                function()
                    while _sn.AbilityESPEnabled or _sn.AbilityESPShowNames do
                        _sp.Visuals.RefreshESP()
                        task.wait(0.2)
                    end
                end
            )
        end
        _sp.Visuals.ObserveCooldowns = function()
            local _RP = _rX.Remotes:FindFirstChild("ActivateAbility")
            if _RP then
                _so.Connections["Ability Cooldown"] = _RP.OnClientEvent:Connect(
                    function(_RQ)
                        _sp.Visuals.TrackCooldown(_RQ)
                    end
                )
            end
            local _RR = _rX.Remotes:FindFirstChild("PlrDragonSummonedEvent")
            if _RR then
                _so.Connections["Dragon Spirit Uses"] = _RR.OnClientEvent:Connect(
                    function(_RS)
                        local _RT = _rV:GetPlayerFromCharacter(_RS)
                        if not _RT or _RT == _rU or workspace:GetAttribute("GoldenAbilities") then
                            return
                        end
                        local _RU, _RV = _sp.Visuals.GetInfo(_RT, _RS)
                        if _RU == "Dragon Spirit" then
                            _sp.Detection.TrackAbilityUse(
                                _RT, _RS, _RU, _RV + 1,
                                _sp.Visuals.GetCooldownDuration(_RT, _RU, _RV)
                            )
                        end
                    end
                )
            end
        end
        _sp.Visuals.ObserveCooldowns()
        local function _RW(_RX, ...)
            local _RY = getthreadidentity and getthreadidentity()
            local _RZ = table.pack(pcall(_RX, ...))
            if _RY and setthreadidentity then
                setthreadidentity(_RY)
            end
            if not _RZ[1] then
                warn("[Eryndor] Extras error: " .. tostring(_RZ[2]))
            end
            return table.unpack(_RZ, 2, _RZ.n)
        end
        local function _Sa()
            for _Sb, _Sc in pairs(_sn) do
                if type(_Sc) == "boolean" then
                    _sn[_Sb] = false
                end
            end
            if _sp.UnlockAll and (_sp.UnlockAll.Status or _sp.UnlockAll.Run > 0) then
                _sE(_sp.UnlockAll.Stop, true)
            end
            pcall(_sp.Rewards.Toggle)
            pcall(_sp.Streak.Stop)
            pcall(_sp.AFK.Toggle, false)
            pcall(_sp.AutoPlay.ToggleVote, false)
            pcall(_sp.Visuals.ClearESP)
            if _sk then
                _sE(_sk.Destroy)
            end
            for _Sd in pairs(_so.Connections) do
                _sM(_Sd)
            end
        end
        return {
            Flags = _sn, UnlockAll = _sp.UnlockAll, Rewards = _sp.Rewards, Streak = _sp.Streak,
            AFK = _sp.AFK, AutoPlay = _sp.AutoPlay, Visuals = _sp.Visuals, Avatar = _sk, Stop = _Sa,
            Call = _RW,
        }
    end
)
if setthreadidentity and _rP then
    setthreadidentity(_rP)
end
if not _Se then
    warn("[Eryndor] Flyte extras failed to load: " .. tostring(_Sf))
    _Sf = nil
else
    table.insert(
        _x.Cleanups,
        function()
            pcall(_Sf.Call, _Sf.Stop)
        end
    )
end
do
    _jR.Window:AddLabel("General")
    local _Sg = _jR.Window:AddTab({Name = "Combat", Icon = "swords"})
    local _Sh = _jR.Window:AddTab({Name = "Visuals", Icon = "box"})
    local _Si = _Sg:AddSection({Name = "Auto Parry", Position = "left"})
    local _Sj = _Sg:AddSection({Name = "Lobby Auto Parry", Position = "left"})
    local _Sk = _Sg:AddSection({Name = "Auto Spam Parry [BETA]", Position = "right"})
    local _Sl = _Sg:AddSection({Name = "Manual Spam Parry", Position = "right"})
    local _Sm = _Sg:AddSection({Name = "Trigger Bot", Position = "left"})
    do
        _jR.AutoParryToggle = _Si:AddToggle(
            {
                Name = "Enabled", Default = _jI.Config.AutoParry.Enabled,
                Callback = function(_Sn)
                    _jI.Config.AutoParry.Enabled = _Sn
                end,
            }
        )
        _Si:AddSlider(
            {
                Name = "Accuracy", Min = 0, Max = 100, Round = 1,
                Default = _jI.Config.ParrySettings.AutoParryAccuracy, Type = "%",
                Callback = function(_So)
                    _jI.Config.ParrySettings.AutoParryAccuracy = _So
                    _jI.Config.ParrySettings.SpeedDivisorMultiplier = 0.7 + (_So - 0.8) * (0.35 / 99)
                end,
            }
        )
        _Si:AddToggle(
            {
                Name = "Auto Accuracy", Default = _jI.Config.ParrySettings.AutoParryAutoAccuracy,
                Callback = function(_Sp)
                    _jI.Config.ParrySettings.AutoParryAutoAccuracy = _Sp
                end,
            }
        )
        _Si:AddKeybind(
            {
                Name = "Keybind", Default = _jI.Config.AutoParry.Keybind,
                Callback = function(_Sq)
                    _jI.Config.AutoParry.Keybind = _Sq
                end,
            }
        )
        _Si:AddToggle(
            {
                Name = "Animation Fix", Default = _jI.Config.AutoParry.AnimationFix,
                Callback = function(_Sr)
                    _jI.Config.AutoParry.AnimationFix = _Sr
                end,
            }
        )
        _Si:AddDivider(
            {Color = Color3.fromRGB(50, 50, 50), Height = 1}
        )
        _Si:AddToggle(
            {
                Name = "Anti Curve", Default = _jI.Config.AutoParry.AntiCurveEnabled,
                Callback = function(_Ss)
                    _jI.Config.AutoParry.AntiCurveEnabled = _Ss
                end,
            }
        )
        _Si:AddDivider(
            {Color = Color3.fromRGB(50, 50, 50), Height = 1}
        )
        _Si:AddToggle(
            {
                Name = "Infinity Detection",
                Default = _jI.Config.ParrySettings.Detections.InfinityBall.Enabled,
                Callback = function(_St)
                    _jI.Config.ParrySettings.Detections.InfinityBall.Enabled = _St
                end,
            }
        )
        _Si:AddToggle(
            {
                Name = "Death Slash Detection",
                Default = _jI.Config.ParrySettings.Detections.DeathSlashBall.Enabled,
                Callback = function(_Su)
                    _jI.Config.ParrySettings.Detections.DeathSlashBall.Enabled = _Su
                end,
            }
        )
        _Si:AddToggle(
            {
                Name = "Time Hole Detection", Default = _jI.Config.ParrySettings.Detections.TimeHole.Enabled,
                Callback = function(_Sv)
                    _jI.Config.ParrySettings.Detections.TimeHole.Enabled = _Sv
                end,
            }
        )
        _Si:AddDivider(
            {Color = Color3.fromRGB(50, 50, 50), Height = 1}
        )
        _Si:AddToggle(
            {
                Name = "Slashes of Fury Detection",
                Default = _jI.Config.ParrySettings.Detections.SlashesofFury.Enabled,
                Callback = function(_Sw)
                    _jI.Config.ParrySettings.Detections.SlashesofFury.Enabled = _Sw
                end,
            }
        )
        _Si:AddSlider(
            {
                Name = "Count", Min = 1, Max = 36, Round = 1,
                Default = _jI.Config.ParrySettings.SlashesofFuryDetectionMaxParryCount, Type = "",
                Callback = function(_Sx)
                    _jI.Config.ParrySettings.SlashesofFuryDetectionMaxParryCount = _Sx
                end,
            }
        )
        _Si:AddSlider(
            {
                Name = "Delay", Min = 0, Max = 1,
                Round = 1,
                Default = _jI.Config.ParrySettings.SlashesofFuryDetectionParryDelay, Type = "",
                Callback = function(_Sy)
                    _jI.Config.ParrySettings.SlashesofFuryDetectionParryDelay = _Sy
                end,
            }
        )
    end
    do
        _Sj:AddToggle(
            {
                Name = "Enabled", Default = _jI.Config.LobbyAutoParry.Enabled,
                Callback = function(_Sz)
                    _jI.Config.LobbyAutoParry.Enabled = _Sz
                end,
            }
        )
        _Sj:AddSlider(
            {
                Name = "Accuracy", Min = 0, Max = 100, Round = 1,
                Default = _jI.Config.ParrySettings.LobbyAutoParryAccuracy, Type = "%",
                Callback = function(_SA)
                    _jI.Config.ParrySettings.LobbySpeedDivisorMultiplier = 0.7 + (_SA - 0.8) * (0.35 / 99)
                end,
            }
        )
        _Sj:AddToggle(
            {
                Name = "Anti Curve", Default = _jI.Config.LobbyAutoParry.AntiCurveEnabled,
                Callback = function(_SB)
                    _jI.Config.LobbyAutoParry.AntiCurveEnabled = _SB
                end,
            }
        )
        _Sj:AddToggle(
            {
                Name = "Animation Fix", Default = _jI.Config.LobbyAutoParry.AnimationFix,
                Callback = function(_SC)
                    _jI.Config.LobbyAutoParry.AnimationFix = _SC
                end,
            }
        )
    end
    do
        _Sk:AddToggle(
            {
                Name = "Enabled", Default = _jI.Config.AutoSpamParry.Enabled,
                Callback = function(_SD)
                    _jI.Config.AutoSpamParry.Enabled = _SD
                end,
            }
        )
        _Sk:AddDropdown(
            {
                Name = "Detection Mode", Default = _jI.Config.AutoSpamParry.DetectionMode,
                Values = {"Distance", "Speed"},
                Callback = function(_SE)
                    _jI.Config.AutoSpamParry.DetectionMode = _SE
                end,
            }
        )
        _Sk:AddToggle(
            {
                Name = "Animation Fix", Default = _jI.Config.AutoSpamParry.AnimationFix,
                Callback = function(_SF)
                    _jI.Config.AutoSpamParry.AnimationFix = _SF
                end,
            }
        )
    end
    do
        _jR.ManualSpamParryToggle = _Sl:AddToggle(
            {
                Name = "Active", Default = _jI.Config.ManualSpamParry.Spamming,
                Callback = function(_SG)
                    _jI.Config.ManualSpamParry.Spamming = _SG
                    _jT:SetColor(_SG)
                end,
            }
        )
        _Sl:AddToggle(
            {
                Name = "UI", Default = _jI.Config.ManualSpamParry.UI,
                Callback = function(_SH)
                    _jI.Config.ManualSpamParry.UI = _SH
                    _jT:Visible(_SH)
                end,
            }
        )
        _Sl:AddKeybind(
            {
                Name = "Keybind", Default = _jI.Config.ManualSpamParry.Keybind,
                Callback = function(_SI)
                    _jI.Config.ManualSpamParry.Keybind = _SI
                end,
            }
        )
        _Sl:AddToggle(
            {
                Name = "Animation Fix", Default = _jI.Config.ManualSpamParry.AnimationFix,
                Callback = function(_SJ)
                    _jI.Config.ManualSpamParry.AnimationFix = _SJ
                end,
            }
        )
    end
    do
        _jR.TriggerBotToggle = _Sm:AddToggle(
            {
                Name = "Active", Default = _jI.Config.TriggerBot.Enabled,
                Callback = function(_SK)
                    _jI.Config.TriggerBot.Enabled = _SK
                    _jU:SetColor(_SK)
                end,
            }
        )
        _Sm:AddToggle(
            {
                Name = "UI", Default = _jI.Config.TriggerBot.UI,
                Callback = function(_SL)
                    _jI.Config.TriggerBot.UI = _SL
                    _jU:Visible(_SL)
                end,
            }
        )
        _Sm:AddKeybind(
            {
                Name = "Keybind", Default = _jI.Config.TriggerBot.Keybind,
                Callback = function(_SM)
                    _jI.Config.TriggerBot.Keybind = _SM
                end,
            }
        )
        _Sm:AddToggle(
            {
                Name = "Animation Fix", Default = _jI.Config.TriggerBot.AnimationFix,
                Callback = function(_SN)
                    _jI.Config.TriggerBot.AnimationFix = _SN
                end,
            }
        )
        _Sm:AddDivider(
            {Color = Color3.fromRGB(50, 50, 50), Height = 1}
        )
        _Sm:AddToggle(
            {
                Name = "Infinity Detection", Default = _jI.Config.TriggerBot.InfinityDetection,
                Callback = function(_SO)
                    _jI.Config.TriggerBot.InfinityDetection = _SO
                end,
            }
        )
    end
    local _SP = _Sh:AddSection({Name = "Visualiser", Position = "left"})
    _SP:AddToggle(
        {
            Name = "Enabled", Default = _jK.VisualisersEnabled,
            Callback = function(_SQ)
                _jK.VisualisersEnabled = _SQ
                _jK.VisualiserService:Enabled(_SQ)
            end,
        }
    )
    local _SR = _Sh:AddSection({Name = "Effects", Position = "right"})
    _SR:AddToggle(
        {
            Name = "Hit Effect", Default = _jK.HitEffectEnabled,
            Callback = function(_SS)
                _jK.HitEffectEnabled = _SS
            end,
        }
    )
    _jR.Window:AddLabel("Miscellaneous")
    local _ST = _jR.Window:AddTab({Name = "Exclusive", Icon = "layers"})
    local _SU = _ST:AddSection({Name = "Animation Disabler", Position = "left"})
    _SU:AddToggle(
        {
            Name = "Disable Parry Animation", Default = false,
            Callback = function(_SV)
                for _SW, _SX in pairs(_jr.SwordAPI.Collection:GetDescendants()) do
                    if _SX.Name == "SuccessParry" then
                        _SX:SetAttribute("SuccessParry", not _SV)
                    end
                end
            end,
        }
    )
    _SU:AddToggle(
        {
            Name = "Disable Grab Animation", Default = false,
            Callback = function(_SY)
                for _SZ, _Ta in pairs(_jr.SwordAPI.Collection:GetDescendants()) do
                    if _Ta.Name == "GrabParry" then
                        _Ta:SetAttribute("GrabParry", not _SY)
                    end
                end
            end,
        }
    )
    local _Tb = _ST:AddSection({Name = "Immortality", Position = "left"})
    _jR.ImmortalityToggle = _Tb:AddToggle(
        {
            Name = "Enabled", Default = _jN.Enabled,
            Callback = function(_Tc)
                _jN.Enabled = _Tc
                _jO:SetColor(_Tc)
            end,
        }
    )
    _Tb:AddToggle(
        {
            Name = "Speed Bypass", Default = _jN.SpeedBypassEnabled,
            Callback = function(_Td)
                _jN.SpeedBypassEnabled = _Td
            end,
        }
    )
    _Tb:AddToggle(
        {
            Name = "UI", Default = _jN.UI,
            Callback = function(_Te)
                _jN.UI = _Te
                _jO:Visible(_Te)
            end,
        }
    )
    _Tb:AddSlider(
        {
            Name = "Angle", Min = 0, Max = 100, Round = 1,
            Default = _jN.Angle, Type = " degrees",
            Callback = function(_Tf)
                _jN.Angle = _Tf
            end,
        }
    )
    _Tb:AddSlider(
        {
            Name = "Height", Min = 0, Max = 270, Round = 1,
            Default = _jN.Height, Type = " studs",
            Callback = function(_Tg)
                _jN.Height = _Tg
            end,
        }
    )
    _Tb:AddSlider(
        {
            Name = "Depth", Min = 0, Max = 8, Round = 1,
            Default = -_jN.Depth, Type = " studs",
            Callback = function(_Th)
                _jN.Depth = -_Th
            end,
        }
    )
    _Tb:AddSlider(
        {
            Name = "Radius", Min = 10, Max = 100, Round = 1,
            Default = _jN.SquareRadius, Type = " studs",
            Callback = function(_Ti)
                _jN.SquareRadius = _Ti
            end,
        }
    )
    local _Tj = _ST:AddSection({Name = "Optimization", Position = "left"})
    _Tj:AddToggle(
        {
            Name = "No Render", Default = _jQ.NoRenderEnabled,
            Callback = function(_Tk)
                _jQ.NoRenderEnabled = _Tk
            end,
        }
    )
    _Tj:AddToggle(
        {
            Name = "Hide Server Rendering", Default = _jQ.HideServerRendering,
            Callback = function(_Tl)
                _jQ.HideServerRendering = _Tl
            end,
        }
    )
    local _Tm = _ST:AddSection({Name = "Stats", Position = "right"})
    _Tm:AddToggle(
        {
            Name = "Ball Stats", Default = _jI.Config.BallStats.Enabled,
            Callback = function(_Tn)
                _jI.Config.BallStats.Enabled = _Tn
                _jV:Visible(_Tn)
            end,
        }
    )
    _Tm:AddToggle(
        {
            Name = "Client Stats", Default = _jI.Config.ClientStats.Enabled,
            Callback = function(_To)
                _jI.Config.ClientStats.Enabled = _To
                _jW:Visible(_To)
            end,
        }
    )
    local _Tp = _ST:AddSection({Name = "Skin Changer [BETA]", Position = "right"})
    _Tp:AddToggle(
        {
            Name = "Enabled", Default = _jP.Enabled,
            Callback = function(_Tq)
                _jP.Enabled = _Tq
                if _jP.Enabled then
                    _jP.System.functions.updateSword(_jP.Targets.SwordModel.ModelName)
                end
            end,
        }
    )
    _Tp:AddDivider(
        {Color = Color3.fromRGB(50, 50, 50), Height = 2}
    )
    _Tp:AddToggle(
        {
            Name = "Change Model", Default = _jP.Targets.SwordModel.Enabled,
            Callback = function(_Tr)
                _jP.Targets.SwordModel.Enabled = _Tr
                if _jP.Enabled then
                    _jP.System.functions.updateSword(_jP.Targets.SwordModel.ModelName)
                end
            end,
        }
    )
    _Tp:AddInput(
        {
            Name = "Model", Default = "",
            Callback = function(_Ts)
                _jP.Targets.SwordModel.ModelName = _Ts
                if _jP.Enabled and _jP.Targets.SwordModel.Enabled then
                    _jP.System.functions.updateSword(_jP.Targets.SwordModel.ModelName)
                end
            end,
        }
    )
    _Tp:AddDivider(
        {Color = Color3.fromRGB(50, 50, 50), Height = 1}
    )
    _Tp:AddToggle(
        {
            Name = "Change Animations", Default = _jP.Targets.SwordAnimation.Enabled,
            Callback = function(_Tt)
                _jP.Targets.SwordAnimation.Enabled = _Tt
                if _jP.Enabled then
                    _jP.System.functions.updateSword(_jP.Targets.SwordModel.ModelName)
                end
            end,
        }
    )
    _Tp:AddInput(
        {
            Name = "Animation", Default = "",
            Callback = function(_Tu)
                _jP.Targets.SwordAnimation.AnimationName = _Tu
                if _jP.Enabled and _jP.Targets.SwordAnimation.Enabled then
                    _jP.System.functions.updateSword(_jP.Targets.SwordModel.ModelName)
                end
            end,
        }
    )
    _Tp:AddDivider(
        {Color = Color3.fromRGB(50, 50, 50), Height = 1}
    )
    _Tp:AddToggle(
        {
            Name = "Change FX", Default = _jP.Targets.SwordFX.Enabled,
            Callback = function(_Tv)
                _jP.Targets.SwordFX.Enabled = _Tv
            end,
        }
    )
    _Tp:AddInput(
        {
            Name = "FX", Default = "",
            Callback = function(_Tw)
                _jP.Targets.SwordFX.FXName = _Tw
                if _jP.Enabled and _jP.Targets.SwordFX.Enabled then
                    _jP.System.functions.updateSword(_jP.Targets.SwordModel.ModelName)
                end
            end,
        }
    )
    _Tp:AddDivider(
        {Color = Color3.fromRGB(50, 50, 50), Height = 2}
    )
    _Tp:AddButton(
        {
            Name = "Refresh Skin",
            Callback = function()
                if _jP.Enabled then
                    _jP.System.functions.updateSword(_jP.Targets.SwordModel.ModelName)
                end
            end,
        }
    )
    if _Sf then
        local function _Tx(_Ty)
            return setmetatable(
                {},
                {
                    __index = function(_Tz, _TA)
                        return function(_TB, _TC, ...)
                            if type(_TC) == "table" and type(_TC.Callback) == "function" then
                                local _TD = _TC.Callback
                                _TC.Callback = function(...)
                                    return _Sf.Call(_TD, ...)
                                end
                            end
                            return _Ty[_TA](_Ty, _TC, ...)
                        end
                    end,
                }
            )
        end
        local _TE = _jR.Window:AddTab({Name = "Extras", Icon = "gift"})
        local _TF = _Tx(_TE:AddSection({Name = "Inventory", Position = "left"}))
        _TF:AddToggle(
            {
                Name = "Unlock All (Client)", Default = false,
                Callback = function(_TG)
                    _Sf.Flags.UnlockAllEnabled = _TG
                    _Sf.UnlockAll.Toggle(_TG)
                end,
            }
        )
        local _TH = _Tx(_TE:AddSection({Name = "Auto Rewards", Position = "left"}))
        for _TI, _TJ in pairs(_Sf.Rewards.Items) do
            _TH:AddToggle(
                {
                    Name = _TJ.Name, Default = false,
                    Callback = function(_TK)
                        _Sf.Flags[_TJ.ID] = _TK
                        _Sf.Rewards.Toggle()
                    end,
                }
            )
        end
        local _TL = _Tx(_TE:AddSection({Name = "Ability ESP", Position = "left"}))
        _TL:AddToggle(
            {
                Name = "Ability ESP", Default = false,
                Callback = function(_TM)
                    _Sf.Flags.AbilityESPEnabled = _TM
                    _Sf.Visuals.Toggle(_TM)
                    _Sf.Visuals.RefreshLoop()
                end,
            }
        )
        _TL:AddToggle(
            {
                Name = "Show Names", Default = false,
                Callback = function(_TN)
                    _Sf.Flags.AbilityESPShowNames = _TN
                    _Sf.Visuals.Toggle()
                    _Sf.Visuals.RefreshLoop()
                end,
            }
        )
        _TL:AddSlider(
            {
                Name = "Icon Size", Min = 20, Max = 60, Round = 1,
                Default = 34,
                Callback = function(_TO)
                    _Sf.Flags.AbilityESPIconSize = _TO
                    pcall(_Sf.Visuals.UpdateSizes)
                end,
            }
        )
        _TL:AddSlider(
            {
                Name = "Text Size", Min = 8, Max = 20, Round = 1,
                Default = 13,
                Callback = function(_TP)
                    _Sf.Flags.AbilityESPTextSize = _TP
                    pcall(_Sf.Visuals.UpdateSizes)
                end,
            }
        )
        local _TQ = _Tx(_TE:AddSection({Name = "Avatar Changer", Position = "right"}))
        _TQ:AddToggle(
            {
                Name = "Avatar Changer", Default = false,
                Callback = function(_TR)
                    _Sf.Flags.AvatarEnabled = _TR
                    _Sf.Avatar.Toggle(_TR)
                end,
            }
        )
        _TQ:AddToggle(
            {
                Name = "Korblox/Headless", Default = false,
                Callback = function(_TS)
                    _Sf.Flags.KHEnabled = _TS
                    _Sf.Avatar.ToggleKH(_TS)
                end,
            }
        )
        _TQ:AddInput(
            {
                Name = "Avatar User/ID", Default = "", Placeholder = "user/userid", FireOnEnter = true,
                FireOnLostFocus = true,
                Callback = function(_TT)
                    _Sf.Flags.AvatarUser = _TT
                    if _Sf.Flags.AvatarEnabled then
                        task.spawn(_Sf.Avatar.Apply)
                    end
                end,
            }
        )
        local _TU = _Tx(_TE:AddSection({Name = "Custom Streak", Position = "right"}))
        _TU:AddToggle(
            {
                Name = "Enabled", Default = false,
                Callback = function(_TV)
                    _Sf.Flags.CustomStreakEnabled = _TV
                    _Sf.Streak.Toggle(_TV)
                end,
            }
        )
        _TU:AddInput(
            {
                Name = "Streak", Default = "", Placeholder = "Streak here", Numeric = true,
                FireOnEnter = true, FireOnLostFocus = true,
                Callback = function(_TW)
                    _Sf.Flags.CustomStreak = _TW
                    if _Sf.Flags.CustomStreakEnabled then
                        _Sf.Streak.Toggle(true)
                    end
                end,
            }
        )
        local _TX = _Tx(_TE:AddSection({Name = "Misc", Position = "right"}))
        _TX:AddToggle(
            {
                Name = "Auto Vote Map", Default = false,
                Callback = function(_TY)
                    _Sf.AutoPlay.ToggleVote(_TY)
                end,
            }
        )
        _TX:AddToggle(
            {
                Name = "Anti AFK", Default = false,
                Callback = function(_TZ)
                    _Sf.AFK.Toggle(_TZ)
                end,
            }
        )
    end
    local _Ua = _jR.Window:AddTab({Name = "Settings", Icon = "settings"})
    local _Ub = _Ua:AddSection({Name = "Spamming", Position = "left"})
    _jR.SpamLoopRPSLabel = _Ub:AddLabel("Loop RPS: 0")
    _jR.SpamAccumulatorLabel = _Ub:AddLabel("Accumulator: 0")
    _Ub:AddDivider(
        {Color = Color3.fromRGB(50, 50, 50), Height = 1}
    )
    _Ub:AddSlider(
        {
            Name = "Target RPS", Min = 60, Max = 640, Round = 1,
            Default = _jI.Config.ParrySettings.SpammingRPS, Type = " rps",
            Callback = function(_Uc)
                _jI.Config.ParrySettings.SpammingRPS = _Uc
            end,
        }
    )
    _Ub:AddButton(
        {
            Name = "Reset Accumulator",
            Callback = function()
                _jZ()
            end,
        }
    )
    local _Ud = _Ua:AddSection({Name = "Parry System", Position = "right"})
    _Ud:AddDropdown(
        {
            Name = "Method", Default = _jI.Config.ParrySettings.ParryMethod,
            Values = {"Legit", "Blatant"},
            Callback = function(_Ue)
                _jI.Config.ParrySettings.ParryMethod = _Ue
            end,
        }
    )
    _Ud:AddDivider(
        {Color = Color3.fromRGB(50, 50, 50), Height = 2}
    )
    _Ud:AddButton(
        {
            Name = "Refetch function",
            Callback = function()
                _jq.new("Eryndor", "Attempting to re-fetch parry function, might cause a possible freeze", 5)
                local _Uf = _jt()
                _js.ParryFunction = _Uf.ParryFunction
                _js.ParryRemote = _Uf.ParryRemote
                if _js.ParryFunction and _js.ParryRemote then
                    _jq.new("Eryndor", "Successfully fetched game data.", 5)
                else
                    _jq.new("Eryndor", "Failed to fetch game data, please check developer console.", 5)
                end
            end,
        }
    )
    _Ud:AddDivider(
        {Color = Color3.fromRGB(50, 50, 50), Height = 1}
    )
    _Ud:AddDropdown(
        {
            Name = "Curve Direction", Default = _jI.Config.ParrySettings.ParryCurveDirection,
            Values = {
                "Camera", "Straight", "Up", "Down", "Left", "Right", "Backward",
                "Accelerate", "Decelerate", "Random"
            },
            Callback = function(_Ug)
                _jI.Config.ParrySettings.ParryCurveDirection = _Ug
            end,
        }
    )
    _Ud:AddToggle(
        {
            Name = "Safe Mode", Default = _jI.Config.ParrySettings.SafeMode,
            Callback = function(_Uh)
                _jI.Config.ParrySettings.SafeMode = _Uh
            end,
        }
    )
    local _Ui = _Ua:AddSection({Name = "Animation Fix", Position = "left"})
    _Ui:AddSlider(
        {
            Name = "Max Rate", Min = 30, Max = 240, Round = 1,
            Default = _jX.Rate, Type = " FPS",
            Callback = function(_Uj)
                _jX.Rate = _Uj
            end,
        }
    )
    _Ui:AddToggle(
        {
            Name = "Spam FE", Default = _jX.FEMode,
            Callback = function(_Uk)
                _jX.FEMode = _Uk
            end,
        }
    )
    local _Ul = _Ua:AddSection({Name = "Maintenance", Position = "right"})
    _Ul:AddButton(
        {
            Name = "Clear Cache",
            Callback = function()
                _jY()
            end,
        }
    )
    _Ul:AddButton(
        {
            Name = "Unload",
            Callback = function()
                _ka()
            end,
        }
    )
end
do
    _jR.SpamUI.ScreenGui = Instance.new("ScreenGui")
    _jR.SpamUI.ScreenGui.Name = "ScreenGui"
    _jR.SpamUI.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _jR.SpamUI.ScreenGui.ResetOnSpawn = false
    _jR.SpamUI.ScreenGui.IgnoreGuiInset = true
    _jR.SpamUI.ScreenGui.Parent = _F
    _x.ProtectGui(_jR.SpamUI.ScreenGui)
    _jR.SpamUI.Handler = Instance.new("CanvasGroup")
    _jR.SpamUI.Handler.Name = "Handler"
    _jR.SpamUI.Handler.Position = UDim2.new(0.5, 0, 0.5, 0)
    _jR.SpamUI.Handler.Size = UDim2.new(
        0, 140, 0, 80
    )
    _jR.SpamUI.Handler.BackgroundColor3 = Color3.new(1, 1, 1)
    _jR.SpamUI.Handler.BackgroundTransparency = 1
    _jR.SpamUI.Handler.BorderSizePixel = 0
    _jR.SpamUI.Handler.BorderColor3 = Color3.new(0, 0, 0)
    _jR.SpamUI.Handler.AnchorPoint = Vector2.new(0.5, 0.5)
    _jR.SpamUI.Handler.Transparency = 1
    _jR.SpamUI.Handler.ClipsDescendants = true
    _jR.SpamUI.Handler.Active = true
    _jR.SpamUI.Handler.Parent = _jR.SpamUI.ScreenGui
    local _Um = Instance.new("UICorner")
    _Um.Name = "UICorner"
    _Um.CornerRadius = UDim.new(0, 4)
    _Um.Parent = _jR.SpamUI.Handler
    local _Un = Instance.new("Frame")
    _Un.Name = "ButtonFrame"
    _Un.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Un.Size = UDim2.new(1, 0, 1, 0)
    _Un.BackgroundColor3 = Color3.new(0.0470588, 0.0470588, 0.0470588)
    _Un.BackgroundTransparency = 0.1
    _Un.BorderSizePixel = 0
    _Un.BorderColor3 = Color3.new(0, 0, 0)
    _Un.AnchorPoint = Vector2.new(0.5, 0.5)
    _Un.Transparency = 0.1
    _Un.Parent = _jR.SpamUI.Handler
    _jR.SpamUI.SpamButton = Instance.new("TextButton")
    _jR.SpamUI.SpamButton.Name = "SpamButton"
    _jR.SpamUI.SpamButton.Position = UDim2.new(0.5, 0, 0.5, 0)
    _jR.SpamUI.SpamButton.Size = UDim2.new(
        1, -15, 1, -15
    )
    _jR.SpamUI.SpamButton.BackgroundColor3 = Color3.new(
        152 / 255, 152 / 255, 152 / 255
    )
    _jR.SpamUI.SpamButton.BackgroundTransparency = 0.75
    _jR.SpamUI.SpamButton.BorderSizePixel = 0
    _jR.SpamUI.SpamButton.BorderColor3 = Color3.new(0, 0, 0)
    _jR.SpamUI.SpamButton.AnchorPoint = Vector2.new(0.5, 0.5)
    _jR.SpamUI.SpamButton.TextTransparency = 0.25
    _jR.SpamUI.SpamButton.Text = "SPAM"
    _jR.SpamUI.SpamButton.TextColor3 = Color3.new(1, 1, 1)
    _jR.SpamUI.SpamButton.TextSize = 18
    _jR.SpamUI.SpamButton.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal
    )
    _jR.SpamUI.SpamButton.TextScaled = false
    _jR.SpamUI.SpamButton.TextWrapped = true
    _jR.SpamUI.SpamButton.Parent = _Un
    local _Uo = Instance.new("UICorner")
    _Uo.Name = "UICorner"
    _Uo.CornerRadius = UDim.new(0, 2)
    _Uo.Parent = _jR.SpamUI.SpamButton
    local _Up = Instance.new("UIStroke")
    _Up.Name = "UIStroke"
    _Up.Color = Color3.new(
        152 / 255, 152 / 255,
        152 / 255
    )
    _Up.Transparency = 0.5
    _Up.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _Up.Parent = _jR.SpamUI.SpamButton
    local _Uq = Instance.new("UIStroke")
    _Uq.Name = "UIStroke"
    _Uq.Color = Color3.new(0, 0.0980392, 0.133333)
    _Uq.Transparency = 0.85
    _Uq.Parent = _jR.SpamUI.Handler
    local _Ur = Instance.new("UIAspectRatioConstraint")
    _Ur.Name = "UIAspectRatioConstraint"
    _Ur.AspectRatio = 2
    _Ur.Parent = _jR.SpamUI.Handler
    local function _Us()
        _jI.Config.ManualSpamParry.Spamming = not _jI.Config.ManualSpamParry.Spamming
        _jR.ManualSpamParryToggle:SetValue(_jI.Config.ManualSpamParry.Spamming)
        _jT:SetColor(_jI.Config.ManualSpamParry.Spamming)
    end
    _jR.SpamUI.SpamButton.MouseButton1Click:Connect(_Us)
    _qK(_jR.SpamUI.Handler, _jR.SpamUI.Handler, 0.2)
end
do
    _jR.TriggerBotUI.ScreenGui = Instance.new("ScreenGui")
    _jR.TriggerBotUI.ScreenGui.Name = "TriggerScreenGui"
    _jR.TriggerBotUI.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _jR.TriggerBotUI.ScreenGui.ResetOnSpawn = false
    _jR.TriggerBotUI.ScreenGui.IgnoreGuiInset = true
    _jR.TriggerBotUI.ScreenGui.Parent = _F
    _x.ProtectGui(_jR.TriggerBotUI.ScreenGui)
    _jR.TriggerBotUI.Handler = Instance.new("CanvasGroup")
    _jR.TriggerBotUI.Handler.Name = "TriggerHandler"
    _jR.TriggerBotUI.Handler.Position = UDim2.new(0.3, 0, 0.5, 0)
    _jR.TriggerBotUI.Handler.Size = UDim2.new(
        0, 140, 0, 80
    )
    _jR.TriggerBotUI.Handler.BackgroundColor3 = Color3.new(
        1, 1, 1
    )
    _jR.TriggerBotUI.Handler.BackgroundTransparency = 1
    _jR.TriggerBotUI.Handler.BorderSizePixel = 0
    _jR.TriggerBotUI.Handler.BorderColor3 = Color3.new(0, 0, 0)
    _jR.TriggerBotUI.Handler.AnchorPoint = Vector2.new(0.5, 0.5)
    _jR.TriggerBotUI.Handler.Transparency = 1
    _jR.TriggerBotUI.Handler.ClipsDescendants = true
    _jR.TriggerBotUI.Handler.Active = true
    _jR.TriggerBotUI.Handler.Parent = _jR.TriggerBotUI.ScreenGui
    local _Ut = Instance.new("UICorner")
    _Ut.Name = "UICorner"
    _Ut.CornerRadius = UDim.new(0, 4)
    _Ut.Parent = _jR.TriggerBotUI.Handler
    local _Uu = Instance.new("Frame")
    _Uu.Name = "TriggerButtonFrame"
    _Uu.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Uu.Size = UDim2.new(1, 0, 1, 0)
    _Uu.BackgroundColor3 = Color3.new(0.0470588, 0.0470588, 0.0470588)
    _Uu.BackgroundTransparency = 0.1
    _Uu.BorderSizePixel = 0
    _Uu.BorderColor3 = Color3.new(0, 0, 0)
    _Uu.AnchorPoint = Vector2.new(0.5, 0.5)
    _Uu.Transparency = 0.1
    _Uu.Parent = _jR.TriggerBotUI.Handler
    _jR.TriggerBotUI.TriggerButton = Instance.new("TextButton")
    _jR.TriggerBotUI.TriggerButton.Name = "TriggerButton"
    _jR.TriggerBotUI.TriggerButton.Position = UDim2.new(0.5, 0, 0.5, 0)
    _jR.TriggerBotUI.TriggerButton.Size = UDim2.new(
        1, -15, 1, -15
    )
    _jR.TriggerBotUI.TriggerButton.BackgroundColor3 = Color3.new(
        152 / 255, 152 / 255,
        152 / 255
    )
    _jR.TriggerBotUI.TriggerButton.BackgroundTransparency = 0.75
    _jR.TriggerBotUI.TriggerButton.BorderSizePixel = 0
    _jR.TriggerBotUI.TriggerButton.BorderColor3 = Color3.new(
        0, 0, 0
    )
    _jR.TriggerBotUI.TriggerButton.AnchorPoint = Vector2.new(0.5, 0.5)
    _jR.TriggerBotUI.TriggerButton.TextTransparency = 0.25
    _jR.TriggerBotUI.TriggerButton.Text = "TRIGGER BOT"
    _jR.TriggerBotUI.TriggerButton.TextColor3 = Color3.new(
        1, 1, 1
    )
    _jR.TriggerBotUI.TriggerButton.TextSize = 18
    _jR.TriggerBotUI.TriggerButton.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal
    )
    _jR.TriggerBotUI.TriggerButton.TextScaled = false
    _jR.TriggerBotUI.TriggerButton.TextWrapped = true
    _jR.TriggerBotUI.TriggerButton.Parent = _Uu
    local _Uv = Instance.new("UICorner")
    _Uv.Name = "UICorner"
    _Uv.CornerRadius = UDim.new(0, 2)
    _Uv.Parent = _jR.TriggerBotUI.TriggerButton
    local _Uw = Instance.new("UIStroke")
    _Uw.Name = "UIStroke"
    _Uw.Color = Color3.new(
        152 / 255, 152 / 255,
        152 / 255
    )
    _Uw.Transparency = 0.5
    _Uw.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _Uw.Parent = _jR.TriggerBotUI.TriggerButton
    local _Ux = Instance.new("UIStroke")
    _Ux.Name = "UIStroke"
    _Ux.Color = Color3.new(0, 0.0980392, 0.133333)
    _Ux.Transparency = 0.85
    _Ux.Parent = _jR.TriggerBotUI.Handler
    local _Uy = Instance.new("UIAspectRatioConstraint")
    _Uy.Name = "UIAspectRatioConstraint"
    _Uy.AspectRatio = 2
    _Uy.Parent = _jR.TriggerBotUI.Handler
    local function _Uz()
        _jI.Config.TriggerBot.Enabled = not _jI.Config.TriggerBot.Enabled
        _jR.TriggerBotToggle:SetValue(_jI.Config.TriggerBot.Enabled)
        _jU:SetColor(_jI.Config.TriggerBot.Enabled)
    end
    _jR.TriggerBotUI.TriggerButton.MouseButton1Click:Connect(_Uz)
    _qK(_jR.TriggerBotUI.Handler, _jR.TriggerBotUI.Handler, 0.2)
end
do
    _jR.ImmortalityUI.ScreenGui = Instance.new("ScreenGui")
    _jR.ImmortalityUI.ScreenGui.Name = "ImmortalityScreenGui"
    _jR.ImmortalityUI.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _jR.ImmortalityUI.ScreenGui.ResetOnSpawn = false
    _jR.ImmortalityUI.ScreenGui.IgnoreGuiInset = true
    _jR.ImmortalityUI.ScreenGui.Parent = _F
    _x.ProtectGui(_jR.ImmortalityUI.ScreenGui)
    _jR.ImmortalityUI.Handler = Instance.new("CanvasGroup")
    _jR.ImmortalityUI.Handler.Name = "ImmortalityHandler"
    _jR.ImmortalityUI.Handler.Position = UDim2.new(0.1, 0, 0.5, 0)
    _jR.ImmortalityUI.Handler.Size = UDim2.new(
        0, 140, 0, 80
    )
    _jR.ImmortalityUI.Handler.BackgroundColor3 = Color3.new(
        1, 1, 1
    )
    _jR.ImmortalityUI.Handler.BackgroundTransparency = 1
    _jR.ImmortalityUI.Handler.BorderSizePixel = 0
    _jR.ImmortalityUI.Handler.BorderColor3 = Color3.new(
        0, 0, 0
    )
    _jR.ImmortalityUI.Handler.AnchorPoint = Vector2.new(0.5, 0.5)
    _jR.ImmortalityUI.Handler.Transparency = 1
    _jR.ImmortalityUI.Handler.ClipsDescendants = true
    _jR.ImmortalityUI.Handler.Active = true
    _jR.ImmortalityUI.Handler.Parent = _jR.ImmortalityUI.ScreenGui
    local _UA = Instance.new("UICorner")
    _UA.Name = "UICorner"
    _UA.CornerRadius = UDim.new(0, 4)
    _UA.Parent = _jR.ImmortalityUI.Handler
    local _UB = Instance.new("Frame")
    _UB.Name = "ImmButtonFrame"
    _UB.Position = UDim2.new(0.5, 0, 0.5, 0)
    _UB.Size = UDim2.new(1, 0, 1, 0)
    _UB.BackgroundColor3 = Color3.new(0.0470588, 0.0470588, 0.0470588)
    _UB.BackgroundTransparency = 0.1
    _UB.BorderSizePixel = 0
    _UB.BorderColor3 = Color3.new(0, 0, 0)
    _UB.AnchorPoint = Vector2.new(0.5, 0.5)
    _UB.Transparency = 0.1
    _UB.Parent = _jR.ImmortalityUI.Handler
    _jR.ImmortalityButton = Instance.new("TextButton")
    _jR.ImmortalityButton.Name = "ImmortalityButton"
    _jR.ImmortalityButton.Position = UDim2.new(0.5, 0, 0.5, 0)
    _jR.ImmortalityButton.Size = UDim2.new(
        1, -15, 1, -15
    )
    _jR.ImmortalityButton.BackgroundColor3 = Color3.new(
        152 / 255, 152 / 255,
        152 / 255
    )
    _jR.ImmortalityButton.BackgroundTransparency = 0.75
    _jR.ImmortalityButton.BorderSizePixel = 0
    _jR.ImmortalityButton.BorderColor3 = Color3.new(0, 0, 0)
    _jR.ImmortalityButton.AnchorPoint = Vector2.new(0.5, 0.5)
    _jR.ImmortalityButton.TextTransparency = 0.25
    _jR.ImmortalityButton.Text = "Immortality"
    _jR.ImmortalityButton.TextColor3 = Color3.new(1, 1, 1)
    _jR.ImmortalityButton.TextSize = 18
    _jR.ImmortalityButton.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal
    )
    _jR.ImmortalityButton.TextScaled = false
    _jR.ImmortalityButton.TextWrapped = true
    _jR.ImmortalityButton.Parent = _UB
    local _UC = Instance.new("UICorner")
    _UC.Name = "UICorner"
    _UC.CornerRadius = UDim.new(0, 2)
    _UC.Parent = _jR.ImmortalityButton
    local _UD = Instance.new("UIStroke")
    _UD.Name = "UIStroke"
    _UD.Color = Color3.new(
        152 / 255, 152 / 255,
        152 / 255
    )
    _UD.Transparency = 0.5
    _UD.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _UD.Parent = _jR.ImmortalityButton
    local _UE = Instance.new("UIStroke")
    _UE.Name = "UIStroke"
    _UE.Color = Color3.new(0, 0.0980392, 0.133333)
    _UE.Transparency = 0.85
    _UE.Parent = _jR.ImmortalityUI.Handler
    local _UF = Instance.new("UIAspectRatioConstraint")
    _UF.Name = "UIAspectRatioConstraint"
    _UF.AspectRatio = 2
    _UF.Parent = _jR.ImmortalityUI.Handler
    local function _UG()
        _jN.Enabled = not _jN.Enabled
        _jR.ImmortalityToggle:SetValue(_jN.Enabled)
        _jO:SetColor(_jN.Enabled)
    end
    _jR.ImmortalityButton.MouseButton1Click:Connect(_UG)
    _qK(_jR.ImmortalityUI.Handler, _jR.ImmortalityUI.Handler, 0.2)
end
do
    _jR.BallStats.ScreenGui = Instance.new("ScreenGui")
    _jR.BallStats.ScreenGui.Name = "BallStatsUI"
    _jR.BallStats.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _jR.BallStats.ScreenGui.ResetOnSpawn = false
    _jR.BallStats.ScreenGui.IgnoreGuiInset = true
    _jR.BallStats.ScreenGui.Enabled = false
    _jR.BallStats.ScreenGui.Parent = _F
    _x.ProtectGui(_jR.BallStats.ScreenGui)
    _jR.BallStats.Handler = Instance.new("CanvasGroup")
    _jR.BallStats.Handler.Name = "Handler"
    _jR.BallStats.Handler.Position = UDim2.new(0.5, 0, 0.5, 0)
    _jR.BallStats.Handler.Size = UDim2.new(
        0, 170, 0, 90
    )
    _jR.BallStats.Handler.BackgroundColor3 = Color3.new(1, 1, 1)
    _jR.BallStats.Handler.BackgroundTransparency = 1
    _jR.BallStats.Handler.BorderSizePixel = 0
    _jR.BallStats.Handler.BorderColor3 = Color3.new(0, 0, 0)
    _jR.BallStats.Handler.AnchorPoint = Vector2.new(0.5, 0.5)
    _jR.BallStats.Handler.ClipsDescendants = true
    _jR.BallStats.Handler.Active = true
    _jR.BallStats.Handler.Parent = _jR.BallStats.ScreenGui
    local _UH = Instance.new("UICorner")
    _UH.Name = "UICorner"
    _UH.CornerRadius = UDim.new(0, 4)
    _UH.Parent = _jR.BallStats.Handler
    local _UI = Instance.new("Frame")
    _UI.Name = "MainFrame"
    _UI.Position = UDim2.new(0.5, 0, 0.5, 0)
    _UI.Size = UDim2.new(1, 0, 1, 0)
    _UI.BackgroundColor3 = Color3.new(0.0470588, 0.0470588, 0.0470588)
    _UI.BackgroundTransparency = 0.1
    _UI.BorderSizePixel = 0
    _UI.BorderColor3 = Color3.new(0, 0, 0)
    _UI.AnchorPoint = Vector2.new(0.5, 0.5)
    _UI.Parent = _jR.BallStats.Handler
    local _UJ = Instance.new("Frame")
    _UJ.Name = "LabelFrame"
    _UJ.Position = UDim2.new(0.5, 0, 0.5, 0)
    _UJ.Size = UDim2.new(1, -15, 1, -15)
    _UJ.BackgroundColor3 = Color3.new(1, 1, 1)
    _UJ.BackgroundTransparency = 1
    _UJ.BorderSizePixel = 0
    _UJ.BorderColor3 = Color3.new(0, 0, 0)
    _UJ.AnchorPoint = Vector2.new(0.5, 0.5)
    _UJ.Parent = _UI
    local _UK = Instance.new("Frame")
    _UK.Name = "Speed"
    _UK.Size = UDim2.new(1, 0, 0.5, 0)
    _UK.BackgroundColor3 = Color3.new(1, 1, 1)
    _UK.BackgroundTransparency = 1
    _UK.BorderSizePixel = 0
    _UK.BorderColor3 = Color3.new(0, 0, 0)
    _UK.Parent = _UJ
    local _UL = Instance.new("TextLabel")
    _UL.Name = "Title"
    _UL.Position = UDim2.new(0.5, 0, 0, 10)
    _UL.Size = UDim2.new(1, 0, 0, 10)
    _UL.BackgroundColor3 = Color3.new(1, 1, 1)
    _UL.BackgroundTransparency = 1
    _UL.BorderSizePixel = 0
    _UL.BorderColor3 = Color3.new(0, 0, 0)
    _UL.AnchorPoint = Vector2.new(0.5, 0.5)
    _UL.Text = "CURRENT SPEED"
    _UL.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _UL.TextSize = 14
    _UL.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _UL.TextXAlignment = Enum.TextXAlignment.Left
    _UL.Parent = _UK
    _jR.BallStats.SpeedValue = Instance.new("TextLabel")
    _jR.BallStats.SpeedValue.Name = "Value"
    _jR.BallStats.SpeedValue.Position = UDim2.new(0.5, 0, 1, 0)
    _jR.BallStats.SpeedValue.Size = UDim2.new(
        1, 0, 0, 20
    )
    _jR.BallStats.SpeedValue.BackgroundColor3 = Color3.new(
        1, 1, 1
    )
    _jR.BallStats.SpeedValue.BackgroundTransparency = 1
    _jR.BallStats.SpeedValue.BorderSizePixel = 0
    _jR.BallStats.SpeedValue.BorderColor3 = Color3.new(
        0, 0, 0
    )
    _jR.BallStats.SpeedValue.AnchorPoint = Vector2.new(0.5, 1)
    _jR.BallStats.SpeedValue.Text = "0"
    _jR.BallStats.SpeedValue.TextColor3 = Color3.fromRGB(
        255, 255, 255
    )
    _jR.BallStats.SpeedValue.TextSize = 20
    _jR.BallStats.SpeedValue.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal
    )
    _jR.BallStats.SpeedValue.TextXAlignment = Enum.TextXAlignment.Left
    _jR.BallStats.SpeedValue.Parent = _UK
    local _UM = Instance.new("Frame")
    _UM.Name = "PeakSpeed"
    _UM.Position = UDim2.new(0, 0, 0.5, 0)
    _UM.Size = UDim2.new(1, 0, 0.5, 0)
    _UM.BackgroundColor3 = Color3.new(1, 1, 1)
    _UM.BackgroundTransparency = 1
    _UM.BorderSizePixel = 0
    _UM.BorderColor3 = Color3.new(0, 0, 0)
    _UM.Parent = _UJ
    _jR.BallStats.PeakSpeedValue = Instance.new("TextLabel")
    _jR.BallStats.PeakSpeedValue.Name = "Value"
    _jR.BallStats.PeakSpeedValue.Position = UDim2.new(
        0.5, 0, 1, 0
    )
    _jR.BallStats.PeakSpeedValue.Size = UDim2.new(
        1, 0, 0, 20
    )
    _jR.BallStats.PeakSpeedValue.BackgroundColor3 = Color3.new(
        1, 1, 1
    )
    _jR.BallStats.PeakSpeedValue.BackgroundTransparency = 1
    _jR.BallStats.PeakSpeedValue.BorderSizePixel = 0
    _jR.BallStats.PeakSpeedValue.BorderColor3 = Color3.new(
        0, 0, 0
    )
    _jR.BallStats.PeakSpeedValue.AnchorPoint = Vector2.new(0.5, 1)
    _jR.BallStats.PeakSpeedValue.Text = "0"
    _jR.BallStats.PeakSpeedValue.TextColor3 = Color3.fromRGB(
        255, 255, 255
    )
    _jR.BallStats.PeakSpeedValue.TextSize = 20
    _jR.BallStats.PeakSpeedValue.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal
    )
    _jR.BallStats.PeakSpeedValue.TextXAlignment = Enum.TextXAlignment.Left
    _jR.BallStats.PeakSpeedValue.Parent = _UM
    local _UN = Instance.new("TextLabel")
    _UN.Name = "Title"
    _UN.Position = UDim2.new(0.5, 0, 0, 10)
    _UN.Size = UDim2.new(1, 0, 0, 10)
    _UN.BackgroundColor3 = Color3.new(1, 1, 1)
    _UN.BackgroundTransparency = 1
    _UN.BorderSizePixel = 0
    _UN.BorderColor3 = Color3.new(0, 0, 0)
    _UN.AnchorPoint = Vector2.new(0.5, 0.5)
    _UN.Text = "PEAK SPEED"
    _UN.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _UN.TextSize = 14
    _UN.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _UN.TextXAlignment = Enum.TextXAlignment.Left
    _UN.Parent = _UM
    local _UO = Instance.new("UIStroke")
    _UO.Name = "UIStroke"
    _UO.Color = Color3.new(0, 0.0980392, 0.133333)
    _UO.Transparency = 0.85
    _UO.Parent = _jR.BallStats.Handler
    _qK(_jR.BallStats.Handler, _jR.BallStats.Handler, 0.2)
end
do
    _jR.StatsUI.ScreenGui = Instance.new("ScreenGui")
    _jR.StatsUI.ScreenGui.Name = "StatsUI"
    _jR.StatsUI.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _jR.StatsUI.ScreenGui.ResetOnSpawn = false
    _jR.StatsUI.ScreenGui.IgnoreGuiInset = true
    _jR.StatsUI.ScreenGui.Enabled = false
    _jR.StatsUI.ScreenGui.Parent = _F
    _x.ProtectGui(_jR.StatsUI.ScreenGui)
    _jR.StatsUI.Handler = Instance.new("CanvasGroup")
    _jR.StatsUI.Handler.Name = "Handler"
    _jR.StatsUI.Handler.Position = UDim2.new(0.5, 0, 0.5, 0)
    _jR.StatsUI.Handler.Size = UDim2.new(
        0, 327, 0, 45
    )
    _jR.StatsUI.Handler.BackgroundColor3 = Color3.new(1, 1, 1)
    _jR.StatsUI.Handler.BackgroundTransparency = 1
    _jR.StatsUI.Handler.BorderSizePixel = 0
    _jR.StatsUI.Handler.BorderColor3 = Color3.new(0, 0, 0)
    _jR.StatsUI.Handler.AnchorPoint = Vector2.new(0.5, 0.5)
    _jR.StatsUI.Handler.ClipsDescendants = true
    _jR.StatsUI.Handler.Active = true
    _jR.StatsUI.Handler.Parent = _jR.StatsUI.ScreenGui
    local _UP = Instance.new("UICorner")
    _UP.Name = "UICorner"
    _UP.CornerRadius = UDim.new(0, 4)
    _UP.Parent = _jR.StatsUI.Handler
    local _UQ = Instance.new("Frame")
    _UQ.Name = "MainFrame"
    _UQ.Position = UDim2.new(0.5, 0, 0.5, 0)
    _UQ.Size = UDim2.new(1, 0, 1, 0)
    _UQ.BackgroundColor3 = Color3.new(0.0470588, 0.0470588, 0.0470588)
    _UQ.BackgroundTransparency = 0.10000000149011612
    _UQ.BorderSizePixel = 0
    _UQ.BorderColor3 = Color3.new(0, 0, 0)
    _UQ.AnchorPoint = Vector2.new(0.5, 0.5)
    _UQ.Parent = _jR.StatsUI.Handler
    local _UR = Instance.new("Frame")
    _UR.Name = "LabelFrame"
    _UR.Position = UDim2.new(0.5, 0, 0.5, 0)
    _UR.Size = UDim2.new(1, -15, 1, -15)
    _UR.BackgroundColor3 = Color3.new(1, 1, 1)
    _UR.BackgroundTransparency = 1
    _UR.BorderSizePixel = 0
    _UR.BorderColor3 = Color3.new(0, 0, 0)
    _UR.AnchorPoint = Vector2.new(0.5, 0.5)
    _UR.Parent = _UQ
    local _US = Instance.new("Frame")
    _US.Name = "FPS"
    _US.Position = UDim2.new(0, 0, 0.5, 0)
    _US.Size = UDim2.new(0, 78, 1, 0)
    _US.BackgroundColor3 = Color3.new(1, 1, 1)
    _US.BackgroundTransparency = 1
    _US.BorderSizePixel = 0
    _US.BorderColor3 = Color3.new(0, 0, 0)
    _US.AnchorPoint = Vector2.new(0, 0.5)
    _US.Parent = _UR
    local _UT = Instance.new("TextLabel")
    _UT.Name = "Title"
    _UT.Position = UDim2.new(0.5, 0, 0, 0)
    _UT.Size = UDim2.new(1, 0, 0, 10)
    _UT.BackgroundColor3 = Color3.new(1, 1, 1)
    _UT.BackgroundTransparency = 1
    _UT.BorderSizePixel = 0
    _UT.BorderColor3 = Color3.new(0, 0, 0)
    _UT.AnchorPoint = Vector2.new(0.5, 0)
    _UT.Text = "FPS"
    _UT.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _UT.TextSize = 12
    _UT.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _UT.TextXAlignment = Enum.TextXAlignment.Left
    _UT.Parent = _US
    _jR.StatsUI.States.FPS = Instance.new("TextLabel")
    _jR.StatsUI.States.FPS.Name = "Value"
    _jR.StatsUI.States.FPS.Position = UDim2.new(0.5, 0, 1, 0)
    _jR.StatsUI.States.FPS.Size = UDim2.new(
        1, 0, 0, 20
    )
    _jR.StatsUI.States.FPS.BackgroundColor3 = Color3.new(
        1, 1, 1
    )
    _jR.StatsUI.States.FPS.BackgroundTransparency = 1
    _jR.StatsUI.States.FPS.BorderSizePixel = 0
    _jR.StatsUI.States.FPS.BorderColor3 = Color3.new(0, 0, 0)
    _jR.StatsUI.States.FPS.AnchorPoint = Vector2.new(0.5, 1)
    _jR.StatsUI.States.FPS.Text = "0"
    _jR.StatsUI.States.FPS.TextColor3 = Color3.new(1, 1, 1)
    _jR.StatsUI.States.FPS.TextSize = 17
    _jR.StatsUI.States.FPS.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal
    )
    _jR.StatsUI.States.FPS.TextXAlignment = Enum.TextXAlignment.Left
    _jR.StatsUI.States.FPS.TextYAlignment = Enum.TextYAlignment.Bottom
    _jR.StatsUI.States.FPS.Parent = _US
    local _UU = Instance.new("Frame")
    _UU.Name = "PING"
    _UU.Position = UDim2.new(0.5, 0, 0.5, 0)
    _UU.Size = UDim2.new(0, 78, 1, 0)
    _UU.BackgroundColor3 = Color3.new(1, 1, 1)
    _UU.BackgroundTransparency = 1
    _UU.BorderSizePixel = 0
    _UU.BorderColor3 = Color3.new(0, 0, 0)
    _UU.AnchorPoint = Vector2.new(0, 0.5)
    _UU.Parent = _UR
    local _UV = Instance.new("TextLabel")
    _UV.Name = "Title"
    _UV.Position = UDim2.new(0.5, 0, 0, 0)
    _UV.Size = UDim2.new(1, 0, 0, 10)
    _UV.BackgroundColor3 = Color3.new(1, 1, 1)
    _UV.BackgroundTransparency = 1
    _UV.BorderSizePixel = 0
    _UV.BorderColor3 = Color3.new(0, 0, 0)
    _UV.AnchorPoint = Vector2.new(0.5, 0)
    _UV.Text = "PING"
    _UV.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _UV.TextSize = 12
    _UV.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _UV.TextXAlignment = Enum.TextXAlignment.Left
    _UV.Parent = _UU
    _jR.StatsUI.States.PING = Instance.new("TextLabel")
    _jR.StatsUI.States.PING.Name = "Value"
    _jR.StatsUI.States.PING.Position = UDim2.new(0.5, 0, 1, 0)
    _jR.StatsUI.States.PING.Size = UDim2.new(
        1, 0, 0, 20
    )
    _jR.StatsUI.States.PING.BackgroundColor3 = Color3.new(
        1, 1, 1
    )
    _jR.StatsUI.States.PING.BackgroundTransparency = 1
    _jR.StatsUI.States.PING.BorderSizePixel = 0
    _jR.StatsUI.States.PING.BorderColor3 = Color3.new(0, 0, 0)
    _jR.StatsUI.States.PING.AnchorPoint = Vector2.new(0.5, 1)
    _jR.StatsUI.States.PING.Text = "0ms"
    _jR.StatsUI.States.PING.TextColor3 = Color3.new(1, 1, 1)
    _jR.StatsUI.States.PING.TextSize = 17
    _jR.StatsUI.States.PING.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal
    )
    _jR.StatsUI.States.PING.TextXAlignment = Enum.TextXAlignment.Left
    _jR.StatsUI.States.PING.TextYAlignment = Enum.TextYAlignment.Bottom
    _jR.StatsUI.States.PING.Parent = _UU
    local _UW = Instance.new("UIListLayout")
    _UW.Name = "UIListLayout"
    _UW.FillDirection = Enum.FillDirection.Horizontal
    _UW.VerticalAlignment = Enum.VerticalAlignment.Center
    _UW.SortOrder = Enum.SortOrder.LayoutOrder
    _UW.Parent = _UR
    local _UX = Instance.new("Frame")
    _UX.Name = "CPU"
    _UX.Position = UDim2.new(0, 0, 0.5, 0)
    _UX.Size = UDim2.new(0, 78, 1, 0)
    _UX.BackgroundColor3 = Color3.new(1, 1, 1)
    _UX.BackgroundTransparency = 1
    _UX.BorderSizePixel = 0
    _UX.BorderColor3 = Color3.new(0, 0, 0)
    _UX.AnchorPoint = Vector2.new(0, 0.5)
    _UX.Parent = _UR
    local _UY = Instance.new("TextLabel")
    _UY.Name = "Title"
    _UY.Position = UDim2.new(0.5, 0, 0, 0)
    _UY.Size = UDim2.new(1, 0, 0, 10)
    _UY.BackgroundColor3 = Color3.new(1, 1, 1)
    _UY.BackgroundTransparency = 1
    _UY.BorderSizePixel = 0
    _UY.BorderColor3 = Color3.new(0, 0, 0)
    _UY.AnchorPoint = Vector2.new(0.5, 0)
    _UY.Text = "CPU"
    _UY.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _UY.TextSize = 12
    _UY.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _UY.TextXAlignment = Enum.TextXAlignment.Left
    _UY.Parent = _UX
    _jR.StatsUI.States.CPU = Instance.new("TextLabel")
    _jR.StatsUI.States.CPU.Name = "Value"
    _jR.StatsUI.States.CPU.Position = UDim2.new(0.5, 0, 1, 0)
    _jR.StatsUI.States.CPU.Size = UDim2.new(
        1, 0, 0, 20
    )
    _jR.StatsUI.States.CPU.BackgroundColor3 = Color3.new(
        1, 1, 1
    )
    _jR.StatsUI.States.CPU.BackgroundTransparency = 1
    _jR.StatsUI.States.CPU.BorderSizePixel = 0
    _jR.StatsUI.States.CPU.BorderColor3 = Color3.new(0, 0, 0)
    _jR.StatsUI.States.CPU.AnchorPoint = Vector2.new(0.5, 1)
    _jR.StatsUI.States.CPU.Text = "0%"
    _jR.StatsUI.States.CPU.TextColor3 = Color3.new(1, 1, 1)
    _jR.StatsUI.States.CPU.TextSize = 17
    _jR.StatsUI.States.CPU.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal
    )
    _jR.StatsUI.States.CPU.TextXAlignment = Enum.TextXAlignment.Left
    _jR.StatsUI.States.CPU.TextYAlignment = Enum.TextYAlignment.Bottom
    _jR.StatsUI.States.CPU.Parent = _UX
    local _UZ = Instance.new("Frame")
    _UZ.Name = "MEMORY"
    _UZ.Position = UDim2.new(0.5, 0, 0.5, 0)
    _UZ.Size = UDim2.new(0, 78, 1, 0)
    _UZ.BackgroundColor3 = Color3.new(1, 1, 1)
    _UZ.BackgroundTransparency = 1
    _UZ.BorderSizePixel = 0
    _UZ.BorderColor3 = Color3.new(0, 0, 0)
    _UZ.AnchorPoint = Vector2.new(0, 0.5)
    _UZ.Parent = _UR
    local _Va = Instance.new("TextLabel")
    _Va.Name = "Title"
    _Va.Position = UDim2.new(0.5, 0, 0, 0)
    _Va.Size = UDim2.new(1, 0, 0, 10)
    _Va.BackgroundColor3 = Color3.new(1, 1, 1)
    _Va.BackgroundTransparency = 1
    _Va.BorderSizePixel = 0
    _Va.BorderColor3 = Color3.new(0, 0, 0)
    _Va.AnchorPoint = Vector2.new(0.5, 0)
    _Va.Text = "MEMORY"
    _Va.TextColor3 = Color3.new(0.588235, 0.588235, 0.588235)
    _Va.TextSize = 12
    _Va.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)
    _Va.TextXAlignment = Enum.TextXAlignment.Left
    _Va.Parent = _UZ
    _jR.StatsUI.States.MEMORY = Instance.new("TextLabel")
    _jR.StatsUI.States.MEMORY.Name = "Value"
    _jR.StatsUI.States.MEMORY.Position = UDim2.new(
        0.5, 0, 1, 0
    )
    _jR.StatsUI.States.MEMORY.Size = UDim2.new(
        1, 0, 0, 20
    )
    _jR.StatsUI.States.MEMORY.BackgroundColor3 = Color3.new(
        1, 1, 1
    )
    _jR.StatsUI.States.MEMORY.BackgroundTransparency = 1
    _jR.StatsUI.States.MEMORY.BorderSizePixel = 0
    _jR.StatsUI.States.MEMORY.BorderColor3 = Color3.new(
        0, 0, 0
    )
    _jR.StatsUI.States.MEMORY.AnchorPoint = Vector2.new(0.5, 1)
    _jR.StatsUI.States.MEMORY.Text = "2300mb"
    _jR.StatsUI.States.MEMORY.TextColor3 = Color3.new(1, 1, 1)
    _jR.StatsUI.States.MEMORY.TextSize = 17
    _jR.StatsUI.States.MEMORY.FontFace = Font.new(
        "rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal
    )
    _jR.StatsUI.States.MEMORY.TextXAlignment = Enum.TextXAlignment.Left
    _jR.StatsUI.States.MEMORY.TextYAlignment = Enum.TextYAlignment.Bottom
    _jR.StatsUI.States.MEMORY.Parent = _UZ
    local _Vb = Instance.new("UIStroke")
    _Vb.Name = "UIStroke"
    _Vb.Color = Color3.new(0, 0.0980392, 0.133333)
    _Vb.Transparency = 0.85
    _Vb.Parent = _jR.StatsUI.Handler
    _qK(_jR.StatsUI.Handler, _jR.StatsUI.Handler, 0.2)
end
_x:Track(
    _B.InputBegan:Connect(
        function(_Vc, _Vd)
            if _Vd then
                return
            end
            if not _Vc.UserInputType == Enum.UserInputType.Keyboard then
                return
            end
            if _Vc.KeyCode == _jI.Config.AutoParry.Keybind then
                _jI.Config.AutoParry.Enabled = not _jI.Config.AutoParry.Enabled
                _jR.AutoParryToggle:SetValue(_jI.Config.AutoParry.Enabled)
            end
            if _Vc.KeyCode == _jI.Config.ManualSpamParry.Keybind then
                _jI.Config.ManualSpamParry.Spamming = not _jI.Config.ManualSpamParry.Spamming
                _jR.ManualSpamParryToggle:SetValue(_jI.Config.ManualSpamParry.Spamming)
            end
            if _Vc.KeyCode == _jI.Config.TriggerBot.Keybind then
                _jI.Config.TriggerBot.Enabled = not _jI.Config.TriggerBot.Enabled
                _jR.TriggerBotToggle:SetValue(_jI.Config.TriggerBot.Enabled)
            end
        end
    )
)
do
    local _Ve = {}
    _x:Track(
        _C.Heartbeat:Connect(
            function()
                if _jN.Enabled and _kb() and _kb():FindFirstChild("HumanoidRootPart") then
                    if _jN.SpeedBypassEnabled then
                        setfflag("S2PhysicsSenderRate", "1333335")
                    end
                    local _Vf = _kb().HumanoidRootPart
                    _Vf.CFrame = _Vf.CFrame + Vector3.new(0, 0.01, 0)
                    _Ve[1] = _Vf.CFrame
                    _Ve[2] = _Vf.AssemblyLinearVelocity
                    local _Vg = tick()
                    local _Vh = _Vg * math.pi * 2 * _jN.Angle / 5
                    local _Vi = math.floor(_Vg * 29) % 2
                    local _Vj = (_Vi == 0) and _jN.Depth or _jN.Height
                    local _Vk = Vector3.new(
                        math.cos(_Vh) * _jN.SquareRadius, _Vj, math.sin(_Vh) * _jN.SquareRadius
                    )
                    local _Vl = _Ve[1] + _Vk
                    _Vf.CFrame = _Vl
                    _Vf.AssemblyLinearVelocity = Vector3.new(
                        0, 0, 0
                    )
                    _C.RenderStepped:Wait()
                    _Vf.CFrame = _Ve[1]
                    _Vf.AssemblyLinearVelocity = _Ve[2]
                end
            end
        )
    )
    local _Vm
    _Vm = hookmetamethod(
        game, "__index",
        newcclosure(
            function(_Vn, _Vo)
                if _jN.Enabled and not checkcaller() then
                    if _Vo == "CFrame" and _kb() and _kb():FindFirstChild("HumanoidRootPart") then
                        if _Vn == _kb().HumanoidRootPart then
                            return _Ve[1] or CFrame.new()
                        elseif _Vn == _kb():FindFirstChild("Head") then
                            return _Ve[1] and _Ve[1] + Vector3.new(
                                0, _kb().HumanoidRootPart.Size / 2 + 0.5,
                                0
                            ) or CFrame.new()
                        end
                    end
                end
                return _Vm(_Vn, _Vo)
            end
        )
    )
end
do
    do
        do
            local _Vp = _jr.SwordController.SetSword
            _jr.SwordController.SetSword = function(_Vq, _Vr)
                if _jP.Enabled and _jP.Targets.SwordAnimation.Enabled and _jP.Targets.SwordAnimation.AnimationName and _jP.Targets.SwordAnimation.AnimationName ~= "" then
                    _Vr = _jP.Targets.SwordAnimation.AnimationName
                end
                return _Vp(_Vq, _Vr)
            end
        end
        do
            local _Vs = _jr.swordInstances.EquipSwordTo
            _jP.System.OriginalEquipSwordTo = _Vs
            _jr.swordInstances.EquipSwordTo = function(_Vt, _Vu, _Vv)
                if _jP.Enabled and _jP.Targets.SwordModel.Enabled and _jP.Targets.SwordModel.ModelName and _jP.Targets.SwordModel.ModelName ~= "" and _Vu == _kb(
                ) then
                    _Vv = _jP.Targets.SwordModel.ModelName
                end
                return _Vs(_Vt, _Vu, _Vv)
            end
        end
    end
    _x:Track(
        _y.Remotes.ParrySuccessAll.OnClientEvent:Connect(
            function(...)
                if not _jP.System.playParryFunc then
                    return
                end
                local _Vw = {...}
                if _jQ.NoRenderEnabled then
                    _Vw[1] = nil
                    _Vw[3] = nil
                    return _jP.System.playParryFunc(unpack(_Vw))
                end
                if tostring(_Vw[4]) ~= _jI.Player.LocalPlayer.Name then
                    _jP.System.lastOtherParryTimestamp = tick()
                elseif _jP.Enabled and _jP.Targets.SwordFX.Enabled and _jP.Targets.SwordFX.FXName and _jP.Targets.SwordFX.FXName ~= "" then
                    if _jP.System.SlashName then
                        _Vw[1] = _jP.System.SlashName
                    end
                    _Vw[3] = _jP.Targets.SwordFX.FXName
                end
                return _jP.System.playParryFunc(unpack(_Vw))
            end
        )
    )
end
do
    _x:Track(
        _jr.Runtime.ChildAdded:Connect(
            function(_Vx)
                if _jQ.HideServerRendering then
                    _J:AddItem(_Vx, 0)
                end
            end
        )
    )
end
do
    _x:Track(
        _y.Remotes.DeathBall.OnClientEvent:Connect(
            function(_Vy, _Vz)
                _jI.Config.ParrySettings.Detections.DeathSlashBall.Flag = _Vz
            end
        )
    )
    _x:Track(
        _y.Remotes.InfinityBall.OnClientEvent:Connect(
            function(_VA, _VB)
                _jI.Config.ParrySettings.Detections.InfinityBall.Flag = _VB
            end
        )
    )
    _x:Track(
        _y.Remotes.TimeHoleHoldBall.OnClientEvent:Connect(
            function(_VC, _VD)
                _jI.Config.ParrySettings.Detections.TimeHole.Flag = _VD
            end
        )
    )
    _x:Track(
        _y.Packages._Index["sleitnick_net@0.1.0"].net["RE/SlashesOfFuryActivate"].OnClientEvent:Connect(
            function(...)
                local _VE = {...}
                local _VF = _VE[1]
                if _VF == _jI.Player.LocalPlayer or _VF == _jI.Player.LocalPlayer.Name or (_VF and _VF.Name == _jI.Player.LocalPlayer.Name) then
                    _jI.Config.ParrySettings.Detections.SlashesOfFury.Flag = true
                    _jI.Config.ParrySettings.Detections.SlashesOfFury.Count = 0
                end
            end
        )
    )
    _x:Track(
        _y.Packages._Index["sleitnick_net@0.1.0"].net["RE/SlashesOfFuryEnd"].OnClientEvent:Connect(
            function()
                _jI.Config.ParrySettings.Detections.SlashesOfFury.Flag = false
                _jI.Config.ParrySettings.Detections.SlashesOfFury.Count = 0
            end
        )
    )
    _x:Track(
        _y.Packages._Index["sleitnick_net@0.1.0"].net["RE/SlashesOfFuryParry"].OnClientEvent:Connect(
            function()
                _jI.Config.ParrySettings.Detections.SlashesOfFury.Count = _jI.Config.ParrySettings.Detections.SlashesOfFury.Count + 1
            end
        )
    )
    _x:Track(
        _y.Packages._Index["sleitnick_net@0.1.0"].net["RE/SlashesOfFuryCatch"].OnClientEvent:Connect(
            function()
                task.spawn(
                    function()
                        while _jI.Config.ParrySettings.Detections.SlashesofFury.Flag and _jI.Config.ParrySettings.Detections.SlashesofFury.Count < _jI.Config.ParrySettings.SlashesofFuryDetectionMaxParryCount do
                            if _jI.Config.ParrySettings.Detections.SlashesofFury.Enabled then
                                _oh()
                                task.wait(_jI.Config.ParrySettings.SlashesofFuryDetectionParryDelay)
                            else
                                break
                            end
                        end
                    end
                )
            end
        )
    )
end
do
    for _VG, _VH in getconnections(_y.Remotes.ParrySuccessAll.OnClientEvent) do
        if _VH.Function and debug.getinfo(_VH.Function).name == "parrySuccessAll" then
            _jP.System.parrySuccessAllConnection = _VH
            _jP.System.playParryFunc = _VH.Function
            print("[ACHAOTIC]:[DEBUG] Found parrySuccessAll connection")
            _VH:Disable()
            break
        end
    end
    for _VI, _VJ in getconnections(_y.Remotes.ParrySuccessClient.Event) do
        if _VJ.Function and debug.getinfo(_VJ.Function).name == "parrySuccessAll" then
            _jP.System.parrySuccessClientConnection = _VJ
            print("[Eryndor]:[DEBUG] Found parrySuccessClient connection")
            _VJ:Disable()
        end
    end
end
_x:Track(
    _y.Remotes.ParrySuccess.OnClientEvent:Connect(
        function()
            if _jI.Config.Animation.SpamAnimationParries < 5 then
                _jI.Config.Animation.SpamAnimationParries += 1
                task.delay(
                    0.05,
                    function()
                        if _jI.Config.Animation.SpamAnimationParries > 0 then
                            _jI.Config.Animation.SpamAnimationParries -= 1
                        end
                    end
                )
            end
            if _jI.Config.ParrySettings.VisualiserParries < 10 then
                _jI.Config.ParrySettings.VisualiserParries += 1
                task.delay(
                    0.25,
                    function()
                        if _jI.Config.ParrySettings.VisualiserParries > 0 then
                            _jI.Config.ParrySettings.VisualiserParries -= 1
                        end
                    end
                )
            end
            _kx = true
            local _VK = _kc()
            if _VK and _jI.Config.ParrySettings.ParryMethod ~= "Legit" then
                for _VL, _VM in pairs(_VK.Animator:GetPlayingAnimationTracks()) do
                    if _VM.Name == "GrabParry" or _VM.Name == "Grab" then
                        if not _jI.Config.Animation.AnimationSpammingMode and not _jX.FEMode then
                            _VM.TimePosition = 0
                        end
                        _ke(_VM)
                    end
                end
            end
            if _jK.HitEffectEnabled then
                for _VN, _VO in pairs(_oi()) do
                    _jK.HitEffectService:Emit(_VO, _VO.Position)
                end
            end
        end
    )
)
local _VP = 0
local _VQ = {}
local _VR = os.clock()
local function _VS(_VT)
    _jI.Config.Animation.AnimationSpammingMode = _jI.Config.Animation.SpamAnimationParries > 1
    if _jK.VisualisersEnabled then
        if _kb() and _kb():FindFirstChild("HumanoidRootPart") then
            local _VU = _kb()
            local _VV = _VU.HumanoidRootPart
            local _VW = _jI.Config.AutoSpamParry.Spamming or _jI.Config.ManualSpamParry.Spamming
            local _VX = _VW and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(
                255, 255, 255
            )
            local _VY = (_VW and 40 + _jI.Config.ParrySettings.VisualiserParries or math.clamp(
                _jI.Global.AutoParryCurrentAccuracy, 10, 220
            ))
            _jK.VisualiserService:SetColor(_VX)
            _jK.VisualiserService:Update(_VU, _VV.Position, _VY)
        end
    end
    if _jI.Config.BallStats.Enabled then
        local _VZ = _oi()
        local _Wa = 0
        for _Wb, _Wc in pairs(_VZ) do
            if _Wc then
                local _Wd = _Wc.AssemblyLinearVelocity.Magnitude
                _Wa = _Wd
                if _Wd > _jR.BallStats.PeakSpeed then
                    _jR.BallStats.PeakSpeed = _Wd
                end
                break
            end
        end
        _jR.BallStats.SpeedValue.Text = tostring(math.floor(_Wa))
        _jR.BallStats.PeakSpeedValue.Text = tostring(math.floor(_jR.BallStats.PeakSpeed))
    end
    if _jI.Config.ClientStats.Enabled then
        local _We = 0
        local _Wf = 0
        local _Wg = 0
        local _Wh = 0
        do
            _VP = os.clock()
            for _Wi = #_VQ, 1, -1 do
                _VQ[_Wi + 1] = _VQ[_Wi] >= _VP - 1 and _VQ[_Wi] or nil
            end
            _VQ[1] = _VP
            _We = (math.floor(
                os.clock() - _VR >= 1 and #_VQ or #_VQ / (os.clock() - _VR)
            ))
        end
        _Wf = _A.Network.ServerStatsItem["Data Ping"]:GetValue()
        _Wh = _A:GetTotalMemoryUsageMb()
        _Wg = math.clamp(_Wh / 50, 1, 100)
        _jR.StatsUI.States.FPS.Text = tostring(math.floor(_We))
        _jR.StatsUI.States.PING.Text = string.format("%sms", tostring(math.floor(_Wf)))
        _jR.StatsUI.States.CPU.Text = tostring(math.floor(_Wg)) .. "%"
        _jR.StatsUI.States.MEMORY.Text = string.format("%smb", tostring(math.floor(_Wh)))
    end
end
local _Wj = function()
    do
        _jS.Spamming.RepeatedAmount += 1
        if tick() - _jS.Spamming.LastRepeat > 1 then
            _jS.Spamming.LastRepeat = tick()
            _jS.Spamming.Speed = _jS.Spamming.RepeatedAmount
            _jR.SpamLoopRPSLabel:SetValue(string.format("Loop RPS: %d", _jS.Spamming.Speed))
            _jS.Spamming.RepeatedAmount = 0
        end
    end
    if _jI.Config.AutoSpamParry.Spamming or _jI.Config.ManualSpamParry.Spamming then
        _oh()
        if (_jI.Config.AutoSpamParry.AnimationFix and _jI.Config.AutoSpamParry.Spamming) or (_jI.Config.ManualSpamParry.AnimationFix and _jI.Config.ManualSpamParry.Spamming) and _jI.Config.ParrySettings.ParryMethod ~= "Legit" then
            _kM()
        end
    end
end
local function _Wk(_Wl)
    _pw()
    _VS(_Wl)
end
do
    local _Wm = 0
    _x:Track(
        _C.RenderStepped:Connect(
            function(_Wn)
                local _Wo = _jI.Config.ParrySettings.SpammingRPS
                _Wm += _Wn
                _jR.SpamAccumulatorLabel:SetValue(string.format("Accumulator: %.3f", _Wm))
                local _Wp = math.floor(_Wm * _Wo)
                if _Wp > 0 then
                    _Wm -= (_Wp / _Wo)
                    for _Wq = 1, _Wp do
                        _Wj()
                    end
                end
            end
        )
    )
    _jZ = function()
        _Wm = 0
    end
end
_jT:Visible(_jI.Config.ManualSpamParry.UI)
_jU:Visible(_jI.Config.TriggerBot.UI)
_jO:Visible(_jN.UI)
_x:Track(_C.Heartbeat:Connect(_Wk))
_jY = function()
    _jX.Cache = {}
    _jq.new("Eryndor ", "Cleared internal caches.", 5)
end
_ka = function()
    _x:Unload()
    local _Wr = _jI.Config
    _Wr.AutoParry.Enabled = false
    _Wr.ManualSpamParry.Spamming = false
    _Wr.TriggerBot.Enabled = false
    _Wr.AutoSpamParry.Enabled = false
    _jN.Enabled = false
    _jK.VisualiserService:ClearAll()
    _jP.Enabled = false
    _jP.System.parrySuccessAllConnection:Enable()
    _jP.System.parrySuccessClientConnection:Enable()
    _jR.StatsUI.ScreenGui:Destroy()
    _jR.BallStats.ScreenGui:Destroy()
    _jR.SpamUI.ScreenGui:Destroy()
    _jR.TriggerBotUI.ScreenGui:Destroy()
    _jR.ImmortalityUI.ScreenGui:Destroy()
    _x:Unload()
end
_x:Track(
    _jI.Player.LocalPlayer.CharacterAdded:Connect(
        function()
            _jK.VisualiserService:ClearAll()
            task.delay(
                1.5,
                function()
                    if _jP.Targets.SwordModel.Enabled and _jP.Targets.SwordModel.ModelName and _jP.Targets.SwordModel.ModelName ~= "" then
                        _jP.System.functions.setSword()
                    end
                end
            )
        end
    )
)
_jq.new("Eryndor", "Loaded.", 10)
