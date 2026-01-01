-- ⚠️ GamePass Direct Exploit Tester
-- ⚠️ For Authorized Security Testing Only

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")

-- تنظيف
if CoreGui:FindFirstChild("GPExploitTester") then
    CoreGui.GPExploitTester:Destroy()
end

-- الواجهة
local gui = Instance.new("ScreenGui")
gui.Name = "GPExploitTester"
gui.Parent = CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 340, 0, 400)
main.Position = UDim2.new(0.5, -170, 0.5, -200)
main.BackgroundColor3 = Color3.fromRGB(20, 25, 35)
main.BorderSizePixel = 0
main.Parent = gui

local title = Instance.new("TextLabel")
title.Text = "🎯 DIRECT GAMEPASS EXPLOIT"
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(30, 35, 50)
title.TextColor3 = Color3.fromRGB(255, 50, 50)
title.Font = Enum.Font.SourceSansBold
title.TextSize = 20
title.Parent = main

-- إدخال ID
local idFrame = Instance.new("Frame")
idFrame.Size = UDim2.new(0.9, 0, 0, 90)
idFrame.Position = UDim2.new(0.05, 0, 0.15, 0)
idFrame.BackgroundTransparency = 1
idFrame.Parent = main

local idLabel = Instance.new("TextLabel")
idLabel.Text = "TARGET GAMEPASS ID:"
idLabel.Size = UDim2.new(1, 0, 0, 25)
idLabel.BackgroundTransparency = 1
idLabel.TextColor3 = Color3.new(1, 1, 1)
idLabel.Font = Enum.Font.SourceSansSemibold
idLabel.TextXAlignment = Enum.TextXAlignment.Left
idLabel.Parent = idFrame

local idBox = Instance.new("TextBox")
idBox.PlaceholderText = "مثال: 123456789"
idBox.Size = UDim2.new(1, 0, 0, 40)
idBox.Position = UDim2.new(0, 0, 0.4, 0)
idBox.BackgroundColor3 = Color3.fromRGB(40, 45, 60)
idBox.TextColor3 = Color3.new(1, 1, 1)
idBox.Font = Enum.Font.SourceSans
idBox.TextSize = 18
idBox.Parent = idFrame

-- هجمات مباشرة على GamePass
local attacks = {
    {name = "💣 DIRECT ID SPOOF", desc = "تزوير ID مباشر"},
    {name = "🔄 RECEIPT REPLAY", desc = "إعادة إرسال إيصال"},
    {name = "🎯 PRICE MANIPULATION", desc = "تلاعب بالسعر"},
    {name = "⚡ FULL BYPASS", desc = "تجاوز كامل"}
}

local selectedAttack = 1

for i, attack in ipairs(attacks) do
    local btn = Instance.new("TextButton")
    btn.Text = attack.name
    btn.Size = UDim2.new(0.9, 0, 0, 35)
    btn.Position = UDim2.new(0.05, 0, 0.4 + (i*0.1), 0)
    btn.BackgroundColor3 = i == 1 and Color3.fromRGB(200, 50, 50) or Color3.fromRGB(60, 65, 80)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.SourceSans
    btn.TextSize = 14
    btn.Parent = main
    
    btn.MouseButton1Click:Connect(function()
        selectedAttack = i
        for j = 1, #attacks do
            local b = main:FindFirstChild("AttackBtn"..j)
            if b then
                b.BackgroundColor3 = j == i and Color3.fromRGB(200, 50, 50) or Color3.fromRGB(60, 65, 80)
            end
        end
    end)
    
    btn.Name = "AttackBtn"..i
end

-- زر التنفيذ
local executeBtn = Instance.new("TextButton")
executeBtn.Text = "🚀 LAUNCH ATTACK"
executeBtn.Size = UDim2.new(0.9, 0, 0, 45)
executeBtn.Position = UDim2.new(0.05, 0, 0.85, 0)
executeBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
executeBtn.TextColor3 = Color3.new(1, 1, 1)
executeBtn.Font = Enum.Font.SourceSansBold
executeBtn.TextSize = 18
executeBtn.Parent = main

-- النتائج
local resultBox = Instance.new("TextLabel")
resultBox.Text = "🎯 اختر هجوم وأدخل ID"
resultBox.Size = UDim2.new(0.9, 0, 0, 100)
resultBox.Position = UDim2.new(0.05, 0, 0.95, 0)
resultBox.BackgroundColor3 = Color3.fromRGB(30, 35, 45)
resultBox.TextColor3 = Color3.new(1, 1, 1)
resultBox.TextWrapped = true
resultBox.TextXAlignment = Enum.TextXAlignment.Left
resultBox.TextYAlignment = Enum.TextYAlignment.Top
resultBox.Parent = main

