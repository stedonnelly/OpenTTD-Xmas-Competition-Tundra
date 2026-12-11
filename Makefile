# Xmas Competition - Tundra
#
# Needs the NML compiler: python -m pip install nml

GRF    = xmas-competition-tundra.grf
SOURCE = grf-main.nml
NMLC  ?= nmlc

# Where OpenTTD looks for NewGRFs on this machine.
INSTALL_DIR ?= $(HOME)/Documents/OpenTTD/newgrf

.PHONY: all install clean

all: $(GRF)

$(GRF): $(SOURCE) lang/english.lng $(wildcard gfx/*.png)
	$(NMLC) --grf $(GRF) $(SOURCE)

install: $(GRF)
	cp $(GRF) "$(INSTALL_DIR)/"

clean:
	rm -f $(GRF)
	rm -rf .nmlcache
