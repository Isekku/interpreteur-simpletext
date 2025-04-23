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

  let to_string = function
  | H1 -> "#"
  | H2 -> "##"
  | ITEM -> "-"
  | ETOILE -> "*"
  | DOUBLE_ETOILE -> "**"
  | CROCHET_GAUCHE -> "["
  | CROCHET_DROIT -> "]"
  | PARENT_GAUCHE -> "("
  | PARENT_DROIT -> ")"
  | ACCOL_DROIT -> "}"
  | ACCOL_GAUCHE -> "{"
  | MOT(m) -> m
  | NOUV_PARAG -> "\n\n"
  | EOF -> "EOF" 