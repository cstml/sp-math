.PHONY: all run clean deps

NAME = example
SRC  = $(NAME).sp

all: bin/$(NAME)

bin:
	mkdir -p $@

bin/$(NAME): $(SRC) | bin
	spcc $(SRC) -o $@

run: bin/$(NAME)
	./bin/$(NAME)

deps:
	spcd fetch

clean:
	rm -rf bin/ spcd_lib/
