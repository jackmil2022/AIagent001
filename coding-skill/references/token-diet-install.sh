#!/usr/bin/env bash
#   常开，多  .
# 使用，bash ./token-diet-install.sh [-a HARNESS] [--project] [--ultra] [--uninstall]
#   HARNESS 现在，我们在线观看，我们正在看着这个世界
#   --project 安装到当前的备忘录中，而不是全球配置
#   --ultra    install the aggressive telegraphic level (caveman-style on chat;
#              默认的质量锁定水平
#   --uninstall  取消标志性饮食的目标(s)
#
# 克劳德码和"码"是一流的 (真正的始终开放). Cursor/Windsurf/Cline 得到
# 总是开放的规则文件，"打印"只是发出指示
set -euo pipefail

# 通过 `curl | bash`运行它们没有上
# 磁盘，所以从 repo 那里拿来 (用 TOKEN_DIET_RAW    叉或
# 一个固定标签，e.g. .../代币-diet/v1).
RAW="${TOKEN_DIET_RAW:-https://raw.githubusercontent.com/Kulaxyz/token-diet/main}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]:-.}")" 2>/dev/null && pwd)" || HERE=""
ACT_FILE="activation.md"
ULTRA_FILE="activation-ultra.md"
SKILL_FILE="SKILL.md"
if [ -n "$HERE" ] && [ -f "$HERE/token-diet-activation.md" ]; then
  ACT_FILE="token-diet-activation.md"
  ULTRA_FILE="token-diet-activation-ultra.md"
  SKILL_FILE="token-diet.md"
elif [ -z "$HERE" ] || [ ! -f "$HERE/$ACT_FILE" ]; then
  command -v curl >/dev/null || { echo "curl is required for remote install" >&2; exit 1; }
  HERE="$(mktemp -d)"; trap 'rm -rf "$HERE"' EXIT
  for f in activation.md activation-ultra.md SKILL.md; do
    curl -fsSL "$RAW/$f" -o "$HERE/$f" || { echo "fetch failed: $RAW/$f" >&2; exit 1; }
  done
fi
ACT="$HERE/$ACT_FILE"
SKILL="$HERE/$SKILL_FILE"
if [ -f "$HERE/source.md" ]; then SKILL="$HERE/source.md"; fi
HARNESS="auto"; SCOPE="global"; MODE="install"; ULTRA=0

while [ $# -gt 0 ]; do case "$1" in
  -a) HARNESS="$2"; shift 2;;
  --project) SCOPE="project"; shift;;
  --ultra) ULTRA=1; shift;;
  --uninstall) MODE="uninstall"; shift;;
  -h|--help) sed -n '2,13p' "$0"; exit 0;;
  *) echo "unknown arg: $1" >&2; exit 2;;
esac; done
BEGIN='<!-- token-diet:begin -->'; END='<!-- token-diet:end -->'
# 超安装 =基本规则 (包括文本学科) +电报输出，一个块
if [ "$ULTRA" = 1 ]; then
  ACT="$(mktemp)"
  { echo "$BEGIN"
    sed '/token-diet:begin/d;/token-diet:end/d' "$HERE/$ACT_FILE"
    echo
    sed '/token-diet:begin/d;/token-diet:end/d' "$HERE/$ULTRA_FILE"
    echo "$END"
  } > "$ACT"
fi

# 换取 $1 中标记的块为 activation.md (或在缺席时添加).
upsert() { local f="$1"; mkdir -p "$(dirname "$f")"; [ -f "$f" ] || : > "$f"
  ACT="$ACT" BEGIN="$BEGIN" END="$END" python3 - "$f" <<'PY'
import os,re,sys
f=sys.argv[1]; body=open(os.environ["ACT"]).read().strip()
b,e=re.escape(os.environ["BEGIN"]),re.escape(os.environ["END"])
txt=open(f).read() if os.path.exists(f) else ""
new=re.sub(b+r".*?"+e, body, txt, flags=re.S) if re.search(b,txt) else (txt.rstrip()+"\n\n"+body+"\n")
open(f,"w").write(new); print("  wrote",f)
PY
}
# 删除已标记的区块从 $1.
strip_block() { local f="$1"; [ -f "$f" ] || return 0
  BEGIN="$BEGIN" END="$END" python3 - "$f" <<'PY'
import os,re,sys
f=sys.argv[1]; b,e=re.escape(os.environ["BEGIN"]),re.escape(os.environ["END"])
t=open(f).read(); open(f,"w").write(re.sub(r"\n*"+b+r".*?"+e+r"\n*","\n",t,flags=re.S).strip()+"\n")
print("  cleaned",f)
PY
}

