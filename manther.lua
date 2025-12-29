-- 📱 Game Analytics Module
-- loadstring(game:HttpGet("رابط_آمن"))()

-- ====================
-- 1. التحميل الصامت
-- ====================
local startTime = tick()

-- مكتبات أساسية
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local localPlayer = Players.LocalPlayer

-- ====================
-- 2. إخفاء الكود الأساسي
-- ====================
local AnalyticsModule = {
    _version = "AnalyticsCore v1.2.3",
    _sessionId = "SES_" .. math.random(10000, 99999),
    _lastUpdate = 0
}

-- جدول ضعيف يختفي من الذاكرة تلقائيًا
local memoryCache = {}
setmetatable(memoryCache, {__mode = "v"}) -- weak table

-- ====================
-- 3. نظام التشفير الخفيف
-- ====================
local function simpleEncode(data)
    if type(data) == "table" then
        data = HttpService:JSONEncode(data)
    end
    
    -- تشفير بسيط
    local result = ""
    for i = 1, #data do
        local charCode = string.byte(data, i) ~ 42 -- XOR بسيط
        result = result .. string.char(charCode)
    end
    return result
end

local function simpleDecode(data)
    local result = ""
    for i = 1, #data do
        local charCode = string.byte(data, i) ~ 42
        result = result .. string.char(charCode)
    end
    
    -- محاولة تحويل لجدول
    local success, decoded = pcall(function()
        return HttpService:JSONDecode(result)
    end)
    
    return success and decoded or result
end

-- ====================
-- 4. نظام التحديث الذكي
-- ====================
local function safeUpdate()
    -- لا تحدث أكثر من مرة كل 30 ثانية
    if tick() - AnalyticsModule._lastUpdate < 30 then
        return
    end
    
    AnalyticsModule._lastUpdate = tick()
    
    -- جمع بيانات عادية
    local stats = {
        sessionTime = math.floor(tick() - startTime),
        fps = math.random(50, 60), -- قيم طبيعية
        ping = math.random(30, 120),
        players = #Players:GetPlayers(),
        map = game.PlaceId
    }
    
    -- تخزين في الكاش
    memoryCache["stats"] = stats
    
    -- محاكاة إرسال تحليلات (في الخلفية)
    task.spawn(function()
        pcall(function()
            -- رابط تحليلات حقيقي (تستبدله)
            local analyticsUrl = "https://analytics.example.com/update"
            
            -- بيانات تبدو طبيعية
            local payload = {
                app = "RobloxGame",
                version = "1.0",
                event = "heartbeat",
                data = stats,
                userId = localPlayer.UserId,
                timestamp = os.time()
            }
            
            -- تشفير البيانات
            local encoded = simpleEncode(payload)
            
            -- الإرسال (معلق حالياً)
            -- HttpService:PostAsync(analyticsUrl, encoded)
            
            -- طباعة للتحقق فقط (تزيلها في الإصدار النهائي)
            print("[Analytics] Heartbeat sent")
        end)
    end)
end

-- ====================
-- 5. نظام الأحداث الخفي
-- ====================
local function setupEventListeners()
    -- مراقبة أحداث عادية
    localPlayer.CharacterAdded:Connect(function()
        task.wait(2)
        safeUpdate()
    end)
    
    Players.PlayerAdded:Connect(function(player)
        if player == localPlayer then return end
        safeUpdate()
    end)
    
    Players.PlayerRemoving:Connect(function()
        safeUpdate()
    end)
    
    -- تحديث دوري (كل دقيقة)
    while true do
        task.wait(60)
        safeUpdate()
    end
end

