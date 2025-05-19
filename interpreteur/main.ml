open Interpreteur
open Lexing

let () =
  if Array.length Sys.argv < 2 then begin
    Printf.printf "Usage : %s <nom_fichier_sortie_sans_extension>\n" Sys.argv.(0);
    exit 1
  end;

  let output_basename = Sys.argv.(1) in
  let output_filename = output_basename in

  let lexbuf = Lexing.from_channel stdin in
  try
    let ast = Parser.document Lexer.main lexbuf in
    StToHtml.createHTMLpage ast output_filename;
    Printf.printf "Création de la page %s\n" output_filename
  with
    | Parser.Error ->
        let pos = lexbuf.lex_curr_p in
        Printf.printf "Erreur de syntaxe à la ligne %d, caractère %d : %s\n" 
          pos.pos_lnum (pos.pos_cnum - pos.pos_bol) (Lexing.lexeme lexbuf)
    | e ->
        Printf.printf "Exception: %s\n" (Printexc.to_string e)
