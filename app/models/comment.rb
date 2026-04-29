class Comment < ApplicationRecord
  # Un commentaire appartient à UN user (son auteur).
  belongs_to :user

  # Un commentaire appartient à UN gossip.
  # La table comments a donc deux colonnes : user_id et gossip_id.
  belongs_to :gossip
end