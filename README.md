# Hyprland-Configs

## Installation
```bash
sudo pacman -S hyprland
```

## Dependencies
```bash
sudo pacman -S kitty \
    hyprpolkitagent \
    xdg-desktop-portal-hyprland \
    ttf-font-awesome \
    ttf-jetbrains-mono-nerd \
    noto-fonts \
    noto-fonts-cjk \
    noto-fonts-emoji \
    nautilus \
    polkit-gnome \
    gnome-logs

fc-cache -fv
```

<br>

---

<br>

## Key-Bindings
- Press `Win + Q` to open your `default_terminal` ( Using `kitty` by defualt)
- Press `Win + R` to open `App Launcher` ( Uisng `Walker` )
- Press `Win + C` to terminate an `Application`
- Press `Win + M` to exit `Hyprland`
- Press `Win + L` to perform `Lock Screen` ( Using `Hyprlock` with customized `key-bindings` )
- Press `Crtl + Space` to switch `Language Input` ( Using `Fctix 5` )
- Press `Win + shift + S` to toggle screenshot ( Using `Grim` )
- Press `Win + E` to toggle your `File Manager` ( Using `Nautilus` or `Luciole` )
- Press `Win + F` to enter `full screen`
- Press `Win + D` to hide `current window`

<br>

---

<br>

## Walker (App Launcher)
![Walker](images/Walker.png)
- Install dependencies
```bash
yay -S walker-bin elephant-bin
yay -S elephant-providerlist-bin elephant-desktopapplicaations-bin
```
- Add `elephant` to your `Autostart` section in `Hyprland.lua`
```bash
-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function () 
   hl.exec_cmd("nm-applet")
   hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
   hl.exec_cmd("walker")
   hl.exec_cmd("elephant")
end)
```
- Configs your `Kye-Bindings` change your default launcher from `Hyprlauncher` to `Walker`
- Comment out your default `Hyprlauncher` key-bindings and config the key-binding to  launch `Walker`
```bash
---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/configuring/core/binds/ for more
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
-- hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

...

-- Walker
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("walker"))
```

<br>

---

<br>

## Turn on Dark Mode
```bash
# Turns on Dark Mode system wide
# If gsettings is not found: Install glib2 (sudo pacman -S glib2)
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
```

<br>

---

<br>

## Font Rendering Settings
```bash
mkdir -p ~/.config/fontconfig
nano ~/.config/fontconfig/fonts.conf

# Paste these following lines into the fonts.conf file
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig>
  <match target="font">
    <!-- Enable Antialiasing -->
    <edit name="antialias" mode="assign">
      <bool>true</bool>
    </edit>

    <!-- Amount of Hinting: hintnone, hintslight, hintmedium, hintfull -->
    <edit name="hinting" mode="assign">
      <bool>true</bool>
    </edit>
    <edit name="hintstyle" mode="assign">
      <const>hintfull</const>
    </edit>

    <!-- Subpixel Rendering Mode: rgb, bgr, vrgb, vbgr, or none (grayscale) -->
    <edit name="rgba" mode="assign">
      <const>rgb</const>
    </edit>

    <!-- LCD Filter (reduces color fringing on subpixel rendering): lcddefault, lcdlight, lcdnone -->
    <edit name="lcdfilter" mode="assign">
      <const>lcddefault</const>
    </edit>
  </match>
</fontconfig>

# Press Ctrl + O and Ctrl + X to save and exit the fonts.conf file



# Update the font cache
fc-cache -fv



# Verify
fc-match -v sans-serif | grep -E "antialias|hintstyle|rgba|lcdfilter"

# The output should be something like these following lines
[arch@arch ~]$ fc-match -v sans-serif | grep -E "antialias|hintstyle|rgba|lcdfilter"
	antialias: True(w)
	hintstyle: 3(i)(w)
	rgba: 1(i)(w)
	lcdfilter: 1(i)(w)
[arch@arch ~]$ 
```

<br>

---

<br>

## Wallpaper
- Hyprpaper
```bash
sudo pacman -S hyprpaper
```
### Configure hyprpaper config file
```bash
nano /home/arch/.config/hypr/hyprpaper.conf
```
- Paste these following lines into the `hyprpaper.conf` file
- You may replace `/home/arch/Pictures/wallpaper.jpg` with your own wallpaper path
```bash
reload = /home/arch/Pictures/wallpaper.jpg

wallpaper {
    monitor = eDP-1
    path = /home/arch/Pictures/wallpaper.jpg
}
```
- If you got two display you may need to add one more `wallpaper { ... }` with the monitor name changed
```bash
reload = /home/arch/Pictures/wallpaper.jpg

wallpaper {
    monitor = eDP-1
    path = /home/arch/Pictures/wallpaper.jpg
}

wallpaper {
    monitor = DP-1
    path = /home/arch/Pictures/wallpaper.jpg
}
```

