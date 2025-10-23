#include <stdio.h>

extern "C" bool yywrap() { return true; }
extern "C" void yyerror(const char * msg) {
  puts(msg);
}

extern "C" void yyparse();

int main() {
  yyparse();
}
