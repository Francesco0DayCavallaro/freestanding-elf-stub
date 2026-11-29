CC = clang
LD = ld.lld
CFLAGS_COMMON = -ffreestanding -nostdlib -Wall -Wextra -O2 -pipe
CFLAGS_X86_64 = $(CFLAGS_COMMON) -target x86_64-unknown-linux-gnu -march=x86-64
CFLAGS_AARCH64 = $(CFLAGS_COMMON) -target aarch64-unknown-linux-gnu -march=armv8-a
LDFLAGS_COMMON = -static -nostdlib -z max-page-size=4096
LDFLAGS_X86_64 = $(LDFLAGS_COMMON) -m elf_x86_64
LDFLAGS_AARCH64 = $(LDFLAGS_COMMON) -m aarch64linux

BUILD_DIR = build
SRC_DIR = src
ARCH_DIR = arch

X86_64_OBJS = $(BUILD_DIR)/x86_64/start.o $(BUILD_DIR)/x86_64/main.o
AARCH64_OBJS = $(BUILD_DIR)/aarch64/start.o $(BUILD_DIR)/aarch64/main.o

X86_64_ELF = $(BUILD_DIR)/x86_64/freestanding.elf
AARCH64_ELF = $(BUILD_DIR)/aarch64/freestanding.elf

.PHONY: all x86_64 aarch64 clean inspect-x86_64 inspect-aarch64

all: x86_64 aarch64

x86_64: $(X86_64_ELF)

aarch64: $(AARCH64_ELF)

$(X86_64_ELF): $(X86_64_OBJS) linker.ld
	@mkdir -p $(@D)
	$(LD) $(LDFLAGS_X86_64) -T linker.ld -o $@ $(X86_64_OBJS)
	$(STRIP) --strip-all $@ 2>/dev/null || true

$(AARCH64_ELF): $(AARCH64_OBJS) linker.ld
	@mkdir -p $(@D)
	$(LD) $(LDFLAGS_AARCH64) -T linker.ld -o $@ $(AARCH64_OBJS)
	$(STRIP) --strip-all $@ 2>/dev/null || true

$(BUILD_DIR)/x86_64/start.o: $(ARCH_DIR)/x86_64/start.S
	@mkdir -p $(@D)
	$(CC) $(CFLAGS_X86_64) -c -o $@ $<

$(BUILD_DIR)/x86_64/main.o: $(SRC_DIR)/main.c
	@mkdir -p $(@D)
	$(CC) $(CFLAGS_X86_64) -c -o $@ $<

$(BUILD_DIR)/aarch64/start.o: $(ARCH_DIR)/aarch64/start.S
	@mkdir -p $(@D)
	$(CC) $(CFLAGS_AARCH64) -c -o $@ $<

$(BUILD_DIR)/aarch64/main.o: $(SRC_DIR)/main.c
	@mkdir -p $(@D)
	$(CC) $(CFLAGS_AARCH64) -c -o $@ $<

inspect-x86_64: $(X86_64_ELF)
	@echo "=== Program Headers ==="
	readelf -l $(X86_64_ELF)
	@echo ""
	@echo "=== Disassembly ==="
	objdump -d $(X86_64_ELF)

inspect-aarch64: $(AARCH64_ELF)
	@echo "=== Program Headers ==="
	readelf -l $(AARCH64_ELF)
	@echo ""
	@echo "=== Disassembly ==="
	objdump -d $(AARCH64_ELF)

clean:
	rm -rf $(BUILD_DIR)