<br>

### Configure the Autostart part in hyprland.lua
```bash
nano /home/arch/.config/hypr/hyprland.lua
```
- Replace the lines in your `Hyprland.lua` under `---- AUTOSTART ----` Section with these following lines
- By adding in `hl.exec_cmd("hyprpaper")`, `Hyprpaper` will be launched automatically each time you start up `Hyprland`
```bash
-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function ()
   hl.exec_cmd("nm-applet")
   hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
   hl.exec_cmd("walker")
   hl.exec_cmd("elephant")
   hl.exec_cmd("hyprpaper")
end)
```
- Prese `Ctrl + O` to save and `Ctrl + X` to exit

<br>

- Reload `Hyprland` to apply changes
```bash
hyprctl reload
```

<br>

---

<br>

## Kitty Configs
![Kitty](images/Kitty.png)
- Install `Inter Font`
```bash
sudo pacman -S --noconfirm inter-font
```
- Create `Kitty` config
```bash
mkdir /home/arch/.config/kitty
```
- Create `Kitty.conf`
```bash
nano kitty.conf
```
- `Font size`, `Font Family`, `Scroll back Limits`, `Background Opacity` and `Background Color`
```bash
font_size 15

font_family      "Inter Display SemiBold"
bold_font        auto
italic_font      auto
bold_italic_font auto

scrollback_lines 16384000

window_padding_width 5

confirm_os_window_close 0

background_opacity 0.8

background #000000



# Map CJK Unified Ideographs to your preferred Chinese font
symbol_map U+4E00-U+9FFF PingFang SC Bold
symbol_map U+3400-U+4DBF PingFang SC Bold
symbol_map U+20000-U+2A6DF PingFang SC Bold
```

<br>

---

<br>

## Ghostty
- Installation
```bash
sudo pacman -Syu ghostty

# 1. Create the ghostty configuration folder
mkdir -p ~/.config/ghostty

# 2. Open and create the config file as your normal user
nano ~/.config/ghostty/config
```
- Configs
```bash
# --- Font ---
font-family = "JetBrains Mono"
font-size = 15
font-variation = wght=600

# --- Appearance & Window ---
foreground = #ffffff
background = #000000
selection-foreground = #000000
selection-background = #ffffff

# Liquid Glass Visuals
# background-opacity = 0.75
# background-blur-radius = 50

window-padding-x = 10
window-padding-y = 10
window-decoration = false
maximize = true

# --- Cursor ---
cursor-style = block
cursor-style-blink = true

# --- Mouse & Scroll ---
scrollback-limit = 100000000
mouse-hide-while-typing = true

# --- Keybindings ---
keybind = ctrl+d=new_split:right
keybind = ctrl+shift+d=new_split:down
keybind = ctrl+t=new_tab
keybind = ctrl+w=close_surface

# --- Enable xterm-256color ---
term = xterm-256color
```

<br>

---

<br>

## Brightness
- Install brightnessctl
```bash
sudo pacman -S brightnessctl
```
- Reload Hyprland
```bash
hyprctl reload
```

<br>

---

<br>

## Graphical Volume Control
```bash
sudo pacman -S pavucontrol
```

<br>

---

<br>

## Battery Info
- Ensure `upower` Daemon is Running
```bash
# Check UPower Status
systemctl status upower.service

# Enable and Start UPower
sudo systemctl enable --now upower.service
```

<br>

---

<br>

