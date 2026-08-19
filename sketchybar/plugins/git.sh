#!/usr/bin/env bash

ITEM_NAME="${NAME:-git}"
REPO_TRACKER_FILE="/tmp/sketchybar_active_git_repo"

# 1. Função para encontrar o repositório Git mais relevante no momento
find_active_repo() {
  # Se o usuário definiu um repositório manualmente ou o último usado
  if [ -f "$REPO_TRACKER_FILE" ]; then
    SAVED_REPO=$(cat "$REPO_TRACKER_FILE" 2>/dev/null)
    if [ -d "$SAVED_REPO/.git" ]; then
      echo "$SAVED_REPO"
      return
    fi
  fi

  # Tenta detectar pelo processo ativo no Terminal / Ghostty / iTerm
  TERM_PID=$(pgrep -n -x "Ghostty" 2>/dev/null || pgrep -n -x "Terminal" 2>/dev/null || pgrep -n -x "iTerm2" 2>/dev/null || pgrep -n -x "zsh" 2>/dev/null)
  if [ -n "$TERM_PID" ]; then
    TERM_CWD=$(lsof -p "$TERM_PID" 2>/dev/null | awk '/cwd/ {print $NF; exit}')
    if [ -n "$TERM_CWD" ]; then
      DIR="$TERM_CWD"
      while [ "$DIR" != "/" ] && [ -n "$DIR" ]; do
        if [ -d "$DIR/.git" ]; then
          echo "$DIR"
          echo "$DIR" > "$REPO_TRACKER_FILE"
          return
        fi
        DIR=$(dirname "$DIR")
      done
    fi
  fi

  # Tenta detectar pelo Xcode
  XCODE_FILE=$(osascript -e 'tell application "Xcode" to return path of active workspace document' 2>/dev/null)
  if [ -n "$XCODE_FILE" ]; then
    DIR=$(dirname "$XCODE_FILE")
    while [ "$DIR" != "/" ] && [ -n "$DIR" ]; do
      if [ -d "$DIR/.git" ]; then
        echo "$DIR"
        echo "$DIR" > "$REPO_TRACKER_FILE"
        return
      fi
      DIR=$(dirname "$DIR")
    done
  fi

  # Fallback: repositório de customização do Mac
  if [ -d "$HOME/mac-customization/.git" ]; then
    echo "$HOME/mac-customization"
    return
  fi

  echo ""
}

ACTIVE_REPO=$(find_active_repo)

# 2. Execução de Ações Clicáveis
case "$1" in
  "push")
    if [ -n "$ACTIVE_REPO" ]; then
      git -C "$ACTIVE_REPO" push origin HEAD >/dev/null 2>&1 &
    fi
    sketchybar --set "$ITEM_NAME" popup.drawing=off
    exit 0
    ;;
  "pull")
    if [ -n "$ACTIVE_REPO" ]; then
      git -C "$ACTIVE_REPO" pull --rebase >/dev/null 2>&1 &
    fi
    sketchybar --set "$ITEM_NAME" popup.drawing=off
    exit 0
    ;;
  "copy_hash")
    if [ -n "$ACTIVE_REPO" ]; then
      git -C "$ACTIVE_REPO" rev-parse --short HEAD 2>/dev/null | tr -d '\n' | pbcopy
    fi
    sketchybar --set "$ITEM_NAME" popup.drawing=off
    exit 0
    ;;
  "github")
    if [ -n "$ACTIVE_REPO" ]; then
      REMOTE_URL=$(git -C "$ACTIVE_REPO" remote get-url origin 2>/dev/null)
      if [ -n "$REMOTE_URL" ]; then
        # Converte git@github.com:user/repo.git para https://github.com/user/repo
        HTTPS_URL=$(echo "$REMOTE_URL" | sed -E 's|git@github.com:|https://github.com/|' | sed 's|\.git$||')
        open "$HTTPS_URL" 2>/dev/null || true
      fi
    fi
    sketchybar --set "$ITEM_NAME" popup.drawing=off
    exit 0
    ;;
  "finder")
    if [ -n "$ACTIVE_REPO" ]; then
      open "$ACTIVE_REPO"
    fi
    sketchybar --set "$ITEM_NAME" popup.drawing=off
    exit 0
    ;;
esac

# 3. Tratamento de Eventos de Mouse (Popup)
case "$SENDER" in
  "mouse.entered")
    touch /tmp/sketchybar_popup_open
    sketchybar --set front_app popup.drawing=off \
               --set ollama popup.drawing=off \
               --set battery popup.drawing=off \
               --set network popup.drawing=off \
               --set volume popup.drawing=off \
               --set media.title popup.drawing=off \
               --set "$ITEM_NAME" popup.drawing=on
    exit 0
    ;;
  "mouse.exited"|"mouse.exited.global")
    rm -f /tmp/sketchybar_popup_open
    sketchybar --set "$ITEM_NAME" popup.drawing=off
    exit 0
    ;;
esac

# 4. Renderização do Widget e do Card
if [ -n "$ACTIVE_REPO" ] && [ -d "$ACTIVE_REPO/.git" ]; then
  REPO_NAME=$(basename "$ACTIVE_REPO")
  BRANCH=$(git -C "$ACTIVE_REPO" branch --show-current 2>/dev/null)
  MODIFIED=$(git -C "$ACTIVE_REPO" status --porcelain 2>/dev/null | wc -l | tr -d ' ')
  
  if [ -z "$BRANCH" ]; then
    BRANCH=$(git -C "$ACTIVE_REPO" rev-parse --short HEAD 2>/dev/null || echo "HEAD")
  fi

  if [ "$MODIFIED" -gt 0 ]; then
    LABEL="$BRANCH *$MODIFIED"
    COLOR=0xfff9e2af # Amarelo (arquivos pendentes)
    STATUS_STR="Status: $MODIFIED arquivo(s) modificado(s)"
  else
    LABEL="$BRANCH"
    COLOR=0xffcba6f7 # Mauve (limpo)
    STATUS_STR="Status: Árvore 100% Limpa"
  fi

  sketchybar --set "$ITEM_NAME" drawing=on icon="" icon.color="$COLOR" label="$LABEL" \
             --set git.repo icon="󰉋" label="Repo: $REPO_NAME" \
             --set git.branch icon="" label="Branch: $BRANCH" \
             --set git.status icon="󰄬" label="$STATUS_STR"
else
  sketchybar --set "$ITEM_NAME" drawing=off
fi
