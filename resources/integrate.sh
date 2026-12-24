#!/usr/bin/env bash
set -u

if [ -z "${APPIMAGE:-}" ] || [ -z "${APPDIR:-}" ]; then
    exit 0
fi

MARKER="$HOME/.local/share/OpenMoxy/.integrated"
APPS_DIR="$HOME/.local/share/applications"
ICON_DIR="$HOME/.local/share/icons"

if [ -f "$MARKER" ]; then
    rm -rf "$HOME/.local/share/OpenMoxy/.integrated"
    exit 0
fi

mkdir -p "$(dirname "$MARKER")"

integrate=false
if command -v zenity >/dev/null 2>&1; then
    if zenity --question --title="OpenMoxy" --text="Add OpenMoxy to your application menu?"; then
        integrate=true
    fi
elif command -v kdialog >/dev/null 2>&1; then
    if kdialog --yesno "Add OpenMoxy to your application menu?"; then
        integrate=true
    fi
elif [ -t 0 ]; then
    printf "Add OpenMoxy to your application menu? [y/N] "
    read -r ans || ans=""
    case "$ans" in
        y|Y|yes|YES) integrate=true ;;
    esac
else
    exit 0
fi

if [ "$integrate" = true ]; then
    desktop_src="$(find "$APPDIR" -maxdepth 4 -name '*.desktop' -print -quit || true)"
    icon_src="$(find "$APPDIR" -name 'openmoxy_icon.svg' -o -name 'openmoxy.svg' -o -name '*.svg' 2>/dev/null | head -n 1 || true)"

    if [ -n "$desktop_src" ]; then
        mkdir -p "$APPS_DIR" "$ICON_DIR"
        cp "$desktop_src" "$APPS_DIR/OpenMoxy.desktop"

        esc_appimage="$(printf '%s' "$APPIMAGE" | sed 's/[&\]/\\&/g')"
        sed -i "s#^Exec=.*#Exec=${esc_appimage}#" "$APPS_DIR/OpenMoxy.desktop"

        if [ -n "$icon_src" ]; then
            cp "$icon_src" "$ICON_DIR/openmoxy_icon.svg"
            esc_icon="$(printf '%s' "$ICON_DIR/openmoxy_icon.svg" | sed 's/[&\]/\\&/g')"
            sed -i "s#^Icon=.*#Icon=${esc_icon}#" "$APPS_DIR/OpenMoxy.desktop"
        fi

        update-desktop-database "$APPS_DIR" >/dev/null 2>&1 || true
    fi
fi

touch "$MARKER"
