### MOOC - Utilisation de R
### Yves Clément


# Chargement de la librairie ----------------------------------------------


library(tidyverse)
library(ggplot2)
# La librairie se charge avec le tidyverse ou bien seule. ggplot2 fonctionne avec des data.frames classiques


# Chargement des données --------------------------------------------------


dtf <- read.table("SciRep_Omiques_ReadCount.txt", h=T, sep="\t", stringsAsFactors = F)
geneInfo <- read.table("Mus.musculus_GeneInfo.data", h=T, sep="\t", stringsAsFactors = F)
geneInfo <- as_tibble(geneInfo)
dtf3 <- as_tibble(dtf)
Read.Count <- pivot_longer(dtf, -c(GeneName), names_to = "sample", values_to = "read.count")
FullInfo <- inner_join(x=Read.Count, y=geneInfo, by=c("GeneName" = "Gene.ID"))

SubSample <- FullInfo %>% filter(sample=="ERR2130614" | sample=="ERR2130615" | sample=="ERR2130616") %>% filter(Gene.Type == "protein_coding") %>% filter(read.count > 0)



# Structure d'une commande ggplot2 pas à pas ------------------------------

## 1) les données

ggplot(SubSample)
# On indique à ggplot2 quelle jeu de données / data.frame / tibble utiliser

## 2) les variables

ggplot(SubSample, aes(x=GC.Content, y=read.count))
# On indique les variables à affichier (ici sur l'axe des x et des y) avec l'option aes

## 3) quel type de plot

ggplot(SubSample, aes(x=GC.Content, y=read.count)) + geom_point()
# On indique le type de figure avec geom_X (ici geom_point pout un nuage de point)

ggplot(SubSample, aes(x=GC.Content, y=read.count)) + geom_point(alpha=0.3)
# l'option alpha spécifie la transparance des points

## 4) les panneaux

ggplot(SubSample, aes(x=GC.Content, y=read.count)) + geom_point(alpha=0.3) + facet_wrap(~sample)
# On indique qu'on veut séparer le graphique en plusieurs sous graphique, un par échantillon (variable sample)

##5) La couleur des points

ggplot(SubSample, aes(x=GC.Content, y=read.count)) + geom_point(alpha=0.3, col="red") + facet_wrap(~sample)
# On peut spéficier la couleurs de tous les points avec l'option col dans geom_point : tous les points seront rouges

ggplot(SubSample, aes(x=GC.Content, y=read.count, col=sample)) + geom_point(alpha=0.3) + facet_wrap(~sample)
# On peut spécifier qu'on veut colorier les points selon l'échantillon : l'option col est spécifiée dans aes avec le nom de la variable

## 6) changement des axes

ggplot(SubSample, aes(x=GC.Content, y=read.count, col=sample)) + geom_point(alpha=0.3) + facet_wrap(~sample) + scale_y_log10()
# On peut modifier les axes : ici on transforme l'axe des y en une échelle log10


ggplot(SubSample, aes(x=GC.Content, y=read.count, col=sample)) + geom_point(alpha=0.3) + facet_wrap(~sample)# + scale_y_log10() + theme_bw()
# On peut changer commenter la fin de lignes pour tester certaines choses facilement


# Principaux types de plots -----------------------------------------------


# geom_point() : nuages de points

# geom_histogram : histogrammes

# geom_bar : barplots

# geom_boxplot() : boxplots

# geom_violin : violin plots