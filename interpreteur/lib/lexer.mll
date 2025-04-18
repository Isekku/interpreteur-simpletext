{
    open Token
}

let newparaph = ['\n']['\n']
let mot = [^'*' '#' '\\' '[' ']' '(' ')' ' ' '\n' '\t']+

rule main = parse
    | '#'                       { H1 }
    | "##"                      { H2 }
    | "\\item"                  { ITEM }
    | '*'                       { ETOILE }
    | '['                       { CROCHET_GAUCHE }
    | ']'                       { CROCHET_DROIT }
    | '('                       { PARENT_GAUCHE }
    | ')'                       { PARENT_DROIT }
    | mot                       { Mot(Lexing.lexeme lexbuf)}
    | newparaph                 { NOUV_PARAG }
    | eof                       { EOF }