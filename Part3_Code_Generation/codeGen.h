/*
 * Roll Number: 2003008
 *
 * Question: Design Lexical Analysis, Syntax Analysis, Intermediate Code Generation
 * and Code Generation part of compiler based on the code snippet.
 *
 * Input Code Snippet:
 * SUB main()
 * suru
 *     INT --> p
 *     INT --> q
 *     p soman 15
 *     q soman p jog 25
 *     print <-- q
 * sesh
 *
 * Part 4: CODE GENERATION
 * This file defines the code generation functions for target assembly code.
 */

enum code_ops
{
    START,
    HALT,
    LD_INT,
    LD_VAR,
    STORE,
    SCAN_INT_VALUE,
    PRINT_INT_VALUE,
    ADD
};

char *op_name[] = {"start", "halt", "ld_int", "ld_var", "store", "scan_int_value", "print_int_value", "add"};

struct instruction
{
    enum code_ops op;
    int arg;
};

struct instruction code[999];
extern int address;
int code_offset = 0;

void gen_code(enum code_ops op, int arg);
void print_code();
void print_assembly();
