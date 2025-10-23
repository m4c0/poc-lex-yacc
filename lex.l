%{
#include "y.tab.c"
%}

%%

[' '\n] ;

"(" return LPAREN;
")" return RPAREN;

[A-Za-z0-9]+ return ATOM;

