OCAMLOPT ?= ocamlopt

EXERCISES := $(sort $(patsubst %/,%,$(dir $(wildcard ex[0-9]*/*.ml))))
EXECUTABLES := $(foreach exercise,$(EXERCISES),$(exercise)/$(exercise))

.PHONY: all clean fclean re $(EXERCISES)

all: $(EXERCISES)

clean:
	rm -f ex[0-9]*/*.cmi ex[0-9]*/*.cmo ex[0-9]*/*.cmx ex[0-9]*/*.o

fclean: clean
	rm -f $(EXECUTABLES) ex[0-9]*/a.out

re: fclean
	$(MAKE) all

define exercise_rule
$(1): $(1)/$(1)

$(1)/$(1): $(wildcard $(1)/*.ml)
	cd $(1) && $$(OCAMLOPT) -o $(1) $$(notdir $$^)
	rm -f $$(patsubst %.ml,%.cmi,$$^) $$(patsubst %.ml,%.cmx,$$^) $$(patsubst %.ml,%.o,$$^)
endef

$(foreach exercise,$(EXERCISES),$(eval $(call exercise_rule,$(exercise))))
