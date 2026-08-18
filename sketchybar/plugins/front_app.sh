#!/usr/bin/env bash

case "$SENDER" in
  "mouse.entered")
    touch /tmp/sketchybar_popup_open
    sketchybar --set ollama popup.drawing=off \
               --set git popup.drawing=off \
               --set battery popup.drawing=off \
               --set network popup.drawing=off \
               --set volume popup.drawing=off \
               --set media.title popup.drawing=off \
               --set front_app popup.drawing=on
    exit 0
    ;;
  "mouse.exited"|"mouse.exited.global")
    rm -f /tmp/sketchybar_popup_open
    sketchybar --set front_app popup.drawing=off
    exit 0
    ;;
esac

ICON_MAP_FN="$HOME/.config/sketchybar/plugins/icon_map.sh"

APP_NAME="$INFO"
if [ -z "$APP_NAME" ]; then
  APP_NAME="Finder"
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

# Cores Catppuccin Mocha
MAUVE=0xffcba6f7
GREEN=0xffa6e3a1
BLUE=0xff89b4fa
PEACH=0xfffab387
YELLOW=0xfff9e2af
RED=0xfff38ba8
TEAL=0xff94e2d5
SKY=0xff89dceb
LAVENDER=0xffb4befe
TEXT=0xffcdd6f4

