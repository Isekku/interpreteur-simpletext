{
    open Parser
}

let space = [' ' '\t']+
let newparaph = ['\n']space*['\n']
let mot = [^'*' '#' '\\' '[' ']' '(' ')' ' ' '\n' '\t']+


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
    | '{'                       { ACCOL_GAUCHE }
    | '}'                       { ACCOL_DROIT }
    | mot                       { MOT(Lexing.lexeme lexbuf)}
    | newparaph                 { NOUV_PARAG }
    | space                     { main lexbuf }  (* Cette ligne gère les espaces *)
    | '\n'                      { main lexbuf }  (* Cette ligne gère les retours à la ligne simples *)
    | eof                       { EOF }
    | _ as c                    { failwith (Printf.sprintf "caractère non reconnu: '%c'" c) }