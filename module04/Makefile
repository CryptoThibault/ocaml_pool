OCAMLOPT ?= ocamlopt
OCAMLFLAGS ?=
LDLIBS ?=

ifeq ($(shell uname -s),Darwin)
export MACOSX_DEPLOYMENT_TARGET ?= $(shell sw_vers -productVersion)
endif

EXERCISES := $(sort $(patsubst %/,%,$(dir $(wildcard ex[0-9]*/*.ml))))
EXECUTABLES := $(foreach exercise,$(EXERCISES),$(exercise)/out)
EX ?= $(EXERCISES)
INTERFACE_SOURCES := $(filter-out %/main.ml,$(foreach exercise,$(EX),$(wildcard $(exercise)/*.ml)))
MANUAL_INTERFACES :=
INTERFACES := $(filter-out $(MANUAL_INTERFACES),$(INTERFACE_SOURCES:.ml=.mli))

.PHONY: all interfaces clean fclean re $(EXERCISES)

all: $(EXERCISES)

interfaces: $(INTERFACES)

$(INTERFACES): %.mli: %.ml
	cd $(dir $<) && $(OCAMLOPT) $(OCAMLFLAGS) -i $(notdir $<) > $(notdir $@).tmp && mv $(notdir $@).tmp $(notdir $@)

clean:
	rm -f ex[0-9]*/*.cmi ex[0-9]*/*.cmo ex[0-9]*/*.cmx ex[0-9]*/*.o
	rm -f $(filter-out $(MANUAL_INTERFACES),$(wildcard ex[0-9]*/*.mli)) ex[0-9]*/*.mli.tmp

fclean: clean
	rm -f $(EXECUTABLES) ex[0-9]*/a.out

re: fclean
	$(MAKE) all

.SECONDEXPANSION:
$(EXERCISES): %: %/out

ex00/out: LDLIBS += unix.cmxa
ex00/out ex00/micronap.mli: OCAMLFLAGS += -I +unix

$(EXECUTABLES): %/out: $$(wildcard $$*/*.mli) $$(wildcard $$*/*.ml)
	cd $* && $(OCAMLOPT) $(OCAMLFLAGS) -o out $(LDLIBS) $(notdir $^)
	rm -f $(patsubst %.ml,%.cmi,$(filter %.ml,$^)) $(patsubst %.ml,%.cmx,$(filter %.ml,$^)) $(patsubst %.ml,%.o,$(filter %.ml,$^))
