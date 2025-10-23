%{
extern int yylex();
extern void yyerror(const char *);
%}

%token ATOM
%token LPAREN
%token RPAREN

%%

start:
     | expr start

expr: LPAREN ATOM expr_params RPAREN

expr_params:
           | expr_param expr_params

expr_param: expr | ATOM

%%

