/* A Bison parser, made by GNU Bison 3.8.2.  */

/* Bison interface for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2021 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <https://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

/* DO NOT RELY ON FEATURES THAT ARE NOT DOCUMENTED in the manual,
   especially those whose name start with YY_ or yy_.  They are
   private implementation details that can be changed or removed.  */

#ifndef YY_YY_Y_TAB_H_INCLUDED
# define YY_YY_Y_TAB_H_INCLUDED
/* Debug traces.  */
#ifndef YYDEBUG
# define YYDEBUG 0
#endif
#if YYDEBUG
extern int yydebug;
#endif

/* Token kinds.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
  enum yytokentype
  {
    YYEMPTY = -2,
    YYEOF = 0,                     /* "end of file"  */
    YYerror = 256,                 /* error  */
    YYUNDEF = 257,                 /* "invalid token"  */
    SHURU = 258,                   /* SHURU  */
    KHATAM = 259,                  /* KHATAM  */
    RAHKO = 260,                   /* RAHKO  */
    DALO = 261,                    /* DALO  */
    AGAR = 262,                    /* AGAR  */
    WARNA = 263,                   /* WARNA  */
    JABTAK = 264,                  /* JABTAK  */
    SOCHO = 265,                   /* SOCHO  */
    LO = 266,                      /* LO  */
    WAPAS = 267,                   /* WAPAS  */
    PLUS = 268,                    /* PLUS  */
    MINUS = 269,                   /* MINUS  */
    MULTIPLY = 270,                /* MULTIPLY  */
    DIVIDE = 271,                  /* DIVIDE  */
    ASSIGN = 272,                  /* ASSIGN  */
    EQ = 273,                      /* EQ  */
    NEQ = 274,                     /* NEQ  */
    LT = 275,                      /* LT  */
    GT = 276,                      /* GT  */
    LE = 277,                      /* LE  */
    GE = 278,                      /* GE  */
    LPAREN = 279,                  /* LPAREN  */
    RPAREN = 280,                  /* RPAREN  */
    LBRACE = 281,                  /* LBRACE  */
    RBRACE = 282,                  /* RBRACE  */
    SEMICOLON = 283,               /* SEMICOLON  */
    COMMA = 284,                   /* COMMA  */
    NUMBER = 285,                  /* NUMBER  */
    IDENTIFIER = 286,              /* IDENTIFIER  */
    UNKNOWN = 287                  /* UNKNOWN  */
  };
  typedef enum yytokentype yytoken_kind_t;
#endif
/* Token kinds.  */
#define YYEMPTY -2
#define YYEOF 0
#define YYerror 256
#define YYUNDEF 257
#define SHURU 258
#define KHATAM 259
#define RAHKO 260
#define DALO 261
#define AGAR 262
#define WARNA 263
#define JABTAK 264
#define SOCHO 265
#define LO 266
#define WAPAS 267
#define PLUS 268
#define MINUS 269
#define MULTIPLY 270
#define DIVIDE 271
#define ASSIGN 272
#define EQ 273
#define NEQ 274
#define LT 275
#define GT 276
#define LE 277
#define GE 278
#define LPAREN 279
#define RPAREN 280
#define LBRACE 281
#define RBRACE 282
#define SEMICOLON 283
#define COMMA 284
#define NUMBER 285
#define IDENTIFIER 286
#define UNKNOWN 287

/* Value type.  */
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
union YYSTYPE
{
#line 11 "parser.y"

    int num;
    char *str;

#line 136 "y.tab.h"

};
typedef union YYSTYPE YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif


extern YYSTYPE yylval;


int yyparse (void);


#endif /* !YY_YY_Y_TAB_H_INCLUDED  */
