# 🎨 macOS Ultra Customization & Rice (DalPra0)

Este repositório contém todos os scripts, temas e arquivos de configuração para transformar a interface do macOS em um sistema **minimalista, futurista e hiper-produtivo** no estilo Catppuccin / Tokyo Night.

---

## 🚀 Como Aplicar em 1 Clique (Pós-Formatação)

No Terminal, execute:

```bash
git clone https://github.com/DalPra0/mac-customization.git ~/mac-customization && cd ~/mac-customization && chmod +x customize.sh && ./customize.sh
```

---

## 🛠️ O que está incluído nesta Customização

### 1. 🪟 Borders (Bordas de Janela Ativa)
- Destaca a janela focada com uma borda brilhante e cantos arredondados (cor Lavender/Purple).
- Inicia automaticamente em segundo plano via `brew services restart borders`.

### 2. 📊 SketchyBar (Barra Superior Personalizada)
- Barra de status transparente e arredondada no topo da tela.
- Exibe o número da área de trabalho do **AeroSpace**, controles e capa do **Spotify**, relógio e indicadores.

### 3. 📱 BoringNotch (Ilha Dinâmica no Notch)
- Traz o efeito de Dynamic Island do iPhone para a barra superior do Mac com animações para controle de volume, brilho e player de música.

### 4. 🚀 Starship Prompt + JetBrains Mono Nerd Font
- Prompt do terminal moderno com paleta **Catppuccin Mocha Pastel**, ícones de linguagem, Git e diretórios formatados.

### 5. ⚡ Hyper Key (Caps Lock) via Karabiner
- Transforma a tecla **Caps Lock** em **Hyper Key** (`Control + Option + Command + Shift`).
- Perfeito para atalhos instantâneos do **Raycast**:
  - `Hyper + B` ➔ Zen Browser
  - `Hyper + T` ➔ Ghostty / Warp
  - `Hyper + Z` ➔ Zed / Cursor
  - `Hyper + S` ➔ Spotify

### 6. 🖼️ Übersicht (Widgets na Área de Trabalho)
- Permite adicionar widgets minimalistas na área de trabalho para exibir clima, estatísticas de sistema e player de mídia.

---

## 📂 Estrutura do Repositório

```text
.
├── Brewfile              # Ferramentas exclusivas de customização e Nerd Fonts
├── customize.sh          # Script mestre de automação em 1 clique
├── borders/
│   └── bordersrc         # Configuração das bordas neon
├── starship/
│   └── starship.toml     # Tema Catppuccin Mocha Pastel do terminal
├── karabiner/
│   └── karabiner.json    # Mapeamento da Hyper Key no Caps Lock
└── sketchybar/
    └── sketchybarrc      # Configuração da barra superior customizada
```
