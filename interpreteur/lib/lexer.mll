{
    open Parser
}

let space = [' ' '\t']+
let newparaph = ['\n']space*['\n']
let mot = [^'*' '#' '\\' '[' ']' '(' ')' '{' '}' ' ' '\n' '\t']+
let hexa = ['A'-'Z''0'-'9']['A'-'Z''0'-'9']['A'-'Z''0'-'9']['A'-'Z''0'-'9']['A'-'Z''0'-'9']['A'-'Z''0'-'9']


rule main = parse
    | '#'                       { H1 }
    | "##"                      { H2 }
    | "\\item"                  { ITEM }
    | "**"                      { DOUBLE_ETOILE }
    | '*'                       { ETOILE }
    | '['                       { CROCHET_GAUCHE }
    | ']'                       { CROCHET_DROIT }
    | '('                       { PARENT_GAUCHE }
    | ')'                       { PARENT_DROIT }
    | newparaph                 { NOUV_PARAG }
    | space                     { main lexbuf }  (* Cette ligne gère les espaces *)
    | '\n'                      { main lexbuf }  (* Cette ligne gère les retours à la ligne simples *)
    | "\\color{"                { COLOR_BALISE }
    | hexa                      { COLOR (Lexing.lexeme lexbuf) }
    | mot                       { MOT(Lexing.lexeme lexbuf)}
    | '{'                       { ACC_GAUCHE }
    | '}'                       { ACC_DROIT }
    | eof                       { EOF }
    | _ as c                    { failwith (Printf.sprintf "caractère non reconnu: '%c'" c) }