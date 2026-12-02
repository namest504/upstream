#!/usr/bin/env bash
# Exercises snapshot.sh on a dirty checkout. Run: bash tests/snapshot.test.sh
set -eo pipefail

script=$(cd "$(dirname "$0")/.." && pwd)/skills/upstream-mode/scripts/snapshot.sh
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
fails=0

check() { # check <name> <command...>
  local name=$1
  shift
  if "$@" >/dev/null 2>&1; then echo "ok   $name"; else echo "FAIL $name"; fails=$((fails + 1)); fi
}
snap_of() { sed -n 's/^snapshot: //p' <<<"$1"; }
state() { git status --porcelain=v1 -uall --ignored; git rev-parse HEAD; shasum "$(git rev-parse --git-path index)"; git for-each-ref; }

# A checkout with a staged edit, an unstaged edit, an untracked file, and an ignored file.
repo=$work/repo
git init -q -b main "$repo"
cd "$repo"
git config user.name t && git config user.email t@example.invalid
mkdir -p src "docs dir"
printf 'a1\n' >src/a.txt
printf 'b1\n' >src/b.txt
printf 'd1\n' >"docs dir/d.txt"
printf '*.log\n' >.gitignore
git add -A && git commit -q -m base
printf 'a2\n' >src/a.txt && git add src/a.txt
printf 'b2\n' >src/b.txt
printf 'd2\n' >"docs dir/d.txt"
printf 'new\n' >src/new.txt
printf 'noise\n' >debug.log

before=$(state)
out=$(bash "$script" make)
snap=$(snap_of "$out")
check "make leaves the worktree, index, and refs untouched" test "$before" = "$(state)"
check "snapshot parent is HEAD" test "$(git rev-parse "$snap^")" = "$(git rev-parse HEAD)"
check "staged edit is in the snapshot" test "$(git show "$snap:src/a.txt")" = a2
check "unstaged edit is in the snapshot" test "$(git show "$snap:src/b.txt")" = b2
check "untracked file is in the snapshot" test "$(git show "$snap:src/new.txt")" = new
check "ignored file is not in the snapshot" bash -c "! git cat-file -e '$snap:debug.log'"
check "full snapshot reports nothing left out" grep -q '^left out: nothing$' <<<"$out"
check "same content gives the same snapshot id" test "$snap" = "$(snap_of "$(bash "$script" make)")"
check "verify passes while nothing changed" bash "$script" verify "$snap"
check "verify leaves the worktree, index, and refs untouched" test "$before" = "$(state)"

printf 'b3\n' >src/b.txt
vout=$(bash "$script" verify "$snap" || true)
check "verify fails after an edit" bash -c "! bash '$script' verify '$snap'"
check "verify names the edited path" grep -q 'src/b.txt' <<<"$vout"
printf 'b2\n' >src/b.txt
printf 'late\n' >src/late.txt
check "verify fails after a new untracked file" bash -c "! bash '$script' verify '$snap'"
rm src/late.txt
check "verify passes again once the content is back" bash "$script" verify "$snap"

sout=$(bash "$script" make --scope staged)
ssnap=$(snap_of "$sout")
check "staged scope holds the staged edit" test "$(git show "$ssnap:src/a.txt")" = a2
check "staged scope keeps HEAD content for unstaged edits" test "$(git show "$ssnap:src/b.txt")" = b1
check "staged scope lists the unstaged edit as left out" grep -q 'src/b.txt' <<<"$(sed -n '/^left out/,$p' <<<"$sout")"
check "staged scope lists the untracked file as left out" grep -q 'src/new.txt' <<<"$(sed -n '/^left out/,$p' <<<"$sout")"
printf 'b4\n' >src/b.txt
check "staged verify ignores edits outside the index" bash "$script" verify "$ssnap"
printf 'b2\n' >src/b.txt

pout=$(cd src && bash "$script" make -- b.txt "../docs dir")
psnap=$(snap_of "$pout")
check "path scope takes the named file" test "$(git show "$psnap:src/b.txt")" = b2
check "path scope takes a path with a space" test "$(git show "$psnap:docs dir/d.txt")" = d2
check "path scope keeps HEAD content elsewhere" test "$(git show "$psnap:src/a.txt")" = a1
check "path scope lists the other edits as left out" grep -q 'src/a.txt' <<<"$(sed -n '/^left out/,$p' <<<"$pout")"
printf 'a9\n' >src/a.txt
check "path verify ignores edits outside its paths" bash "$script" verify "$psnap"
printf 'd3\n' >"docs dir/d.txt"
check "path verify fails on an edit inside its paths" bash -c "! bash '$script' verify '$psnap'"
printf 'd2\n' >"docs dir/d.txt"
printf 'a2\n' >src/a.txt

check "paths with staged scope are refused" bash -c "! bash '$script' make --scope staged -- src"
check "a normal commit is not accepted as a snapshot" bash -c "! bash '$script' verify HEAD"

# An edit that keeps the size and lands in the same tick as the index write.
# Git catches it only by comparing against the index file's own mtime.
git init -q -b main "$work/racy"
(
  cd "$work/racy"
  git config user.name t && git config user.email t@example.invalid && git config core.trustctime false
  printf 'a1\n' >f.txt && touch -t 202001010000.00 f.txt
  git add f.txt && git commit -q -m base
  printf 'a2\n' >f.txt
  touch -t 202001010000.00 f.txt "$(git rev-parse --git-path index)"
  rsnap=$(snap_of "$(bash "$script" make || true)")
  check "same-size edit in the index's own tick is in the snapshot" test "$(git show "$rsnap:f.txt")" = a2
  exit $fails
) || fails=$?

# A linked worktree keeps its index elsewhere.
git worktree add -q "$work/linked" -b side HEAD
(
  cd "$work/linked"
  printf 'w2\n' >src/a.txt
  lsnap=$(snap_of "$(bash "$script" make)")
  check "linked worktree snapshot holds its own edit" test "$(git show "$lsnap:src/a.txt")" = w2
  check "linked worktree verify passes" bash "$script" verify "$lsnap"
  exit $fails
) || fails=$?

git commit -q -m "staged work"
hout=$(bash "$script" verify "$snap" || true)
check "verify fails after HEAD moved" grep -q '^HEAD moved' <<<"$hout"

git add -A && git commit -q -m rest
check "make refuses a clean checkout" bash -c "! bash '$script' make"

echo
if [ "$fails" -eq 0 ]; then echo "all passed"; else echo "$fails failed"; exit 1; fi
