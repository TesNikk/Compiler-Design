/*
 * Roll Number: 2003008
 * 
 * Question: Design Lexical Analysis, Syntax Analysis, Intermediate Code Generation 
 * and Code Generation part of compiler based on the code snippet.
 * 
 * Part 2: INTERMEDIATE CODE GENERATION - Lexer
 */

%option noyywrap

%{
	#define INT_TYPE 1
	#include <stdio.h>
	#include <stdlib.h>
	#include <string.h>
	#include "parser.tab.h"
	
	int lineno = 1; // initialize to 1
	void yyerror();
%}

alpha     [a-zA-Z]
digit     [0-9]
alnum     {alpha}|{digit}

ID        {alpha}{alnum}*
ICONST    [0-9]{digit}*
%%

"//".*        { } 

"SUB"       { return SUB; }
"suru"      { return SURU; }
"sesh"      { return SESH; }
"INT"       { yylval.int_val=INT_TYPE; return INT; }
"soman"     { return SOMAN; }
"jog"       { return JOG; }
"print"     { return PRINT; }

"-->"       { return DECLARE; }
"<--"       { return PRINTOP; }

"("         { return LPAREN; }
")"         { return RPAREN; }

{ID}        {strcpy(yylval.str_val, yytext); return ID;}
{ICONST}    {yylval.int_val=atoi(yytext); return ICONST;}

"\n"        { lineno += 1; }
[ \t\r\f]+  

.           { yyerror("Unrecognized character"); }
