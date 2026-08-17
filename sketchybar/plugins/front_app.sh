#!/usr/bin/env bash

ICON_MAP_FN="$HOME/.config/sketchybar/plugins/icon_map.sh"

case "$SENDER" in
  "mouse.entered")
    sketchybar --set front_app popup.drawing=on
    ;;
  "mouse.exited.global")
    sketchybar --set front_app popup.drawing=off
    ;;
  *)
    APP_NAME="$INFO"
    if [ -z "$APP_NAME" ]; then
      APP_NAME=$(osascript -e 'tell application "System Events" to name of first process whose frontmost is true' 2>/dev/null)
    fi

    if [ -f "$ICON_MAP_FN" ]; then
      ICON=$("$ICON_MAP_FN" "$APP_NAME" 2>/dev/null)
    else
      ICON=""
    fi
    if [ -z "$ICON" ]; then ICON=""; fi

    DISPLAY_NAME="$APP_NAME"
    if [ ${#DISPLAY_NAME} -gt 14 ]; then
      DISPLAY_NAME="${DISPLAY_NAME:0:12}…"
    fi

    sketchybar --set "$NAME" icon="$ICON" label="$DISPLAY_NAME"

    # Cores
    MAUVE=0xffcba6f7
    GREEN=0xffa6e3a1
    BLUE=0xff89b4fa
    PEACH=0xfffab387
    YELLOW=0xfff9e2af
    RED=0xfff38ba8
    TEXT=0xffcdd6f4

    # Configuração Contextual das Ações
    case "$APP_NAME" in
      *"Xcode"*)
        A1_ICON="🔨" A1_LABEL="Compilar & Rodar (⌘R)" A1_COLOR=$GREEN
        A1_CMD="osascript -e 'tell application \"Xcode\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using command down'"

        A2_ICON="🧪" A2_LABEL="Rodar Testes (⌘U)" A2_COLOR=$BLUE
        A2_CMD="osascript -e 'tell application \"Xcode\" to activate' -e 'tell application \"System Events\" to keystroke \"u\" using command down'"

        A3_ICON="🧹" A3_LABEL="Clean Build (⇧⌘K)" A3_COLOR=$YELLOW
        A3_CMD="osascript -e 'tell application \"Xcode\" to activate' -e 'tell application \"System Events\" to keystroke \"k\" using {command down, shift down}'"

        A4_ICON="🛑" A4_LABEL="Parar Execução (⌘.)" A4_COLOR=$RED
        A4_CMD="osascript -e 'tell application \"Xcode\" to activate' -e 'tell application \"System Events\" to keystroke \".\" using command down'"
        ;;

      *"Zen"*|*"Safari"*|*"Chrome"*|*"Arc"*|*"Brave"*|*"Firefox"*)
        A1_ICON="📋" A1_LABEL="Copiar URL da Aba" A1_COLOR=$BLUE
        A1_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"l\" using command down' -e 'delay 0.1' -e 'tell application \"System Events\" to keystroke \"c\" using command down'"

        A2_ICON="🔄" A2_LABEL="Hard Reload (⇧⌘R)" A2_COLOR=$GREEN
        A2_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using {command down, shift down}'"

        A3_ICON="🕵️" A3_LABEL="Janela Privada (⇧⌘P)" A3_COLOR=$MAUVE
        A3_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using {command down, shift down}' 2>/dev/null || osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"n\" using {command down, shift down}'"

        A4_ICON="🛠️" A4_LABEL="Inspecionar (⌥⌘I)" A4_COLOR=$PEACH
        A4_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"i\" using {command down, option down}'"
        ;;

      *"Cursor"*|*"Antigravity"*|*"Zed"*|*"Code"*|*"Visual Studio Code"*)
        A1_ICON="🔍" A1_LABEL="Buscar Arquivo (⌘P)" A1_COLOR=$BLUE
        A1_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using command down'"

        A2_ICON="⚡" A2_LABEL="Command Palette (⇧⌘P)" A2_COLOR=$MAUVE
        A2_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using {command down, shift down}'"

        A3_ICON="💬" A3_LABEL="AI Chat (⌘L / ⌘I)" A3_COLOR=$GREEN
        A3_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"l\" using command down' 2>/dev/null || osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"i\" using command down'"

        A4_ICON="💻" A4_LABEL="Alternar Terminal (⌃`)" A4_COLOR=$PEACH
        A4_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"\`\" using control down'"
        ;;

      *"Ghostty"*|*"Warp"*|*"Terminal"*|*"iTerm"*)
        A1_ICON="🆕" A1_LABEL="Nova Aba (⌘T)" A1_COLOR=$GREEN
        A1_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"t\" using command down'"

        A2_ICON="🧹" A2_LABEL="Limpar Terminal (⌘K)" A2_COLOR=$YELLOW
        A2_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"k\" using command down'"

        A3_ICON="🗔" A3_LABEL="Split Vertical (⌘D)" A3_COLOR=$BLUE
        A3_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"d\" using command down'"

        A4_ICON="🐙" A4_LABEL="Git Status Rápido" A4_COLOR=$MAUVE
        A4_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"git status\n\"'"
        ;;

      *"Spotify"*)
        A1_ICON="💚" A1_LABEL="Curtir Música Atual" A1_COLOR=$GREEN
        A1_CMD="osascript -e 'tell application \"Spotify\" to activate' -e 'tell application \"System Events\" to keystroke \"s\" using {command down, shift down}'"

        A2_ICON="🔀" A2_LABEL="Modo Aleatório (Shuffle)" A2_COLOR=$BLUE
        A2_CMD="osascript -e 'tell application \"Spotify\" to set shuffling to not shuffling'"

        A3_ICON="🔁" A3_LABEL="Modo Repetir (Repeat)" A3_COLOR=$MAUVE
        A3_CMD="osascript -e 'tell application \"Spotify\" to set repeating to not repeating'"

        A4_ICON="⏭️" A4_LABEL="Próxima Faixa" A4_COLOR=$PEACH
        A4_CMD="osascript -e 'tell application \"Spotify\" to next track'"
        ;;

      *"Finder"*)
        A1_ICON="⬇️" A1_LABEL="Abrir Downloads" A1_COLOR=$BLUE
        A1_CMD="open ~/Downloads"

        A2_ICON="🏠" A2_LABEL="Pasta do Usuário (~)" A2_COLOR=$MAUVE
        A2_CMD="open ~"

        A3_ICON="👁️" A3_LABEL="Arquivos Ocultos (⇧⌘.)" A3_COLOR=$PEACH
        A3_CMD="osascript -e 'tell application \"Finder\" to activate' -e 'tell application \"System Events\" to keystroke \".\" using {command down, shift down}'"

        A4_ICON="🗑️" A4_LABEL="Esvaziar Lixeira" A4_COLOR=$RED
        A4_CMD="osascript -e 'tell application \"Finder\" to empty trash'"
        ;;

      *)
        A1_ICON="ℹ️" A1_LABEL="App: $APP_NAME" A1_COLOR=$MAUVE
        A1_CMD=""

        A2_ICON="🗔" A2_LABEL="Ocultar Janela (⌘H)" A2_COLOR=$BLUE
        A2_CMD="osascript -e 'tell application \"System Events\" to keystroke \"h\" using command down'"

        A3_ICON="🔍" A3_LABEL="Localizar no Finder" A3_COLOR=$PEACH
        A3_CMD="open -R \"/Applications/$APP_NAME.app\" 2>/dev/null || true"

        A4_ICON="❌" A4_LABEL="Encerrar App (⌘Q)" A4_COLOR=$RED
        A4_CMD="osascript -e 'tell application \"$APP_NAME\" to quit'"
        ;;
    esac

    # Atualiza as 4 Ações Contextuais no Popup
    sketchybar --set front_app.a1 icon="$A1_ICON" icon.color="$A1_COLOR" label="$A1_LABEL" click_script="$A1_CMD; sketchybar --set front_app popup.drawing=off" \
               --set front_app.a2 icon="$A2_ICON" icon.color="$A2_COLOR" label="$A2_LABEL" click_script="$A2_CMD; sketchybar --set front_app popup.drawing=off" \
               --set front_app.a3 icon="$A3_ICON" icon.color="$A3_COLOR" label="$A3_LABEL" click_script="$A3_CMD; sketchybar --set front_app popup.drawing=off" \
               --set front_app.a4 icon="$A4_ICON" icon.color="$A4_COLOR" label="$A4_LABEL" click_script="$A4_CMD; sketchybar --set front_app popup.drawing=off"
    ;;
esac
