#!/usr/bin/env bash

# ==============================================================================
# Mac Customization Master Installer Script - DalPra0
# Aplica a camada de personalização visual completa (SketchyBar, Borders,
# Starship, HyperKey, BoringNotch, etc.)
# ==============================================================================

set -e

BOLD="$(tput bold 2>/dev/null || echo '')"
GREEN="$(tput setaf 2 2>/dev/null || echo '')"
YELLOW="$(tput setaf 3 2>/dev/null || echo '')"
BLUE="$(tput setaf 4 2>/dev/null || echo '')"
RESET="$(tput sgr0 2>/dev/null || echo '')"

info() { echo "${BLUE}${BOLD}[INFO]${RESET} $1"; }
success() { echo "${GREEN}${BOLD}[OK]${RESET} $1"; }
warn() { echo "${YELLOW}${BOLD}[AVISO]${RESET} $1"; }

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo ""
echo "${BOLD}====================================================${RESET}"
echo "${BOLD}     Iniciando Automação de Customização do Mac     ${RESET}"
echo "${BOLD}====================================================${RESET}"
echo ""

# 1. Instalar Ferramentas e Fontes de Customização
info "1/5 Instalando ferramentas visuais e Nerd Fonts via Brewfile..."
brew update
if [[ -f "$SCRIPT_DIR/Brewfile" ]]; then
    brew bundle --file="$SCRIPT_DIR/Brewfile" || warn "Alguns pacotes podem ter tido avisos."
    success "Ferramentas e fontes instaladas!"
fi

# 2. Aplicar Starship Prompt
info "2/5 Aplicando tema do Starship Prompt..."
mkdir -p "$HOME/.config"
cp "$SCRIPT_DIR/starship/starship.toml" "$HOME/.config/starship.toml"
success "Tema do Starship aplicado (~/.config/starship.toml)!"

# 3. Aplicar Bordas de Janela (Borders)
info "3/5 Configurando Borders (destaque de janela ativa com bordas neon)..."
mkdir -p "$HOME/.config/borders"
cp "$SCRIPT_DIR/borders/bordersrc" "$HOME/.config/borders/bordersrc"
chmod +x "$HOME/.config/borders/bordersrc"

# Iniciar serviço do Borders
brew services restart borders &>/dev/null || true
success "Borders configurado e iniciado!"

# 4. Aplicar Karabiner Hyper Key (Caps Lock)
info "4/5 Configurando Hyper Key no Caps Lock via Karabiner-Elements..."
mkdir -p "$HOME/.config/karabiner"
cp "$SCRIPT_DIR/karabiner/karabiner.json" "$HOME/.config/karabiner/karabiner.json"
success "Hyper Key configurada em ~/.config/karabiner/karabiner.json!"

# 5. Aplicar SketchyBar
info "5/5 Configurando SketchyBar (Barra Superior)..."
mkdir -p "$HOME/.config/sketchybar"
cp "$SCRIPT_DIR/sketchybar/sketchybarrc" "$HOME/.config/sketchybar/sketchybarrc"
chmod +x "$HOME/.config/sketchybar/sketchybarrc"

# Iniciar serviço do SketchyBar
brew services restart sketchybar &>/dev/null || true
success "SketchyBar configurado e iniciado!"

# 6. Preferências Visuais do macOS
info "Aplicando preferências visuais recomendadas do macOS..."
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0.3
defaults write com.apple.dock tilesize -int 36
defaults write com.apple.finder AppleShowAllFiles -bool true

killall Dock Finder &>/dev/null || true

echo ""
echo "${GREEN}${BOLD}====================================================${RESET}"
echo "${GREEN}${BOLD} 🎉 Customização Visual Concluída com Sucesso!       ${RESET}"
echo "${GREEN}${BOLD}====================================================${RESET}"
echo ""
echo "Recursos Ativados:"
echo " 1. 🪟 Borders: Janela ativa destacada com borda pastel/neon arredondada."
echo " 2. 🚀 Starship: Prompt do terminal com paleta Catppuccin Mocha."
echo " 3. ⚡ Hyper Key: Tecla Caps Lock remapeada para Cmd+Alt+Ctrl+Shift."
echo " 4. 📊 SketchyBar: Barra superior transparente customizada."
echo " 5. 📱 BoringNotch: Abra o app BoringNotch para animações de ilha dinâmica."
echo ""
