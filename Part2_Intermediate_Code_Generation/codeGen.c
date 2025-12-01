/*
 * Roll Number: 2003008
 * 
 * Question: Design Lexical Analysis, Syntax Analysis, Intermediate Code Generation 
 * and Code Generation part of compiler based on the code snippet.
 * 
 * Part 2: INTERMEDIATE CODE GENERATION
 * This file implements intermediate code generation functions.
 * It generates three-address code instructions.
 */

#include "codeGen.h"
#include <stdio.h>

void gen_code(enum code_ops op, int arg)
{
    code[code_offset].op = op;
    code[code_offset].arg = arg;

    code_offset++;
}

void print_code()
{
    int i = 0;

    printf("\n=================================\n");
    printf("INTERMEDIATE CODE (Three-Address Code)\n");
    printf("=================================\n");

    for(i=0; i<code_offset; i++)
    {
        printf("%3d: %-15s  %4d\n", i, op_name[code[i].op], code[i].arg);
    }
    
    printf("=================================\n");
}
