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
  | MOT(m) -> m
  | NOUV_PARAG -> "\n\n"
  | EOF -> "EOF" 
  | BEGINDOC -> "BEGINDOC"
  | ENDDOC -> "ENDDOC"
  | ID(s) -> s
  | IDHEXA(s1,s2) -> s1^" : "^s2
  | MACRO -> "MACRO"
  | ACC_GAUCHE -> "{"
  | ACC_DROIT -> "}"
  | COLOR(h) -> h
  | COLOR_BALISE -> "Couleur"