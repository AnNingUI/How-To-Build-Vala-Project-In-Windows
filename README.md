# 安装前置

## Win32

1. 安装 Mingw64

```bash
# ninja | meson | pkg-config | cmake | make | gcc | clang | g++ | clang++ 等一系列基本安装教程这里不展开

# 1. 在Mingw64安装 gtk4 # 可选mingw-w64-ucrt-x86_64-gtk4
pacman -S mingw-w64-x86_64-gtk4
# 2. 安装 vala
pacman -S mingw-w64-x86_64-vala
# 3. (可选) 安装 vala lsp 用于配置 vscode 补全
pacman -S mingw-w64-x86_64-vala-language-server
```

# 项目构建

```bash
meson setup build
meson compile -C build
```

# 运行测试

```bash
# 在win中需要进入 msys2 环境运行

./build/test1.exe
```

# 进行分发 (Win32)

1. 迁移 dll

```bash
# 在win中需要进入 msys2 环境运行
# 配合cp与ldd命令将需要的非系统dll拷贝项目目录/dist下

# 运行 script/win32_res.sh 拷贝 非系统dll
./script/win32_res.sh


```

2. 通过 wix 构建安装包 (可选)
   安装 wixtools314

```bash
# 在根目录生成dll fill.wxs
heat.exe dir dist -cg AppFiles -dr INSTALLFOLDER -gg -srd -sreg -out files.wxs

# 打包为 msi （定制化安装界面可以修改main.wxs）
candle.exe main.wxs files.wxs
```

通过以上步骤就可以将本测试项目以 msi 安装包形式分发了
