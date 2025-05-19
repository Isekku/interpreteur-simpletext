type token =
  | H1
  | H2
  | ITEM 
  | ETOILE
  | DOUBLE_ETOILE 
  | CROCHET_GAUCHE
  | CROCHET_DROIT
  | ACC_GAUCHE
  | ACC_DROIT
  | COLOR of string
  | COLOR_BALISE
  | PARENT_GAUCHE
  | PARENT_DROIT
  | MOT of string
  | NOUV_PARAG
  | BEGINDOC
  | ENDDOC
  | MACRO
  | ID of string 
  | IDHEXA of string*string 
  | EOF

val to_string : token -> string