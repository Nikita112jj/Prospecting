local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local autoSell = false
local autoShake = false
local autoCollect = false
local autoPan = false

local pansList = {
    "Aurora Pan",
    "Diamond Pan",
    "Dragonflame Pan",
    "Fossilized Pan",
    "Golden Pan",
    "Magnetic Pan",
    "Metal Pan",
    "Meteoric Pan",
    "Plastic Pan",
    "Rusty Pan",
    "Silver Pan",
    "Worldshaker"
}

local Window = Rayfield:CreateWindow({
    Name = "Prospecting Script",
    LoadingTitle = "Prospecting Hub",
    LoadingSubtitle = "By Neked",
    ConfigurationSaving = { Enabled = false }
})

local MainTab = Window:CreateTab("Main", 4483362458)

MainTab:CreateToggle({
    Name = "Auto Sell All",
    CurrentValue = false,
    Flag = "AutoSellToggle",
    Callback = function(Value)
        autoSell = Value
        task.spawn(function()
            while autoSell do
                pcall(function()
                    local remote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Shop"):WaitForChild("SellAll")
                    remote:InvokeServer()
                end)
                task.wait(3)
            end
        end)
    end
})

MainTab:CreateToggle({
    Name = "Auto Shake",
    CurrentValue = false,
    Flag = "AutoShakeToggle",
    Callback = function(Value)
        autoShake = Value
        task.spawn(function()
            while autoShake do
                pcall(function()
                    local char = LocalPlayer.Character
                    if char then
                        for _, panName in ipairs(pansList) do
                            local pan = char:FindFirstChild(panName)
                            if pan then
                                local scriptsFolder = pan:FindFirstChild("Scripts")
                                if scriptsFolder then
                                    local shakeRemote = scriptsFolder:FindFirstChild("Shake")
                                    if shakeRemote then
                                        shakeRemote:FireServer()
                                    end
                                end
                            end
                        end
                    end
                end)
                task.wait(0.01)
            end
        end)
    end
})

MainTab:CreateToggle({
    Name = "Auto Collect",
    CurrentValue = false,
    Flag = "AutoCollectToggle",
    Callback = function(Value)
        autoCollect = Value
        task.spawn(function()
            while autoCollect do
                pcall(function()
                    local char = LocalPlayer.Character
                    if char then
                        for _, panName in ipairs(pansList) do
                            local pan = char:FindFirstChild(panName)
                            if pan then
                                local scriptsFolder = pan:FindFirstChild("Scripts")
                                if scriptsFolder then
                                    local collectRemote = scriptsFolder:FindFirstChild("Collect")
                                    if collectRemote then
                                        collectRemote:InvokeServer(1)
                                    end
                                end
                            end
                        end
                    end
                end)
                task.wait(0.1)
            end
        end)
    end
})

MainTab:CreateToggle({
    Name = "Auto Pan",
    CurrentValue = false,
    Flag = "AutoPanToggle",
    Callback = function(Value)
        autoPan = Value
        task.spawn(function()
            while autoPan do
                pcall(function()
                    local char = LocalPlayer.Character
                    if char and char:FindFirstChild("Plastic Pan") then
                        local panScript = char["Plastic Pan"]:FindFirstChild("Scripts")
                        if panScript and panScript:FindFirstChild("Pan") then
                            panScript.Pan:InvokeServer()
                        end
                    end
                end)
                task.wait(1)
            end
        end)
    end
})

MainTab:CreateButton({
    Name = "TP To Shop",
    Callback = function()
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.CFrame = CFrame.new(8.82, 25.00, -0.18)
        else
            warn("HumanoidRootPart не найден")
        end
    end
})
