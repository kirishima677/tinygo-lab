# 初期環境調査

調査日: 2026-11-28（Asia/Tokyo）。以下はmake doctorの実出力。内部LLVM 22.1.4、外部LLVM 23.1.6で異なる。PATH外のLLVMはHomebrew prefixで解決。末尾の一覧はターゲット定義の存在のみを示す。

# Environment

```text
2026-11-28T23:44:53+0900
Darwin nishiokadaikinoMacBook-Pro.local 25.6.0 Darwin Kernel Version 25.6.0: Fri Jul 31 19:17:26 PDT 2026; root:xnu-12377.161.14~5/RELEASE_ARM64_T6041 arm64
ProductName:		macOS
ProductVersion:		26.6.2
BuildVersion:		25G83
/opt/homebrew/bin/go
go version go1.27.3 darwin/arm64
/opt/homebrew/bin/tinygo
tinygo version 0.44.0 darwin/arm64 (using go version go1.27.3 and LLVM version 22.1.4)
OPTIONAL clang: /usr/bin/clang
Apple clang version 21.0.0 (clang-2100.1.1.101)
Target: arm64-apple-darwin25.6.0
Thread model: posix
InstalledDir: /Library/Developer/CommandLineTools/usr/bin
OPTIONAL llvm-objdump: /opt/homebrew/opt/llvm/bin/llvm-objdump
Homebrew LLVM version 23.1.6
  Optimized build.


  Registered Targets:
    aarch64     - AArch64 (little endian)
    aarch64_32  - AArch64 (little endian ILP32)
    aarch64_be  - AArch64 (big endian)
    amdgcn      - legacy name for amdgpu
    amdgpu      - AMDGPU gfx6+
    arm         - ARM
    arm64       - ARM64 (little endian)
    arm64_32    - ARM64 (little endian ILP32)
    armeb       - ARM (big endian)
    avr         - Atmel AVR Microcontroller
    bpf         - BPF (host endian)
    bpfeb       - BPF (big endian)
    bpfel       - BPF (little endian)
    hexagon     - Hexagon
    lanai       - Lanai
    loongarch32 - 32-bit LoongArch
    loongarch64 - 64-bit LoongArch
    mips        - MIPS (32-bit big endian)
    mips64      - MIPS (64-bit big endian)
    mips64el    - MIPS (64-bit little endian)
    mipsel      - MIPS (32-bit little endian)
    msp430      - MSP430 [experimental]
    nvptx       - NVIDIA PTX 32-bit
    nvptx64     - NVIDIA PTX 64-bit
    ppc32       - PowerPC 32
    ppc32le     - PowerPC 32 LE
    ppc64       - PowerPC 64
    ppc64le     - PowerPC 64 LE
    r600        - AMD GPUs HD2XXX-HD6XXX
    riscv32     - 32-bit RISC-V
    riscv32be   - 32-bit big endian RISC-V
    riscv64     - 64-bit RISC-V
    riscv64be   - 64-bit big endian RISC-V
    sparc       - Sparc
    sparcel     - Sparc LE
    sparcv9     - Sparc V9
    spirv       - SPIR-V Logical
    spirv32     - SPIR-V 32-bit
    spirv64     - SPIR-V 64-bit
    systemz     - SystemZ
    thumb       - Thumb
    thumbeb     - Thumb (big endian)
    ve          - VE
    wasm32      - WebAssembly 32-bit
    wasm64      - WebAssembly 64-bit
    x86         - 32-bit X86: Pentium-Pro and above
    x86-64      - 64-bit X86: EM64T and AMD64
    xcore       - XCore
OPTIONAL llvm-nm: /opt/homebrew/opt/llvm/bin/llvm-nm
llvm-nm, compatible with GNU nm
Homebrew LLVM version 23.1.6
  Optimized build.
OPTIONAL llvm-size: /opt/homebrew/opt/llvm/bin/llvm-size
/opt/homebrew/opt/llvm/bin/llvm-size
Homebrew LLVM version 23.1.6
  Optimized build.
OPTIONAL llvm-readelf: /opt/homebrew/opt/llvm/bin/llvm-readelf
Homebrew LLVM version 23.1.6
  Optimized build.
OPTIONAL llc: /opt/homebrew/opt/llvm/bin/llc
Homebrew LLVM version 23.1.6
  Optimized build.
  Default target: arm64-apple-darwin25.6.0
  Host CPU: apple-m4

  Registered Targets:
    aarch64     - AArch64 (little endian)
    aarch64_32  - AArch64 (little endian ILP32)
    aarch64_be  - AArch64 (big endian)
    amdgcn      - legacy name for amdgpu
    amdgpu      - AMDGPU gfx6+
    arm         - ARM
    arm64       - ARM64 (little endian)
    arm64_32    - ARM64 (little endian ILP32)
    armeb       - ARM (big endian)
    avr         - Atmel AVR Microcontroller
    bpf         - BPF (host endian)
    bpfeb       - BPF (big endian)
    bpfel       - BPF (little endian)
    hexagon     - Hexagon
    lanai       - Lanai
    loongarch32 - 32-bit LoongArch
    loongarch64 - 64-bit LoongArch
    mips        - MIPS (32-bit big endian)
    mips64      - MIPS (64-bit big endian)
    mips64el    - MIPS (64-bit little endian)
    mipsel      - MIPS (32-bit little endian)
    msp430      - MSP430 [experimental]
    nvptx       - NVIDIA PTX 32-bit
    nvptx64     - NVIDIA PTX 64-bit
    ppc32       - PowerPC 32
    ppc32le     - PowerPC 32 LE
    ppc64       - PowerPC 64
    ppc64le     - PowerPC 64 LE
    r600        - AMD GPUs HD2XXX-HD6XXX
    riscv32     - 32-bit RISC-V
    riscv32be   - 32-bit big endian RISC-V
    riscv64     - 64-bit RISC-V
    riscv64be   - 64-bit big endian RISC-V
    sparc       - Sparc
    sparcel     - Sparc LE
    sparcv9     - Sparc V9
    spirv       - SPIR-V Logical
    spirv32     - SPIR-V 32-bit
    spirv64     - SPIR-V 64-bit
    systemz     - SystemZ
    thumb       - Thumb
    thumbeb     - Thumb (big endian)
    ve          - VE
    wasm32      - WebAssembly 32-bit
    wasm64      - WebAssembly 64-bit
    x86         - 32-bit X86: Pentium-Pro and above
    x86-64      - 64-bit X86: EM64T and AMD64
    xcore       - XCore
OPTIONAL opt: /opt/homebrew/opt/llvm/bin/opt
Homebrew LLVM version 23.1.6
  Optimized build.
  Default target: arm64-apple-darwin25.6.0
  Host CPU: apple-m4
OPTIONAL llvm-dis: /opt/homebrew/opt/llvm/bin/llvm-dis
Homebrew LLVM version 23.1.6
  Optimized build.
OPTIONAL llvm-as: /opt/homebrew/opt/llvm/bin/llvm-as
Homebrew LLVM version 23.1.6
  Optimized build.
OPTIONAL missing: wasm2wat
OPTIONAL missing: wasm-objdump
OPTIONAL missing: wasm-validate
OPTIONAL missing: openocd
OPTIONAL gdb: /opt/homebrew/bin/gdb
GNU gdb (GDB) 18.1
Copyright (C) 2026 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
OPTIONAL lldb: /usr/bin/lldb
lldb-2103.0.34.103
Apple Swift version 6.4 (swiftlang-6.4.0.34.1 clang-2100.3.34.1)
OPTIONAL missing: xtensa-esp32s3-elf-objdump
OPTIONAL missing: xtensa-esp-elf-objdump
GOOS="darwin"
GOARCH="arm64"
GOROOT="/opt/homebrew/Cellar/go/1.27.3/libexec"
GOPATH="/Users/nishiokahiroki/go"
GOCACHE="/Users/nishiokahiroki/Library/Caches/tinygo"
CGO_ENABLED="1"
TINYGOROOT="/opt/homebrew/Cellar/tinygo/0.44.0"
adafruit-esp32-feather-v2
ae-rp2040
amken-trio
arduino
arduino-leonardo
arduino-mega1280
arduino-mega2560
arduino-mkr1000
arduino-mkrwifi1010
arduino-nano
arduino-nano-new
arduino-nano33
arduino-uno
arduino-uno-q
arduino-uno-r4-minima
arduino-uno-r4-wifi
arduino-zero
atmega1284p
atsame54-xpro
attiny1616
badger2040
badger2040-w
badger2350
blinky2350
bluemicro840
bluepill
bluepill-clone
btt-skr-pico
challenger-rp2040
circuitplay-bluefruit
circuitplay-express
clue
clue-alpha
cortex-m-qemu
d1mini
digispark
elecrow-rp2040
elecrow-rp2350
embedfire-py32f002b
embedfire-py32f030
esp-c3-32s-kit
esp32-c3-devkit-rust-1
esp32-coreboard-v2
esp32-generic
esp32-mini32
esp32-qemu
esp32c3-12f
esp32c3-generic
esp32c3-supermini
esp32h2-devkitm-1
esp32s3-box-3
esp32s3-generic
esp32s3-supermini
feather-m0
feather-m0-express
feather-m4
feather-m4-can
feather-nrf52840
feather-nrf52840-sense
feather-rp2040
feather-stm32f405
gameboy-advance
gemma-m0
gnse
gobadge
gopher-arcade
gopher-badge
gopherbot
gopherbot2
grandcentral-m4
hifive1b
hw-651
hw-651-s110v8
itsybitsy-m0
itsybitsy-m4
itsybitsy-nrf52840
kb2040
lgt92
lorae5
m5paper
m5stack
m5stack-core2
m5stamp-c3
m5stamp-fly
m5stamp-s3a
m5stick-c
macropad-rp2040
maixbit
makerfabs-esp32c3spi35
matrixportal-m4
mch2022
mdbt50qrx-uf2
metro-m4-airlift
metro-rp2350
microbit
microbit-s110v8
microbit-v2
microbit-v2-s113v7
microbit-v2-s140v7
mksnanov3
nano-33-ble
nano-33-ble-s140v6-uf2
nano-33-ble-s140v7
nano-33-ble-s140v7-uf2
nano-rp2040
nicenano
nodemcu
nrf52840-mdk
nrf52840-mdk-usb-dongle
nrf52840-s140v6-uf2
nrf52840-s140v6-uf2-generic
nrf52840-s140v7-uf2
nucleo-f103rb
nucleo-f401re
nucleo-f722ze
nucleo-g0b1re
nucleo-h753zi
nucleo-l031k6
nucleo-l432kc
nucleo-l476rg
nucleo-l552ze
nucleo-wl55jc
p1am-100
particle-3rd-gen
particle-argon
particle-boron
particle-xenon
pca10031
pca10040
pca10040-s132v6
pca10056
pca10056-s140v6-uf2
pca10056-s140v7
pca10059
pca10059-s140v7
pga2350
pico
pico-plus2
pico-w
pico2
pico2-ice
pico2-w
pinetime
py32f002ax5
py32f002bx5
py32f003x4
py32f003x6
py32f003x7
py32f003x8
py32f030x4
py32f030x6
py32f030x7
py32f030x8
pybadge
pygamer
pyportal
qtpy
qtpy-esp32c3
qtpy-rp2040
rak4631
reelboard
reelboard-s140v7
riscv-qemu
simavr
stm32f469disco
stm32f4disco
stm32f4disco-1
stm32g0b1
stm32l0x1
stm32u031
stm32u585
swan
teensy36
teensy40
teensy41
thingplus-rp2040
thumby
tiny2350
tkey
trinket-m0
trinkey-qt2040
tufty2040
tufty2350
vicharak_shrike-lite
wasi
wasip1
wasip2
wasm
wasm-unknown
waveshare-rp2040-pizero
waveshare-rp2040-tiny
waveshare-rp2040-zero
waveshare-rp2350-pizero
wioterminal
x9pro
xiao
xiao-ble
xiao-ble-plus
xiao-esp32c3
xiao-esp32c6
xiao-esp32s3
xiao-rp2040
xiao-rp2350
```
