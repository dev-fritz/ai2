#!/usr/bin/env bash
# Instala o ai2 no Claude Code criando links simbólicos:
#   core/            -> $CLAUDE_DIR/ai2/core
#   skills/<nome>/   -> $CLAUDE_DIR/skills/<nome>
#   agents/<nome>.md -> $CLAUDE_DIR/agents/<nome>.md
#
# Uso: ./install.sh [--dry-run] [--force] [--uninstall] [--check] [--target <dir>]
#   --dry-run    mostra o que faria, sem mudar nada
#   --force      um arquivo ou pasta de verdade no lugar de um link vai para
#                $CLAUDE_DIR/ai2/backup/<data>/ (sem --force, é pulado)
#   --uninstall  remove só os links que apontam para este repositório
#   --check      só confere as dependências
#   --target     pasta do Claude Code (padrão: $CLAUDE_DIR ou ~/.claude)
# Pode rodar quantas vezes quiser: o que já está certo fica como está.
set -euo pipefail

REPO="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${CLAUDE_DIR:-$HOME/.claude}"
DRY=0; FORCE=0; MODE=install
while [ $# -gt 0 ]; do
  case "$1" in
    --dry-run) DRY=1 ;;
    --force) FORCE=1 ;;
    --uninstall) MODE=uninstall ;;
    --check) MODE=check ;;
    --target) shift; CLAUDE_DIR="${1:?--target precisa de uma pasta}" ;;
    -h|--help) sed -n '2,15p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "opção desconhecida: $1 (veja --help)" >&2; exit 2 ;;
  esac
  shift
done

BACKUP="$CLAUDE_DIR/ai2/backup/$(date +%Y%m%d-%H%M%S)"
n_ok=0; n_new=0; n_upd=0; n_skip=0; n_rm=0

run() { if [ "$DRY" = 1 ]; then echo "  [dry-run] $*"; else "$@"; fi; }

# link <origem no repo> <destino>
link() {
  local src="$1" dst="$2" cur
  if [ -L "$dst" ]; then
    cur="$(readlink "$dst")"
    if [ "$cur" = "$src" ]; then n_ok=$((n_ok+1)); return; fi
    echo "  atualizado  $dst (era -> $cur)"
    run ln -sfn "$src" "$dst"; n_upd=$((n_upd+1))
  elif [ -e "$dst" ]; then
    if [ "$FORCE" = 1 ]; then
      echo "  backup      $dst -> $BACKUP/"
      run mkdir -p "$BACKUP"; run mv "$dst" "$BACKUP/"
      run ln -s "$src" "$dst"; n_upd=$((n_upd+1))
    else
      echo "  PULADO      $dst já existe e não é um link (use --force para mover para backup)"
      n_skip=$((n_skip+1))
    fi
  else
    echo "  novo        $dst"
    run ln -s "$src" "$dst"; n_new=$((n_new+1))
  fi
}

# unlink_if_ours <destino>
unlink_if_ours() {
  local dst="$1"
  if [ -L "$dst" ]; then
    case "$(readlink "$dst")" in
      "$REPO"/*) echo "  removido    $dst"; run rm "$dst"; n_rm=$((n_rm+1)) ;;
    esac
  fi
}

check_deps() {
  echo "Dependências:"
  local c
  for c in python3 node npx ffmpeg ffprobe gh git; do
    if command -v "$c" >/dev/null 2>&1; then echo "  ✓ $c"; else echo "  ✗ $c (não encontrado)"; fi
  done
  if [ -e "$CLAUDE_DIR/skills/hyperframes" ]; then echo "  ✓ skill hyperframes"
  else echo "  ✗ skill hyperframes (necessária para /video, /instagram, /tiktok e afins)"; fi
  echo "  ? conector ElevenLabs completo (imagem e vídeo) e o de artifacts do Claude:"
  echo "    confira em Configurações > Conectores do app; o script não consegue verificar."
}

case "$MODE" in
  check) check_deps; exit 0 ;;
  uninstall)
    echo "Removendo links do ai2 em $CLAUDE_DIR"
    unlink_if_ours "$CLAUDE_DIR/ai2/core"
    for d in "$REPO"/skills/*/; do unlink_if_ours "$CLAUDE_DIR/skills/$(basename "$d")"; done
    for f in "$REPO"/agents/*.md; do unlink_if_ours "$CLAUDE_DIR/agents/$(basename "$f")"; done
    echo "Pronto: $n_rm link(s) removido(s)."
    exit 0 ;;
esac

echo "Instalando ai2 de $REPO em $CLAUDE_DIR"
[ "$DRY" = 1 ] && echo "(dry-run: nada será alterado)"
run mkdir -p "$CLAUDE_DIR/ai2" "$CLAUDE_DIR/skills" "$CLAUDE_DIR/agents"

link "$REPO/core" "$CLAUDE_DIR/ai2/core"
for d in "$REPO"/skills/*/; do
  d="${d%/}"; [ -f "$d/SKILL.md" ] || continue
  link "$d" "$CLAUDE_DIR/skills/$(basename "$d")"
done
for f in "$REPO"/agents/*.md; do
  link "$f" "$CLAUDE_DIR/agents/$(basename "$f")"
done

echo "Resumo: $n_new novo(s), $n_upd atualizado(s), $n_ok já certo(s), $n_skip pulado(s)."
echo
check_deps
echo
echo "Abra uma sessão nova do Claude Code para carregar as skills. Comece por /start."
[ "$n_skip" -gt 0 ] && exit 1 || exit 0
