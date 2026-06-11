#!/usr/bin/env bash
# claude.sh — wrapper around `claude` with tmux auto-window and worktree-base support.
#
# Flags consumed by the wrapper (not forwarded to claude):
#   --yolo            → claude --dangerously-skip-permissions
#   --no-tmux         → disable tmux auto-sensing
#   --base <branch>   → pre-create worktree on branch worktree-<w> from <branch>
#                       at <main-repo-root>/.claude/worktrees/<w>, then run
#                       claude inside it. Requires -w <w>. Unlocked, purgable.
#
# Flags consumed and forwarded:
#   --continue   → forwarded as-is
#   -w <name>    → forwarded as-is (unless --base was given, in which case it
#                  is stripped because cwd is already the worktree)
#
# All other args are forwarded to claude unchanged.
#
# Behavior:
#   --base <b>            → git worktree add -b worktree-<w> <path> <b>; cd; exec claude
#   inside tmux + -w <w>  → tmux new-window -n <w> running the resolved command
#   otherwise             → exec claude in current shell

args=()
worktree=""
no_tmux=0
base=""

i=1
while [[ $i -le $# ]]; do
  arg="${!i}"
  case "$arg" in
    --yolo) args+=("--dangerously-skip-permissions") ;;
    --continue) args+=("--continue") ;;
    --no-tmux) no_tmux=1 ;;
    --base)
      i=$((i+1))
      base="${!i}"
      ;;
    -w)
      i=$((i+1))
      worktree="${!i}"
      args+=("-w" "$worktree")
      ;;
    *) args+=("$arg") ;;
  esac
  i=$((i+1))
done

wt_path=""
if [[ -n "$base" ]]; then
  [[ -z "$worktree" ]] && { echo "error: --base requires -w <name>" >&2; exit 1; }
  main_root="$(git rev-parse --path-format=absolute --git-common-dir | xargs dirname)"
  wt_path="$main_root/.claude/worktrees/$worktree"
  git worktree add -b "worktree-$worktree" "$wt_path" "$base" || exit $?
  new_args=(); skip=0
  for a in "${args[@]}"; do
    [[ $skip -eq 1 ]] && { skip=0; continue; }
    [[ "$a" == "-w" ]] && { skip=1; continue; }
    new_args+=("$a")
  done
  args=("${new_args[@]}")
fi

if [[ $no_tmux -eq 0 && -n "$TMUX" && -n "$worktree" ]]; then
  cmd=$(printf '%q ' claude "${args[@]}")
  if [[ -n "$wt_path" ]]; then
    exec tmux new-window -n "$worktree" -c "$wt_path" "$cmd"
  else
    exec tmux new-window -n "$worktree" "$cmd"
  fi
fi

[[ -n "$wt_path" ]] && cd "$wt_path"
exec claude "${args[@]}"
