open Interpreteur
open Lexing

let () =
  let lexbuf = Lexing.from_channel stdin in
  try
    (*
    let ast = Parser.document Lexer.main lexbuf in
    StToHtml.createHTMLpage ast;
    *)
    Printf.printf "Création de la page out.html\n"
  with
    | Parser.Error ->
        let pos = lexbuf.lex_curr_p in
        Printf.printf "Erreur de syntaxe à la ligne %d, caractère %d : %s \n" 
          pos.pos_lnum (pos.pos_cnum - pos.pos_bol) (Lexing.lexeme lexbuf)
    | e -> Printf.printf "Exception: %s\n" (Printexc.to_string e)