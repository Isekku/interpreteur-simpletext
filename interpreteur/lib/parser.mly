%{
    open Ast
%}

%token H1 H2 ITEM ETOILE DOUBLE_ETOILE CROCHET_GAUCHE CROCHET_DROIT PARENT_GAUCHE PARENT_DROIT ACCOL_GAUCHE ACCOL_DROIT NOUV_PARAG EOF
%token <string> MOT

%start<Ast.document> document

%%

document:
    | c = corps EOF { Document c}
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
   | ITEM ACCOL_GAUCHE c=corps ACCOL_DROIT {ItemImbrique c}
   ;

texte:
    | et = elemtexte t = texte {TexteConcat (et,t)}
    | {TexteVide}
    ;

elemtexte:
    | m = mot {ElementDeTexte m}
    | ETOILE lm = listemots ETOILE {ElementDeTexteItalique lm}
    | DOUBLE_ETOILE lm = listemots DOUBLE_ETOILE {ElementDeTexteGras lm}
    | CROCHET_GAUCHE lm = listemots CROCHET_DROIT PARENT_GAUCHE m = mot PARENT_DROIT {ElementDeTexteLien (lm,m)}
    ;

listemots:
    | m = mot lm = listemots {ListeMot (m,lm)}
    | m = mot {ListeMot (m, Epsilon)}
    ;

mot:
    | m=MOT {Mot m} 
    ;

