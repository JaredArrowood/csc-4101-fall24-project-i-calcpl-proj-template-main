
(* The type of tokens. *)

type token = 
  | TRUE
  | TIMES
  | THEN
  | RPAREN
  | PLUS
  | MINUS
  | LPAREN
  | LET
  | LEQ
  | INT_TYPE
  | INT of (int)
  | IN
  | IF
  | ID of (string)
  | GEQ
  | FTIMES
  | FPLUS
  | FMINUS
  | FLOAT_TYPE
  | FLOAT of (float)
  | FDIV
  | FALSE
  | EQUALS
  | EOF
  | ELSE
  | DIV
  | COLON
  | BOOL_TYPE

(* This exception is raised by the monolithic API functions. *)

exception Error

(* The monolithic API. *)

val prog: (Lexing.lexbuf -> token) -> Lexing.lexbuf -> (Ast.expr)
