GAS             = as
GASFLAGS        = --32 -I../include/arch -I../arch/core -I../arch/i386
LD              = ld

BUILD_DIR       := ../build
OBJECT_DIR      := $(BUILD_DIR)/obj/arch
BINARY_DIR      := $(BUILD_DIR)/bin
LOADER_DIR      := i386
LINKER_DIR      := $(LOADER_DIR)/linkers

SRCS            := $(wildcard $(LOADER_DIR)/*.s)
OBJS            := $(patsubst $(LOADER_DIR)/%.s, $(OBJECT_DIR)/%.o, $(SRCS))

MBR_BIN         := $(BINARY_DIR)/mbr.bin
STAGE2_BIN      := $(BINARY_DIR)/stage2.bin

.PHONY: all dir clean build

all: dir build

dir:
	@mkdir -p $(OBJECT_DIR) $(BINARY_DIR)

build: $(MBR_BIN) $(STAGE2_BIN)

$(OBJECT_DIR)/%.o: $(LOADER_DIR)/%.s
	$(GAS) $(GASFLAGS) $< -o $@

$(MBR_BIN): $(OBJECT_DIR)/mbr.o
	$(LD) -T $(LINKER_DIR)/mbr.ld $< -o $@

$(STAGE2_BIN): $(OBJECT_DIR)/stage2.o
	$(LD) -T $(LINKER_DIR)/stage2.ld $< -o $@

clean:
	@rm -rf $(OBJECT_DIR) $(MBR_BIN) $(STAGE2_BIN)

