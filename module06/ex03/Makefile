OCAMLOPT ?= ocamlopt
OCAMLFLAGS ?=
LDLIBS ?=

ifeq ($(shell uname -s),Darwin)
export MACOSX_DEPLOYMENT_TARGET ?= $(shell sw_vers -productVersion)
endif

.PHONY: all clean fclean re

all: out

out: people.ml doctor.ml dalek.ml army.ml main.ml $(wildcard people.mli doctor.mli dalek.mli army.mli) Makefile
	$(OCAMLOPT) $(OCAMLFLAGS) -o out $(LDLIBS) $(wildcard people.mli) people.ml $(wildcard doctor.mli) doctor.ml $(wildcard dalek.mli) dalek.ml $(wildcard army.mli) army.ml main.ml
	$(MAKE) clean

clean:
	rm -f *.cmi *.cmo *.cmx *.o *.mli *.mli.tmp

fclean: clean
	rm -f out a.out

re: fclean
	$(MAKE) all
