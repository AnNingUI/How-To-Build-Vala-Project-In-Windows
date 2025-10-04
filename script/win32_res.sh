set -euo pipefail
set -o noglob

if [ $# -ne 2 ]; then
  echo "用法: $0 <input_exe> <output_dir>"
  exit 1
fi

input="$(realpath "$1")"
output="$(realpath "$2")"

if [[ ! -f "$input" ]]; then
  echo "❌ 输入文件不存在: $input"
  exit 1
fi

if [[ "$output" == "/" || -z "$output" ]]; then
  echo "❌ 输出目录路径无效"
  exit 1
fi

mkdir -p "$output"
cp "$input" "$output/"

declare -A seen

find_deps() {
  local exe="$1"
  while IFS= read -r dep; do
    dep="$(realpath "$dep" 2>/dev/null || true)"
    [[ -z "$dep" ]] && continue
    if [[ -z "${seen[$dep]:-}" && ! $dep =~ /Windows/System32/ ]]; then
      seen["$dep"]=1
      cp -n "$dep" "$output/" 2>/dev/null || true
      find_deps "$dep"
    fi
  done < <(ldd "$exe" | grep -oE '/[^ ]+\.dll')
}

find_deps "$input"

rm -f "$output"/{KERNEL32,KERNELBASE,ntdll,msvcrt,ucrtbase,USER32,GDI32,gdi32full,gdiplus,OPENGL32,GLU32,DWrite,IMM32,win32u,advapi32,sechost,RPCRT4,ole32,combase,SHELL32,SHLWAPI,comdlg32,SETUPAPI,CFGMGR32,DNSAPI,NSI,WS2_32,WINMM,dxgi,dxcore,vulkan-1,CRYPT32,bcryptPrimitives,USP10,dwmapi,shcore,wintypes}.dll

echo "✅ 完成: $output"
