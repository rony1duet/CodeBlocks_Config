#!/usr/bin/env bash
set -euo pipefail

echo "=================================================="
echo "  Code::Blocks Config Installer (Linux)"
echo "=================================================="
echo

if pgrep -x codeblocks >/dev/null 2>&1; then
    echo "[ERROR] Code::Blocks is currently running!"
    echo "Please close Code::Blocks completely and run this script again."
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$SCRIPT_DIR/config"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/codeblocks"
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/codeblocks"
TS="$(date +%Y%m%d_%H%M%S)"
BACKUP_DIR="${CONFIG_DIR}_backup_${TS}"

if [ ! -f "$SRC_DIR/default.conf" ]; then
    echo "[ERROR] Config folder not found at $SRC_DIR"
    exit 1
fi

if [ -d "$CONFIG_DIR" ]; then
    echo "[1/3] Backing up existing config to: $BACKUP_DIR"
    cp -a "$CONFIG_DIR" "$BACKUP_DIR"
else
    echo "[1/3] No existing config found at $CONFIG_DIR. Creating directory..."
    mkdir -p "$CONFIG_DIR"
fi

echo "[2/3] Copying configuration files to $CONFIG_DIR and scripts to $DATA_DIR/scripts"
cp -a "$SRC_DIR/codesnippets.ini" "$CONFIG_DIR/"
cp -a "$SRC_DIR/default.cbKeyBinder20.conf" "$CONFIG_DIR/"
cp -a "$SRC_DIR/default.conf" "$CONFIG_DIR/"
cp -a "$SRC_DIR/DragScroll.ini" "$CONFIG_DIR/"
cp -a "$SRC_DIR/en_US_personaldictionary.dic" "$CONFIG_DIR/"

mkdir -p "$DATA_DIR/scripts" "$CONFIG_DIR/share/codeblocks/scripts"
cp -a "$SRC_DIR/share/codeblocks/scripts/startup.script" "$DATA_DIR/scripts/startup.script"
cp -a "$SRC_DIR/share/codeblocks/scripts/startup.script" "$CONFIG_DIR/share/codeblocks/scripts/startup.script"

echo "[3/3] Adapting compiler and font settings for Linux..."
if command -v python3 >/dev/null 2>&1; then
    python3 - "$CONFIG_DIR/default.conf" <<'PYEOF'
import sys, xml.etree.ElementTree as ET
from xml.dom import minidom

conf_path = sys.argv[1]
dom = minidom.parse(conf_path)
tree = ET.parse(conf_path)
root = tree.getroot()

def sync_cdata(dom_el, et_el):
    if et_el.tag in ("str", "s"):
        cdatas = [c.data for c in dom_el.childNodes if c.nodeType == c.CDATA_SECTION_NODE]
        et_el.text = "".join(cdatas) if cdatas else ""
        return
    dom_children = [c for c in dom_el.childNodes if c.nodeType == c.ELEMENT_NODE]
    et_children = list(et_el)
    for dc, ec in zip(dom_children, et_children):
        sync_cdata(dc, ec)

sync_cdata(dom.documentElement, root)

# Use standard Linux GCC compiler and clear Windows-only paths/stack linker flag
comp = root.find("compiler")
dc = comp.find("DEFAULT_COMPILER/str")
if dc is not None:
    dc.text = "gcc"
gcc_node = comp.find("sets/gcc")
if gcc_node is not None:
    mp = gcc_node.find("MASTER_PATH")
    if mp is not None:
        gcc_node.remove(mp)
    lo = gcc_node.find("LINKER_OPTIONS")
    if lo is not None:
        gcc_node.remove(lo)

# Clear Windows LOGFONT string so Linux GTK uses system monospace until user picks JetBrains Mono
font_el = root.find("editor/FONT")
if font_el is not None:
    root.find("editor").remove(font_el)

def serialize(elem, indent=0):
    tab = "\t" * indent
    tag = elem.tag
    attrs = "".join(f' {k}="{v}"' for k, v in elem.attrib.items())
    children = list(elem)
    if tag in ("str", "s"):
        text = elem.text or ""
        return f"{tab}<{tag}{attrs}>\n{tab}\t<![CDATA[{text}]]>\n{tab}</{tag}>\n"
    if not children:
        return f"{tab}<{tag}{attrs} />\n"
    out = [f"{tab}<{tag}{attrs}>\n"]
    for ch in children:
        out.append(serialize(ch, indent + 1))
    out.append(f"{tab}</{tag}>\n")
    return "".join(out)

xml_lines = ['<?xml version="1.0" encoding="UTF-8" standalone="yes" ?>\n', '<CodeBlocksConfig version="1">\n']
for ch in list(root):
    xml_lines.append(serialize(ch, 1))
xml_lines.append('</CodeBlocksConfig>\n')
with open(conf_path, "w", encoding="utf-8") as f:
    f.write("".join(xml_lines))
PYEOF
else
    echo "[WARN] python3 not found; please set Default Compiler to GNU GCC Compiler in Settings -> Compiler."
fi

echo
echo "[DONE] Linux Code::Blocks configuration installed!"
echo "Note: Pick 'JetBrains Mono' under Settings -> Editor -> General settings -> Font."
