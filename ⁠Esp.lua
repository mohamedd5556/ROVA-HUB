local LP, CG, RS = game:GetService("Players").LocalPlayer, game:GetService("CoreGui"), game:GetService("RunService")
if CG:FindFirstChild("RovaGlow") then CG.RovaGlow:Destroy() end

local b = Instance.new("BillboardGui", CG) b.Name = "RovaGlow" b.Size = UDim2.new(0, 160, 0, 42) b.AlwaysOnTop = true b.ExtentsOffset = Vector3.new(0, 4, 0)
local f = Instance.new("Frame", b) f.Size = UDim2.new(1, 0, 1, 0) f.BackgroundColor3 = Color3.fromRGB(15, 15, 15) f.BackgroundTransparency = 0.2
Instance.new("UICorner", f).CornerRadius = UDim.new(0, 8)
local s = Instance.new("UIStroke", f) s.Thickness = 2.5
local t = Instance.new("TextLabel", f) t.Size = UDim2.new(1, 0, 1, 0) t.BackgroundTransparency = 1 t.TextSize = 15 t.Font = Enum.Font.GothamBold

local tar = nil
task.spawn(function()
    while true do
        local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        local closest, minDist = nil, 120
        if r then
            for _, v in pairs(workspace:GetDescendants()) do
                if (v:IsA("TextLabel") or v:IsA("TextButton")) and (v.Text:lower():find("allow") or v.Text:lower():find("disallow")) then
                    local p = v:FindFirstAncestorOfClass("BasePart")
                    if p then
                        local dist = (p.Position - r.Position).Magnitude
                        if dist < minDist then closest = v minDist = dist end
                    end
                end
            end
        end
        tar = closest
        task.wait(0.5)
    end
end)

RS.RenderStepped:Connect(function()
    local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if tar and tar.Parent then
        b.Adornee = tar:FindFirstAncestorOfClass("BasePart")
        local txt = tar.Text:lower()
        if txt:find("disallow") then
            t.Text = "ROVA: DISALLOWED" t.TextColor3 = Color3.fromRGB(255, 55, 55) s.Color = Color3.fromRGB(255, 55, 55)
        else
            t.Text = "ROVA: ALLOW" t.TextColor3 = Color3.fromRGB(55, 255, 55) s.Color = Color3.fromRGB(55, 255, 55)
        end
    elseif r then
        b.Adornee = r
        t.Text = "ROVA HUB" t.TextColor3 = Color3.fromRGB(255, 255, 255) s.Color = Color3.fromRGB(255, 255, 255)
    end
end)
