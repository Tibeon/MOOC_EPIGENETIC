### MOOC - Utilisation de R
### Yves Clément

setwd("C:/Users/benoi/Windsurf/MOOC_Epigenetic")
# Chargement des données --------------------------------------------------

dtf <- read.table("SciRep_Omiques_ReadCount.txt")
# La fonction read.table ouvre et lit le fichier, on enregistre le contenu
# dans le data.frame dtf

dtf <- read.table("SciRep_Omiques_ReadCount.txt", h = TRUE)
# Par défaut, R considère que le nom des colonnes n'est pas inclu dans le
# fichier. On spécifie l'option h = TRUE pour notifier à R que le nom des
# colonnes est dans la première ligne

dtf <- read.table("SciRep_Omiques_ReadCount.txt", h = TRUE, sep = "\t")
# L'option sep permet de spécifier le séparateur entre deux colonnes
# (ici une tabulation)

dtf <- read.table("SciRep_Omiques_ReadCount.txt", h = TRUE, sep = "\t",
                  stringsAsFactors = FALSE)
# Cette option stringsAsFactors permet de dire à R de ne PAS considérer
# les chaines de caractère comme des facteurs.


# Enregistrement des données ----------------------------------------------

write.table(file = "DonneesMOOC_R.data", dtf, sep = "\t", quote = FALSE,
            col.names = TRUE, row.names = FALSE)
# La fonction write.table permet d'enregistrer un data.frame
# sep : cette option permet de spécifier le séparateur entre les colonnes
# (par défaut, un espace)
# quote : permet de spécifier si les chaines de caractères seront entre
# guillement (par défaut : oui)
# col.names : permet de spécifier si les noms des colonnes doit être
# enregistré (par défaut : non)
# row.names : permet de spéficier si les noms des lignes doit être
# enregistré (par défaut : oui)
