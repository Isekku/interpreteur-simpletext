(*
open Ast

let rec simpletext_to_html_document = function
  | Document corps -> 
    "<!DOCTYPE html>\n" ^
    "<html>\n" ^
    " <head>\n" ^
    "   <title>Whatz up whatz up</title>\n" ^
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
  | ElementDeTexteItalique liste -> 
      "<em>" ^ simpletext_to_html_liste_mot liste ^ "</em>"
  | ElementDeTexteGras liste ->
      "<strong>" ^ simpletext_to_html_liste_mot liste ^ "</strong>"
  | ElementDeTexteLien(liste, lien) ->
      "<a href=" ^ simpletext_to_html_mot lien ^ ">" ^ simpletext_to_html_liste_mot liste ^ "</a>" 
  | ElementDeTextColor(hex,liste) ->
      "<span style=\"color:#" ^ simpletext_to_html_hex hex ^ ";\">" ^ simpletext_to_html_liste_mot liste ^ "</span>"
  
and simpletext_to_html_hex = function 
    | Code hex -> hex
and simpletext_to_html_liste_mot = function
  | ListeMot(mot, Epsilon) -> simpletext_to_html_mot mot
  | ListeMot(mot, suite) -> simpletext_to_html_mot mot ^ " " ^ simpletext_to_html_liste_mot suite 
  | Epsilon -> ""

and simpletext_to_html_mot = function
  | Mot mot -> mot

let createHTMLpage document =
  let out_channel = open_out "out.html" in
  output_string out_channel (simpletext_to_html_document document);
  close_out out_channel
*)