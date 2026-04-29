# Un modèle représente une table en base de données.
# La classe City correspond à la table "cities".
class City < ApplicationRecord
  # has_many signifie qu'une ville peut avoir PLUSIEURS utilisateurs.
  # Rails va automatiquement chercher les users dont le city_id correspond à l'id de cette ville.
  # Exemple : paris.users => retourne tous les users dont city_id = paris.id
  has_many :users

  # Une ville a aussi plusieurs gossips, mais PAS directement.
  # Les gossips appartiennent aux users, qui appartiennent aux villes.
  # "through: :users" dit à Rails : "passe par la table users pour trouver les gossips"
  # Exemple : paris.gossips => retourne tous les gossips des users de Paris
  has_many :gossips, through: :users
end