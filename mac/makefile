# Karabiner-Elements complex modifications.
# Edit the .yml files; the .json files are generated from them.
# Needs mikefarah/yq v4 (brew install yq).

KARABINER_ASSETS := $(HOME)/.config/karabiner/assets/complex_modifications
RULES := capslock mouse

compile: $(RULES:=.json)

%.json: %.yml
	yq eval -o=json $< > $@

install: compile
	mkdir -p $(KARABINER_ASSETS)
	cp $(RULES:=.json) right_shift.json $(KARABINER_ASSETS)/

# Fails if a .json file is out of date with its .yml source (needs PyYAML).
check:
	python3 check_sync.py $(RULES)

.PHONY: compile install check
