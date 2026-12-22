-- ja deixa as configs certas escolhidas
if type(storage._configs) ~= "table" then storage._configs = {} end
if type(storage._configs.cavebot_configs) ~= "table" then
  storage._configs.cavebot_configs = {enabled = false, selected = "Up_20_1"}
end
if type(storage._configs.targetbot_configs) ~= "table" then
  storage._configs.targetbot_configs = {enabled = false, selected = "Up_20"}
end

-- a cave certa pro level do char (uma por faixa: cave pequena = jogo leve)
pcall(function()
  local lv = g_game.getLocalPlayer():getLevel()
  storage._configs.cavebot_configs.selected = lv < 140 and "Up_20_1" or lv < 300 and "Up_20_2" or lv < 450 and "Up_20_3" or "Up_20_4"
  storage._configs.targetbot_configs.selected = "Up_20"
end)

local cavebotTab = "Cave"
local targetingTab = "Target"

setDefaultTab(cavebotTab)
CaveBot = {}
CaveBot.Extensions = {}
importStyle("/cavebot/cavebot.otui")
importStyle("/cavebot/config.otui")
importStyle("/cavebot/editor.otui")
importStyle("/cavebot/supply.otui")
dofile("/cavebot/actions.lua")
dofile("/cavebot/config.lua")
dofile("/cavebot/editor.lua")
dofile("/cavebot/example_functions.lua")
dofile("/cavebot/recorder.lua")
dofile("/cavebot/walking.lua")

dofile("/cavebot/depositer.lua")
dofile("/cavebot/supply.lua")

dofile("/cavebot/cavebot.lua")

setDefaultTab(targetingTab)
TargetBot = {} 
importStyle("/targetbot/looting.otui")
importStyle("/targetbot/target.otui")
importStyle("/targetbot/creature_editor.otui")
dofile("/targetbot/creature.lua")
dofile("/targetbot/creature_attack.lua")
dofile("/targetbot/creature_editor.lua")
dofile("/targetbot/creature_priority.lua")
dofile("/targetbot/looting.lua")
dofile("/targetbot/walking.lua")

dofile("/targetbot/target.lua")