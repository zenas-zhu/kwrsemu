BINUTILS_TARBALL = binutils-2.46.0.tar.xz
BINUTILS_TARBALL_URL = https://ftpmirror.gnu.org/binutils/$(BINUTILS_TARBALL)
BINUTILS_TARBALL_SHA256SUM = d75a94f4d73e7a4086f7513e67e439e8fcdcbb726ffe63f4661744e6256b2cf2

GCC_TARBALL = gcc-15.2.0.tar.xz
GCC_TARBALL_URL = https://ftpmirror.gnu.org/gcc/gcc-15.2.0/$(GCC_TARBALL)
GCC_TARBALL_SHA256SUM = 438fd996826b0c82485a29da03a72d71d6e3541a83ec702df4271f6fe025d24e

TARGET = riscv32-unknown-linux-musl
PREFIX = $(CURDIR)/$(TARGET)

BINUTILS_DIR = binutils-2.46.0
GCC_DIR = gcc-15.2.0

BINUTILS_BUILDDIR = build/binutils
GCC_BUILDDIR = build/gcc
BINUTILS_TARGET = build/binutils_built
GCC_1_TARGET = build/gcc1_built

.PHONY : all clean

all : $(BINUTILS_TARGET) $(GCC_1_TARGET)

clean :
	rm -rf build
	rm -rf $(PREFIX)

$(BINUTILS_TARGET) : | $(BINUTILS_DIR) $(BINUTILS_BUILDDIR)
	cd $(BINUTILS_BUILDDIR) ; ../../$(BINUTILS_DIR)/configure --target=$(TARGET) --prefix=$(PREFIX) --disable-nls --with-sysroot
	$(MAKE) -C $(BINUTILS_BUILDDIR)
	$(MAKE) -C $(BINUTILS_BUILDDIR) install
	touch $@

$(GCC_1_TARGET) : | $(GCC_DIR) $(GCC_BUILDDIR)
	cd $(GCC_DIR) ; contrib/download_prerequisites --no-isl
	cd $(GCC_BUILDDIR) ; ../../$(GCC_DIR)/configure --target=$(TARGET) --prefix=$(PREFIX) --disable-nls --enable-languages=c --without-headers --disable-shared --disable-threads
	$(MAKE) -C $(GCC_BUILDDIR) all-gcc
	$(MAKE) -C $(GCC_BUILDDIR) all-target-libgcc
	$(MAKE) -C $(GCC_BUILDDIR) install-gcc
	$(MAKE) -C $(GCC_BUILDDIR) install-target-libgcc
	touch $@

$(BINUTILS_BUILDDIR) :
	mkdir -p $@

$(GCC_BUILDDIR) :
	mkdir -p $@

$(BINUTILS_WORKDIR) : $(BINUTILS_TARBALL)
	tar xJf $(BINUTILS_TARBALL)
	touch $@

$(BINUTILS_TARBALL) :
	curl -L -o $@ $(BINUTILS_TARBALL_URL)
	echo "$(BINUTILS_TARBALL_SHA256SUM) $@" | sha256sum --check

$(GCC_WORKDIR) : $(GCC_TARBALL)
	tar xJf $(GCC_TARBALL)
	touch $@

$(GCC_TARBALL) :
	curl -L -o $@ $(GCC_TARBALL_URL)
	echo "$(GCC_TARBALL_SHA256SUM) $@" | sha256sum --check
