-- Hammerspoon Configuration for icelever Mouse MD172
-- Maps additional mouse buttons to Copy and Paste
-- 
-- INSTRUCTIONS:
-- 1. Replace BUTTON_NUMBER_1 and BUTTON_NUMBER_2 below with the actual button numbers
--    you discovered using the test-buttons.lua script
-- 2. Decide which button should be Copy and which should be Paste

local eventtap = require("hs.eventtap")
local events = eventtap.event.types

-- CONFIGURE THESE BUTTON NUMBERS BASED ON YOUR TEST RESULTS:
local COPY_BUTTON = 4   -- Button 4 = Copy
local PASTE_BUTTON = 3  -- Button 3 = Paste

-- Mouse button event handler
local mouseButtonTap = eventtap.new({events.otherMouseDown}, function(event)
    local button = event:getProperty(eventtap.event.properties.mouseEventButtonNumber)
    
    if button == COPY_BUTTON then
        -- Trigger Copy (Cmd+C)
        hs.eventtap.keyStroke({"cmd"}, "c")
        return true  -- Consume the event
        
    elseif button == PASTE_BUTTON then
        -- Trigger Paste (Cmd+V)
        hs.eventtap.keyStroke({"cmd"}, "v")
        return true  -- Consume the event
    end
    
    return false  -- Let other mouse buttons through
end)

-- Start the event tap
mouseButtonTap:start()

-- Show a notification when loaded
hs.notify.new({
    title = "Hammerspoon",
    informativeText = "Mouse mapping active:\nButton " .. COPY_BUTTON .. " = Copy\nButton " .. PASTE_BUTTON .. " = Paste"
}):send()

-- Hotkey to reload configuration (Cmd+Alt+Ctrl+R)
hs.hotkey.bind({"cmd", "alt", "ctrl"}, "R", function()
    hs.reload()
end)

hs.alert.show("Mouse Copy/Paste mapping loaded!", 2)

print("\n===========================================")
print("MOUSE BUTTON MAPPING ACTIVE")
print("Button " .. COPY_BUTTON .. " = Copy (Cmd+C)")
print("Button " .. PASTE_BUTTON .. " = Paste (Cmd+V)")
print("===========================================\n")
