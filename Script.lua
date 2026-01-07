local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local animationMap = {
    [10468665991] = "rbxassetid://15259161390", -- Move 1
    [10466974800] = "rbxassetid://15259161390", -- Move 2
    [10471336737] = "rbxassetid://15259161390", -- Move 3
    [12510170988] = "rbxassetid://15259161390", -- Move 4
    [15955393872] = "rbxassetid://133818134745501", -- Wall combo
    [12447707844] = "rbxassetid://17109009771", -- Ult
    [10479335397] = "rbxassetid://18716893399", -- Dash
    [10503381238] = "rbxassetid://10503381238", -- Uppercut
    [10470104242] = "rbxassetid://12447247483", -- Downslam
}

local function stopAll()
    for _, track in pairs(humanoid:GetPlayingAnimationTracks()) do
        track:Stop()
    end
end

humanoid.AnimationPlayed:Connect(function(track)
    local id = tonumber(track.Animation.AnimationId:match("%d+"))
    local replacement = animationMap[id]
    
    if replacement then
        stopAll()
        track:Stop()

        local anim = Instance.new("Animation")
        anim.AnimationId = replacement
        humanoid:LoadAnimation(anim):Play()
    end
end)
