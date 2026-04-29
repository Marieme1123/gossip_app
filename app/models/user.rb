class User < ApplicationRecord
  # belongs_to signifie qu'un user appartient à UNE ville.
  # Concrètement, la table users a une colonne city_id qui pointe vers une ville.
  # Exemple : alice.city => retourne l'objet City auquel alice appartient
  belongs_to :city

  # Un user peut avoir écrit PLUSIEURS gossips.
  # Rails cherche les gossips dont le user_id = cet user.id
  has_many :gossips

  # Un user peut aussi avoir écrit PLUSIEURS commentaires.
  has_many :comments
end