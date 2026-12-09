OCAMLOPT ?= ocamlopt
OCAMLFLAGS ?=
LDLIBS ?=
OCAMLFLAGS += -I +unix
LDLIBS += unix.cmxa

ifeq ($(shell uname -s),Darwin)
export MACOSX_DEPLOYMENT_TARGET ?= $(shell sw_vers -productVersion)
endif

.PHONY: all run clean fclean re

all: out

run: out
	./out 10 2 7

out: people.ml doctor.ml dalek.ml army.ml galifrey.ml main.ml $(wildcard people.mli doctor.mli dalek.mli army.mli galifrey.mli) Makefile
	$(OCAMLOPT) $(OCAMLFLAGS) -o out $(LDLIBS) $(wildcard people.mli) people.ml $(wildcard dalek.mli) dalek.ml $(wildcard doctor.mli) doctor.ml $(wildcard army.mli) army.ml $(wildcard galifrey.mli) galifrey.ml main.ml
	$(MAKE) clean

clean:
	rm -f *.cmi *.cmo *.cmx *.o *.mli *.mli.tmp

fclean: clean
	rm -f out a.out

re: fclean
	$(MAKE) all
