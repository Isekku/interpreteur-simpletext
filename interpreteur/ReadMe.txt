Projet Interpreteur HTML pour STXT (par Sekou Cissé et Jules Peris):

    Pour exécuter l’interpréteur avec un fichier donné, utiliser la commande suivante :

    ```
    dune exec -- ./main.exe <nom_voulu_html> < <chemin_relative_fichier>
    ```

    Pour exécuter l’interpréteur avec une suite de fichier donné, vous pouvez utiliser la commande :

    ```
    ./build_htmls.sh <chemin_relative_répertoire>
    ```

    Un répertoire, au nom de examples, avec 7 tests est disponible. Vous pouvez directement les lancer succinssivements avec ./build_htmls.sh.
    Vous pouvez aussi créer votre propre répertoire et y ajouter des tests, ou les ajouter directement dans le répertoire examples.

    Répartition des tâches :

    - Ast (L’arbre de syntaxe du projet) et Lexer du projet : Sekou Cissé
    - Parser étape 1 (version basique) : Jules Peris
    - Etape 2 (premières extensions simples) : Sekou Cissé
    - Etape 3 (ajouts de macros) : Jules Peris

    Les étapes optionnelles n'ont pas pu être réalisé en raison de manques de temps et des délais sérées dû au examens 
    et au autres projets à rendre dans les matières obligatoires et optionnels.