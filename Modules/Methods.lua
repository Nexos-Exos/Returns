local Module = {
    ["genv"]                          = getgenv() or {},
    ["G"]                             = _G or {},

    ["game"]                          = game,
    ["gameId"]                        = game.gameId,
    ["placeId"]                       = game.PlaceId,

    ["Shutdown"]                      = function()
      return game:Shutdown()
    end,

    ["IsLoaded"]                      = function()
      return game:IsLoaded()
    end,

    ["HttpGet"]                       = function(Url)
      return game:HttpGet(Url)
    end,      

    ["JSONEncode"]                    = function(Something)
      return game:GetService("HttpService"):JSONEncode(Something)
    end,

    ["JSONDecode"]                    = function(Something)
      return game:GetService("HttpService"):JSONDecode(Something)
    end,

    ["next"]                          = next,
    ["table"]                         = {},
    ["bool"]                          = true or false,

    ["tostr"]                         = tostring,
    ["tonum"]                         = tonumber,

    ["math"]                          = math,
    ["inf"]                           = math.huge,
    ["sin"]                           = math.sin,
    ["floor"]                         = math.floor,
    ["random"]                        = math.random,

    ["task"]                          = task,
    ["twait"]                         = task.wait,
    ["tspawn"]                        = task.spawn,
    ["tdelay"]                        = task.delay,
    ["tdefer"]                        = task.defer,

    ["CFrame"]                        = CFrame,
    ["NewCFrame"]                     = CFrame.new,

    ["Vector2"]                       = Vector2,
    ["NewVector2"]                    = Vector2.new,
    ["Vector3"]                       = Vector3,
    ["NewVector3"]                    = Vector3.new,

    ["Instance"]                      = Instance,
    ["NewInstance"]                   = Instance.new,

    ["Clone"]                         = function(Instance)
      return Instance:Clone()
    end,

    ["GetService"]                    = function(Service)
      return game:GetService(Service)
    end,    

    ["GetChildren"]                   = game.GetChildren,
    ["GetDescendants"]                = game.GetDescendants,
    ["QueryDescendants"]              = game.QueryDescendants,

    ["FindFirstChild"]                = game.FindFirstChild,
    ["FindFirstChildWhichIsA"]        = game.FindFirstChildWhichIsA,
    ["FindFirstChildOfClass"]         = game.FindFirstChildOfClass,

    ["TpService"]                     = game:GetService("TeleportService"),
    ["RunService"]                    = game:GetService("RunService"),
    ["GuiService"]                    = game:GetService("GuiService"),
    ["VirtualInput"]                  = game:GetService("VirtualInputManager"),

    ["workspace"]                     = game:FindFirstChildOfClass("Workspace"),
    ["ReplicatedStorage"]             = game:FindFirstChildOfClass("ReplicatedStorage"),
    ["CoreGui"]                       = game:FindFirstChildOfClass("StarterGui"),
    ["Players"]                       = game:FindFirstChildOfClass("Players"),
    ["Player"]                        = game:FindFirstChildOfClass("Players").LocalPlayer
}

for i, v in pairs(Module) do
  print("Added method:", i)
  
  if not getgenv()[i] then
    getgenv()[i] = v
    task.wait(.05)
  end
end
