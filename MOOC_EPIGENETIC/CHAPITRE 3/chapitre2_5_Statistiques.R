### MOOC - Utilisation de R
### Yves Clément


# Chargement des données --------------------------------------------------

dtf <- read.table("SciRep_Omiques_ReadCount.txt", h=T)
dtf$ERR2130614_log10 <- log10(dtf$ERR2130614)
dtf$ERR2130614_log10[which(dtf$ERR2130614==0)] <- NA


# Statistiques descriptives -----------------------------------------------

mean(dtf$ERR2130614_log10) # Moyenne
# S'il y a des valeurs manquantes dans la colonne, cette fonction retournera NA

mean(dtf$ERR2130614_log10, na.rm=TRUE)
# L'option na.rm permet d'ignorer les valeurs manquantes. Il est conseillé de l'activer

median(dtf$ERR2130614_log10, na.rm=TRUE) # médiane


var(dtf$ERR2130614_log10, na.rm=TRUE) # Variance

sd(dtf$ERR2130614_log10, na.rm=TRUE) # déviation standard
# Dans les deux cas de la variance et de la déviation standard, c'est celles de l'échantillon et non de la population qui sont calculées !


sum(dtf$ERR2130614_log10, na.rm=TRUE) # Somme


# Distributions -----------------------------------------------------------

## rnorm : tirage de nombres aléatoires sous une loi normale

rnorm(10)
# permet de tirer dix nombres aléatoires sous la loi normale. 
# Par défaut, c'est la loi normale centrée réduite qui est utilisée (mean=0, sd=1)

rnorm(10, mean=12, sd=9)
# les options mean et sd permettent de spécifier les paramètres de la loi normale (moyenne et déviation standard)


## dnorm : densité de probabilité de la loi normale

dnorm(2) # 0.05399097
# Renvoie la densité de probabilité pour la valeur 2, par défaut dans une loi normale centrée réduite

x <- seq(from=-3, to=3, by=0.1)
# On crée un vecteur de valeurs entre -3 et 3

y <- dnorm(x)
# On crée un vecteur contenant toutes les densités de probabilité pour les valeurs entre -3 et 3

plot(x, y)
# On affiche la densité de probabilité 


## pnorm : fonction de répartition de la loi normale

# la fonction de répartition renvoie la probabilité d'observer une valeur Z inférieure ou égale à une valeur z:
# pnorm(z) = Proba(Z ≤ z)

pnorm(2) # 0.9772499
# Renvoie la probabilité d'observer une valeur inférieure ou égale à 2 dans une loi normale centrée réduite


## qnorm : fonction de quantile

# Pour une probabilité x, la fonction de quantile renvoie la valeur z telle que Proba(Z ≤ z) = x

qnorm(0.95) # 1.644854
# la probabilité d'observer une valeur inférieure ou égale à 1.644854 est 0.95

pnorm(qnorm(0.95)) # 0.95
# Les fonctions pnorm et qnorm sont "symétriques"


## Différentes loi (liste non-exhaustive)

# rpoi() : loi de poisson
# rgamma() : loi de gamma
# rbinom() : loi binomiale
# rbeta() : loi béta


# Tests statistiques ------------------------------------------------------

## Test de student

t.test(dtf$ERR2130614)
# Compare la moyenne de la colonne ERR2130614 avec 0

t.test(dtf$ERR2130614, dtf$ERR2130615)
# Compare la moyenne de la colonne ERR2130614 avec la moyenne de la colonne ERR2130615

dtf$Categorie <- sample(rep(LETTERS[1:2], length.out=nrow(dtf)))
# On crée une variable contenant 2 catégories arbitraires (A et B)

t.test(dtf$ERR2130614_log10 ~ dtf$Categorie)
# Compare la moyenne de la colonne ERR2130614_log10 pour la catégorie A et la moyenne de la colonne ERR2130614_log10 pour la catégorie B

tt <- t.test(dtf$ERR2130614, dtf$ERR2130615)
# Enregistre le résultat du test dans une variable (liste nommée)

tt$p.value
# Permet d'accéder à la p-value du test réalisé

tt$statistic
# permet d'accéder à la statistique du test

tt$estimate
# permet d'accéder aux moyennes des deux variables utilisées


## test du Chi2

m <- matrix(c(32, 56, 78, 12), ncol=2)
# Crée un tableau de valeurs

cc <- chisq.test(m)
# Effectue le test du Chi2 et enregistre le résultat dans la variable cc

cc$p.value
# La p-value du test

cc$observed
# la matrice des valeurs observées

cc$expected
# la matrice des valeurs attendues si la répartition est totalement aléatoire


## ANOVA

# code générale de l'anova
dtf$Categorie <- sample(rep(LETTERS[1:5], length.out=nrow(dtf)))
# On crée 5 catégories

aov(formula = ERR2130614_log10 ~ Categorie, data=dtf)
# Permet de faire l'ANOVA

summary(aov(formula = ERR2130614_log10 ~ Categorie, data=dtf))
# summary(aov(...)) permet d'afficher les résultats du test, y compris la p-value


## Corrélation 

cor.test(dtf$ERR2130614, dtf$ERR2130615)
# Permet de faire le test de corrélation entre les colonnes ERR2130614 et ERR2130615
# Par défaut, c'est une corrélation de Pearson qui est effectuée

cor.test(dtf$ERR2130614, dtf$ERR2130615, method="spearman")
# Permet de faire une corrélation de Spearman, test non-paramétrique