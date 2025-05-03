

type eof = EOF

type mot = Mot of string

type listeMot = 
  | ListeMot of mot * listeMot 
  | Epsilon


type hexa = 
  | Code of string
  | MacroHexa of string

type elementTexte = 
  | ElementDeTexte of mot 
  | ElementDeTexteItalique of texte 
  | ElementDeTexteGras of texte
  | ElementDeTexteLien of texte * mot
  | ElementDeTextColor of hexa * texte
  | ElementDeMacro of string 

and texte = 
  | TexteConcat of elementTexte * texte 
  | TexteVide

type item = 
  | SingleItem of texte
  | ItemImbrique of corps

and suiteItem = 
  | SuiteItem of item * suiteItem 
  | ItemSimple of item

and element = 
  | TitreH1 of texte 
  | TitreH2 of texte 
  | ElementTexte of texte 
  | ElementSuiteItem of suiteItem

and corps = 
  | Corps of element * corps 
  | CorpsElement of element


type macroContent = 
  | MacroTexte of texte
  | MacroHexaValue of hexa

type macro = 
  |Macro of string * macroContent

type header = 
  | HeaderMacro of macro * header
  | HeaderVide  

type document = Document of header *  corps 

let rec pretty_string_of_document = function
  | Document (header,corps) ->  pretty_string_of_header header ^ pretty_string_of_corps corps
  
and pretty_string_of_header = function 
  | HeaderMacro (macro,header)  -> pretty_string_of_macro macro ^pretty_string_of_header header
  | HeaderVide -> ""

and pretty_string_of_macro = function
  | Macro(str,content) -> "\\define{" ^ str ^ "}{" ^ pretty_string_of_macro_content content ^ "}"

and pretty_string_of_corps = function
  | Corps(element, corps) -> 
      pretty_string_of_element element ^ "\n\n" ^ pretty_string_of_corps corps
  | CorpsElement element -> 
      pretty_string_of_element element

and pretty_string_of_element = function
  | TitreH1 texte -> "# " ^ pretty_string_of_texte texte
  | TitreH2 texte -> "## " ^ pretty_string_of_texte texte
  | ElementTexte texte -> pretty_string_of_texte texte
  | ElementSuiteItem suite_item -> pretty_string_of_suite_item suite_item

and pretty_string_of_suite_item = function
  | SuiteItem(item, suite) -> 
      pretty_string_of_item  item ^ "\n" ^ pretty_string_of_suite_item suite
  | ItemSimple item -> 
      pretty_string_of_item item

and pretty_string_of_item = function
  | SingleItem texte -> "\\item " ^ pretty_string_of_texte texte
  | ItemImbrique corps -> "\\item {\n" ^ pretty_string_of_corps corps ^ "\n}"
and pretty_string_of_texte = function
  | TexteConcat(element, TexteVide) -> pretty_string_of_element_texte element
  | TexteConcat(element, suite) -> 
      pretty_string_of_element_texte element ^ " " ^ pretty_string_of_texte suite
  | TexteVide -> ""

and pretty_string_of_element_texte = function
  | ElementDeTexte mot -> pretty_string_of_mot mot
  | ElementDeTexteItalique texte -> "*" ^ pretty_string_of_texte texte ^ "*"
  | ElementDeTexteGras texte -> "**" ^ pretty_string_of_texte texte ^ "**"
  | ElementDeTexteLien(texte, mot) -> 
      "[" ^ pretty_string_of_texte texte ^ "](" ^ pretty_string_of_mot mot ^ ")"
  | ElementDeTextColor (hex,texte) -> 
    "\\color{" ^ pretty_string_of_hex hex ^ "}{" ^pretty_string_of_texte texte ^ "}"
  | ElementDeMacro(str) -> 
    "\\ (macro) " ^str 


and pretty_string_of_liste_mot = function
  | ListeMot(mot, Epsilon) -> pretty_string_of_mot mot
  | ListeMot(mot, suite) -> 
      pretty_string_of_mot mot ^ " " ^ pretty_string_of_liste_mot suite
  | Epsilon -> ""

and pretty_string_of_mot = function
  | Mot str -> str

and pretty_string_of_hex = function 
  | Code str -> str
  | MacroHexa str -> str 

and pretty_string_of_macro_content = function 
    | MacroTexte texte -> pretty_string_of_texte texte
    | MacroHexaValue hexa -> pretty_string_of_hex hexa