local p,s,r=game:GetService("Players"),game:GetService("PlayerGui"),game:GetService("RunService")
local lp=p.LocalPlayer
local function f()
 local l=lp:FindFirstChild("leaderstats")or Instance.new("Folder",lp)
 l.Name="leaderstats"
 if not l:FindFirstChild("DirtyClothes")then local v=Instance.new("IntValue",l)v.Name="DirtyClothes"v.Value=0 end
 if not l:FindFirstChild("Coins")then local v=Instance.new("IntValue",l)v.Name="Coins"v.Value=0 end
 return l
end
local st=f()
local g=Instance.new("ScreenGui",lp:WaitForChild("PlayerGui"))
g.Name="LSGUI"
local m=Instance.new("Frame",g)
m.Size=UDim2.new(0,400,0,200)
m.Position=UDim2.new(0.5,-200,0.5,-100)
m.BackgroundColor3=Color3.fromRGB(30,30,30)
local t=Instance.new("TextLabel",m)
t.Size=UDim2.new(1,0,0,30)
t.Position=UDim2.new(0,0,0,0)
t.Text="Laundry Simulator Stats"
t.TextColor3=Color3.fromRGB(255,215,0)
t.BackgroundTransparency=1
local c=Instance.new("TextLabel",m)
c.Size=UDim2.new(1,0,0,30)
c.Position=UDim2.new(0,0,0,50)
c.BackgroundTransparency=1
c.TextColor3=Color3.fromRGB(235,235,235)
local d=Instance.new("TextLabel",m)
d.Size=UDim2.new(1,0,0,30)
d.Position=UDim2.new(0,0,0,90)
d.BackgroundTransparency=1
d.TextColor3=Color3.fromRGB(235,235,235)
r.Heartbeat:Connect(function()
 pcall(function()
  c.Text="Coins: "..st.Coins.Value
  d.Text="DirtyClothes: "..st.DirtyClothes.Value
 end)
end)
