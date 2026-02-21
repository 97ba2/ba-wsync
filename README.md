# ba-wsync 🌤️

A simple **Weather & Time Sync** menu resource for FiveM servers running **QBCore**.  
Allows admins/players to change in-game weather and time via an easy-to-use menu.

---

## 📋 Features

- Open a menu to control in-game **time** and **weather**
- Supports both a **keybind** and a **chat command** to open the menu
- Fully configurable via `config.lua`
- Built for **QBCore** with **qb-menu**

---

## 🔧 Dependencies

- [qb-core](https://github.com/qbcore-framework/qb-core)
- [qb-menu](https://github.com/qbcore-framework/qb-menu)

---

## 📦 Installation

1. Download or clone this repository into your FiveM `resources` folder:
   ```
   resources/[your-folder]/ba-wsync/
   ```

2. Add the following to your `server.cfg`:
   ```
   ensure ba-wsync
   ```

3. Configure the resource in `config.lua` to match your server setup.

---

## ⚙️ Configuration

```lua
Config = {
    Core = 'qb-core',       -- Your QBCore script name
    Menu = 'qb-f1menu',     -- Your qb-menu script name
    EnableKey = true,        -- Enable/disable keybind
    Key = 'F5',              -- Default keybind
    ServerName = 'Hard Store', -- Server name shown in menu header
    EnableCommand = true,    -- Enable/disable chat command
    Command = 'wt'           -- Chat command to open the menu
}
```

---

## 🎮 Usage

| Method | Details |
|--------|---------|
| **Keybind** | Press `F5` (default, configurable in settings) |
| **Command** | Type `/wt` in chat |

### 🕐 Available Time Options

| Option | In-Game Hour |
|--------|-------------|
| Time 1 | 02:00 |
| Time 2 | 05:00 |
| Time 3 | 08:00 |
| Time 4 | 11:00 |
| Time 5 | 14:00 |
| Time 6 | 17:00 |
| Time 7 | 20:00 |
| Time 8 | 23:00 |

### 🌦️ Available Weather Options

| Option | Weather Type |
|--------|-------------|
| Clear | CLEAR |
| Extra Sunny | EXTRASUNNY |
| Rain | RAIN |
| Thunder | THUNDER |
| Snow | XMAS |
| Halloween | HALLOWEEN |

---

## 📁 File Structure

```
ba-wsync/
├── client/
│   └── main.lua        # Client-side logic
├── config.lua          # Configuration file
└── fxmanifest.lua      # Resource manifest
```

---

## 📝 License

This project is open source. Feel free to modify and use it for your server.

---

## 👤 Author

Made by **Ba**
