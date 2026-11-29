#!/usr/bin/env bash
# Link the commands, install the shared rules library and the router skill,
# and copy the opencode-side files without overwriting.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
bin="$HOME/.local/bin"
oc="$HOME/.config/opencode"
fox="$HOME/Library/Application Support/openfox"

mkdir -p "$bin"
for f in "$here"/bin/*; do
  ln -sf "$f" "$bin/$(basename "$f")"
done
echo "linked $(ls "$here/bin" | wc -l | tr -d ' ') command(s) into $bin"

# One library, read in place. Editing a rule here updates every repo.
ln -sfn "$here/templates/rules" "$HOME/agent-rules"
echo "linked $HOME/agent-rules"

# The same router skill, one symlink per runtime that is installed.
for dir in "$oc/skills" "$HOME/.pi/agent/skills" "$fox/skills"; do
  [ -d "$(dirname "$dir")" ] || continue
  mkdir -p "$dir"
  ln -sfn "$here/templates/skill" "$dir/agent-rules"
  echo "installed $dir/agent-rules"
done

# OpenFox has no GSD runtime; these are the method as skills.
if [ -d "$fox" ]; then
  mkdir -p "$fox/skills"
  for d in "$here"/templates/openfox-skills/*/; do
    d="${d%/}"
    ln -sfn "$d" "$fox/skills/$(basename "$d")"
  done
  echo "installed $(ls "$here/templates/openfox-skills" | wc -l | tr -d ' ') OpenFox skill(s)"
fi

mkdir -p "$oc/plugins"
for f in "$here/plugins/gitnexus-guard.ts"; do
  dest="$oc/plugins/$(basename "$f")"
  [ -e "$dest" ] && echo "kept existing $dest" || { cp "$f" "$dest"; echo "installed $dest"; }
done

for f in "$here/config/dcp.jsonc"; do
  dest="$oc/$(basename "$f")"
  [ -e "$dest" ] && echo "kept existing $dest" || { cp "$f" "$dest"; echo "installed $dest"; }
done

cat <<'EOF'

Not copied automatically — merge them by hand:
  config/opencode.jsonc          into ~/.config/opencode/opencode.jsonc
  config/defaults.example.json   into ~/.gsd/defaults.json (then rebake)
  AGENTS.md                      into ~/.config/opencode/AGENTS.md (~/.pi/agent/AGENTS.md, ~/AGENTS.md for pi/OpenFox)

Rebake after editing the GSD defaults:
  "$(npm prefix -g)/bin/gsd-core" -g --opencode

Per repo, record the variables once:
  agent-rules init --tracker none          # personal repo, global rules
  agent-rules init --prefix EXS --tracker linear --local   # shared repo
EOF
