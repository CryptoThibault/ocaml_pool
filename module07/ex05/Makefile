OCAMLOPT ?= ocamlopt
OCAMLFLAGS ?=
LDLIBS ?=

ifeq ($(shell uname -s),Darwin)
export MACOSX_DEPLOYMENT_TARGET ?= $(shell sw_vers -productVersion)
endif

.PHONY: all clean fclean re

all: out

out: atom.ml molecule.ml alkane.ml reaction.ml alkane_combustion.ml main.ml $(wildcard atom.mli molecule.mli alkane.mli reaction.mli alkane_combustion.mli) Makefile
	$(OCAMLOPT) $(OCAMLFLAGS) -o out $(LDLIBS) $(wildcard atom.mli) atom.ml $(wildcard molecule.mli) molecule.ml $(wildcard alkane.mli) alkane.ml $(wildcard reaction.mli) reaction.ml $(wildcard alkane_combustion.mli) alkane_combustion.ml main.ml
	$(MAKE) clean

clean:
	rm -f *.cmi *.cmo *.cmx *.o *.mli *.mli.tmp

fclean: clean
	rm -f out a.out

re: fclean
	$(MAKE) all
