### MOOC - Utilisation de R
### Yves Clément


# Variables - les bases ---------------------------------------------------

## Assignation de variables

a <- 10 # On assigne la valeur 10 à la variable a

12 -> b # On assigne la valeur 12 à la variable b

## Types de variables

e <- "hello world"

typeof(a) # a contient du chiffre (double)

typeof(e) # e contient du texte (character)


# Les Vecteurs ------------------------------------------------------------

## Les bases

d <- c(1, 3, 6, 2.7, 8.1762) # avec la fonction c, on crée le vecteur d contenant les chiffres entre parenthèses

f <- c(a, d) # on peut créer un vecteur à partir de deux vecteurs déjà existants

f <- c(f, 77) # On peut ajouter un élément à la fin d'un vecteur

## Suites de chiffres

g <- 2:10 # On peut créer directement un vecteur avec tous les chiffres entiers entre deux valeurs

h <- seq(from=4, to=10, length.out=5) # La fonction seq permet de créer des suites de nombres non-entiers

k <- rep(g, 3) # la fonction rep permet de répéter un élément ou un vecteur un certain nombre de fois

## Les vecteurs de texte

i <- c("a", "toto", "christmas") # Un vecteur peut contenir des chiffres ou du texte, comme ceci

j <- c("toto", 2, 4) # Attention : un vecteur ne peut contenir qu'un seul type de données : texte OU chiffres : le vecteur j ne contiendra que du texte


## Les opérations sur les vecteurs numériques

g + 1 # Permet de faire l'opération "+1" sur tous les éléments du vecteur g

g * 2 # Permet de faire l'opération "*2" sur tous les éléments du vecteur g


## Accéder à des éléments individuels d'un vecteur

g[3] # Permet d'accéder au troisème élément du vecteur g

g[1:2] # permet d'accéder aux premier et deuxième élément du vecteur g

g[-3] # Permet d'élimiter le troisième élément du vecteur g

g[4] <- 25 # Permet de remplacer la valeur du quatrième élément de g par 25

# Les Facteurs ------------------------------------------------------------

l <- c("M", "S", "M", "M", "S") # On crée un vecteur de texte contenant M ou S

m <- factor(l) # par défaut, les levels du facteur m seront les éléments du vecteur l par ordre alphabétique

m <- factor(l, levels=c("S", "M")) # On peut spécifier les levels (et leur ordre) quand on définit un facteur

l <- c("M", "S", "M", "M", "S", "G")
m <- factor(l, levels=c("M", "S")) # Les éléments du vecteur l non inclus dans les levels définis apparaîtront comme <NA> (ou valeur manquante)

table(m) # Renvoie un tableau de comptage des éléments de m
