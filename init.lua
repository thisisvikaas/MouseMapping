-- Hammerspoon Configuration for icelever Mouse MD172
-- Maps additional mouse buttons to Copy and Paste

-- Enable mouse event tapping
local eventtap = require("hs.eventtap")
local events = eventtap.event.types

-- Mouse button numbers:
-- Button 4 (typically the forward thumb button) -> Copy
-- Button 5 (typically the back thumb button) -> Paste

local mouseButtonTap = eventtap.new({events.otherMouseDown}, function(event)
    local button = event:getProperty(eventtap.event.properties.mouseEventButtonNumber)
    
    -- Button 3 corresponds to "Other Mouse Button 1" (usually button 4 on the mouse)
    -- Button 4 corresponds to "Other Mouse Button 2" (usually button 5 on the mouse)
    
    if button == 3 then
        -- Map to Copy (Cmd+C)
        hs.eventtap.keyStroke({"cmd"}, "c")
        return true  -- Consume the event
    elseif button == 4 then
        -- Map to Paste (Cmd+V)
        hs.eventtap.keyStroke({"cmd"}, "v")
        return true  -- Consume the event
    end
    
    return false  -- Let other mouse buttons through
end)

-- Start the event tap
mouseButtonTap:start()

-- Show a notification when Hammerspoon loads this config
hs.notify.new({
    title = "Hammerspoon",
    informativeText = "Mouse button mapping loaded for icelever MD172"
}):send()

-- Hotkey to reload configuration (Cmd+Alt+Ctrl+R)
hs.hotkey.bind({"cmd", "alt", "ctrl"}, "R", function()
    hs.reload()
end)

hs.alert.show("Config loaded successfully")
