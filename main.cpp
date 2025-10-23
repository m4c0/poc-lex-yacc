#include <stdio.h>

extern "C" bool yywrap() { return true; }
extern "C" void yylex();

int main() {
  yylex();
}
