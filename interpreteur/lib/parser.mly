%{
    open Ast
%}

%token H1 H2 ITEM ETOILE DOUBLE_ETOILE CROCHET_GAUCHE CROCHET_DROIT PARENT_GAUCHE PARENT_DROIT NOUV_PARAG EOF COLOR_BALISE ACC_DROIT ACC_GAUCHE
%token BEGINDOC ENDDOC  MACRO
%token <string> MOT
%token <string> COLOR
%token <string> ID
%token <string*string> IDHEXA 


%start<Ast.document> document

%%

document:
    | h = header BEGINDOC c = corps ENDDOC EOF { Document(h,c) }
    ;

header:
    | m = macro h = header { HeaderMacro (m, h) }
    | { HeaderVide }
    ;    

macro:
    | MACRO idhexa = IDHEXA { let (id,hexa) = idhexa in MacroHex (id, Code hexa)}
    | MACRO id = ID ACC_DROIT ACC_GAUCHE mc=texte ACC_DROIT { Macro (id, mc) }  
    ;

corps:
    | e=element NOUV_PARAG c=corps { Corps(e,c)}
    | e=element {CorpsElement e}
    ;

element:
    | H1 t=texte {TitreH1 t}
    | H2 t=texte {TitreH2 t}
    | si=suite_items {ElementSuiteItem si}
    | t=texte {ElementTexte t}
    ;

suite_items:
    | i = item si = suite_items {SuiteItem (i,si)}
    | i = item {ItemSimple i}
    ;

item:
   | ITEM t = texte {SingleItem t}
   | ITEM ACC_GAUCHE c=corps ACC_DROIT {ItemImbrique c}
   ;

texte:
    | et = elemtexte t = texte {TexteConcat (et,t)}
    | {TexteVide}
    ;

texte_sans_etoile:
    | et = elemtexte_sans_etoile t = texte_sans_etoile {TexteConcat (et, t)}
    | {TexteVide}
    ;

texte_sans_double_etoile:
    | et = elemtexte_sans_double_etoile t = texte_sans_double_etoile {TexteConcat (et, t)}
    | {TexteVide}
    ;

elemtexte:
    | m = mot {ElementDeTexte m}
    | ETOILE lm = texte_sans_etoile ETOILE {ElementDeTexteItalique lm}
    | DOUBLE_ETOILE lm = texte_sans_double_etoile DOUBLE_ETOILE {ElementDeTexteGras lm}
    | CROCHET_GAUCHE lm = texte CROCHET_DROIT PARENT_GAUCHE m = mot PARENT_DROIT {ElementDeTexteLien (lm,m)}
    | COLOR_BALISE h = hexa ACC_DROIT ACC_GAUCHE lm = texte ACC_DROIT {ElementDeTextColor (h,lm)}
    | COLOR_BALISE id = ID ACC_DROIT ACC_GAUCHE lm = texte ACC_DROIT {ElementDeTextColor (CodeID (id),lm)}    
    | id = ID {ElementDeMacro(id)}
    ;

elemtexte_sans_etoile:
    | m = mot {ElementDeTexte m}
    | DOUBLE_ETOILE lm = texte_sans_double_etoile DOUBLE_ETOILE {ElementDeTexteGras lm}
    | CROCHET_GAUCHE lm = texte CROCHET_DROIT PARENT_GAUCHE m = mot PARENT_DROIT {ElementDeTexteLien (lm,m)}
    | COLOR_BALISE h = hexa ACC_DROIT ACC_GAUCHE lm = texte ACC_DROIT {ElementDeTextColor (h,lm)}
    | COLOR_BALISE id = ID ACC_DROIT ACC_GAUCHE lm = texte ACC_DROIT {ElementDeTextColor (CodeID (id),lm)}    
    | id = ID {ElementDeMacro(id)}
    ;

elemtexte_sans_double_etoile:
    | m = mot {ElementDeTexte m}
    | ETOILE lm = texte_sans_etoile ETOILE {ElementDeTexteItalique lm}
    | CROCHET_GAUCHE lm = texte CROCHET_DROIT PARENT_GAUCHE m = mot PARENT_DROIT {ElementDeTexteLien (lm,m)}
    | COLOR_BALISE h = hexa ACC_DROIT ACC_GAUCHE lm = texte ACC_DROIT {ElementDeTextColor (h,lm)}
    | COLOR_BALISE id = ID ACC_DROIT ACC_GAUCHE lm = texte ACC_DROIT {ElementDeTextColor (Code(id),lm)}
    | id = ID {ElementDeMacro(id)}
    ;


hexa:
    | h = COLOR {Code h}
    ;

mot:
    | m=MOT {Mot m} 
    ;

