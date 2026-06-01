KERNEL_TARBALL = linux-7.0.10.tar.xz
KERNEL_TARBALL_URL = https://cdn.kernel.org/pub/linux/kernel/v7.x/$(KERNEL_TARBALL)
KERNEL_TARBALL_SHA256SUM = 094977eb62c20e3d1939fe81a92958a1f987f339446e532fa86963b2804e32dc

KERNEL_WORKDIR = linux-7.0.10
KERNEL_IMAGE = $(KERNEL_WORKDIR)/arch/riscv/boot/Image

.PHONY : all clean

all : $(KERNEL_IMAGE)

clean :
	$(MAKE) -C $(KERNEL_WORKDIR) mrproper

$(KERNEL_IMAGE) : $(KERNEL_WORKDIR)/.config | $(KERNEL_WORKDIR)
	$(MAKE) -C $(KERNEL_WORKDIR) ARCH=riscv CROSS_COMPILE=riscv32-unknown-linux-gnu-

$(KERNEL_WORKDIR)/.config : kernel-merge.config | $(KERNEL_WORKDIR)
	$(MAKE) -C $(KERNEL_WORKDIR) ARCH=riscv CROSS_COMPILE=riscv32-unknown-linux-gnu- mrproper
	$(MAKE) -C $(KERNEL_WORKDIR) ARCH=riscv CROSS_COMPILE=riscv32-unknown-linux-gnu- tinyconfig
	$(MAKE) -C $(KERNEL_WORKDIR) ARCH=riscv CROSS_COMPILE=riscv32-unknown-linux-gnu- 32-bit.config
	cd $(KERNEL_WORKDIR) ; ARCH=riscv CROSS_COMPILE=riscv32-unknown-linux-gnu- scripts/kconfig/merge_config.sh -Q .config ../kernel-merge.config

$(KERNEL_WORKDIR) : $(KERNEL_TARBALL)
	tar xJf $(KERNEL_TARBALL)
	touch $@

$(KERNEL_TARBALL) :
	curl -o $@ $(KERNEL_TARBALL_URL)
	echo "$(KERNEL_TARBALL_SHA256SUM) $@" | sha256sum --check