case "$APP_NAME" in
  # --------------------------------------------------------------------------
  # 󱙺 IA & Modelos Locais
  # --------------------------------------------------------------------------
  *"LM Studio"*)
    A1_ICON="󰚩" A1_LABEL="Trocar Modelo (⌘L)" A1_COLOR=$TEAL
    A1_CMD="osascript -e 'tell application \"LM Studio\" to activate' -e 'tell application \"System Events\" to keystroke \"l\" using command down'"

    A2_ICON="󰏖" A2_LABEL="Novo Chat Limpo (⌘N)" A2_COLOR=$GREEN
    A2_CMD="osascript -e 'tell application \"LM Studio\" to activate' -e 'tell application \"System Events\" to keystroke \"n\" using command down'"

    A3_ICON="󰚌" A3_LABEL="Liberar VRAM (Ejetar)" A3_COLOR=$RED
    A3_CMD="for m in \$(ollama ps 2>/dev/null | awk 'NR>1 {print \$1}'); do ollama stop \"\$m\"; done; sketchybar --trigger ollama"

    A4_ICON="󰒓" A4_LABEL="Ajustes / Servidor Local" A4_COLOR=$MAUVE
    A4_CMD="osascript -e 'tell application \"LM Studio\" to activate' -e 'tell application \"System Events\" to keystroke \",\" using command down'"
    ;;

  *"Claude"*)
    A1_ICON="󰏖" A1_LABEL="Nova Conversa (⌘N)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"Claude\" to activate' -e 'tell application \"System Events\" to keystroke \"n\" using command down'"

    A2_ICON="󰈞" A2_LABEL="Buscar Histórico (⌘K)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"Claude\" to activate' -e 'tell application \"System Events\" to keystroke \"k\" using command down'"

    A3_ICON="󰘳" A3_LABEL="Painel de Projetos" A3_COLOR=$MAUVE
    A3_CMD="osascript -e 'tell application \"Claude\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using {command down, shift down}'"

    A4_ICON="󰒓" A4_LABEL="Configurações (⌘,)" A4_COLOR=$PEACH
    A4_CMD="osascript -e 'tell application \"Claude\" to activate' -e 'tell application \"System Events\" to keystroke \",\" using command down'"
    ;;

  # --------------------------------------------------------------------------
  # 🍎 Desenvolvimento Swift & Apple
  # --------------------------------------------------------------------------
  *"Xcode"*)
    A1_ICON="󰐊" A1_LABEL="Compilar & Rodar (⌘R)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"Xcode\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using command down'"

    A2_ICON="󰙨" A2_LABEL="Rodar Testes (⌘U)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"Xcode\" to activate' -e 'tell application \"System Events\" to keystroke \"u\" using command down'"

    A3_ICON="󰃢" A3_LABEL="Clean Build (⇧⌘K)" A3_COLOR=$YELLOW
    A3_CMD="osascript -e 'tell application \"Xcode\" to activate' -e 'tell application \"System Events\" to keystroke \"k\" using {command down, shift down}'"

    A4_ICON="󰓛" A4_LABEL="Parar Execução (⌘.)" A4_COLOR=$RED
    A4_CMD="osascript -e 'tell application \"Xcode\" to activate' -e 'tell application \"System Events\" to keystroke \".\" using command down'"
    ;;

  *"Simulator"*)
    A1_ICON="󰹑" A1_LABEL="Screenshot do Simulador (⌘S)" A1_COLOR=$BLUE
    A1_CMD="osascript -e 'tell application \"Simulator\" to activate' -e 'tell application \"System Events\" to keystroke \"s\" using command down'"

    A2_ICON="󱂵" A2_LABEL="Tela Inicial / Home (⇧⌘H)" A2_COLOR=$MAUVE
    A2_CMD="osascript -e 'tell application \"Simulator\" to activate' -e 'tell application \"System Events\" to keystroke \"h\" using {command down, shift down}'"

    A3_ICON="󰑐" A3_LABEL="Girar Orientação (⌘←/→)" A3_COLOR=$GREEN
    A3_CMD="osascript -e 'tell application \"Simulator\" to activate' -e 'tell application \"System Events\" to key code 123 using command down'"

    A4_ICON="󰃢" A4_LABEL="Resetar Conteúdo e Ajustes" A4_COLOR=$RED
    A4_CMD="osascript -e 'tell application \"Simulator\" to activate' -e 'tell application \"System Events\" to click menu item \"Erase All Content and Settings…\" of menu \"Device\" of menu bar 1' 2>/dev/null || true"
    ;;

  *"Instruments"*)
    A1_ICON="󰐊" A1_LABEL="Gravar Perfil / Trace (⌘R)" A1_COLOR=$RED
    A1_CMD="osascript -e 'tell application \"Instruments\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using command down'"

    A2_ICON="󰓛" A2_LABEL="Parar Gravação (⌘.)" A2_COLOR=$YELLOW
    A2_CMD="osascript -e 'tell application \"Instruments\" to activate' -e 'tell application \"System Events\" to keystroke \".\" using command down'"

    A3_ICON="󰙨" A3_LABEL="Análise de Memória (Leaks)" A3_COLOR=$BLUE
    A3_CMD="osascript -e 'tell application \"Instruments\" to activate' -e 'tell application \"System Events\" to keystroke \"f\" using command down'"

    A4_ICON="󰉏" A4_LABEL="Exportar Relatório" A4_COLOR=$MAUVE
    A4_CMD="osascript -e 'tell application \"Instruments\" to activate' -e 'tell application \"System Events\" to keystroke \"s\" using command down'"
    ;;

  *"SwiftPM"*|*"Catalog"*)
    A1_ICON="󰈞" A1_LABEL="Buscar Pacotes Swift (⌘F)" A1_COLOR=$BLUE
    A1_CMD="osascript -e 'tell application \"SwiftPM Catalog\" to activate' -e 'tell application \"System Events\" to keystroke \"f\" using command down' 2>/dev/null || true"

    A2_ICON="󰅪" A2_LABEL="Copiar Dependência" A2_COLOR=$GREEN
    A2_CMD="osascript -e 'tell application \"SwiftPM Catalog\" to activate' -e 'tell application \"System Events\" to keystroke \"c\" using command down' 2>/dev/null || true"

    A3_ICON="󰄬" A3_LABEL="Ver Pacotes Salvos" A3_COLOR=$MAUVE
    A3_CMD="osascript -e 'tell application \"SwiftPM Catalog\" to activate' -e 'tell application \"System Events\" to keystroke \"1\" using command down' 2>/dev/null || true"

    A4_ICON="󰑐" A4_LABEL="Atualizar Catálogo (⌘R)" A4_COLOR=$SKY
    A4_CMD="osascript -e 'tell application \"SwiftPM Catalog\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using command down' 2>/dev/null || true"
    ;;

  # --------------------------------------------------------------------------
  # 📱 iPhone Mirroring
  # --------------------------------------------------------------------------
  *"iPhone Mirroring"*|*"Espelhamento"*)
    A1_ICON="󱂵" A1_LABEL="Início / Home (⌘1)" A1_COLOR=$BLUE
    A1_CMD="osascript -e 'tell application \"iPhone Mirroring\" to activate' -e 'tell application \"System Events\" to keystroke \"1\" using command down'"

    A2_ICON="󰖯" A2_LABEL="Troca de Apps (⌘2)" A2_COLOR=$MAUVE
    A2_CMD="osascript -e 'tell application \"iPhone Mirroring\" to activate' -e 'tell application \"System Events\" to keystroke \"2\" using command down'"

    A3_ICON="󰈞" A3_LABEL="Spotlight iPhone (⌘3)" A3_COLOR=$GREEN
    A3_CMD="osascript -e 'tell application \"iPhone Mirroring\" to activate' -e 'tell application \"System Events\" to keystroke \"3\" using command down'"

    A4_ICON="󰌾" A4_LABEL="Bloquear iPhone" A4_COLOR=$PEACH
    A4_CMD="osascript -e 'tell application \"iPhone Mirroring\" to activate' -e 'tell application \"System Events\" to keystroke \"l\" using {command down, control down}' 2>/dev/null || true"
    ;;

  # --------------------------------------------------------------------------
  # 🚀 JetBrains IDEs (CLion, IntelliJ, PyCharm, WebStorm)
  # --------------------------------------------------------------------------
  *"CLion"*)
    A1_ICON="󰐊" A1_LABEL="Compilar & Rodar (⌃R)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"CLion\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using control down'"

    A2_ICON="󰃢" A2_LABEL="Build Target (⌘F9)" A2_COLOR=$YELLOW
    A2_CMD="osascript -e 'tell application \"CLion\" to activate' -e 'tell application \"System Events\" to key code 101 using command down'"

    A3_ICON="󰙨" A3_LABEL="Debugger C/C++ (⌃D)" A3_COLOR=$BLUE
    A3_CMD="osascript -e 'tell application \"CLion\" to activate' -e 'tell application \"System Events\" to keystroke \"d\" using control down'"

    A4_ICON="󰘳" A4_LABEL="Search Everywhere (⇧⇧)" A4_COLOR=$MAUVE
    A4_CMD="osascript -e 'tell application \"CLion\" to activate' -e 'tell application \"System Events\" to keystroke \"a\" using {command down, shift down}'"
    ;;

  *"IntelliJ IDEA"*|*"IDEA"*)
    A1_ICON="󰐊" A1_LABEL="Run App (⌃R)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"IntelliJ IDEA\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using control down' 2>/dev/null || osascript -e 'tell application \"IntelliJ IDEA CE\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using control down'"

    A2_ICON="󰙨" A2_LABEL="Run Tests (⌃⇧R)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"IntelliJ IDEA\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using {control down, shift down}' 2>/dev/null || true"

    A3_ICON="󰃢" A3_LABEL="Build Project (⌘F9)" A3_COLOR=$YELLOW
    A3_CMD="osascript -e 'tell application \"IntelliJ IDEA\" to activate' -e 'tell application \"System Events\" to key code 101 using command down' 2>/dev/null || true"

    A4_ICON="󰘳" A4_LABEL="Search Everywhere (⇧⇧)" A4_COLOR=$MAUVE
    A4_CMD="osascript -e 'tell application \"IntelliJ IDEA\" to activate' -e 'tell application \"System Events\" to keystroke \"a\" using {command down, shift down}' 2>/dev/null || true"
    ;;

  *"PyCharm"*)
    A1_ICON="󰐊" A1_LABEL="Executar Script (⌃R)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"PyCharm\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using control down' 2>/dev/null || osascript -e 'tell application \"PyCharm CE\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using control down'"

    A2_ICON="󰙨" A2_LABEL="Debug Python (⌃D)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"PyCharm\" to activate' -e 'tell application \"System Events\" to keystroke \"d\" using control down' 2>/dev/null || true"

    A3_ICON="󰆍" A3_LABEL="Python Console" A3_COLOR=$PEACH
    A3_CMD="osascript -e 'tell application \"PyCharm\" to activate' -e 'tell application \"System Events\" to keystroke \"e\" using {option down, shift down}' 2>/dev/null || true"

    A4_ICON="󰘳" A4_LABEL="Search Everywhere (⇧⇧)" A4_COLOR=$MAUVE
    A4_CMD="osascript -e 'tell application \"PyCharm\" to activate' -e 'tell application \"System Events\" to keystroke \"a\" using {command down, shift down}' 2>/dev/null || true"
    ;;

  *"WebStorm"*)
    A1_ICON="󰐊" A1_LABEL="Run / Start (⌃R)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"WebStorm\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using control down'"

    A2_ICON="󰙨" A2_LABEL="Rodar Testes (⌃⇧R)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"WebStorm\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using {control down, shift down}'"

    A3_ICON="󰘐" A3_LABEL="Reformat Code (⌥⌘L)" A3_COLOR=$SKY
    A3_CMD="osascript -e 'tell application \"WebStorm\" to activate' -e 'tell application \"System Events\" to keystroke \"l\" using {command down, option down}'"

    A4_ICON="󰘳" A4_LABEL="Search Everywhere (⇧⇧)" A4_COLOR=$MAUVE
    A4_CMD="osascript -e 'tell application \"WebStorm\" to activate' -e 'tell application \"System Events\" to keystroke \"a\" using {command down, shift down}'"
    ;;

  # --------------------------------------------------------------------------
  # 💻 Editores & Terminais
  # --------------------------------------------------------------------------
  *"Cursor"*|*"Antigravity"*|*"Zed"*|*"Code"*|*"Visual Studio Code"*)
    A1_ICON="󰈞" A1_LABEL="Buscar Arquivo (⌘P)" A1_COLOR=$BLUE
    A1_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using command down'"

    A2_ICON="󰘳" A2_LABEL="Command Palette (⇧⌘P)" A2_COLOR=$MAUVE
    A2_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using {command down, shift down}'"

    A3_ICON="󱙺" A3_LABEL="AI Chat (⌘L / ⌘I)" A3_COLOR=$TEAL
    A3_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"l\" using command down' 2>/dev/null || osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"i\" using command down'"

    A4_ICON="󰆍" A4_LABEL="Alternar Terminal" A4_COLOR=$PEACH
    A4_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to key code 50 using control down'"
    ;;

  *"Ghostty"*|*"Warp"*|*"Terminal"*|*"iTerm"*)
    A1_ICON="󰐕" A1_LABEL="Nova Aba (⌘T)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"t\" using command down'"

    A2_ICON="󰃢" A2_LABEL="Limpar Terminal (⌘K)" A2_COLOR=$YELLOW
    A2_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"k\" using command down'"

    A3_ICON="󰤼" A3_LABEL="Split Vertical (⌘D)" A3_COLOR=$BLUE
    A3_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"d\" using command down'"

    A4_ICON="" A4_LABEL="Git Status Rápido" A4_COLOR=$MAUVE
    A4_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"git status\"' -e 'tell application \"System Events\" to key code 36'"
    ;;

  *"GitHub Desktop"*)
    A1_ICON="󰛃" A1_LABEL="Fetch / Pull Origem (⌘⇧P)" A1_COLOR=$BLUE
    A1_CMD="osascript -e 'tell application \"GitHub Desktop\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using {command down, shift down}'"

    A2_ICON="" A2_LABEL="Nova Branch (⌘⇧N)" A2_COLOR=$GREEN
    A2_CMD="osascript -e 'tell application \"GitHub Desktop\" to activate' -e 'tell application \"System Events\" to keystroke \"n\" using {command down, shift down}'"

    A3_ICON="󰈞" A3_LABEL="Histórico de Commits (⌘2)" A3_COLOR=$MAUVE
    A3_CMD="osascript -e 'tell application \"GitHub Desktop\" to activate' -e 'tell application \"System Events\" to keystroke \"2\" using command down'"

    A4_ICON="󰆍" A4_LABEL="Abrir no Terminal" A4_COLOR=$PEACH
    A4_CMD="osascript -e 'tell application \"GitHub Desktop\" to activate' -e 'tell application \"System Events\" to keystroke \"t\" using {command down, control down}'"
    ;;

  # --------------------------------------------------------------------------
  # 🐳 DevOps & Bancos de Dados
  # --------------------------------------------------------------------------
  *"Docker"*|*"OrbStack"*)
    A1_ICON="󰐊" A1_LABEL="Iniciar Containers" A1_COLOR=$GREEN
    A1_CMD="docker start \$(docker ps -a -q) 2>/dev/null || true"

    A2_ICON="󰓛" A2_LABEL="Parar Containers" A2_COLOR=$YELLOW
    A2_CMD="docker stop \$(docker ps -q) 2>/dev/null || true"

    A3_ICON="󰃢" A3_LABEL="Limpar Resíduos (Prune)" A3_COLOR=$RED
    A3_CMD="docker system prune -f 2>/dev/null || true"

    A4_ICON="󰆍" A4_LABEL="Terminal Docker" A4_COLOR=$BLUE
    A4_CMD="open -a Terminal"
    ;;

  *"Postman"*|*"Insomnia"*|*"Bruno"*)
    A1_ICON="󰐊" A1_LABEL="Enviar Request (⌘↵)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to key code 36 using command down'"

    A2_ICON="󰏖" A2_LABEL="Nova Aba / Request (⌘T)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"t\" using command down'"

    A3_ICON="󰈞" A3_LABEL="Busca de Coleção (⌘P)" A3_COLOR=$MAUVE
    A3_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using command down'"

    A4_ICON="󰅪" A4_LABEL="Copiar como cURL" A4_COLOR=$PEACH
    A4_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"c\" using {command down, shift down}' 2>/dev/null || true"
    ;;

  *"TablePlus"*|*"DBeaver"*|*"DataGrip"*)
    A1_ICON="󰐊" A1_LABEL="Executar SQL (⌘↵)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to key code 36 using command down'"

    A2_ICON="󰏖" A2_LABEL="Nova Query SQL (⌘T)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"t\" using command down'"

    A3_ICON="󰑐" A3_LABEL="Recarregar Tabelas (⌘R)" A3_COLOR=$SKY
    A3_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using command down'"

    A4_ICON="󰈞" A4_LABEL="Filtrar Estrutura (⌘P)" A4_COLOR=$MAUVE
    A4_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using command down'"
    ;;

  # --------------------------------------------------------------------------
  # 🌐 Navegadores
  # --------------------------------------------------------------------------
  *"Zen"*|*"Safari"*|*"Chrome"*|*"Google Chrome"*|*"Arc"*|*"Brave"*|*"Firefox"*)
    A1_ICON="󰅪" A1_LABEL="Copiar Link da Aba" A1_COLOR=$BLUE
    A1_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"l\" using command down' -e 'delay 0.1' -e 'tell application \"System Events\" to keystroke \"c\" using command down'"

    A2_ICON="󰑐" A2_LABEL="Hard Reload (⇧⌘R)" A2_COLOR=$GREEN
    A2_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using {command down, shift down}'"

    A3_ICON="󰈮" A3_LABEL="Janela Privada" A3_COLOR=$MAUVE
    A3_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using {command down, shift down}'"

    A4_ICON="󰘐" A4_LABEL="Inspecionar (⌥⌘I)" A4_COLOR=$PEACH
    A4_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"i\" using {command down, option down}'"
    ;;

  # --------------------------------------------------------------------------
  # 🎨 Design & Criatividade
  # --------------------------------------------------------------------------
  *"Figma"*|*"Canva"*)
    A1_ICON="󰓏" A1_LABEL="Ajustar à Tela (⇧1)" A1_COLOR=$SKY
    A1_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"1\" using shift down'"

    A2_ICON="󰅪" A2_LABEL="Copiar Estilo / Código (⌥⌘C)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"c\" using {command down, option down}'"

    A3_ICON="󰈞" A3_LABEL="Quick Actions / Plugins (⌘/)" A3_COLOR=$MAUVE
    A3_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"/\" using command down'"

    A4_ICON="󰉏" A4_LABEL="Exportar Seleção (⇧⌘E)" A4_COLOR=$GREEN
    A4_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"e\" using {command down, shift down}'"
    ;;

  *"Preview"*|*"Shottr"*|*"Upscayl"*)
    A1_ICON="󰑐" A1_LABEL="Girar 90° (⌘R)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using command down'"

    A2_ICON="󰘐" A2_LABEL="Ferramentas de Marcação" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"a\" using {command down, shift down}'"

    A3_ICON="󰓏" A3_LABEL="Zoom Real 100% (⌘0)" A3_COLOR=$PEACH
    A3_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"0\" using command down'"

    A4_ICON="󰉏" A4_LABEL="Exportar / Salvar" A4_COLOR=$MAUVE
    A4_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"s\" using {command down, shift down}'"
    ;;

  # --------------------------------------------------------------------------
  # 📝 Notas & Produtividade
  # --------------------------------------------------------------------------
  *"Obsidian"*)
    A1_ICON="󰏖" A1_LABEL="Nova Nota (⌘N)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"Obsidian\" to activate' -e 'tell application \"System Events\" to keystroke \"n\" using command down'"

    A2_ICON="󰘳" A2_LABEL="Quick Switcher (⌘O)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"Obsidian\" to activate' -e 'tell application \"System Events\" to keystroke \"o\" using command down'"

    A3_ICON="󰘐" A3_LABEL="Command Palette (⌘P)" A3_COLOR=$MAUVE
    A3_CMD="osascript -e 'tell application \"Obsidian\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using command down'"

    A4_ICON="󰈞" A4_LABEL="Grafo de Conexões (⌘G)" A4_COLOR=$PEACH
    A4_CMD="osascript -e 'tell application \"Obsidian\" to activate' -e 'tell application \"System Events\" to keystroke \"g\" using command down'"
    ;;

  *"Notion"*)
    A1_ICON="󰏖" A1_LABEL="Nova Página (⌘N)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"Notion\" to activate' -e 'tell application \"System Events\" to keystroke \"n\" using command down'"

    A2_ICON="󰈞" A2_LABEL="Busca Rápida (⌘P / ⌘K)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"Notion\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using command down'"

    A3_ICON="󰑐" A3_LABEL="Recarregar Workspace (⌘R)" A3_COLOR=$YELLOW
    A3_CMD="osascript -e 'tell application \"Notion\" to activate' -e 'tell application \"System Events\" to keystroke \"r\" using command down'"

    A4_ICON="󰘐" A4_LABEL="Alternar Modo Foco" A4_COLOR=$MAUVE
    A4_CMD="osascript -e 'tell application \"Notion\" to activate' -e 'tell application \"System Events\" to keystroke \"\\\" using command down'"
    ;;

  *"Notes"*|*"Notas"*)
    A1_ICON="󰏖" A1_LABEL="Nova Nota (⌘N)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"Notes\" to activate' -e 'tell application \"System Events\" to keystroke \"n\" using command down'"

    A2_ICON="󰈞" A2_LABEL="Buscar Notas (⌥⌘F)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"Notes\" to activate' -e 'tell application \"System Events\" to keystroke \"f\" using {command down, option down}'"

    A3_ICON="󰄬" A3_LABEL="Lista / Checklist (⇧⌘L)" A3_COLOR=$MAUVE
    A3_CMD="osascript -e 'tell application \"Notes\" to activate' -e 'tell application \"System Events\" to keystroke \"l\" using {command down, shift down}'"

    A4_ICON="󰌾" A4_LABEL="Bloquear Nota" A4_COLOR=$PEACH
    A4_CMD="osascript -e 'tell application \"Notes\" to activate' -e 'tell application \"System Events\" to keystroke \"l\" using {command down, option down}' 2>/dev/null || true"
    ;;

  *"Reminders"*|*"Lembretes"*)
    A1_ICON="󰏖" A1_LABEL="Novo Lembrete (⌘N)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"Reminders\" to activate' -e 'tell application \"System Events\" to keystroke \"n\" using command down'"

    A2_ICON="󰥔" A2_LABEL="Definir Data (⌘T)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"Reminders\" to activate' -e 'tell application \"System Events\" to keystroke \"t\" using command down'"

    A3_ICON="󰄬" A3_LABEL="Concluir Lembrete" A3_COLOR=$MAUVE
    A3_CMD="osascript -e 'tell application \"Reminders\" to activate' -e 'tell application \"System Events\" to keystroke \"c\" using command down' 2>/dev/null || true"

    A4_ICON="󰈞" A4_LABEL="Ver Todos de Hoje (⌘1)" A4_COLOR=$PEACH
    A4_CMD="osascript -e 'tell application \"Reminders\" to activate' -e 'tell application \"System Events\" to keystroke \"1\" using command down'"
    ;;

  *"Mail"*)
    A1_ICON="󰏖" A1_LABEL="Novo E-mail (⌘N)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"Mail\" to activate' -e 'tell application \"System Events\" to keystroke \"n\" using command down'"

    A2_ICON="󰑐" A2_LABEL="Checar Mensagens (⇧⌘N)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"Mail\" to activate' -e 'tell application \"System Events\" to keystroke \"n\" using {command down, shift down}'"

    A3_ICON="󰈞" A3_LABEL="Buscar E-mails (⌥⌘F)" A3_COLOR=$MAUVE
    A3_CMD="osascript -e 'tell application \"Mail\" to activate' -e 'tell application \"System Events\" to keystroke \"f\" using {command down, option down}'"

    A4_ICON="󰩹" A4_LABEL="Arquivar E-mail" A4_COLOR=$PEACH
    A4_CMD="osascript -e 'tell application \"Mail\" to activate' -e 'tell application \"System Events\" to keystroke \"y\" using {command down, control down}' 2>/dev/null || true"
    ;;

  *"Freeform"*)
    A1_ICON="󰏖" A1_LABEL="Novo Quadro (⌘N)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"Freeform\" to activate' -e 'tell application \"System Events\" to keystroke \"n\" using command down'"

    A2_ICON="󰘐" A2_LABEL="Adicionar Post-it" A2_COLOR=$YELLOW
    A2_CMD="osascript -e 'tell application \"Freeform\" to activate' -e 'tell application \"System Events\" to keystroke \"s\" using command down' 2>/dev/null || true"

    A3_ICON="󰓏" A3_LABEL="Ajustar Conteúdo (⇧1)" A3_COLOR=$BLUE
    A3_CMD="osascript -e 'tell application \"Freeform\" to activate' -e 'tell application \"System Events\" to keystroke \"1\" using shift down'"

    A4_ICON="󰉏" A4_LABEL="Exportar como PDF" A4_COLOR=$MAUVE
    A4_CMD="osascript -e 'tell application \"Freeform\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using command down'"
    ;;

  *"Passwords"*|*"1Password"*|*"Bitwarden"*)
    A1_ICON="󰈞" A1_LABEL="Buscar Senha (⌘F)" A1_COLOR=$BLUE
    A1_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"f\" using command down'"

    A2_ICON="󰐕" A2_LABEL="Nova Senha / Conta (⌘N)" A2_COLOR=$GREEN
    A2_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"n\" using command down'"

    A3_ICON="󰌾" A3_LABEL="Copiar Código 2FA" A3_COLOR=$YELLOW
    A3_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"t\" using {command down, shift down}' 2>/dev/null || true"

    A4_ICON="󰅪" A4_LABEL="Copiar Senha Atual" A4_COLOR=$MAUVE
    A4_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"c\" using {command down, shift down}' 2>/dev/null || true"
    ;;

  # --------------------------------------------------------------------------
  # 💬 Comunicação & Mensagens
  # --------------------------------------------------------------------------
  *"Discord"*|*"WhatsApp"*|*"Telegram"*|*"Messages"*|*"Slack"*|*"zoom.us"*)
    A1_ICON="󰈞" A1_LABEL="Pular para Canal/Chat (⌘K)" A1_COLOR=$BLUE
    A1_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"k\" using command down'"

    A2_ICON="󰏖" A2_LABEL="Novo Chat / Mensagem (⌘N)" A2_COLOR=$GREEN
    A2_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"n\" using command down'"

    A3_ICON="󰍡" A3_LABEL="Mutar Microfone (⇧⌘M)" A3_COLOR=$RED
    A3_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"m\" using {command down, shift down}'"

    A4_ICON="󰄬" A4_LABEL="Marcar Tudo como Lido" A4_COLOR=$MAUVE
    A4_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to key code 53 using shift down'"
    ;;

  # --------------------------------------------------------------------------
  # 🎧 Mídia, Música & Vídeo
  # --------------------------------------------------------------------------
  *"Spotify"*|*"Music"*)
    A1_ICON="󰋑" A1_LABEL="Curtir Música Atual" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"Spotify\" to activate' -e 'tell application \"System Events\" to keystroke \"s\" using {command down, shift down}' 2>/dev/null || true"

    A2_ICON="󰒝" A2_LABEL="Modo Aleatório (Shuffle)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"Spotify\" to set shuffling to not shuffling' 2>/dev/null || true"

    A3_ICON="󰑖" A3_LABEL="Modo Repetir (Repeat)" A3_COLOR=$MAUVE
    A3_CMD="osascript -e 'tell application \"Spotify\" to set repeating to not repeating' 2>/dev/null || true"

    A4_ICON="󰒭" A4_LABEL="Próxima Faixa" A4_COLOR=$PEACH
    A4_CMD="osascript -e 'tell application \"Spotify\" to next track' 2>/dev/null || true"
    ;;

  *"VLC"*|*"IINA"*|*"QuickTime"*)
    A1_ICON="󰐊" A1_LABEL="Play / Pausar (Espaço)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to key code 49'"

    A2_ICON="󰓏" A2_LABEL="Tela Cheia (⌘F)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"f\" using command down'"

    A3_ICON="󰒭" A3_LABEL="Avançar 10s (⌘→)" A3_COLOR=$SKY
    A3_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to key code 124 using command down'"

    A4_ICON="󰕾" A4_LABEL="Aumentar Volume (⌘↑)" A4_COLOR=$PEACH
    A4_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to key code 126 using command down'"
    ;;

  *"Keynote"*)
    A1_ICON="󰐊" A1_LABEL="Apresentar Slides (⌥⌘P)" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"Keynote\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using {command down, option down}'"

    A2_ICON="󰐕" A2_LABEL="Novo Slide (⌘⇧N)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"Keynote\" to activate' -e 'tell application \"System Events\" to keystroke \"n\" using {command down, shift down}'"

    A3_ICON="󰓏" A3_LABEL="Modo Apresentador" A3_COLOR=$MAUVE
    A3_CMD="osascript -e 'tell application \"Keynote\" to activate' -e 'tell application \"System Events\" to keystroke \"p\" using {command down, shift down}' 2>/dev/null || true"

    A4_ICON="󰉏" A4_LABEL="Exportar como PDF" A4_COLOR=$PEACH
    A4_CMD="osascript -e 'tell application \"Keynote\" to activate' -e 'tell application \"System Events\" to keystroke \"e\" using command down'"
    ;;

  *"Steam"*|*"GameHub"*)
    A1_ICON="󰊴" A1_LABEL="Abrir Minha Biblioteca" A1_COLOR=$BLUE
    A1_CMD="open steam://nav/games 2>/dev/null || open -a \"$APP_NAME\""

    A2_ICON="󰓏" A2_LABEL="Big Picture Mode" A2_COLOR=$MAUVE
    A2_CMD="open steam://open/bigpicture 2>/dev/null || true"

    A3_ICON="󰈞" A3_LABEL="Loja de Jogos" A3_COLOR=$GREEN
    A3_CMD="open steam://store 2>/dev/null || true"

    A4_ICON="󰅙" A4_LABEL="Encerrar App (⌘Q)" A4_COLOR=$RED
    A4_CMD="osascript -e 'tell application \"$APP_NAME\" to quit'"
    ;;

  # --------------------------------------------------------------------------
  # 🗂️ Sistema & Utilitários
  # --------------------------------------------------------------------------
  *"Finder"*)
    A1_ICON="󰉍" A1_LABEL="Abrir Downloads" A1_COLOR=$BLUE
    A1_CMD="open ~/Downloads"

    A2_ICON="󱂵" A2_LABEL="Pasta do Usuário (~)" A2_COLOR=$MAUVE
    A2_CMD="open ~"

    A3_ICON="󰈈" A3_LABEL="Arquivos Ocultos (⇧⌘.)" A3_COLOR=$PEACH
    A3_CMD="osascript -e 'tell application \"Finder\" to activate' -e 'tell application \"System Events\" to keystroke \".\" using {command down, shift down}'"

    A4_ICON="󰩹" A4_LABEL="Esvaziar Lixeira" A4_COLOR=$RED
    A4_CMD="osascript -e 'tell application \"Finder\" to empty trash'"
    ;;

  *"System Settings"*|*"Preferências"*)
    A1_ICON="󰒓" A1_LABEL="Aparência & Tema" A1_COLOR=$MAUVE
    A1_CMD="open 'x-apple.systempreferences:com.apple.Appearance-Settings.extension'"

    A2_ICON="󰖩" A2_LABEL="Rede & Wi-Fi" A2_COLOR=$SKY
    A2_CMD="open 'x-apple.systempreferences:com.apple.Network-Settings.extension'"

    A3_ICON="󰕾" A3_LABEL="Ajustes de Áudio" A3_COLOR=$PEACH
    A3_CMD="open 'x-apple.systempreferences:com.apple.Sound-Settings.extension'"

    A4_ICON="󰁹" A4_LABEL="Ajustes de Bateria" A4_COLOR=$GREEN
    A4_CMD="open 'x-apple.systempreferences:com.apple.Battery-Settings.extension'"
    ;;

  *"Keka"*|*"Pearcleaner"*|*"Dropzone"*)
    A1_ICON="󰃢" A1_LABEL="Limpar / Escanear" A1_COLOR=$GREEN
    A1_CMD="osascript -e 'tell application \"$APP_NAME\" to activate'"

    A2_ICON="󰉋" A2_LABEL="Abrir /Applications" A2_COLOR=$BLUE
    A2_CMD="open /Applications"

    A3_ICON="󰈞" A3_LABEL="Verificar Atualizações" A3_COLOR=$MAUVE
    A3_CMD="osascript -e 'tell application \"$APP_NAME\" to activate' -e 'tell application \"System Events\" to keystroke \"u\" using command down' 2>/dev/null || true"

    A4_ICON="󰅙" A4_LABEL="Encerrar App (⌘Q)" A4_COLOR=$RED
    A4_CMD="osascript -e 'tell application \"$APP_NAME\" to quit'"
    ;;

  # --------------------------------------------------------------------------
  # ⚙️ Padrão Universal para Qualquer Outro App
  # --------------------------------------------------------------------------
  *)
    A1_ICON="󰘔" A1_LABEL="App: $APP_NAME" A1_COLOR=$MAUVE
    A1_CMD=""

    A2_ICON="󰖯" A2_LABEL="Ocultar Janela (⌘H)" A2_COLOR=$BLUE
    A2_CMD="osascript -e 'tell application \"System Events\" to keystroke \"h\" using command down'"

    A3_ICON="󰍉" A3_LABEL="Localizar no Finder" A3_COLOR=$PEACH
    A3_CMD="open -R \"/Applications/$APP_NAME.app\" 2>/dev/null || true"

    A4_ICON="󰅙" A4_LABEL="Encerrar App (⌘Q)" A4_COLOR=$RED
    A4_CMD="osascript -e 'tell application \"$APP_NAME\" to quit'"
    ;;
esac

# Atualiza o item principal e as 4 ações contextuais
sketchybar --set front_app icon="$ICON" label="$DISPLAY_NAME" \
           --set front_app.a1 icon="$A1_ICON" icon.color="$A1_COLOR" label="$A1_LABEL" click_script="$A1_CMD; sketchybar --set front_app popup.drawing=off" \
           --set front_app.a2 icon="$A2_ICON" icon.color="$A2_COLOR" label="$A2_LABEL" click_script="$A2_CMD; sketchybar --set front_app popup.drawing=off" \
           --set front_app.a3 icon="$A3_ICON" icon.color="$A3_COLOR" label="$A3_LABEL" click_script="$A3_CMD; sketchybar --set front_app popup.drawing=off" \
           --set front_app.a4 icon="$A4_ICON" icon.color="$A4_COLOR" label="$A4_LABEL" click_script="$A4_CMD; sketchybar --set front_app popup.drawing=off"
