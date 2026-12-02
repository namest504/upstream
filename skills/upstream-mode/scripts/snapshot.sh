#!/usr/bin/env bash
# Freeze uncommitted work as a commit object, so a review can pin it.
# Writes objects only: the working tree, the index, and every ref stay as they are.
set -eo pipefail

usage() {
  cat >&2 <<'EOF'
usage: snapshot.sh make [--scope worktree|staged] [--] [path...]
       snapshot.sh verify <snapshot-commit>

make    Print a snapshot commit whose parent is HEAD.
        worktree (default): what is on disk now, staged or not, plus untracked
                            files that git does not ignore. With paths, only
                            those paths; everything else stays as in HEAD.
        staged:             exactly what the index holds.
verify  Exit 0 if HEAD and the content in the snapshot's scope are unchanged,
        1 if either moved.
EOF
  exit 2
}

die() { echo "snapshot: $*" >&2; exit 2; }

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# A private index that starts as a copy of the real one, to keep its stat cache.
# -p keeps the file's mtime. Git compares entries against that time to catch an
# edit made in the same tick as the last index write, so a fresh mtime hides it.
seed_index() {
  local real
  real=$(git rev-parse --git-path index)
  if [ -f "$real" ]; then cp -p "$real" "$1"; fi
}

# worktree_tree <index-file> [path...]: HEAD plus what is on disk under the paths.
worktree_tree() {
  local idx=$1
  shift
  seed_index "$idx"
  GIT_INDEX_FILE=$idx git read-tree --reset HEAD
  if [ $# -eq 0 ]; then
    GIT_INDEX_FILE=$idx git add -A -- :/
  else
    GIT_INDEX_FILE=$idx git add -A -- "$@"
  fi
  GIT_INDEX_FILE=$idx git write-tree
}

staged_tree() {
  seed_index "$1"
  [ -f "$1" ] || GIT_INDEX_FILE=$1 git read-tree HEAD
  GIT_INDEX_FILE=$1 git write-tree
}

scope_tree() {
  local scope=$1 idx=$2
  shift 2
  case "$scope" in
    worktree) worktree_tree "$idx" "$@" ;;
    staged) staged_tree "$idx" ;;
    *) die "unknown scope: $scope" ;;
  esac
}

describe_scope() {
  local scope=$1
  shift
  if [ $# -eq 0 ]; then echo "$scope"; else echo "$scope, paths: $*"; fi
}

cmd_make() {
  local scope=worktree prefix base full tree snap p
  local -a paths=()
  while [ $# -gt 0 ]; do
    case "$1" in
      --scope) [ $# -ge 2 ] || usage; scope=$2; shift 2 ;;
      --) shift; break ;;
      -*) usage ;;
      *) break ;;
    esac
  done
  prefix=$(git rev-parse --show-prefix)
  for p in "$@"; do
    case "$p" in
      /*) paths+=("$p") ;;
      *) paths+=("$prefix$p") ;;
    esac
  done
  if [ "$scope" = staged ] && [ ${#paths[@]} -gt 0 ]; then
    die "paths cannot be combined with --scope staged"
  fi
  cd "$(git rev-parse --show-toplevel)"
  base=$(git rev-parse --verify HEAD)

  full=$(worktree_tree "$tmp/full")
  tree=$(scope_tree "$scope" "$tmp/scoped" "${paths[@]}")
  if [ "$tree" = "$(git rev-parse "$base^{tree}")" ]; then
    echo "snapshot: nothing differs from HEAD in this scope ($(describe_scope "$scope" "${paths[@]}"))" >&2
    exit 1
  fi

  # Fixed identity and date: the same content gives the same snapshot id.
  snap=$(
    {
      printf 'upstream snapshot\n\nscope: %s\n' "$scope"
      for p in "${paths[@]}"; do printf 'path: %s\n' "$p"; done
    } | GIT_AUTHOR_NAME=upstream GIT_AUTHOR_EMAIL=snapshot@upstream.invalid \
      GIT_COMMITTER_NAME=upstream GIT_COMMITTER_EMAIL=snapshot@upstream.invalid \
      GIT_AUTHOR_DATE='2000-01-01T00:00:00Z' GIT_COMMITTER_DATE='2000-01-01T00:00:00Z' \
      git commit-tree "$tree" -p "$base"
  )

  echo "scope: $(describe_scope "$scope" "${paths[@]}")"
  echo "base: $base"
  echo "snapshot: $snap"
  echo "in the snapshot:"
  git diff --name-status "$base" "$snap" | sed 's/^/  /'
  if [ "$tree" != "$full" ]; then
    echo "left out (changed on disk, not in this snapshot):"
    git diff --name-status "$tree" "$full" | sed 's/^/  /'
  else
    echo "left out: nothing"
  fi
  echo "The diff under review is: git diff $base $snap"
}

cmd_verify() {
  [ $# -eq 1 ] || usage
  local snap msg scope base head want now line status=0
  local -a paths=()
  snap=$(git rev-parse --verify "$1^{commit}")
  msg=$(git log -1 --format=%B "$snap")
  [ "$(printf '%s\n' "$msg" | head -1)" = "upstream snapshot" ] || die "$1 is not a snapshot commit"
  while IFS= read -r line; do
    case "$line" in
      "scope: "*) scope=${line#scope: } ;;
      "path: "*) paths+=("${line#path: }") ;;
    esac
  done <<<"$msg"
  cd "$(git rev-parse --show-toplevel)"
  base=$(git rev-parse "$snap^")
  head=$(git rev-parse --verify HEAD)
  want=$(git rev-parse "$snap^{tree}")
  now=$(scope_tree "$scope" "$tmp/now" "${paths[@]}")

  if [ "$head" != "$base" ]; then
    echo "HEAD moved: the snapshot was taken on $base, HEAD is now $head"
    status=1
  fi
  if [ "$now" != "$want" ]; then
    echo "content changed since the snapshot:"
    git diff --name-status "$want" "$now" | sed 's/^/  /'
    status=1
  fi
  if [ $status -eq 0 ]; then
    echo "unchanged: $snap still matches ($(describe_scope "$scope" "${paths[@]}"))"
  fi
  exit $status
}

[ $# -ge 1 ] || usage
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || die "not inside a git working tree"
cmd=$1
shift
case "$cmd" in
  make) cmd_make "$@" ;;
  verify) cmd_verify "$@" ;;
  *) usage ;;
esac
