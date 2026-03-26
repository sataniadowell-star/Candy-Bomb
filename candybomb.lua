-- Candy Bomb Table ESP Loader Script
-- Escape Tsunami Brainrot (Trading Plaza)

local keywords = {
    "bomb",
    "candybomb",
    "danger",
    "explode"
}

local function addESP(obj)
    if obj:FindFirstChild("CandyBombESP") then return end
    
    local highlight = Instance.new("Highlight")
    highlight.Name = "CandyBombESP"
    highlight.FillColor = Color3.fromRGB(255, 0, 0)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.FillTransparency = 0.25
    highlight.Parent = obj
    
    print("Candy Bomb detected:", obj:GetFullName())
end

local function checkObject(obj)
    local name = string.lower(obj.Name)
    
    for _, word in pairs(keywords) do
        if string.find(name, word) then
            addESP(obj)
        end
    end
end

for _, v in pairs(workspace:GetDescendants()) do
    if v:IsA("Model") or v:IsA("Part") then
        checkObject(v)
    end
end

workspace.DescendantAdded:Connect(function(v)
    if v:IsA("Model") or v:IsA("Part") then
        checkObject(v)
    end
end)

print("Candy Bomb ESP Loaded Successfully!")
