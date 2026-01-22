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
