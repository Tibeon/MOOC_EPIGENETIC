### MOOC - Utilisation de R
### Yves Clément


# Chargement du tidyverse -------------------------------------------------


library(tidyverse) # pour charger toutes les librairies du tidyverse
library(ggplot2) # pour charger uniquement la librairie qui vous intéresse (ici, ggplot2)


# Chargement des données --------------------------------------------------


dtf <- read.table("SciRep_Omiques_ReadCount.txt", h=T, sep="\t", stringsAsFactors = F)
geneInfo <- read.table("Mus.musculus_GeneInfo.data", h=T, sep="\t", stringsAsFactors = F)
geneInfo <- as_tibble(geneInfo)

dtf2 <- dtf[,1:3]

library(nycflights13)
library(airports)


# Tibble ------------------------------------------------------------------


geneInfo
# L'affichage d'un tibble est plus propre dans une console

dtf3 <- as_tibble(dtf)
dtf3


# tidyr -------------------------------------------------------------------


pivot_longer(dtf2, c(ERR2130614, ERR2130615))
# Permet de faire passer le data.frame dtf2 du format wide au format long pour obtenir des données tidy
# Les noms des colonnes d'origine (ERR2130614 et ERR2130615) qui correspondent aux noms des échantillons sont stockés dans une variable name
# Les valeurs de comptage de nombre de reads sont stockés dans une variable nommée value

pivot_longer(dtf2, -c(GeneName), names_to = "sample", values_to = "read.count")
# Permet de nommer les variables name et value

Read.Count <- pivot_longer(dtf, -c(GeneName), names_to = "sample", values_to = "read.count")
# On enregistre le résultat dans un nouveau tibble

pivot_wider(Read.Count, names_from = sample, values_from = read.count)
# Permet de faire l'inverse de pivot_longer, de re-séparer les valeurs dans autant de variables qu'il y a de noms dans la colonne name



# dplyr -------------------------------------------------------------------

arrange(dtf3, ERR2130614)
# Permet d'ordonner le tableau dtf3 selon les valeurs contenues dans la colonne ERR2130614

arrange(dtf3, ERR2130614, ERR2130615)
# Permet d'ordonner le tableau dtf3 selon les valeurs contenues dans la colonne ERR2130614, puis dans la colonne ERR2130615

filter(dtf3, ERR2130614>=100)
# Permet de n'avoir que les lignes qui correspondent aux cas où le nombre de reads dans l'échantillon ERR2130614 est au moins égal à 100

filter(dtf3, ERR2130614>=100 | ERR2130616 >= 300)
# Permet de filtrer les lignes où l'une des deux conditions est remplie

select(dtf3, c(GeneName, ERR2130614, ERR2130634))
# Permet de sélectionner uniquement les colonnes indiquées

select(dtf3, -c(ERR2130614, ERR2130634))
# Permet de de sélectionner toutes les colonnes SAUF les colonnes indiquées

mutate(dtf3, ERR2130615_log10 = log10(ERR2130615+1))
# Permet de créer une nouvelle colonne en manipulant une ou plusieurs colonnes existantes (ici, le log10 d'une colonne)

## Join

FullInfo <- inner_join(x=Read.Count, y=geneInfo, by=c("GeneName" = "Gene.ID"))
# Dans la commande ci-dessus:
# x : le premier tibble
# y: le deuxième tibble
# by : quelle colonne de x doit matcher avec quelle colonne de y

# inner_join : ne renvoie que les lignes en commun à x et y
# left_join : renvoie toutes les lignes de x, y compris celles qui n'ont pas d'élément en commun avec y
# right_join : renvoie les lignes de x en commun à y PLUS les lignes de y qui n'ont pas d'élément en commun avec x
# full_join : renvoie toutes les lignes de x PLUS toutes les lignes de y, quelles que soient les lignes en commun


# Le pipe (%>%) -----------------------------------------------------------


arrange(select(filter(flights, dest == "LAX"), dep_delay, arr_delay), dep_delay)
# Dans cette ligne, l'ordre d'exécution est le suivant:
# 1) filter
# 2) select
# 3) arrange

filter(flights, dest == "LAX") %>% select(dep_delay, arr_delay) %>% arrange(dep_delay)
# Cette ligne renvoie strictement le même résultat que la précédente

flights %>% filter(dest == "LAX") %>% select(dep_delay, arr_delay) %>% arrange(dep_delay)
# Cette ligne renvoie également le même résultat que les deux précédentes


