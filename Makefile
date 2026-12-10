CFLAGS ?= -O2 -Wall -Wextra -Werror -std=c11
PYTHON ?= python3
OUTPUT ?= out/ub-smi

all: $(OUTPUT)

$(OUTPUT): ub_smi/ub_smi.c Makefile
	mkdir -p "$(@D)"
	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) "$<" -o "$@" $(LDLIBS)

test:
	$(PYTHON) -m unittest discover -s tests -v

clean:
	rm -f -- "$(OUTPUT)"

.PHONY: all test clean
