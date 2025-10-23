.PHONY: all

all: main
	./main < example.lsp

main: main.cpp lex.o
	clang++ -o $@ $^

%.o: %.c
	clang -o $@ -c $<

lex.c: lex.l
	lex -o $@ $<
