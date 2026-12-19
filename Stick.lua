```lua
local Library = loadstring(game:HttpGet("https://raw.github.com/mrizz9/UI/main"))()
local Window = Library:CreateWindow("Football Universe - Delta Premium")

local Flags = {
    AutoStick = false,
    AutoCatch = false,
    AutoQB = false,
    Tracking = false
}

local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Root = Character:WaitForChild("HumanoidRootPart")

local function GetClosestTarget()
    local closest = nil
    local dist = math.huge
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= Player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            local d = (Root.Position - v.Character.HumanoidRootPart.Position).Magnitude
            if d < dist then
                dist = d
                closest = v
            end
        end
    end
    return closest
end

local function BypassCheck()
    local mt = getrawmetatable(game)
    setmetatable(mt, {
        __metatable = "S",
        __metamethod = function(k, v)
            if k == "__index" and v == "WalkSpeed" then
                return nil
            end
            return mt[k]
        end
    })
end

BypassCheck()

local Tab = Window:CreateTab("Main Controls")

Tab:CreateToggle("Sticky Head", function(state)
    Flags.AutoStick = state
    spawn(function()
        while Flags.AutoStick do
            local target = GetClosestTarget()
            if target and target.Character then
                local head = target.Character:FindFirstChild("Head")
                if head then
                    -- Logic for snapping/sticking to head
                    fireweapon() -- Placeholder for specific game action
                    -- Custom Football Universe Logic here
                end
            end
            task.wait()
        end
    end)
end)

Tab:CreateToggle("Auto Catch", function(state)
    Flags.AutoCatch = state
    spawn(function()
        while Flags.AutoCatch do
            local ball = game.Workspace:FindFirstChild("Ball") or game.Workspace:FindFirstChild("Football")
            if ball and (Root.Position - ball.Position).Magnitude < 15 then
                -- Simulation of catching keypress
                game:GetService("VirtualUser"):VirtualInputManager()
            end
            task.wait()
        end
    end)
end)

Tab:CreateToggle("Auto QB (Track/Throw)", function(state)
    Flags.AutoQB = state
    spawn(function()
        while Flags.AutoQB do
            local target = GetClosestTarget()
            if target and target.Character then
                -- Tracking Logic
                Root.CFrame = CFrame.new(Root.Position, target.Character.HumanoidRootPart.Position)
                -- Trigger Throw (Game specific remote)
                game:GetService("ReplicatedStorage").ThrowBall:FireServer(target.Character.HumanoidRootPart.Position)
            end
            task.wait()
        end
    end)
end)
```
