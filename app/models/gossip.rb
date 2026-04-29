class Gossip < ApplicationRecord
  # Un gossip appartient à UN seul user (son auteur).
  # La table gossips a une colonne user_id.
  # Exemple : gossip.user => retourne l'objet User auteur de ce gossip
  belongs_to :user

  # Un gossip peut avoir PLUSIEURS commentaires.
  # "dependent: :destroy" est très important :
  # quand on supprime un gossip, tous ses commentaires sont automatiquement supprimés aussi.
  # Sans ça, les commentaires resteraient en base sans gossip associé (données orphelines).
  has_many :comments, dependent: :destroy
end