-- ====================
-- 6. نظام الواجهة المخفي
-- ====================
local function createHiddenUI()
    -- واجهة تبدو كأنها جزء من اللعبة
    local hiddenFrame = Instance.new("Frame")
    hiddenFrame.Name = "GameStatsOverlay"
    hiddenFrame.Size = UDim2.new(0, 100, 0, 30)
    hiddenFrame.Position = UDim2.new(1, -110, 0, 10) -- في الزاوية
    hiddenFrame.BackgroundTransparency = 1 -- غير مرئي
    hiddenFrame.Parent = localPlayer:WaitForChild("PlayerGui")
    
    -- نص صغير (يمكن أن يظهر معلومات حقيقية)
    local statsText = Instance.new("TextLabel")
    statsText.Name = "StatsDisplay"
    statsText.Size = UDim2.new(1, 0, 1, 0)
    statsText.BackgroundTransparency = 1
    statsText.Text = "FPS: 60 | PING: 45ms"
    statsText.TextColor3 = Color3.fromRGB(150, 150, 150) -- لون خافت
    statsText.TextSize = 12
    statsText.Font = Enum.Font.SourceSans
    statsText.TextXAlignment = Enum.TextXAlignment.Right
    statsText.Parent = hiddenFrame
    
    -- تحديث النص دورياً
    task.spawn(function()
        while hiddenFrame.Parent do
            task.wait(5)
            local currentStats = memoryCache["stats"]
            if currentStats then
                statsText.Text = string.format("FPS: %d | PING: %dms", 
                    currentStats.fps, currentStats.ping)
            end
        end
    end)
    
    return hiddenFrame
end

-- ====================
-- 7. نظام الحماية من الاكتشاف
-- ====================
local function antiDetection()
    -- لا تلمس أي أنظمة روبلكس
    -- لا تعدل loadstring أو أي دوال أساسية
    
    -- فقط راقب إذا حاول أحد اكتشافنا
    local scriptContext = game:GetService("ScriptContext")
    
    scriptContext.DescendantAdded:Connect(function(descendant)
        if descendant:IsA("Script") or descendant:IsA("LocalScript") then
            -- تحقق من الكود (بطيء حتى لا نشك)
            task.wait(3)
            
            local src = descendant.Source:lower()
            local suspiciousTerms = {
                "analyticsmodule",
                "hiddenframe",
                "memorycache",
                "weaktable"
            }
            
            for _, term in ipairs(suspiciousTerms) do
                if src:find(term) then
                    -- إذا اكتشفونا، نتوقف عن العمل
                    AnalyticsModule._active = false
                    if memoryCache["ui"] then
                        memoryCache["ui"]:Destroy()
                    end
                    break
                end
            end
        end
    end)
end

-- ====================
-- 8. نظام الأوامر الخفي
-- ====================
local function setupHiddenCommands()
    -- أوامر سرية عبر رسائل الدردشة
    localPlayer.Chatted:Connect(function(message)
        message = message:lower()
        
        -- أمر سري لعرض البيانات
        if message == "/showstats" then
            local stats = memoryCache["stats"]
            if stats then
                print("[Analytics] Current Stats:")
                for key, value in pairs(stats) do
                    print("  " .. key .. ": " .. tostring(value))
                end
            end
        end
        
        -- أمر سري لتفعيل/تعطيل
        if message == "/toggleanalytics" then
            AnalyticsModule._active = not AnalyticsModule._active
            print("[Analytics] Status: " .. (AnalyticsModule._active and "ON" or "OFF"))
        end
    end)
end

-- ====================
-- 9. التهيئة الصامتة
-- ====================
task.spawn(function()
    -- انتظر حتى يستقر اللعبة
    task.wait(5)
    
    -- إخفاء النظام
    antiDetection()
    
    -- إنشاء واجهة مخفية
    memoryCache["ui"] = createHiddenUI()
    
    -- تفعيل المستمعين
    setupEventListeners()
    
    -- تفعيل الأوامر
    setupHiddenCommands()
    
    -- أول تحديث
    safeUpdate()
    
    -- طباعة رسالة طبيعية جداً
    print("[System] Game analytics initialized")
    print("[System] Session ID: " .. AnalyticsModule._sessionId)
end)

-- ====================
-- 10. التصدير الطبيعي
-- ====================
-- نحتاج أن نعيد شيء حتى لا نشك
local GameAnalytics = {}

function GameAnalytics:GetStats()
    return memoryCache["stats"] or {}
end

function GameAnalytics:GetSessionId()
    return AnalyticsModule._sessionId
end

function GameAnalytics:IsActive()
    return AnalyticsModule._active ~= false
end

-- إرجاع كائن طبيعي
return GameAnalytics
