%{
#include "y.tab.h"
extern int line_num;
%}
%option noyywrap
%%
"shuru"     { return SHURU; }
"khatam"    { return KHATAM; }
"rahko"     { return RAHKO; }
"dalo"      { return DALO; }
"Agar"      { return AGAR; }
"warna"     { return WARNA; }
"jabtak"    { return JABTAK; }
"socho"     { return SOCHO; }
"lo"        { return LO; }
"Wapas"     { return WAPAS; }
"+"         { return PLUS; }
"-"         { return MINUS; }
"*"         { return MULTIPLY; }
"/"         { return DIVIDE; }
"="         { return ASSIGN; }
"=="        { return EQ; }
"!="        { return NEQ; }
"<"         { return LT; }
">"         { return GT; }
"<="        { return LE; }
">="        { return GE; }
"("         { return LPAREN; }
")"         { return RPAREN; }
"{"         { return LBRACE; }
"}"         { return RBRACE; }
";"         { return SEMICOLON; }
","         { return COMMA; }
[a-zA-Z][a-zA-Z0-9]*    { yylval.str = strdup(yytext); return IDENTIFIER; }
[0-9]+                  { yylval.num = atoi(yytext); return NUMBER; }
[ \t]+      ;
\n          { line_num++; }
.           { return UNKNOWN; }
%%
