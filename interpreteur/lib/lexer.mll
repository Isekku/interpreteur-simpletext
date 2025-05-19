{
    open Parser
}

let space = [' ' '\t']+
let newparaph = ['\n']space*['\n']
let mot = [^'*' '#' '\\' '[' ']' '(' ')' '{' '}' ' ' '\n' '\t']+
let hexa = ['A'-'Z''0'-'9']['A'-'Z''0'-'9']['A'-'Z''0'-'9']['A'-'Z''0'-'9']['A'-'Z''0'-'9']['A'-'Z''0'-'9']
let id = "\\"['a'-'z' 'A'-'Z']+


rule main = parse
    | '#'                       { print_endline "H1"; H1 }
    | "##"                      { print_endline "H2"; H2 }
    | "\\item"                  { print_endline "ITEM"; ITEM }
    | "**"                      { print_endline "DOUBLE_ETOILE"; DOUBLE_ETOILE }
    | '*'                       { print_endline "ETOILE"; ETOILE }
    | '['                       { print_endline "CROCHET_GAUCHE"; CROCHET_GAUCHE }
    | ']'                       { print_endline "CROCHET_DROIT"; CROCHET_DROIT }
    | '('                       { print_endline "PARENT_GAUCHE"; PARENT_GAUCHE }
    | ')'                       { print_endline "PARENT_DROIT"; PARENT_DROIT }
    | newparaph                 { print_endline "NOUV_PARAG"; NOUV_PARAG }
    | space                     { main lexbuf }  (* Cette ligne gère les espaces *)
    | '\n'                      { main lexbuf }  (* Cette ligne gère les retours à la ligne simples *)
    | "\\color{"                { print_endline "COLOR_BALISE"; COLOR_BALISE }
    | '{'                       { print_endline "ACC_GAUCHE"; ACC_GAUCHE }
    | '}'                       { print_endline "ACC_DROIT"; ACC_DROIT }
    | "\\begindocument"         { print_endline "BEGINDOC"; BEGINDOC}
    | "\\enddocument"           { print_endline "ENDDOC"; ENDDOC}
    | "\\define{"               { print_endline "MACRO "  ; MACRO} 
    | (id as id_val) "}{" (hexa as hexa_val) "}" {print_endline ("IDHEXA: " ^ id_val ^ " " ^ hexa_val);IDHEXA(id_val,hexa_val);}
    | id                        { print_endline ("ID: " ^ Lexing.lexeme lexbuf); ID(Lexing.lexeme lexbuf) }
    | hexa                      { print_endline ("COLOR: " ^ Lexing.lexeme lexbuf); COLOR (Lexing.lexeme lexbuf) }
    | mot                       { print_endline ("MOT: " ^ Lexing.lexeme lexbuf); MOT(Lexing.lexeme lexbuf)}
    | eof                       { print_endline "EOF"; EOF }
    | _ as c                    { failwith (Printf.sprintf "caractère non reconnu: '%c'" c) }