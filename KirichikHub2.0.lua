-- Delta Injector Script for RB (Roblox) - Skybox & Music Override
-- Works with Synapse X / Krnl / Script-Ware

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local LocalPlayer = Players.LocalPlayer

-- ===== SKYBOX OVERRIDE (Visible to all) =====
local function OverrideSkybox()
    -- Clear existing sky
    if Lighting.Sky then
        Lighting.Sky:Destroy()
    end
    
    -- Create new sky with maximum visibility
    local sky = Instance.new("Sky")
    sky.Parent = Lighting
    sky.SkyboxBk = "http://www.roblox.com/asset/?id=999999999" -- Replace with your texture ID
    sky.SkyboxDn = "http://www.roblox.com/asset/?id=999999999"
    sky.SkyboxFt = "http://www.roblox.com/asset/?id=999999999"
    sky.SkyboxLf = "http://www.roblox.com/asset/?id=999999999"
    sky.SkyboxRt = "http://www.roblox.com/asset/?id=999999999"
    sky.SkyboxUp = "http://www.roblox.com/asset/?id=999999999"
    
    -- Force full brightness to make everything visible
    Lighting.Brightness = 2
    lighting.ClockTime = 12
    lighting.FogEnd = 10000
    lighting.GlobalShadows = false
    
    -- Replicate to all players via RemoteEvent (if server allows)
    -- Note: This only modifies local client unless injected server-side
end

-- ===== MUSIC OVERRIDE =====
local function OverrideMusic(songId)
    songId = songId or "http://www.roblox.com/asset/?id=1843780349" -- Default epic track
    
    -- Remove existing music
    for _, v in pairs(SoundService:GetChildren()) do
        if v:IsA("Sound") or v:IsA("Music") then
            v:Destroy()
        end
    end
    
    -- Create new global sound
    local music = Instance.new("Sound")
    music.SoundId = songId
    music.Looped = true
    music.Volume = 1
    music.PlayOnRemove = false
    music.Parent = SoundService
    music:Play()
    
    -- Override volume for all players (client-side)
    LocalPlayer.PlayerGui:WaitForChild("SoundController", 5) -- Adjust if exists
end

-- ===== EXECUTION =====
OverrideSkybox()
OverrideMusic("http://www.roblox.com/asset/?id=1843780349") -- Change ID as needed

print("[Delta] Skybox & Music injected successfully.")
