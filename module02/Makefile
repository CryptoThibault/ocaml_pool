OCAMLOPT ?= ocamlopt

ifeq ($(shell uname -s),Darwin)
export MACOSX_DEPLOYMENT_TARGET ?= $(shell sw_vers -productVersion)
endif

EXERCISES := $(sort $(patsubst %/,%,$(dir $(wildcard ex[0-9]*/*.ml))))
EXECUTABLES := $(foreach exercise,$(EXERCISES),$(exercise)/out)

.PHONY: all clean fclean re $(EXERCISES)

all: $(EXERCISES)

clean:
	rm -f ex[0-9]*/*.cmi ex[0-9]*/*.cmo ex[0-9]*/*.cmx ex[0-9]*/*.o

fclean: clean
	rm -f $(EXECUTABLES) ex[0-9]*/a.out

re: fclean
	$(MAKE) all

.SECONDEXPANSION:
$(EXERCISES): %: %/out

$(EXECUTABLES): %/out: $$(wildcard $$*/*.ml)
	cd $* && $(OCAMLOPT) -o out $(notdir $^)
	rm -f $(patsubst %.ml,%.cmi,$^) $(patsubst %.ml,%.cmx,$^) $(patsubst %.ml,%.o,$^)
