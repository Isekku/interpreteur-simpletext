type token =
  | H1
  | H2
  | ITEM 
  | ETOILE
  | DOUBLE_ETOILE
  | CROCHET_GAUCHE
  | CROCHET_DROIT
  | PARENT_GAUCHE
  | PARENT_DROIT
  | ACCOL_DROIT
  | ACCOL_GAUCHE
  | MOT of string
  | NOUV_PARAG
  | EOF

val to_string : token -> string