-- Hammerspoon Mouse Button Tester
-- This script will show you which button numbers are triggered when you press mouse buttons

local eventtap = require("hs.eventtap")
local events = eventtap.event.types

-- Create a large alert window to show button presses
hs.alert.show("Mouse Button Tester Active!\nClick your additional mouse buttons", 5)

-- Track all mouse button events
local leftClickTap = eventtap.new({events.leftMouseDown}, function(event)
    hs.alert.show("Left Mouse Button (Button 0)", 2)
    print("Button pressed: 0 (Left Click)")
    return false  -- Don't consume the event
end)

local rightClickTap = eventtap.new({events.rightMouseDown}, function(event)
    hs.alert.show("Right Mouse Button (Button 1)", 2)
    print("Button pressed: 1 (Right Click)")
    return false  -- Don't consume the event
end)

local otherButtonTap = eventtap.new({events.otherMouseDown}, function(event)
    local button = event:getProperty(eventtap.event.properties.mouseEventButtonNumber)
    
    -- Show on screen
    hs.alert.show("Mouse Button Number: " .. button, 3)
    
    -- Also print to console
    print("===========================================")
    print("BUTTON DETECTED: " .. button)
    print("===========================================")
    
    -- Play a sound to confirm detection
    hs.sound.getByName("Ping"):play()
    
    return false  -- Don't consume the event
end)

-- Start all event taps
leftClickTap:start()
rightClickTap:start()
otherButtonTap:start()

-- Show notification
hs.notify.new({
    title = "Mouse Button Tester",
    informativeText = "Press your additional mouse buttons now.\nResults will appear on screen and in Console.",
    autoWithdraw = false
}):send()

-- Hotkey to stop testing and show instructions (Cmd+Alt+Ctrl+T)
hs.hotkey.bind({"cmd", "alt", "ctrl"}, "T", function()
    leftClickTap:stop()
    rightClickTap:stop()
    otherButtonTap:stop()
    
    hs.alert.show("Testing Stopped!\nCheck the Console for results.\nPress Cmd+Alt+Ctrl+R to reload config.")
    print("\n===========================================")
    print("Testing stopped. Check the button numbers above.")
    print("===========================================\n")
end)

-- Instructions in console
print("\n")
print("===========================================")
print("MOUSE BUTTON TESTER LOADED")
print("===========================================")
print("Press your additional mouse buttons now.")
print("Button numbers will appear on screen and in this console.")
print("\nPress Cmd+Alt+Ctrl+T to stop testing")
print("Press Cmd+Alt+Ctrl+R to reload config")
print("===========================================\n")

-- Hotkey to reload configuration (Cmd+Alt+Ctrl+R)
hs.hotkey.bind({"cmd", "alt", "ctrl"}, "R", function()
    hs.reload()
end)
