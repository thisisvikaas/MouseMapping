# icelever Mouse MD172 - Hammerspoon Configuration

This guide helps you map the additional buttons on your icelever Mouse MD172 to Copy and Paste operations using Hammerspoon.

## Step 1: Identify Your Mouse Button Numbers

### Current Status: Testing Mode Active ✅

The test configuration is now loaded in Hammerspoon. 

### How to Test:

1. **Open Hammerspoon Console** (for detailed logs):
   - Click the Hammerspoon menu bar icon (🔨🥄)
   - Select "Console"
   - Keep this window visible

2. **Press each additional mouse button** on your icelever MD172:
   - Each button press will show a large alert on screen with the button number
   - The button number will also appear in the Console
   - You'll hear a "Ping" sound when a button is detected

3. **Note down the button numbers**:
   - Write down which physical button corresponds to which number
   - Common button numbers for additional mouse buttons are: 2, 3, 4, 5

4. **Stop testing** when you're done:
   - Press `Cmd+Alt+Ctrl+T` to stop the test
   - Or just proceed to Step 2

### Example Output:
```
When you press the forward thumb button, you might see:
"Mouse Button Number: 3"

When you press the back thumb button, you might see:
"Mouse Button Number: 4"
```

## Step 2: Configure Copy and Paste Mapping

Once you know your button numbers, edit the final configuration:

1. **Edit `init-final.lua`**:
   ```lua
   local COPY_BUTTON = 3   -- Replace 3 with your button number
   local PASTE_BUTTON = 4  -- Replace 4 with your button number
   ```

2. **Copy the final configuration**:
   ```bash
   cp /Users/vikas.pareek/Documents/Projects/MouseMapping/init-final.lua ~/.hammerspoon/init.lua
   ```

3. **Reload Hammerspoon**:
   - Click the Hammerspoon menu bar icon
   - Select "Reload Config"
   - Or press `Cmd+Alt+Ctrl+R`

## Quick Reload Command

After editing the configuration, run:
```bash
cp /Users/vikas.pareek/Documents/Projects/MouseMapping/init-final.lua ~/.hammerspoon/init.lua
```

Then reload Hammerspoon from the menu bar.

## Files in This Project

- **`test-buttons.lua`** - Testing configuration to identify button numbers (CURRENTLY ACTIVE)
- **`init-final.lua`** - Final configuration for Copy/Paste mapping (edit this with your button numbers)
- **`init.lua`** - Original configuration (backup)

## Keyboard Shortcuts

- `Cmd+Alt+Ctrl+T` - Stop button testing (only in test mode)
- `Cmd+Alt+Ctrl+R` - Reload Hammerspoon configuration

## Troubleshooting

### Buttons not detected?
- Make sure Hammerspoon has Accessibility permissions:
  - System Settings → Privacy & Security → Accessibility → Enable Hammerspoon
- Try clicking the regular left and right buttons to verify the tester is working

### Only seeing Button 0 and Button 1?
- Button 0 = Left click
- Button 1 = Right click
- Button 2 = Middle click (scroll wheel)
- Additional buttons should be 3, 4, 5, etc.

### Wrong buttons mapped?
- Go back to Step 1 and verify the button numbers
- Update the `COPY_BUTTON` and `PASTE_BUTTON` values in `init-final.lua`

## Next Steps

1. ✅ Hammerspoon is installed and running
2. 🔄 **YOU ARE HERE**: Test your mouse buttons using the Console
3. ⏭️  Edit `init-final.lua` with the correct button numbers
4. ⏭️  Copy `init-final.lua` to `~/.hammerspoon/init.lua`
5. ⏭️  Reload and enjoy copy/paste on your mouse buttons!
