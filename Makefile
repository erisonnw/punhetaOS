BUILD_DIR       := build
BIN_DIR         := $(BUILD_DIR)/bin
DISK_IMG        := $(BUILD_DIR)/disco.img

MBR_BIN         := $(BIN_DIR)/mbr.bin
STAGE2_BIN      := $(BIN_DIR)/stage2.bin
SUBDIRS         := arch

.PHONY: all clean build_subdirs image run debug

all: clean build_subdirs image run

build_subdirs:
	@for dir in $(SUBDIRS); do \
		$(MAKE) -C $$dir; \
	done

image: build_subdirs
	@mkdir -p $(BUILD_DIR)
	dd if=/dev/zero of=$(DISK_IMG) bs=512 count=2880 status=none
	dd if=$(MBR_BIN) of=$(DISK_IMG) bs=512 seek=0 conv=notrunc status=none
	dd if=$(STAGE2_BIN) of=$(DISK_IMG) bs=512 seek=1 conv=notrunc status=none

	# Calcula automaticamente onde o Stage 2 termina (em setores de 512B):
	# @STAGE2_SECTORS=$$(( ($$(stat -c%s $(STAGE2_BIN)) + 511) / 512 )); \
	# KERNEL_START=$$(( 1 + $$STAGE2_SECTORS )); \
	# dd if=$(KERNEL_BIN) of=$(DISK_IMG) bs=512 seek=$$KERNEL_START conv=notrunc status=none

run: $(DISK_IMG)
	#qemu-system-i386 -drive format=raw,file=$(DISK_IMG)

debug: $(DISK_IMG)
	# qemu-system-i386 -drive format=raw,file=$(DISK_IMG) -s -S &
	gdb -ex "target remote localhost:1234" -ex "set architecture i8086"

clean:
	@rm -rf $(BUILD_DIR)