## Hyprlock
![Hyprlock](images/HyprLock.png)
- Installation
```bash
sudo pacman -S hyprlock
```
- Create `Hyprlock` config file
```bash
nano ~/.config/hypr/hyprlock.conf
```
- Paste these following lines into the config file
```bash
general {
    hide_cursor = true
    grace = 5
    disable_loading_bar = true
}

animations {
    enabled = true
    bezier = linear, 1, 1, 0, 0
    animation = fadeIn, 1, 5, linear
    animation = fadeOut, 1, 5, linear
    animation = inputFieldDots, 1, 2, linear
}

background {
    monitor =
    path = /home/arch/Pictures/Wallpapers/wallpaper.jpg
    color = rgba(0, 0, 0, 1)

    # Light background blur matching the reference
    blur_passes = 2
    blur_size = 5
    noise = 0.05
    contrast = 1.0
    brightness = 0.85
    vibrancy = 0.2
}

# 1. Center Dark Translucent Card
shape {
    monitor =
    size = 420, 440
    color = rgba(255, 255, 255, 0.2)
    rounding = 25
    border_size = 0
    rotate = 0
    xray = false

    position = 0, -20
    halign = center
    valign = center

    # Background blur
    blur_passes = 2
    blur_size = 5
    noise = 0.05
}

# 2. Circular Avatar overlapping the top edge of the card
# image {
#   monitor = 
#    path = /home/arch/Pictures/archlinux.png # <-- Update this path to your profile picture
#    size = 85
#    rounding = -1 # -1 makes it a full circle
#    border_size = 3
#    border_color = rgba(255, 255, 255, 0.9)
#    rotate = 0
#    reload_time = -1

#    position = 0, 200
#    halign = center
#    valign = center
# }

# 3. Username below Avatar
label {
    monitor =
    text = $USER
    color = rgba(255, 255, 255, 1)
    font_size = 16
    font_family = JetBrainsMono Nerd Font Bold
    position = 0, 125
    halign = center
    valign = center
}

# 4. Time
label {
    monitor =
    text = $TIME
    color = rgba(255, 255, 255, 0.95)
    font_size = 60
    font_family = JetBrainsMono Nerd Font ExtraBold
    position = 0, 45
    halign = center
    valign = center
}

# 5. Date
label {
    monitor =
    text = cmd[update:43200000] echo "$(date +"%A, %B %d")"
    color = rgba(210, 210, 220, 0.85)
    font_size = 12
    font_family = JetBrainsMono Nerd Font
    position = 0, -10
    halign = center
    valign = center
}

# 6. User Pill Box (Background shape)
shape {
    monitor =
    size = 240, 42
    color = rgba(0, 0, 0, 0.9)
    rounding = 20
    border_size = 0

    position = 0, -85
    halign = center
    valign = center
}

# 7. User Pill Text
label {
    monitor =
    text =   $USER
    color = rgba(240, 240, 240, 1)
    font_size = 14
    font_family = JetBrainsMono Nerd Font
    position = 0, -85
    halign = center
    valign = center
}

# 8. Password Input Pill
input-field {
    monitor =
    size = 240, 42
    outline_thickness = 0
    rounding = 20
    dots_size = 0.2
    dots_spacing = 0.25
    dots_center = true

    inner_color = rgba(0, 0, 0, 0.65)
    font_color = rgb(240, 240, 240)
    check_color = rgb(166, 227, 161)
    fail_color = rgb(243, 139, 168)

    fade_on_empty = false
    placeholder_text = <span foreground="##a6adc8"><i>Password...</i></span>
    fail_text = <i>Wrong ($ATTEMPTS)</i>
    hide_input = false

    position = 0, -145
    halign = center
    valign = center
}
```
- Add `Hyprlock` key-bindings to your `hyprland.lua`
- Add these following lines under `---- KEYBINDINGS ----` 
```bash
-- Hyprlock
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))
```

<br>

---

<br>

## Suspend Function
- Add `keybindings-config` into `hyprland.lua`
```bash
---------------------
---- KEYBINDINGS ----
---------------------

...

-- Suspend/Sleep the laptop
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("systemctl suspend && hyprlock"))
```

<br>

---

<br>

## Fctix 5
- For Chinese Input
```bash
sudo pacman -S fcitx5 fcitx5-configtool fcitx5-chinese-addons fcitx5-gtk fcitx5-qt
```
- Add environment variables to `hyprland.lua`
- Fcitx5 prefers using `Wayland's native input method protocol` instead of forcing applications through these `older input modules`. Having them set can occasionally cause `input glitches` or `warning popups`.
- So it is recommended to commend out these following environments variable
```bash
-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Fcitx5 Framework Input Rules
-- hl.env("IMMODULE", "fcitx")
-- hl.env("XMODIFIERS", "@im=fcitx")
-- hl.env("GTK_IM_MODULE", "fcitx")
-- hl.env("QT_IM_MODULE", "fcitx")
-- hl.env("SDL_IM_MODULE", "fcitx")
-- hl.env("GLFW_IM_MODULE", "ibus") -- Fallback for specific GLFW windows
```
- Add Autostart Fctix5 Deamon
```bash
-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function () 
   hl.exec_cmd("nm-applet")
   hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
   hl.exec_cmd("walker")
   hl.exec_cmd("elephant")
   hl.exec_cmd("hyprpaper")
   hl.exec_cmd("fcitx5 -d")
end)
```

### Steps to add Chinese input
- Launch Fcitx 5 Configuration
- Search for `Chinese Pinyin` using the Search bar under `Available Input Methods:`
- Add the Pinyin input method by pressing the `left arrow` button
- Now the `Pinyin` will shows up at the left side panel bellow your `English` Input
- You may press on the settings button to change how many candidates will shows each time
- You may also navigate to `Addons`
- Press the `Configure` button next of `Classic User Interface`
- You may change your `Font Type and Font Size`
- You may also change the theme to `dark or light`

<br>

---

<br>

## Display Configs
- Changing the `resolution` and `refresh-rate`
- Use `mirror = Display_Name` for mirroring both display
```bash
------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/configuring/core/monitors/
-- hyprland.lua
-- Native Hyprland Lua monitor and switch configurations

-- 1. Default Monitor Layouts (Keep laptop screen enabled by default)
hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@180",
    position = "auto",
    scale    = "1",
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "preferred",
    position = "auto-right",
    scale = "1",
    mirror = "eDP-1"
})

hl.monitor({
    output = "DP-1",
    mode = "2560x1440@144",
    position = "auto-right",
    scale = "1",
    transform = 2
})
```

