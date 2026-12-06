GAS             = as
GASFLAGS        = --32 -I../include/kernel/ -Icore/
LD              = ld
LDFLAGS         = -T$(LINKER_DIR)/kern32.ld

BUILD_DIR       := ../build
OBJECT_DIR      := $(BUILD_DIR)/obj/kernel
BINARY_DIR      := $(BUILD_DIR)/bin
LINKER_DIR      := ./linkers

SRCS            := $(wildcard ./*.s)
OBJS            := $(patsubst ./%.s, $(OBJECT_DIR)/%.o, $(SRCS))

KERN32_BIN      := $(BINARY_DIR)/kern32.bin

.PHONY: all dir clean build
all: dir build

dir:
	@mkdir -p $(OBJECT_DIR) $(BINARY_DIR)

build: $(KERN32_BIN)

$(OBJECT_DIR)/%.o: ./%.s
	$(GAS) $(GASFLAGS) $< -o $@

$(KERN32_BIN): $(OBJS)
	$(LD) $(LDFLAGS) $^ -o $@

clean:
	@rm -rf $(OBJECT_DIR)/* $(BINARY_DIR)/*

