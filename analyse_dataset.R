# Script pour l'analyse de dataset avec transformation log2

# Charger les packages nécessaires
library(tidyverse)

# Fonction principale pour l'analyse
analyser_dataset <- function(nom_fichier) {
  # Charger le dataset
  print("Chargement du dataset...")
  data <- read.csv(nom_fichier)
  
  # Afficher les premières lignes
  print("Aperçu des premières lignes:")
  print(head(data))
  
  # Transformer les valeurs en log2 (valeur + 1)
  print("Transformation en log2...")
  data_log <- data %>% 
    mutate(across(where(is.numeric), ~log2(. + 1)))
  
  # Calculer les statistiques descriptives
  print("\nStatistiques descriptives:")
  summary_stats <- data_log %>% 
    summarise_all(list(mean = mean, median = median, 
                       sd = sd, min = min, max = max))
  print(summary_stats)
  
  # Retourner les données transformées et les statistiques
  return(list(data_transforme = data_log, 
              statistiques = summary_stats))
}

# Exemple d'utilisation
# Remplacez "votre_fichier.csv" par le nom de votre fichier
resultats <- analyser_dataset("votre_fichier.csv")

# Sauvegarder les résultats si nécessaire
write.csv(resultats$data_transforme, "donnees_transformees.csv")
