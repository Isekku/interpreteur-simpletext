type eof = EOF

type mot = Mot of string

type listeMot = 
  | ListeMot of mot * listeMot 
  | Epsilon

type elementTexte = 
  | ElementDeTexte of mot 
  | ElementDeTexteItalique of listeMot 
  | ElementDeTexteGras of listeMot
  | ElementDeTexteLien of listeMot * mot

type texte = 
  | TexteConcat of elementTexte * texte 
  | TexteVide

type item = SingleItem of texte

type suiteItem = 
  | SuiteItem of item * suiteItem 
  | Item of item

type element = 
  | TitreH1 of texte 
  | TitreH2 of texte 
  | ElementTexte of texte 
  | ElementSuiteItem of suiteItem

type corps = 
  | Corps of element * corps 
  | CorpsElement of element

type document = Document of corps 