<br>

---

<br>

## Screenshot function
### Grim
- Install Dependencies
```bash
sudo pacman -S --noconfirm grim slurp wl-clipboard libnotify
```
### HyprShot
```bash
sudo pacman -S --noconfirm hyprshot
```
- Paste these following lines into `Hyprland.lua` file under `---- KEYBINDINGS ----` section
```bash
-- Screenshot using Hyprshot
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd(
    "hyprshot -m output -o /home/arch/Pictures/Screenshots"
))
```

<br>

---

<br>

## Resolve lid switch via native lua eval ( Lid Switching Handling)
- Add these following lines in `hyprland.lua` under your `---- Monitor ----` section to switch on and off your laptop lid automatically
```bash
-- 2. Lid Switch Handling (Dynamic Laptop Screen Control)

-- Trigger when the switch is turning on (Lid Closed) -> Turn off eDP-1
hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd('hyprctl eval "hl.monitor({ output = \\"eDP-1\\", disabled = true })"'), { locked = true })

-- Trigger when the switch is turning off (Lid Opened) -> Restore eDP-1
hl.bind("switch:off:Lid Switch", hl.dsp.exec_cmd('hyprctl eval "hl.monitor({ output = \\"eDP-1\\", disabled = false, mode = \\"preferred\\", position = \\"auto\\", scale = 1 })"'), { locked = true })
```

<br>

### Further Explainations
```text
Standard layout commands throw an unknown request error in newer Hyprland versions, and the inline Lua functions get stuck in the compositor loop. Executing a shell-level hyprctl eval using a native hardware keybind forces the compositor to dynamically update its display state instantly.
```

<br>

---

<br>

## Bluetooth Configs
- `Overskride` and `Bluez`
```bash
yay -S overskride-bin

sudo systemctl enable --now bluetooth
sudo systemctl start bluetooth

sudo pacman -S bluez
```

<br>

---

<br>

## Quickshell (Optional)
![Quickshell](images/Quickshell.png)
### Installation
```bash
# Install dependencies
sudo pacman -S --needed devtools base-devel git cmake make ninja less cli11 

# Update system
sudo pacman -Syu

# Create package workspace
mkdir -p ~/arch-packages
cd ~/arch-packages

# Clone Quickshell repository
pkgctl repo clone --protocol=https quickshell

# Build and install
cd ~/arch-packages/quickshell
makepkg -si

# Launch Quickshell
quickshell
```

<br>

### Setup
- Add `quickshell` to your `---- AUTOSTART ----` section in `hyprland.lua`
```bash
-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function () 
   hl.exec_cmd("nm-applet")
   hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
   hl.exec_cmd("walker")
   hl.exec_cmd("elephant")
   hl.exec_cmd("hyprpaper")
   hl.exec_cmd("fcitx5 -d")
   hl.exec_cmd("quickshell")
end)
```
- Create the `quickshell` folder, `shell.qml` and more `.qml` files to config your own quickshell
- You may build the `qml` files by your own to create your own `quickshell` as well
- There are `shell.qml`, `Pill.qml`, `Workspace.qml` and `Poller.qml` provided
```bash
cd /home/arch/.config

mkdir quickshell
cd quickshell

nano shell.qml
```

<br>

### Management
- Update `Quickshell`
```bash
# Update your system
sudo pacman -Syu --noconfirm

# Pull the latest Packing Files
# (Note: If git pull tells you "Already up to date.", then no newer version has been pushed to the repository yet.)
cd ~/arch-packages/quickshell
git pull

# Rebuild and Install the updated package
makepkg -sic
```
- Uninstall `Quickshell`
```bash
# Remove Quickshell and its debug package
sudo pacman -Rns --noconfirm quickshell quickshell-debug

# Remove orphaned dependencies
sudo pacman -Rns --noconfirm $(pacman -Qtdq)

# Delete local workspace file
rm -rf ~/arch-packages/quickshell

# Delete Quickshell Config files
rm -rf ~/.config/quickshell
```

<br>

---

<br>

## Luciole ( File Manager )
- A `File Manager` made by `Noctalia`
```bash
yay -S luciole-git
```
- You may also change the `keybindings` for using `Luciole` as your default `File Manager`
```bash
---------------------
---- KEYBINDINGS ----
---------------------

hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("luciole")) -- This is for using Luciole
```

<br>

---

<br>

## Hyprmod
> A native `GTK4/libadwaita` settings app for `Hyprland`

<br>

