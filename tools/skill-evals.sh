#!/usr/bin/env bash
# skill-evals.sh - build and check eval files for one skill, deterministically.
# Usage: see tools/README.md. Needs bash and jq.
set -euo pipefail

die() { echo "error: $*" >&2; exit 1; }
command -v jq >/dev/null || die "jq is required"

usage() {
  cat <<'USAGE'
skill-evals.sh scaffold SKILL_DIR [--trigger QUERY]... [--no-trigger QUERY]...
skill-evals.sh add      SKILL_DIR --prompt TEXT --expect TEXT [--assert TEXT]...
skill-evals.sh check    SKILL_DIR
Writes SKILL_DIR/evals/evals.json and SKILL_DIR/evals/trigger.json.
USAGE
  exit 2
}

# append_eval FILE NAME PROMPT EXPECTED ASSERTIONS_JSON - add one eval; skip a repeated prompt.
append_eval() {
  local file=$1 name=$2 prompt=$3 expected=$4 assertions=$5
  [[ -f $file ]] || jq -n --arg n "$name" '{skill_name:$n, evals:[]}' >"$file"
  jq --arg p "$prompt" --arg e "$expected" --argjson a "$assertions" '
    if any(.evals[]; .prompt == $p) then .
    else .evals += [{id: (.evals | length + 1), prompt: $p, expected_output: $e, files: [], assertions: $a}] end
  ' "$file" >"$file.tmp" && mv "$file.tmp" "$file"
}

# append_trigger FILE QUERY BOOL - add one trigger query; skip a repeated query.
append_trigger() {
  local file=$1 query=$2 should=$3
  [[ -f $file ]] || echo '[]' >"$file"
  jq --arg q "$query" --argjson s "$should" '
    if any(.[]; .query == $q) then . else . + [{query: $q, should_trigger: $s}] end
  ' "$file" >"$file.tmp" && mv "$file.tmp" "$file"
}

skill_name() { sed -n '1,/^---$/{s/^name:[[:space:]]*//p}' "$1/SKILL.md" | head -1 | tr -d '"'; }

# Print each <example> block of SKILL.md, separated by form feeds.
example_blocks() {
  awk '/^<example>/{on=1; next} /^<\/example>/{on=0; printf "\f"; next} on{print}' "$1/SKILL.md"
}

cmd_scaffold() {
  local dir=$1; shift
  [[ -f $dir/SKILL.md ]] || die "$dir/SKILL.md not found"
  local name; name=$(skill_name "$dir"); [[ -n $name ]] || die "no name in frontmatter"
  mkdir -p "$dir/evals"
  local evals=$dir/evals/evals.json trig=$dir/evals/trigger.json block prompt rest
  # One eval per <example>: its Input line is the prompt, every other line an assertion.
  while IFS= read -r -d $'\f' block; do
    prompt=$(grep -m1 '^Input:' <<<"$block" | sed 's/^Input:[[:space:]]*//' || true)
    [[ -n $prompt ]] || continue
    rest=$(grep -v '^Input:' <<<"$block" | sed '/^[[:space:]]*$/d')
    append_eval "$evals" "$name" "$prompt" "$rest" \
      "$(jq -R -s 'split("\n") | map(sub("^- ";"")) | map(select(length>0)) | map("Response agrees with: " + .)' <<<"$rest")"
    append_trigger "$trig" "$prompt" true
  done < <(example_blocks "$dir")
  [[ -f $trig ]] || echo '[]' >"$trig"
  while (($#)); do
    case $1 in
      --trigger)    append_trigger "$trig" "${2?missing query}" true; shift 2 ;;
      --no-trigger) append_trigger "$trig" "${2?missing query}" false; shift 2 ;;
      *) die "unknown option $1" ;;
    esac
  done
  [[ -f $evals ]] || jq -n --arg n "$name" '{skill_name:$n, evals:[]}' >"$evals"
  echo "wrote $evals ($(jq '.evals|length' "$evals") evals) and $trig ($(jq length "$trig") queries)"
}

cmd_add() {
  local dir=$1; shift
  [[ -f $dir/SKILL.md ]] || die "$dir/SKILL.md not found"
  local prompt='' expect='' asserts='[]'
  while (($#)); do
    case $1 in
      --prompt) prompt=${2?missing text}; shift 2 ;;
      --expect) expect=${2?missing text}; shift 2 ;;
      --assert) asserts=$(jq -c --arg a "${2?missing text}" '. + [$a]' <<<"$asserts"); shift 2 ;;
      *) die "unknown option $1" ;;
    esac
  done
  [[ -n $prompt && -n $expect ]] || die "--prompt and --expect are required"
  mkdir -p "$dir/evals"
  [[ $asserts != '[]' ]] || asserts=$(jq -n -c --arg e "$expect" '["Response agrees with: " + $e]')
  append_eval "$dir/evals/evals.json" "$(skill_name "$dir")" "$prompt" "$expect" "$asserts"
  echo "added; $(jq '.evals|length' "$dir/evals/evals.json") evals"
}

cmd_check() {
  local dir=$1 evals=$1/evals/evals.json trig=$1/evals/trigger.json bad=0
  fail() { echo "FAIL: $*"; bad=1; }
  [[ -f $evals ]] || die "$evals not found; run scaffold"
  jq -e . "$evals" >/dev/null || die "$evals is not valid JSON"
  [[ $(jq -r .skill_name "$evals") == "$(skill_name "$dir")" ]] || fail "skill_name differs from SKILL.md name"
  (($(jq '.evals|length' "$evals") >= 3)) || fail "fewer than 3 evals"
  jq -e '[.evals[] | .id] | (unique|length) == length' "$evals" >/dev/null || fail "duplicate ids"
  jq -e 'all(.evals[]; (.prompt|length>0) and (.expected_output|length>0) and (.assertions|length>0))' "$evals" >/dev/null \
    || fail "an eval has an empty prompt, expected_output or assertions"
  grep -q 'TODO' "$evals" && fail "TODO left in evals.json"
  if [[ -f $trig ]]; then
    jq -e 'any(.[]; .should_trigger) ' "$trig" >/dev/null || fail "no should-trigger query"
    jq -e 'any(.[]; .should_trigger|not)' "$trig" >/dev/null || fail "no near-miss (--no-trigger) query"
  else
    fail "$trig not found"
  fi
  ((bad==0)) && echo "OK: $evals"
  return $bad
}

[[ $# -ge 2 ]] || usage
cmd=$1 dir=${2%/}; shift 2
case $cmd in
  scaffold) cmd_scaffold "$dir" "$@" ;;
  add)      cmd_add "$dir" "$@" ;;
  check)    cmd_check "$dir" ;;
  *) usage ;;
esac