install_claude() {
  local root; [ "$SCOPE" = project ] && root="$PWD/.claude" || root="$HOME/.claude"
  if [ "$MODE" = uninstall ]; then
    rm -rf "$root/skills/token-diet" "$root/token-diet" "$root/hooks/token-diet-sessionstart.sh"
    settings_hook "$root/settings.json" remove; echo "claude: removed"; return; fi
  mkdir -p "$root/skills/token-diet" "$root/token-diet" "$root/hooks"
  cp "$SKILL" "$root/skills/token-diet/SKILL.md"          #  果  果+渐进的披露
  cp "$ACT"   "$root/token-diet/activation.md"
  # 通过该指令 SessionStart `additionalContext` JSON  这是注射
  # 关于 EVERY 简单的源 (启动，简历，清晰，紧  ).
  # 简历中只能可靠地添加，所以在新课程中，一个 `cat`   子默默无闻
  cat > "$root/hooks/token-diet-sessionstart.sh" <<HOOK
#!/usr/bin/env bash
exec python3 -c 'import json,sys; print(json.dumps({"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":open(sys.argv[1]).read()}}))' "$root/token-diet/activation.md"
HOOK
  chmod +x "$root/hooks/token-diet-sessionstart.sh"
  settings_hook "$root/settings.json" add "$root/hooks/token-diet-sessionstart.sh"
  echo "claude: installed (always-on via SessionStart hook + /token-diet skill)"
}
# 无力 add/remove a SessionStart 在克劳德的指挥  settings.json.
settings_hook() { local f="$1" op="$2" cmd="${3:-}"
  F="$f" OP="$op" CMD="$cmd" python3 - <<'PY'
import json,os
f,op,cmd=os.environ["F"],os.environ["OP"],os.environ["CMD"]
d=json.load(open(f)) if os.path.exists(f) and open(f).read().strip() else {}
h=d.setdefault("hooks",{}); ss=h.setdefault("SessionStart",[])
def cmds(o): return [x.get("command") for g in o for x in g.get("hooks",[])]
if op=="add":
    if "token-diet" not in " ".join(c or "" for c in cmds(ss)):
        ss.append({"hooks":[{"type":"command","command":f'bash "{cmd}"'}]})
else:
    d["hooks"]["SessionStart"]=[g for g in ss if "token-diet" not in " ".join(x.get("command","") for x in g.get("hooks",[]))]
os.makedirs(os.path.dirname(f),exist_ok=True); json.dump(d,open(f,"w"),indent=2)
PY
}

install_codex() {  # ~/.codex/AGENTS.md 每次运行都会自动加载 → 始终 true
  local f; [ "$SCOPE" = project ] && f="$PWD/AGENTS.md" || f="$HOME/.codex/AGENTS.md"
  if [ "$MODE" = uninstall ]; then strip_block "$f"; echo "codex: removed"; else
    upsert "$f"; echo "codex: installed (always-on via AGENTS.md)"; fi
}
# cursor/windsurf/cline  专用项目规则文件 (称为代币饮食*),因此
# 文件的安装过关，卸载删除文件，$2 = 编辑器前面
# 标记着常常规 (  轮需要 `alwaysApply: true`,风冲浪需要
# `trigger: always_on`根据"公约"Cline应对所有 .clinerules文件
install_rulefile() { local f="$1" fm="${2:-}"
  if [ "$MODE" = uninstall ]; then rm -f "$f"; echo "  removed $f"; return; fi
  mkdir -p "$(dirname "$f")"
  { [ -n "$fm" ] && printf '%s\n\n' "$fm"
    sed '/token-diet:begin/d;/token-diet:end/d' "$ACT"; } > "$f"
  echo "  wrote $f"
}

targets=()
if [ "$HARNESS" = auto ]; then
  [ -d "$HOME/.claude" ] && targets+=(claude)
  [ -d "$HOME/.codex" ]  && targets+=(codex)
  [ ${#targets[@]} -eq 0 ] && targets=(print)
elif [ "$HARNESS" = all ]; then targets=(claude codex cursor windsurf cline)
else targets=("$HARNESS"); fi

for t in "${targets[@]}"; do case "$t" in
  claude)   install_claude;;
  codex)    install_codex;;
  cursor)   install_rulefile "$PWD/.cursor/rules/token-diet.mdc" \
              $'---\ndescription: token-diet — always-on token efficiency\nalwaysApply: true\n---'; echo "cursor: installed (always-on rule)";;
  windsurf) install_rulefile "$PWD/.windsurf/rules/token-diet.md" \
              $'---\ntrigger: always_on\n---'; echo "windsurf: installed (always-on rule)";;
  cline)    install_rulefile "$PWD/.clinerules/token-diet.md"; echo "cline: installed (always-on rule)";;
  print)    echo "── paste this into your agent's always-on instructions ──"; cat "$ACT";;
  *) echo "unknown harness: $t" >&2; exit 2;;
esac; done
echo "done."
