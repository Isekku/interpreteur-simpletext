open Interpreteur
open Lexing

let () =
  let lexbuf = Lexing.from_channel stdin in
  try
    let ast = Parser.document Lexer.main lexbuf in
    Printf.printf "Parse:\n%s\n" (Ast.pretty_string_of_document ast)
  with
    | Parser.Error ->
        let pos = lexbuf.lex_curr_p in
        Printf.printf "Erreur de syntaxe à la ligne %d, caractère %d\n" 
          pos.pos_lnum (pos.pos_cnum - pos.pos_bol)
    | e -> Printf.printf "Exception: %s\n" (Printexc.to_string e)