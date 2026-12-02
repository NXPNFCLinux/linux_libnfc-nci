LLCP13 ?= 0

DEBUG ?= 1

ifneq ($(HOST),)
CONFIG_ARGS += --host=$(HOST)
endif

ifneq ($(INSTALL_PATH),)
CONFIG_ARGS += --prefix=$(INSTALL_PATH)
endif

ifeq ($(LLCP13),1)
CONFIG_ARGS += --enable-llcp1_3
endif

ifeq ($(DEBUG),1)
CONFIG_ARGS += --enable-debug
endif


all: | Makefile
	@echo "Compiling library"
	$(MAKE) -f Makefile

Makefile: configure
	@echo "Generating Makefile"
	@echo "CONFIG_ARGS=$(CONFIG_ARGS)"
	./configure $(CONFIG_ARGS)

configure: bootstrap
	@echo "Generating configure script"
	./bootstrap

install: all
	$(MAKE) -f Makefile install

clean:
ifneq ($(wildcard Makefile),)
	$(MAKE) -f Makefile maintainer-clean
endif
	rm -f configure stamp-h1 libtool config.* Makefile.in ltmain.sh compile missing install-sh aclocal.m4 depcomp
	rm -rf m4
	find . -name '.deps' -exec rm -rf {} +

.PHONY: all install clean
.EXPORT_ALL_VARIABLES:
