/* minilang.y · Analizador sintáctico de MiniLang (Bison). Construye el árbol sintáctico (ast.h).
   Responsable principal: Samuel Esteban Robayo Morcillo (Grupo 4).
   AVANCE 1 (Semana 12): completen la gramática. Ya están hechas las declaraciones de tokens y de
   precedencia, el programa, la declaración de variables y la suma como modelo.
   SEMANA 15: agreguen la recuperación de errores con el token error y la extensión del Grupo 4 (procedimientos).
   Use @1.first_line para la línea de una construcción (la línea de su primer símbolo). */
%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "comun.h"
#include "ast.h"

int yylex(void);
void yyerror(const char *s);
Nodo *raiz = NULL;

static Nodo *hoja(TipoNodo k, char *texto, int linea) { Nodo *n = nodo(k, linea); n->texto = texto; return n; }
static Nodo *bin(char *op, Nodo *a, Nodo *b) { Nodo *n = nodo(N_BINARIO, a->linea); n->texto = op; n->a = a; n->b = b; return n; }
%}

%define parse.error verbose
%locations

%union {
    char *texto;
    struct Nodo *nodo;
}

%token <texto> TIPO ID NUM CAD BOOL
%token SI SINO MIENTRAS IMPRIMIR PARA HACER SEGUN CASO OTRO PROCEDIMIENTO RETORNAR
%token OR AND EQ NE LE GE

%type <nodo> programa elementos elemento sentencias sentencia declaracion asignacion sent_si sent_mientras sent_imprimir lista_expr bloque expr

/* precedencia de menor a mayor (como en C) */
%left OR
%left AND
%left EQ NE
%left '<' '>' LE GE
%left '+' '-'
%left '*' '/' '%'
%precedence '!' UMENOS

%%
programa    : elementos                         { raiz = nodo(N_PROGRAMA, 1); raiz->a = $1; $$ = raiz; }
            ;
elementos   : %empty                            { $$ = NULL; }
            | elementos elemento                { $$ = agregar($1, $2); }
            ;
elemento    : sentencia
            /* COMPLETAR (solo el Grupo 4): | procedimiento */
            ;
sentencias  : %empty                            { $$ = NULL; }
            | sentencias sentencia              { $$ = agregar($1, $2); }
            ;
sentencia   : declaracion
<<<<<<< HEAD
            | asignacion | sent_si | sent_mientras
            | IMPRIMIR '(' expr ')' ';'         { $$ = nodo(N_IMPRIMIR, @1.first_line); $$->a = $3; }
            /* COMPLETAR (Melany Taco - Integrante 4): reemplazar la linea anterior por | sent_imprimir
               y agregar  | error ';' { $$ = NULL; yyerrok; } */
=======
            /* COMPLETAR (Samuel Robayo - Integrante 2): | asignacion | sent_si | sent_mientras */
            | sent_imprimir
            | error ';'                         { $$ = NULL; yyerrok; }
>>>>>>> bfe4f579b3d5e24323f204553648b72d4c8714a8
            ;
declaracion : TIPO ID ';'                       { $$ = nodo(N_DECL, @1.first_line); $$->texto = $1; $$->nombre = $2; }
            | TIPO ID '=' expr ';'              { $$ = nodo(N_DECL, @1.first_line); $$->texto = $1; $$->nombre = $2; $$->a = $4; }
            ;
<<<<<<< HEAD
bloque : '{' sentencias '}' { $$ = nodo(N_BLOQUE, @1.first_line); 
$$->a = $2; } ;
asignacion : ID '=' expr ';' { $$ = nodo(N_ASIG, @1.first_line);$$->nombre = $1; $$->a = $3; } ;
sent_si : SI '(' expr ')' bloque { $$ = nodo(N_SI, @1.first_line); $$->a = $3; $$->b = $5;
 } | SI '(' expr ')' bloque SINO bloque { $$ = nodo(N_SI, @1.first_line);
 $$->a = $3; $$->b = $5; $$->c = $7; } | SI '(' expr ')' bloque SINO sent_si { Nodo *b = nodo(N_BLOQUE, @7.first_line);
 b->a = $7; $$ = nodo(N_SI, @1.first_line); $$->a = $3; $$->b = $5; $$->c = b;} ;
 sent_mientras : MIENTRAS '(' expr ')' bloque { $$ = nodo(N_MIENTRAS, @1.first_line); $$->a = $3; $$->b = $5; };
/* COMPLETAR (Melany Taco - Integrante 4): reglas de sent_imprimir y lista_expr */
=======
/* COMPLETAR (Samuel Robayo - Integrante 2): reglas de bloque, asignacion, sent_si y sent_mientras */
sent_imprimir : IMPRIMIR '(' lista_expr ')' ';' { $$ = nodo(N_IMPRIMIR, @1.first_line); $$->a = $3; }
              ;
lista_expr  : expr                              { $$ = $1; }
            | lista_expr ',' expr               { $$ = agregar($1, $3); }
            ;
>>>>>>> bfe4f579b3d5e24323f204553648b72d4c8714a8
expr        : expr '+' expr                     { $$ = bin("+", $1, $3); }
            | expr '-' expr                     { $$ = bin("-", $1, $3); }
            | expr '*' expr                     { $$ = bin("*", $1, $3); }
            | expr '/' expr                     { $$ = bin("/", $1, $3); }
            | expr '%' expr                     { $$ = bin("%", $1, $3); }
            | expr '<' expr                     { $$ = bin("<", $1, $3); }
            | expr '>' expr                     { $$ = bin(">", $1, $3); }
            | expr LE expr                      { $$ = bin("<=", $1, $3); }
            | expr GE expr                      { $$ = bin(">=", $1, $3); }
            | expr EQ expr                      { $$ = bin("==", $1, $3); }
            | expr NE expr                      { $$ = bin("!=", $1, $3); }
            | expr AND expr { $$ = bin("&&", $1, $3); }
            | expr OR expr { $$ = bin("||", $1, $3); }
            | '!' expr { $$ = nodo(N_UNARIO, @1.first_line); $$->text o = "!"; $$->a = $2; }
            | '-' expr %prec UMENOS { $$ = nodo(N_UNARIO, @1.first_line); $$->text o = "-"; $$->a = $2; }
            | '(' expr ')' { $$ = $2; }
            | CAD { $$ = hoja(N_CAD, $1, @1.first_line); }
            | BOOL { $$ = hoja(N_BOOL, $1, @1.first_line); }
            | ID                                { $$ = nodo(N_ID, @1.first_line); $$->nombre = $1; }
            | NUM                               { $$ = hoja(N_NUM, $1, @1.first_line); }
            ;
%%

void yyerror(const char *s) {
    reportar("sintáctico", yylloc.first_line, "%s", s);
}