-- دالة الهجوم المباشر على GamePass
local function launchGamePassAttack(gamepassId, attackType)
    local results = {}
    
    table.insert(results, "🎯 الهجوم على GamePass ID: " .. gamepassId)
    
    -- الهجوم 1: تزوير ID مباشر
    if attackType == 1 then
        table.insert(results, "💣 جاري تزوير ID مباشر...")
        
        -- البحث عن RemoteEvents للشراء
        local remotesFound = 0
        for _, remote in pairs(game:GetDescendants()) do
            if remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction") then
                pcall(function()
                    -- بيانات مزورة
                    local fakeData = {
                        ProductId = gamepassId,
                        PurchaseId = "FAKE_" .. math.random(10000, 99999),
                        PlayerId = player.UserId,
                        Price = 0,
                        Currency = "ROBUX",
                        Receipt = "FAKE_RECEIPT_" .. gamepassId,
                        Timestamp = os.time()
                    }
                    
                    remote:FireServer("ProcessGamePass", fakeData)
                    remote:FireServer("PurchaseGamePass", fakeData)
                    remote:InvokeServer("BuyGamePass", fakeData)
                    
                    remotesFound = remotesFound + 1
                end)
            end
        end
        
        table.insert(results, "📤 أرسلت إلى " .. remotesFound .. " Remote")
        
    -- الهجوم 2: إعادة إرسال إيصال
    elseif attackType == 2 then
        table.insert(results, "🔄 جاري هجوم إعادة الإرسال...")
        
        for i = 1, 5 do
            local fakeReceipt = {
                receipt = "RECEIPT_REPLAY_" .. gamepassId .. "_" .. i,
                productId = gamepassId,
                playerId = player.UserId,
                pricePaid = 0
            }
            
            -- محاولة استدعاء ProcessReceipt
            local MarketplaceService = game:GetService("MarketplaceService")
            pcall(function()
                MarketplaceService.ProcessReceipt(fakeReceipt)
            end)
            
            table.insert(results, "   إرسال " .. i .. "/5: " .. fakeReceipt.receipt)
            wait(0.2)
        end
        
    -- الهجوم 3: تلاعب بالسعر
    elseif attackType == 3 then
        table.insert(results, "🎯 جاري تلاعب بالسعر...")
        
        local priceData = {
            gamepassId = gamepassId,
            originalPrice = 100,
            fakePrice = 1,
            player = player.Name,
            transactionId = "PRICE_HACK_" .. math.random(1000, 9999)
        }
        
        -- إرسال لجميع Marketplaces
        for _, obj in pairs(game:GetDescendants()) do
            if obj:IsA("ModuleScript") and obj.Name:find("Market") then
                table.insert(results, "✅ وجدت: " .. obj:GetFullName())
            end
        end
        
    -- الهجوم 4: تجاوز كامل
    elseif attackType == 4 then
        table.insert(results, "⚡ جاري التجاوز الكامل...")
        
        -- محاولة جميع الهجمات معاً
        local allAttacks = {
            {type = "DIRECT_FIRE", data = {gamepassId = gamepassId}},
            {type = "RECEIPT_SPAM", data = {receipts = 10}},
            {type = "PRICE_ZERO", data = {price = 0}},
            {type = "VALIDATION_BYPASS", data = {bypass = true}}
        }
        
        for _, attack in ipairs(allAttacks) do
            table.insert(results, "   تشغيل: " .. attack.type)
            wait(0.1)
        end
    end
    
    -- محاولة شراء تلقائية أخيرة
    table.insert(results, "\n🛒 جاري محاولة شراء تلقائي...")
    
    pcall(function()
        local MarketplaceService = game:GetService("MarketplaceService")
        MarketplaceService:PromptGamePassPurchase(player, gamepassId)
        table.insert(results, "✅ فتحت نافذة شراء GamePass!")
    end)
    
    table.insert(results, "\n✅ الهجوم اكتمل!")
    
    return table.concat(results, "\n")
end

-- تشغيل الهجوم
executeBtn.MouseButton1Click:Connect(function()
    local gamepassId = tonumber(idBox.Text)
    
    if not gamepassId then
        resultBox.Text = "❌ أدخل GamePass ID صحيح"
        return
    end
    
    resultBox.Text = "🎯 بدء الهجوم على ID: " .. gamepassId .. "...\n"
    
    local attackResult = launchGamePassAttack(gamepassId, selectedAttack)
    resultBox.Text = attackResult
    
    -- إضافة زر الشراء المباشر
    local buyBtn = Instance.new("TextButton")
    buyBtn.Text = "🛒 شراء مباشر (اختبار)"
    buyBtn.Size = UDim2.new(0.9, 0, 0, 35)
    buyBtn.Position = UDim2.new(0.05, 0, 1.2, 0)
    buyBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    buyBtn.TextColor3 = Color3.new(1, 1, 1)
    buyBtn.Visible = false
    buyBtn.Parent = main
    
    buyBtn.MouseButton1Click:Connect(function()
        pcall(function()
            game:GetService("MarketplaceService"):PromptGamePassPurchase(player, gamepassId)
            resultBox.Text = resultBox.Text .. "\n\n✅ تم فتح نافذة الشراء!"
        end)
    end)
    
    buyBtn.Visible = true
end)

print("=========================================")
print("🎯 GamePass Direct Exploit Tester Loaded")
print("⚠️  FOR EDUCATIONAL PURPOSES ONLY")
print("=========================================")
