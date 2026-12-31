KERNEL_TARBALL = linux-7.0.10.tar.xz
KERNEL_TARBALL_URL = https://cdn.kernel.org/pub/linux/kernel/v7.x/$(KERNEL_TARBALL)
KERNEL_TARBALL_SHA256SUM = 094977eb62c20e3d1939fe81a92958a1f987f339446e532fa86963b2804e32dc

KERNEL_WORKDIR = linux-7.0.10
KERNEL_IMAGE = $(KERNEL_WORKDIR)/arch/riscv/boot/Image

ARCH = riscv
CROSS_COMPILE = ../../cc/riscv32-unknown-linux-musl/bin/riscv32-unknown-linux-musl-
export ARCH CROSS_COMPILE

.PHONY : all clean simulate menuconfig

all : $(KERNEL_IMAGE)

clean :
	$(MAKE) -C $(KERNEL_WORKDIR) mrproper

simulate : $(KERNEL_IMAGE)
	qemu-system-riscv32 -M virt -kernel $(KERNEL_IMAGE) -display none -serial stdio

menuconfig : | $(KERNEL_WORKDIR)
	$(MAKE) -C $(KERNEL_WORKDIR) menuconfig

$(KERNEL_IMAGE) : $(KERNEL_WORKDIR)/.config | $(KERNEL_WORKDIR)
	$(MAKE) -C $(KERNEL_WORKDIR)

$(KERNEL_WORKDIR)/.config : kernel.config | $(KERNEL_WORKDIR)
	$(MAKE) -C $(KERNEL_WORKDIR) mrproper
	cp $^ $@

$(KERNEL_WORKDIR) : $(KERNEL_TARBALL)
	tar xJf $(KERNEL_TARBALL)
	touch $@

$(KERNEL_TARBALL) :
	curl -o $@ $(KERNEL_TARBALL_URL)
	echo "$(KERNEL_TARBALL_SHA256SUM) $@" | sha256sum --check
