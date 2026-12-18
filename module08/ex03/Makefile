OCAMLOPT ?= ocamlopt
OCAMLFLAGS ?=
LDLIBS ?=

ifeq ($(shell uname -s),Darwin)
export MACOSX_DEPLOYMENT_TARGET ?= $(shell sw_vers -productVersion)
endif

.PHONY: all clean fclean re

all: out

out: try.ml main.ml $(wildcard try.mli) Makefile
	$(OCAMLOPT) $(OCAMLFLAGS) -o out $(LDLIBS) $(wildcard try.mli) try.ml main.ml
	$(MAKE) clean

clean:
	rm -f *.cmi *.cmo *.cmx *.o *.mli *.mli.tmp

fclean: clean
	rm -f out a.out

re: fclean
	$(MAKE) all