![HyprMod](images/HyprMod.png)
### 1. Install UV Depedency
```bash
# Installation
sudo pacman -S --noconfirm uv

# Setup Environment Value
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

<br>

### 2. Install Hyprmod
```bash
curl -LsSf https://raw.githubusercontent.com/BlueManCZ/hyprmod/main/install.sh | sh
```

<br>

### 3. Verification
```bash
which hyprmod
hyprmod --help
```

<br>

### Uninstallation
```bash
curl -LsSf https://raw.githubusercontent.com/BlueManCZ/hyprmod/main/install.sh | sh -s -- --uninstall

hyprmod --uninstall
uv tool uninstall hyprmod



# Remove environment variable
sed -i '\|export PATH="$HOME/.local/bin:$PATH"|d' ~/.bashrc
source ~/.bashrc
```

<br>

---

<br>

## NeoVIM
### Installation
```bash
sudo pacman -S --needed neovim git curl ripgrep fd wl-clipboard ttf-jetbrains-mono-nerd
```

<br>

### Setups
- Create `init` file
```bash
mkdir -p /home/arch/.config/nvim
nano /home/arch/.config/nvim/init.lua
```
- Paste these following lines into the `init` file
```bash
-----------------------------------------------------------
-- NEOVIM CONFIGURATION
-- Catppuccin Mocha + Transparent Background
-- Custom setup for Arch Linux / Hyprland / Ghostty
-----------------------------------------------------------

-----------------------------------------------------------
-- 1. LEADER KEYS
-----------------------------------------------------------

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-----------------------------------------------------------
-- 2. GENERAL OPTIONS
-----------------------------------------------------------

local opt = vim.opt

opt.number = true
opt.relativenumber = true

opt.mouse = "a"
opt.clipboard = "unnamedplus"

opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.smartindent = true

opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8

opt.cursorline = true
opt.termguicolors = true
opt.signcolumn = "yes"

opt.updatetime = 250
opt.timeoutlen = 400

opt.splitright = true
opt.splitbelow = true

opt.ignorecase = true
opt.smartcase = true

opt.undofile = true
opt.backup = false
opt.swapfile = false

opt.showmode = false
opt.laststatus = 3
opt.cmdheight = 1

opt.fillchars = {
    eob = " ",
    fold = " ",
    foldopen = "",
    foldclose = "",
    foldsep = " ",
}

-----------------------------------------------------------
-- 3. LAZY.NVIM BOOTSTRAP
-----------------------------------------------------------

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        "https://github.com/folke/lazy.nvim.git",
        lazypath,
    })
end

vim.opt.rtp:prepend(lazypath)

-----------------------------------------------------------
-- 4. PLUGINS
-----------------------------------------------------------

