open Ast

(* Table de hachage pour stocker les macros *)
let macro_table = Hashtbl.create 10

(* Fonction pour enregistrer une macro dans la table *)
let register_macro id content =
  if Hashtbl.mem macro_table id then
    failwith (Printf.sprintf "Erreur: La macro '%s' est définie plusieurs fois" id)
  else
    Hashtbl.add macro_table id content

let build_macro_table header =
  Hashtbl.clear macro_table; 
  
  let rec process_header = function
    | HeaderVide -> ()
    | HeaderMacro(Macro(id, content), suite) ->
        register_macro id content;
        process_header suite
  in
  
  process_header header

(* Fonction pour obtenir le contenu d'une macro *)
let get_macro_content id =
  try
    Hashtbl.find macro_table id
  with Not_found ->
    failwith (Printf.sprintf "Erreur: La macro '%s' est utilisée mais n'est pas définie" id)


let rec simpletext_to_html_document = function
  | Document (header,corps) ->
    build_macro_table header; 
    "<!DOCTYPE html>\n" ^
    "<html>\n" ^
    " <head>\n" ^
    "   <title>Test</title>\n" ^
    " </head>\n" ^
    "<body>\n\n"
    ^simpletext_to_html_corps corps
    ^ "</body>\n" ^
    "</html>"

and simpletext_to_html_corps = function
  | Corps(element, corps) ->
      simpletext_to_html_element element ^ "\n\n" ^ simpletext_to_html_corps corps
  | CorpsElement element ->
      simpletext_to_html_element element
    
and simpletext_to_html_element = function
  | TitreH1 texte -> 
      "<h1>" ^ simpletext_to_html_texte texte ^ "</h1>\n"
  | TitreH2 texte -> 
      "<h2>" ^ simpletext_to_html_texte texte ^ "</h2>\n"
  | ElementTexte texte -> 
      "<p>" ^ simpletext_to_html_texte texte ^ "</p>\n"
  | ElementSuiteItem suite_item -> 
      "<ul>\n" ^ simpletext_to_html_suite_item suite_item ^ "</ul>\n"

and simpletext_to_html_suite_item = function
  | SuiteItem(item, suite) ->
      simpletext_to_html_item item ^ simpletext_to_html_suite_item suite
  | ItemSimple item ->
      simpletext_to_html_item item

and simpletext_to_html_item = function
  | SingleItem texte ->
      " <li>" ^ simpletext_to_html_texte texte ^ "</li>\n"
  | ItemImbrique corps ->
      "<li>\n" ^ simpletext_to_html_corps corps ^ "</li>\n"

and simpletext_to_html_texte = function
  | TexteConcat(element, TexteVide) -> 
      simpletext_to_html_element_texte element
  | TexteConcat(element, suite) ->
    simpletext_to_html_element_texte element ^ " " ^ simpletext_to_html_texte suite
  | TexteVide -> ""

and simpletext_to_html_element_texte = function
  | ElementDeTexte mot -> simpletext_to_html_mot mot
  | ElementDeTexteItalique texte -> 
      "<em>" ^ simpletext_to_html_texte texte ^ "</em>"
  | ElementDeTexteGras texte ->
      "<strong>" ^ simpletext_to_html_texte texte ^ "</strong>"
  | ElementDeTexteLien(texte, lien) ->
      "<a href=" ^ simpletext_to_html_mot lien ^ ">" ^ simpletext_to_html_texte texte ^ "</a>" 
  | ElementDeTextColor(hex,texte) ->
      "<span style=\"color:#" ^ simpletext_to_html_hex hex ^ ";\">" ^ simpletext_to_html_texte texte ^ "</span>"
  | ElementDeMacro(id) ->
    (* Récupérer le contenu de la macro et le convertir en HTML *)
    let macro_content = get_macro_content id in
    simpletext_to_html_macro_content macro_content
  
  and simpletext_to_html_hex = function
  | Code hex -> hex
  | MacroHexa id -> simpletext_to_html_macro_content(get_macro_content id )
and simpletext_to_html_liste_mot = function
  | ListeMot(mot, Epsilon) -> simpletext_to_html_mot mot
  | ListeMot(mot, suite) -> simpletext_to_html_mot mot ^ " " ^ simpletext_to_html_liste_mot suite 
  | Epsilon -> ""

and simpletext_to_html_mot = function
  | Mot mot -> mot


and simpletext_to_html_macro_content = function 
    | MacroTexte texte -> simpletext_to_html_texte texte
    | MacroHexaValue hexa -> simpletext_to_html_hex hexa

let createHTMLpage document filepath =
  let out_channel = open_out (filepath ^ ".html") in
  output_string out_channel (simpletext_to_html_document document);
  close_out out_channel