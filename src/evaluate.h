/*
** This file is part of the Matrix Brandy Basic VI Interpreter.
** Copyright (C) 2000-2014 David Daniels
** Copyright (C) 2018-2024 Michael McConnell and contributors
**
** Brandy is free software; you can redistribute it and/or modify
** it under the terms of the GNU General Public License as published by
** the Free Software Foundation; either version 2, or (at your option)
** any later version.
**
** Brandy is distributed in the hope that it will be useful,
** but WITHOUT ANY WARRANTY; without even the implied warranty of
** MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
** GNU General Public License for more details.
**
** You should have received a copy of the GNU General Public License
** along with Brandy; see the file COPYING.  If not, write to
** the Free Software Foundation, 59 Temple Place - Suite 330,
** Boston, MA 02111-1307, USA.
**
**
**      This file contains definitions for the interpreter's expression
**      evaluation code
*/

#ifndef __expressions_h
#define __expressions_h

#include "common.h"
#include "basicdefs.h"

/* Operator identities (values used on operator stack) */

#define OP_NOP    0
#define OP_ADD    1
#define OP_SUB    2
#define OP_MUL    3
#define OP_MATMUL 4
#define OP_DIV    5
#define OP_INTDIV 6
#define OP_MOD    7
#define OP_POW    8
#define OP_LSL    9
#define OP_LSR   10
#define OP_ASR   11
#define OP_EQ    12
#define OP_NE    13
#define OP_GT    14
#define OP_LT    15
#define OP_GE    16
#define OP_LE    17
#define OP_AND   18
#define OP_OR    19
#define OP_EOR   20

/* Types of number in array arithmetic, from the smallest to the largest */

#define KIND_UINT8 0
#define KIND_INT   1
#define KIND_INT64 2
#define KIND_FLOAT 3

/* 'operand' is a number or an array of numbers taken from the Basic stack */
typedef struct {
  int32 kind;                   /* Type of number */
  int32 step;                   /* Bytes from one element to the next, or 0 if it is a number */
  boolean temp;                 /* It is a temporary array */
  byte *data;                   /* First element, or the number */
  basicarray *shape;            /* Descriptor of the array */
  basicarray descriptor;        /* A temporary array's descriptor */
  union {
    uint8 uint8value;
    int32 intvalue;
    int64 int64value;
    float64 floatvalue;
  } value;
} operand;

extern void (*factor_table[256])(void);

extern int32 eval_integer(void);
extern int64 eval_int64(void);
extern int32 eval_intfactor(void);

extern void check_arrays(basicarray *, basicarray *);
extern void pop_operand(operand *, int32);
extern void array_arith(int32, int32, byte *, operand *, operand *, int32);
extern void copy_elements(int32, byte *, operand *, int32);
extern void expression(void);
extern void factor(void);
extern void push_parameters(fnprocdef *, char *);
extern void init_expressions(void);
extern void reset_opstack(void);

#endif