require("lazy").setup({

    -------------------------------------------------------
    -- CATPPUCCIN THEME
    -------------------------------------------------------

    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,

        config = function()

            require("catppuccin").setup({

                flavour = "mocha",

                transparent_background = true,

                float = {
                    transparent = true,
                    solid = false,
                },

                term_colors = true,

                dim_inactive = {
                    enabled = false,
                },

                styles = {
                    comments = { "italic" },
                    conditionals = { "italic" },
                    functions = {},
                    keywords = { "italic" },
                    strings = {},
                    variables = {},
                },

                integrations = {
                    cmp = true,
                    gitsigns = true,
                    nvimtree = true,
                    telescope = true,
                    treesitter = true,
                    which_key = true,
                    indent_blankline = {
                        enabled = true,
                        scope_color = "mauve",
                        colored_indent_levels = false,
                    },
                },

            })

            vim.cmd.colorscheme("catppuccin-mocha")

        end,
    },

    -------------------------------------------------------
    -- FILE ICONS
    -------------------------------------------------------

    {
        "nvim-tree/nvim-web-devicons",
        lazy = true,
    },

    -------------------------------------------------------
    -- FILE EXPLORER
    -------------------------------------------------------

    {
        "nvim-tree/nvim-tree.lua",

        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },

        config = function()

            require("nvim-tree").setup({

                view = {
                    width = 32,
                    side = "left",
                },

                renderer = {
                    root_folder_label = false,

                    icons = {
                        show = {
                            file = true,
                            folder = true,
                            folder_arrow = true,
                            git = true,
                        },
                    },
                },

                filters = {
                    dotfiles = false,
                },

                git = {
                    enable = true,
                    ignore = false,
                },

                actions = {
                    open_file = {
                        quit_on_open = false,
                    },
                },

            })

        end,
    },

    -------------------------------------------------------
    -- STATUSLINE
    -------------------------------------------------------

    {
        "nvim-lualine/lualine.nvim",

        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },

        config = function()

            require("lualine").setup({

                options = {
                    theme = "catppuccin",
                    globalstatus = true,
                    component_separators = {
                        left = "│",
                        right = "│",
                    },
                    section_separators = {
                        left = "",
                        right = "",
                    },
                    disabled_filetypes = {
                        statusline = {
                            "NvimTree",
                        },
                    },
                },

                sections = {

                    lualine_a = {
                        {
                            "mode",
                            fmt = function(str)
                                return str:upper()
                            end,
                        },
                    },

                    lualine_b = {
                        "branch",
                        "diff",
                    },

                    lualine_c = {
                        {
                            "filename",
                            path = 1,
                            symbols = {
                                modified = " ●",
                                readonly = " ",
                            },
                        },
                    },

                    lualine_x = {
                        "diagnostics",
                        "encoding",
                        "fileformat",
                        "filetype",
                    },

                    lualine_y = {
                        "progress",
                    },

                    lualine_z = {
                        "location",
                    },

                },

            })

        end,
    },

    -------------------------------------------------------
    -- BUFFERLINE / TABS
    -------------------------------------------------------

    {
        "akinsho/bufferline.nvim",
        version = "*",

        dependencies = {
            "nvim-tree/nvim-web-devicons",
            "catppuccin/nvim",
        },

        config = function()

            require("bufferline").setup({

                highlights = require(
                    "catppuccin.special.bufferline"
                ).get_theme(),

                options = {

                    mode = "buffers",

                    numbers = "none",

                    separator_style = "slant",

                    diagnostics = "nvim_lsp",

                    show_buffer_close_icons = true,

                    show_close_icon = false,

                    always_show_bufferline = true,

                    offsets = {
                        {
                            filetype = "NvimTree",
                            text = "EXPLORER",
                            text_align = "center",
                            separator = true,
                        },
                    },

                },

            })

        end,
    },

    -------------------------------------------------------
    -- TELESCOPE / FUZZY FINDER
    -------------------------------------------------------

    {
        "nvim-telescope/telescope.nvim",
        tag = "0.1.8",

        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
        },

        config = function()

            require("telescope").setup({

                defaults = {

                    prompt_prefix = "   ",
                    selection_caret = "  ",
                    path_display = {
                        "truncate",
                    },

                    sorting_strategy = "ascending",

                    layout_config = {
                        horizontal = {
                            prompt_position = "top",
                            preview_width = 0.55,
                        },
                    },

                    winblend = 0,

                },

            })

        end,
    },

    -------------------------------------------------------
    -- TREESITTER
    -------------------------------------------------------

    {
        "nvim-treesitter/nvim-treesitter",

        branch = "master",

        build = ":TSUpdate",

        config = function()

            require("nvim-treesitter.configs").setup({

                ensure_installed = {
                    "lua",
                    "vim",
                    "vimdoc",
                    "bash",
                    "json",
                    "yaml",
                    "toml",
                    "markdown",
                    "markdown_inline",
                    "python",
                    "javascript",
                    "typescript",
                    "html",
                    "css",
                    "c",
                    "cpp",
                },

                highlight = {
                    enable = true,
                },

                indent = {
                    enable = true,
                },

            })

        end,
    },

    -------------------------------------------------------
    -- INDENTATION GUIDES
    -------------------------------------------------------

    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",

        opts = {

            indent = {
                char = "│",
                tab_char = "│",
            },

            scope = {
                enabled = true,
                show_start = false,
                show_end = false,
                highlight = {
                    "Function",
                    "Label",
                },
            },

            exclude = {
                filetypes = {
                    "help",
                    "dashboard",
                    "NvimTree",
                },
            },

        },
    },

    -------------------------------------------------------
    -- WHICH-KEY
    -------------------------------------------------------

    {
        "folke/which-key.nvim",

        event = "VeryLazy",

        opts = {
            preset = "modern",
            delay = 400,
        },
    },

    -------------------------------------------------------
    -- AUTOPAIRS
    -------------------------------------------------------

    {
        "windwp/nvim-autopairs",

        event = "InsertEnter",

        opts = {},
    },

    -------------------------------------------------------
    -- COMMENTING
    -------------------------------------------------------

    {
        "numToStr/Comment.nvim",

        keys = {
            "gcc",
            "gc",
        },

        opts = {},
    },

    -------------------------------------------------------
    -- GIT SIGNS
    -------------------------------------------------------

    {
        "lewis6991/gitsigns.nvim",

        event = {
            "BufReadPre",
            "BufNewFile",
        },

        opts = {},
    },

})

-----------------------------------------------------------
-- 5. TRANSPARENT HIGHLIGHT OVERRIDES
-----------------------------------------------------------

local transparent_groups = {
    "Normal",
    "NormalNC",
    "NormalFloat",
    "FloatBorder",
    "SignColumn",
    "EndOfBuffer",
    "MsgArea",
    "TelescopeNormal",
    "TelescopeBorder",
    "NvimTreeNormal",
    "NvimTreeNormalNC",
}

local function set_transparency()

    for _, group in ipairs(transparent_groups) do

        vim.api.nvim_set_hl(0, group, {
            bg = "NONE",
        })

    end

