%{
    open Ast
%}

%token H1 H2 ITEM ETOILE CROCHET_GAUCHE CROCHET_DROIT PARENT_GAUCHE PARENT_DROIT NOUV_PARAG EOF
%token <string> MOT

%%

document:
    | c = corps EOF { Document c}


corps:
    | e=element NOUV_PARAG c=corps { Corps(e,c)}
    | e=element {CorpsElement e}

element:
    | H1 t=texte {TitreH1 t}
    | H2 t=texte {TitreH2 t}
    | t=texte {ElementTexte t}
    | si=suite_items {ElementSuiteItem si}

suite_items:
    | i = item si = suite_items {SuiteItem (i,si)}
    | i = item {Item i}

item:
   | ITEM t = texte {SingleItem t}

texte:
    | et = elemtexte t = texte {TexteConcat (et,t)}
    | {TexteVide}

elemtexte:
    | m = mot {ElementDeTexte m}
    | ETOILE lm = listemots ETOILE {ElementDeTexteItalique lm}
    | ETOILE ETOILE lm = listemots ETOILE ETOILE {ElementDeTexteGras lm}
    | CROCHET_GAUCHE lm = listemots CROCHET_DROIT PARENT_GAUCHE m = mot PARENT_DROIT {ElementDeTexteLien (lm,m)}

listemots:
    | m = mot lm = listemots {ListeMot (m,lm)}
    | {Epsilon}

mot:
    | m=MOT {Mot m}

