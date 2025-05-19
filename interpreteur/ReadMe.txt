Projet Interpreteur HTML pour STXT (par Sekou Cissé et Jules Peris):

    Pour exécuter l’interpréteur avec un fichier donné, utiliser la commande suivante :

    ```
    dune exec -- ./main.exe <nom_voulu_html> < <chemin_relatif_fichier>
    ```

    Pour exécuter l’interpréteur avec une suite de fichier donné, vous pouvez utiliser la commande :

    ```
    ./build_htmls.sh <chemin_relatif_répertoire>
    ```

    Un répertoire, nommé "examples", avec 7 tests est disponible. Vous pouvez directement les lancer successivement avec ./build_htmls.sh.
    Vous pouvez aussi créer votre propre répertoire et y ajouter des tests, ou les ajouter directement dans le répertoire examples.

    Répartition des tâches :

    - Ast (L’arbre de syntaxe du projet) et Lexer du projet : Sekou Cissé
    - Parser étape 1 (version basique) : Jules Peris
    - Etape 2 (premières extensions simples) :
        - 4.1 : Sekou Cissé
        - 4.2 : Jules Péris
        - 4.3 : Sekou Cissé
        - 4.4 : Sekou Cissé
    - Etape 3 (ajouts de macros) : Jules Peris

    Les étapes optionnelles n'ont pas pu être réalisées en raison d'un manques de temps et des délais sérrés dûs aux examens 
    et aux autres projets à rendre dans les matières obligatoires et optionnelles.