end

vim.api.nvim_create_autocmd("ColorScheme", {
    callback = set_transparency,
})

set_transparency()

-----------------------------------------------------------
-- 6. KEYBINDINGS
-----------------------------------------------------------

local map = vim.keymap.set

-- General
map("n", "<Esc>", "<cmd>nohlsearch<CR>", {
    desc = "Clear search highlighting",
})

map("n", "<leader>w", "<cmd>w<CR>", {
    desc = "Save file",
})

map("n", "<leader>q", "<cmd>q<CR>", {
    desc = "Quit",
})

map("n", "<leader>Q", "<cmd>qa<CR>", {
    desc = "Quit all",
})

-- File explorer
map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", {
    desc = "Toggle file explorer",
})

map("n", "<leader>o", "<cmd>NvimTreeFocus<CR>", {
    desc = "Focus file explorer",
})

-- Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", {
    desc = "Find files",
})

map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", {
    desc = "Search text",
})

map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", {
    desc = "Find buffers",
})

map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", {
    desc = "Search help",
})

-- Buffers
map("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", {
    desc = "Next buffer",
})

map("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", {
    desc = "Previous buffer",
})

map("n", "<leader>bd", "<cmd>bdelete<CR>", {
    desc = "Close buffer",
})

-- Window management
map("n", "<leader>sv", "<cmd>vsplit<CR>", {
    desc = "Split vertically",
})

map("n", "<leader>sh", "<cmd>split<CR>", {
    desc = "Split horizontally",
})

map("n", "<leader>sx", "<cmd>close<CR>", {
    desc = "Close split",
})

map("n", "<C-h>", "<C-w>h", {
    desc = "Move to left window",
})

map("n", "<C-j>", "<C-w>j", {
    desc = "Move to lower window",
})

map("n", "<C-k>", "<C-w>k", {
    desc = "Move to upper window",
})

map("n", "<C-l>", "<C-w>l", {
    desc = "Move to right window",
})

-- Editing
map("n", "<leader>nh", "<cmd>nohlsearch<CR>", {
    desc = "Remove search highlights",
})

map("v", "<", "<gv", {
    desc = "Indent left",
})

map("v", ">", ">gv", {
    desc = "Indent right",
})

map("n", "J", "mzJ`z", {
    desc = "Join lines without moving cursor",
})

map("n", "<C-d>", "<C-d>zz", {
    desc = "Scroll down and center",
})

map("n", "<C-u>", "<C-u>zz", {
    desc = "Scroll up and center",
})

-- Move selected lines
map("v", "J", ":m '>+1<CR>gv=gv", {
    desc = "Move selection down",
})

map("v", "K", ":m '<-2<CR>gv=gv", {
    desc = "Move selection up",
})

-----------------------------------------------------------
-- 7. AUTOCOMMANDS
-----------------------------------------------------------

local autocmd = vim.api.nvim_create_autocmd

-- Highlight when yanking text
autocmd("TextYankPost", {
    callback = function()
        vim.highlight.on_yank()
    end,
})

-- Return to last cursor position
autocmd("BufReadPost", {
    callback = function()
        local mark = vim.api.nvim_buf_get_mark(0, '"')

        if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(0) then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

-----------------------------------------------------------
-- END OF CONFIGURATION
-----------------------------------------------------------
```
- `Save` and `Exit` using `Ctrl + S` and `Ctrl + X`

<br>

### NeoVIM Setups
- Install Plugins
```bash
nvim
```
- Install `LazyVIM` by executing this following line
```bash
:Lazy sync
```
- Install `Treesitter parsers`
```bash
:TSUpdate
```

<br>

### 

<br>

---

<br>

## Final Hyprland Config
- **Gaps:** Set `gaps_in` and `gaps_out` to `0` for a seamless, gapless layout.
- **Mouse Sensitivity:** Adjusted sensitivity to `0.5` for smoother cursor control.    
- **Autostart:** Un-commented the autostart commands to launch applications automatically on boot.
- **Font Configuration:** Added font settings (feel free to customize the font family and size to your preference).
```bash
-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
-- AUTOGENERATED HYPRLAND CONFIG.                        --
-- EDIT THIS CONFIG ACCORDING TO THE WIKI INSTRUCTIONS.  --
-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --


-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/configuring/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")


------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/configuring/core/monitors/
-- hyprland.lua
-- Native Hyprland Lua monitor and switch configurations

-- 1. Default Monitor Layouts (Keep laptop screen enabled by default)
hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1200@180",
    position = "auto",
    scale    = "1",
    transform = 0
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@60",
    -- mode = "3840x2160@30",
    position = "auto-up",
    scale = "1",
    transform = 0,
    -- mirror = "eDP-1"
})

hl.monitor({
    output = "DP-1",
    mode = "2560x1440@144",
    position = "auto-up",
    scale = "1",
    transform = 0
    -- transform = 2
})

