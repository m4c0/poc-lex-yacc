.PHONY: all clean

all: main
	./main < example.lsp

clean:
	rm *.c *.o main

main: main.cpp lex.yy.o
	clang++ -o $@ $^

%.o: %.c
	clang -o $@ -c $<

y.tab.c: yacc.y
	yacc yacc.y

lex.yy.c: lex.l y.tab.c
	lex lex.l
