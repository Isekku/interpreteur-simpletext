#!/bin/bash

# Compile le projet avant les tests
echo "Compilation du projet..."
dune build

# Créer le dossier 'examples' s'il n'existe pas
mkdir -p examples

# Créer quelques exemples de base
echo "Création des exemples de base..."

# Exemple 1: Un document SimpleText basique
cat > examples/exemple1.stxt << EOF
\begindocument
# Document SimpleText de base

Ceci est un document SimpleText contenant des éléments de *formatage* de **base**.

Voici une liste de fonctionnalités:
\item Du texte *en italique*
\item Du texte **en gras**
\item Des [liens hypertexte](https://fr.wikipedia.org/wiki/Hyperlien)
\item Du texte en \color{FF0000}{rouge} et en \color{0000FF}{bleu}

## Conclusion
SimpleText est un langage simple mais puissant!
\enddocument
EOF

# Exemple 2: Document avec des macros
cat > examples/exemple2.stxt << EOF
\define{\universite}{Université Paris Cité}
\define{\departement}{Informatique}
\define{\rouge}{FF0000}
\define{\bleu}{0000FF}

\begindocument
# Projet à l'\universite

Ce projet est réalisé dans le cadre du cours de Grammaires et Analyse Syntaxique 
en L3 \departement à l'\universite.

## Utilisation des macros

Les macros permettent de:
\item Définir des raccourcis pour du texte répétitif
\item Stocker des codes couleur: \color{\rouge}{texte en rouge} et \color{\bleu}{texte en bleu}
\item Maintenir une cohérence dans le document
\enddocument
EOF

# Exemple 3: Document avec des items imbriqués
cat > examples/exemple3.stxt << EOF
\begindocument
# Items imbriqués

Les items peuvent contenir des sous-éléments:

\item Un item simple
\item {
Un item complexe qui contient:
\item Son propre texte
\item {
Et même des sous-items imbriqués
\item Qui peuvent aller plusieurs niveaux de profondeur
}
\item Avec plusieurs éléments au même niveau
}
\item Un dernier item simple

## Avantages
Cette fonctionnalité permet de créer des structures hiérarchiques complexes.
\enddocument
EOF

# Exemple 4: Document avec formatage combiné
cat > examples/exemple4.stxt << EOF
\define{\important}{**Important**}
\define{\rouge}{FF0000}

\begindocument
# Formatage combiné

Dans SimpleText, on peut combiner différents styles:
\item Du texte *en italique qui contient du **gras***
\item Du texte **en gras avec un [lien](https://example.com)**
\item Du texte \color{\rouge}{en rouge avec du *italique* et du \important}

Cette combinaison de styles rend le document plus \important!
\enddocument
EOF

# Exemple 5: Test de tous les éléments
cat > examples/complet.stxt << EOF
\define{\projet}{SimpleText}
\define{\auteur}{Étudiant}
\define{\important}{**important**}
\define{\rouge}{FF0000}
\define{\vert}{00FF00}
\define{\bleu}{0000FF}

\begindocument
# Le projet \projet

Ce document montre toutes les fonctionnalités du langage \projet.
Créé par \auteur.

## Formatage de base
Le texte peut être mis en *italique* ou en **gras**.
On peut créer des [liens hypertexte](https://example.com).

## Couleurs
Le texte peut être en \color{\rouge}{rouge}, en \color{\vert}{vert} ou en \color{\bleu}{bleu}.

## Listes
\item Premier élément simple
\item {
Élément complexe avec plusieurs paragraphes.

Voici le deuxième paragraphe.
\item {
Sous-élément imbriqué
\item Sous-sous-élément
}
\item Autre sous-élément
}
\item Dernier élément

## Combinaisons
Voici un texte *en italique avec du **gras à l'intérieur** et de l'italique*.
Voici un texte \color{\rouge}{en rouge avec du *italique* et du \important}.

Il est \important de bien structurer ses documents!
\enddocument
EOF

echo "Tests prêts à être exécutés. Lancez ./build_htmls.sh examples pour exécuter les tests automatiques."
echo "Vous pouvez aussi tester manuellement avec: ./main < examples/exemple1.stxt"