-- Disable Auto HDR
hl.config({
    render = {
        cm_auto_hdr = 0,
    },
})   

-- hl.monitor({
--    output = "DP-2",
--    mode = "2560x1440@144",
--    position = "auto-right",
--    scale = "1",
--    transform = 2
--})

-- 2. Lid Switch Handling (Dynamic Laptop Screen Control)

-- Trigger when the switch is turning on (Lid Closed)
hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd('hyprctl eval "hl.monitor({ output = \\"eDP-1\\", disabled = true })"'), { locked = true })

-- Trigger when the switch is turning off (Lid Opened)
hl.bind("switch:off:Lid Switch", hl.dsp.exec_cmd('hyprctl eval "hl.monitor({ output = \\"eDP-1\\", disabled = false, mode = \\"preferred\\", position = \\"auto\\", scale = 1 })"'), { locked = true })



---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal    = "kitty"
local fileManager = "nautilus"
local menu = "hyprlauncher"


-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function ()
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
    hl.exec_cmd("elephant")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("fcitx5 -d")
    hl.exec_cmd("flatpak run com.github.wwmm.easyeffects --gapplication-service")
    hl.exec_cmd("quickshell")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    -- Set GTK3 apps (e.g., Thunar) to a specific dark theme
    hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'")
    -- Set Qt apps to use qt6ct for theme management
    hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
    -- Set GTK4 apps (e.g., Nautilus, Firefox) to dark mode
   hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.exec_cmd("export GBM_BACKEND=nvidia-drm")
hl.exec_cmd("export __GLX_VENDOR_LIBRARY_NAME=nvidia")
hl.exec_cmd("export LIBVA_DRIVER_NAME=nvidia")



-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/configuring/core/advanced-configuration/permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")


-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
   general = {
        gaps_in  = 5,
        gaps_out = 10,

        border_size = 2,

        col = {
            active_border   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        -- rounding       = 10,
        -- rounding_power = 10,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = false,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = false,
            size      = 3,
            passes    = 1,
            vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = True,
    },

    misc = {
        -- Combines your Nerd Font for English/symbols with a Chinese fallback font
        font_family = "PingFang SC Bold",

        -- Optional: background splash text font
        splash_font_family = "PingFang SC Bold",
    },

    group = {
        groupbar = {
            -- Tab and group titles font
            font_family = "PingFang SC Bold",
            font_size = 12,
        }
    }
})

-- Font Configs for System-Wide (GTK / Application Apps)
hl.exec_cmd("gsettings set org.gnome.desktop.interface font-name 'PingFang SC Bold 12'")
hl.exec_cmd("gsettings set org.gnome.desktop.interface monospace-font-name 'JetBrainsMono Nerd Font, PingFang SC Bold 12'")

-- Default curves and animations, see https://wiki.hypr.land/configuring/core/animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

-- Ref https://wiki.hypr.land/configuring/core/rules/workspace-rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/ for more
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- See https://wiki.hypr.land/configuring/layouts/master-layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/configuring/layouts/scrolling-layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = -1,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = false, -- If true disables the random hyprland logo / anime girl background. :(
        font_family = "JetBrainsMono Nerd Font"
    },
})


----------------
---- LAYERS ----
----------------

hl.config({
    layers = {
        allow_new_top_layers_over_existing_fullscreen = true, -- Set to false to make newly mapped top layers render below existing covering fullscreen window
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 1, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- Example per-device config
-- See https://wiki.hypr.land/configuring/core/devices/ for more
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/configuring/core/binds/ for more
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("kitty"))
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("luciole")) -- This is for using Luciole
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
-- hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Show/hide the scratchpad
-- hl.bind(mainMod .. " + D", hl.dsp.workspace.toggle_special("minimized"))
-- Move active window into the scratchpad
-- hl.bind(mainMod .. " + SHIFT + D", hl.dsp.window.move({ workspace = "special:minimized" }))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- Hyprlock
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))



-- Walker
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("walker"))



-- Toggle Fullscreen
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())



-- Minimize Window
hl.bind("SUPER + D", function ()
    if hl.get_workspace("special:minimized") then
        -- Restore: move window from special workspace to current active workspace
        hl.dispatch(hl.dsp.window.move({ workspace = hl.get_active_workspace(), window = "tag:minimized" }))
        hl.dispatch(hl.dsp.window.clear_tags({ window = "tag:minimized" }))
    else
        -- Minimize: tag current window and move to special workspace
        hl.dispatch(hl.dsp.window.tag({ tag = "minimized", window = hl.get_active_window() }))
        hl.dispatch(hl.dsp.window.move({ workspace = "special:minimized", follow = false }))
    end
end)

-- Screenshot using Hyprshot
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd(
    "hyprshot -m output -o /home/arch/Pictures/Screenshots"
))



--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})
```
