### MOOC - Utilisation de R
### Yves Clément


# Chargement des données --------------------------------------------------

dtf <- read.table("SciRep_Omiques_ReadCount.txt", h=T)
dtf$ERR2130614_log10 <- log10(dtf$ERR2130614)
dtf$ERR2130614_log10[which(dtf$ERR2130614==0)] <- NA

dtf$ERR2130615_log10 <- log10(dtf$ERR2130615)
dtf$ERR2130615_log10[which(dtf$ERR2130615==0)] <- NA

dtf$ERR2130616_log10 <- log10(dtf$ERR2130616)
dtf$ERR2130616_log10[which(dtf$ERR2130616==0)] <- NA


# Graphiques de base ------------------------------------------------------

## Histogrammes

hist(dtf$ERR2130614_log10)
# Permet de faire un histogramme avec les valeurs de la colonne ERR2130614_log10

hist(dtf$ERR2130614_log10, col="orange")
# L'option col permet de changer la couleur de l'histogramme

hist(dtf$ERR2130614_log10, nc=20)
# L'option nc permet de changer le nombre de classes de l'histogramme

hist(dtf$ERR2130614_log10, nc=20, xlim=c(0, 10), ylim=c(-10, 3000))
# Les options xlim et ylim permettent de changer les limites de l'abscisse et de l'ordonnée, respéctivement

hist(dtf$ERR2130614_log10, nc=20, col="orange", xlim=c(0, 10), ylim=c(-10, 3000))
hist(dtf$ERR2130615_log10, nc=20, col="blue", add=TRUE)
# L'option add=TRUE permet d'afficher un histogramme par dessus celui déjà existant

hist(dtf$ERR2130614_log10, nc=20, col="orange", xlab="log10(nombre de reads)", ylab="nombre de gènes", main="comptage du nombre de reads")
# Les options xlab, ylab et main permettent de donner des titres à l'abscisse, l'ordonnée et le graphique, respectivement


## Boxplots (boîtes à moustache)

boxplot(dtf$ERR2130615_log10)
# Permet de dessiner un boxplot pour la colonne ERR2130615_log10

boxplot(dtf$ERR2130615_log10, dtf$ERR2130614_log10)
# Permet de dessiner un boxplot pour les deux colonnes ERR2130615_log10 et ERR2130614_log10 côte à côte

dtf$Categorie <- sample(rep(LETTERS[1:5], length.out=nrow(dtf)))
boxplot(dtf$ERR2130615_log10 ~ dtf$Categorie)
# On crée une variable classant les gènes en 5 catégories (au hasard), chaque catégorie est spécifiée par une lettre
# La commande boxplot(y ~ x) avec le tilde fait un boxplot à partir des valeurs de y, un boxplot pour chacune des catégories contenues dans x



## Barplot (diagrammes en bâtons)
a <- c(1, 2, 1, 3, 4, 2, 5, 2, 3, 4, 1, 1)
# On crée le vecteur a contenant des chiffres

table(a)
# La commande table permet d'obtenir un tableau de comptage à partir du vecteur a

barplot(table(a))
# C'est ce tableau de comptage qu'utilise la fonction barplot


## Nuages de points

plot(dtf$ERR2130614_log10, dtf$ERR2130615_log10)
# Permet de faire un nuage de point entre deux variables

plot(dtf$ERR2130614_log10, dtf$ERR2130615_log10, pch=4)
# L'option pch permet de changer le type de point (croix, carré, triangle, etc)

plot(dtf$ERR2130614_log10, dtf$ERR2130615_log10, col=2)
# L'option col permet de changer la couleur du plot
# L'option col se spécifie avec un chiffre (de 1 à 8)

plot(dtf$ERR2130614_log10, dtf$ERR2130615_log10, col="darkorange")
# L'option col se spécifie avec le nom explicite de la couleur

plot(dtf$ERR2130614_log10, dtf$ERR2130615_log10, col="#984ea3")
# L'option col se spécifie avec le code hexadécimal de la couleur
