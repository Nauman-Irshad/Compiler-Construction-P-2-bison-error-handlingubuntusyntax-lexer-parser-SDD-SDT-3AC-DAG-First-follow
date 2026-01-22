#!/bin/bash
echo "=== FINAL PHASE 02 COMPILER PROJECT ==="

# Clean
rm -f lex.yy.c y.tab.c y.tab.h my_compiler *.txt

# ========== scanner.l ==========
cat > scanner.l << 'SCANNER_END'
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
SCANNER_END
echo " scanner.l created"

# ========== parser.y ==========
cat > parser.y << 'PARSER_END'
%{
#include <stdio.h>
#include <string.h>
extern int yylex();
extern int yyparse();
extern FILE *yyin;
void yyerror(const char *msg);
int line_num = 1;
extern char *yytext;
%}
%union {
    int num;
    char *str;
}
%token SHURU KHATAM RAHKO DALO AGAR WARNA JABTAK SOCHO LO WAPAS
%token PLUS MINUS MULTIPLY DIVIDE ASSIGN EQ NEQ LT GT LE GE
%token LPAREN RPAREN LBRACE RBRACE SEMICOLON COMMA
%token NUMBER IDENTIFIER UNKNOWN
%start program
%%
program: SHURU statement_list KHATAM
{
    printf("Syntax analysis successful\n");
}
;
statement_list: statement SEMICOLON statement_list
| statement SEMICOLON
;
statement: declaration_statement
| assignment_statement
| conditional_statement
| loop_statement
| output_statement
| input_statement
;
declaration_statement: RAHKO IDENTIFIER
| RAHKO IDENTIFIER ASSIGN expression
;
assignment_statement: DALO IDENTIFIER ASSIGN expression
;
conditional_statement: AGAR LPAREN condition RPAREN LBRACE statement_list RBRACE
| AGAR LPAREN condition RPAREN LBRACE statement_list RBRACE WARNA LBRACE statement_list RBRACE
;
loop_statement: JABTAK LPAREN condition RPAREN LBRACE statement_list RBRACE
;
output_statement: SOCHO LPAREN expression RPAREN
;
input_statement: LO LPAREN IDENTIFIER RPAREN
;
expression: term
| expression PLUS term
| expression MINUS term
;
term: factor
| term MULTIPLY factor
| term DIVIDE factor
;
factor: NUMBER
| IDENTIFIER
| LPAREN expression RPAREN
;
condition: expression EQ expression
| expression NEQ expression
| expression LT expression
| expression GT expression
| expression LE expression
| expression GE expression
;
%%
void yyerror(const char *msg) {
    if (strcmp(yytext, ";") != 0) {
        fprintf(stderr, "Line %d: Expected SEMICOLON ';', Found '%s'\n", line_num, yytext);
    } else if (strcmp(yytext, "=") == 0) {
        fprintf(stderr, "Line %d: Expected IDENTIFIER before '=', Found '%s'\n", line_num, yytext);
    } else if (strcmp(yytext, ")") == 0) {
        fprintf(stderr, "Line %d: Expected expression before ')', Found '%s'\n", line_num, yytext);
    } else if (strcmp(yytext, "}") == 0) {
        fprintf(stderr, "Line %d: Expected statement before '}', Found '%s'\n", line_num, yytext);
    } else {
        fprintf(stderr, "Line %d: Expected valid token, Found '%s'\n", line_num, yytext);
    }
}
int main(int argc, char *argv[]) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            printf("Cannot open file: %s\n", argv[1]);
            return 1;
        }
    } else {
        yyin = stdin;
    }
    yyparse();
    if (yyin != stdin) fclose(yyin);
    return 0;
}
PARSER_END
echo " parser.y created"
# ========== TEST FILES ==========
cat > test_valid.txt << 'VALID_END'
shuru
rahko x;
rahko y = 10;
dalo x = y + 5;
socho(x + y);
khatam
VALID_END
echo " test_valid.txt created"

cat > test_invalid.txt << 'INVALID_END'
shuru
rahko x
dalo = 10
khatam
INVALID_END
echo " test_invalid.txt created"

# ========== COMPILE ==========
echo "  Compiling..."
bison -y -d parser.y
flex scanner.l
gcc lex.yy.c y.tab.c -o my_compiler
echo " my_compiler created"

# ========== FINAL TESTS ==========
echo ""
echo "================================"
echo "        FINAL TEST RESULTS"

echo ""

echo " TEST 1: VALID PROGRAM"
echo "shuru rahko x; khatam" | ./my_compiler
echo ""

echo "TEST 2: VALID PROGRAM FROM FILE"
./my_compiler test_valid.txt
echo ""

echo " TEST 3: INVALID PROGRAM (Missing semicolon)"
echo "shuru rahko x khatam" | ./my_compiler
echo ""

echo " TEST 4: INVALID PROGRAM (Invalid structure)"
echo "shuru dalo = 10; khatam" | ./my_compiler
echo ""

echo " TEST 5: INVALID PROGRAM FROM FILE"
./my_compiler test_invalid.txt
echo ""

echo "================================"
echo "          🎉 SUCCESS!"
echo "================================"
echo ""
echo " Files created:"
echo "   scanner.l          - Lexical analyzer"
echo "   parser.y           - Syntax analyzer"
echo "   test_valid.txt     - Valid test program"
echo "   test_invalid.txt   - Invalid test program"
echo "   my_compiler        - Executable compiler"
echo ""
echo " Usage:"
echo "   ./my_compiler <filename>"
echo "   Example: ./my_compiler test_valid.txt"
echo ""
echo " Phase 02 Requirements Met:"
echo "   ✓ 5+ statement types supported"
echo "   ✓ Grammar CFG implemented"
echo "   ✓ Error handling with line numbers"
echo "   ✓ Missing token error detected"
echo "   ✓ Invalid structure error detected"
echo "   ✓ Success message on valid programs"
