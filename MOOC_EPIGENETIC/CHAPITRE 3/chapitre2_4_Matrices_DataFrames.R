### MOOC - Utilisation de R
### Yves Clément

# Les Matrices - les bases ------------------------------------------------------------

m <- matrix(1:6) # Permet de définir une matrice contenant les chiffres entiers entre 1 et 6 (une colonne, 6 lignes)

m <- matrix(1:6, ncol=2) # Permet de définir une matrice contenant les mêmes chiffres, mais en spécifiant le nombre de colonnes (ici, 2)
m <- matrix(1:6, nrow=2) # Permet de définir une matrice contenant les mêmes chiffres, mais en spécifiant le nombre de lignes (ici, 2)

m <- matrix(1:6, ncol=2, byrow=TRUE) # L'option byrow permet de spécifier comment la matrice est remplie:
# byrow=TRUE remplit la matrice line par ligne
# byrow=FALSE remplit la matrice colonne par colonne


# Accéder aux éléments d'une matrice --------------------------------------

# Comme pour un vecteur, on peut accéder aux éléments d'une matrice avec les indices
# M[,j] permet d'accéder à la colonne j
# M[i,] permet d'accéder à la ligne i
# M[i,j] permet d'accéder à la case correspondant à la colonne j et la ligne i

# MATRICE[ligne,colonne]

# Le même système est utilisé pour les data.frames

m[,2] # Permet d'accéder à la deuxième colonne de m

m[1,] # Permet d'accéder à la première ligne de m

m[3,2] # Permet d'accéder à la case correspondant à la troisième ligne et à la deuxième colonne

m[2,2] <- 10 # Permet de remplacer la valeur de la case de la deuxième ligne et de la deuxième colonne par 10


# Les data.frame - les bases ------------------------------------------------------------

# On utilisera ce tableau de comptage de reads issu d'une étude de RNA-seq: SciRep_Omiques_ReadCount.txt

## Ouvrir un fichier

dtf <- read.table("SciRep_Omiques_ReadCount.txt") 
# La fonction read.table ouvre et lit le fichier, on enregistre le contenu dans le data.frame dtf

dtf <- read.table("SciRep_Omiques_ReadCount.txt", h=TRUE) 
# Par défaut, R considère que le nom des colonnes n'est pas inclu dans le fichier.
# On spécifie l'option h=TRUE pour notifier à R que le nom des colonnes est dans la première ligne

dtf <- read.table("SciRep_Omiques_ReadCount.txt", h=TRUE, sep="\t")
# L'option sep permet de spécifier le séparateur entre deux colonnes (ici une tabulation)

dtf <- read.table("SciRep_Omiques_ReadCount.txt", h=TRUE, sep="\t", stringsAsFactors = FALSE)
# Cette option stringsAsFactors permet de dire à R de ne PAS considérer les chaines de caractère comme des facteurs.


# Regarder les éléments d'un data.frame -----------------------------------


dtf$ERR2130614
# On accède à une colonne avec le signe $ (dollar) suivi du nom de la colonne

dtf[["ERR2130614"]]
# On peut accéder également à une colonne en donnant son nom entre guillements et double crochets

head(dtf) # La fonction head permet d'afficher les 6 premières lignes d'un data.frame dans la console

head(dtf$ERR2130614) # La fonction head fonctionne aussi avec une colonne (ou un vecteur)

head(dtf[["ERR2130614"]])


names(dtf) 
# Permet de lister les noms des colonnes

names(dtf) <- c("aa", "bb") 
# permet de mofifier les noms de colonne de dtf. Attention s'il n'y a pas assez d'éléments, les colonnes auront NA comme nom !

dtf <- read.table("SciRep_Omiques_ReadCount.txt", h=TRUE, sep="\t", stringsAsFactors = FALSE)
# Pour recharger le data.frame


# Subsetting --------------------------------------------------------------

dtf[which(dtf$ERR2130614>100),]
# Permet de retourner uniquement les lignes de dtf correspondant à la condition (valeur de la colonne ERR2130614 supérieure à 100)

dtf$ERR2130614>100
# Renvoie un vecteur de TRUE et FALSE, affichant TRUE quand la valeur de la colonne ERR2130614 correspond à la condition

which(dtf$ERR2130614>100)
# Renvoie les numéros des lignes correspondant aux TRUE

dtf[which(dtf$ERR2130614>100),]
# Renvoie les lignes correspondant aux numéros de lignes où la condition est vérifiée
# Ne pas oublier la virgule, puisqu'on est dans un data.frame à deux dimensions (même principe que pour la matrice)
# DATA.FRAME[ligne,colonne]

# Voici la liste des opérateurs :
# == : strictement égal (texte ou nombres)
# != : différent (texte ou nombres)
# > : strictement supérieur
# >= : supérieur ou égal
# < : strictement inférieur
# <= : inférieur ou égal

# Il est possible de combiner deux ou plusieurs propositions : 
dtf[which(dtf$ERR2130614>100 & dtf$ERR2130615>200),]
# Avec le signe &, on veut que les deux conditions soient remplies en même temps

dtf[which(dtf$ERR2130614>100 | dtf$ERR2130615>200),]
# Avec le signe | (pipe, option-shift-l sur mac, alt.gr-6 sur PC/linux), on veut que l'une ou l'autre de ces conditions soient remplies


# Autres opérations -------------------------------------------------------


summary(dtf)
# Permet de voir des informations sur chaque colonne d'un data.frame:
# colonnes de chiffres : min, max, médiane, moyenne et quartiles
# colonne de facteur : comptage des éléments les plus fréquents
# colonne de texte : affichage du statut de texte

dim(dtf) # donne le nombre de lignes et le nombre de colonnes d'un data.frame (dans cet ordre)

ncol(dtf) # donne le nombre de colonnes

nrow(dtf) # donne le nombre de lignes

dtf$NouvelleColonne <- NA
# Permet de créer une nouvelle colonne (nommée NouvelleColonne) ne contenant que des valeurs manquantes (NA)

dtf$NouvelleColonne2 <- dtf$ERR2130614 + dtf$ERR2130615
# Permet de créer une nouvelle colonne (nommée NouvelleColonne2) contenant pour chaque gène la somme du nombre de reads des échantillons ERR2130614 et ERR2130615

