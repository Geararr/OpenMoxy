# OpenMoxy

Free Open-Source "file explorer" for backups, connects to any proxmox server locally hosted in your home and allows for fee cloud-like service.

## Quick Start - For developers

```bash
git clone https://github.com/geararr/OpenMoxy.git
cd OpenMoxy
```

#### Compile

```bash 
# First time, or changed any xmake and/or docker configs
python export_main.py # slow

# Second time, or when only changing source code
python export_cache.py # fast
```

## Project Structure

```
├── build
├── compile.py
├── Dockerfile
├── export
├── export_cache.py
├── export_main.py
├── main
│   ├── include
│   │   ├── global
│   │   └── uiManager.hpp
│   ├── src
│   │   ├── main.cpp
│   │   └── uiManager.cpp
│   └── ui
│       ├── global
│       │   ├── buttons.slint
│       │   ├── globals.slint
│       │   └── theme.slint
│       ├── left_panel.slint
│       ├── main_panel.slint
│       ├── openmoxy_slint.slint
│       └── pages
│           └── settings.slint
├── README.md
├── resources
│   ├── AppRun
│   ├── fonts
│   │   └── Lexend.ttf
│   ├── integrate.sh
│   ├── linuxdeploy-x86_64.AppImage
│   ├── OpenMoxy.desktop
│   ├── openmoxy_icon.ico
│   ├── openmoxy_icon.rc
│   ├── openmoxy_icon.svg
│   └── slint_wrapper
│       └── CMakeLists.txt
└── xmake.lua
```

### important directories

#### main/src - source C++
#### main/include - include dir
#### main/ui - slint ui
#### resources - all important things bundled like icon, .desktop, and fonts. Best to leave it alone
