# AON Runtime - Makefile
# Build configuration for the low-level AON execution environment.
# Assumes a Linux x86-64 environment (e.g., Ubuntu in Docker).

# Tools
AS  := nasm
LD  := ld

# Directories
BUILD_DIR := build

# Targets
BIN_NAME  := aon-runtime
BIN_PATH  := $(BUILD_DIR)/$(BIN_NAME)
OBJ_PATH  := $(BUILD_DIR)/aon_runtime.o

# Default target: build the runtime
.PHONY: all
all: $(BIN_PATH)

# Ensure build directory exists
$(BUILD_DIR):
	@mkdir -p $(BUILD_DIR)

# Assemble the AON Runtime entrypoint and syscall layer
$(OBJ_PATH): aon_runtime.asm | $(BUILD_DIR)
	$(AS) -f elf64 aon_runtime.asm -o $(OBJ_PATH)

# Link into a freestanding ELF64 binary with no libc
$(BIN_PATH): $(OBJ_PATH)
	$(LD) -nostdlib -o $(BIN_PATH) $(OBJ_PATH)

# Run the built binary
.PHONY: run
run: $(BIN_PATH)
	./$(BIN_PATH)

# Remove build artifacts
.PHONY: clean
clean:
	rm -rf $(BUILD_DIR)

# Debug info target (prints variables)
.PHONY: info
info:
	@echo "AS        = $(AS)"
	@echo "LD        = $(LD)"
	@echo "BUILD_DIR = $(BUILD_DIR)"
	@echo "BIN_PATH  = $(BIN_PATH)"
