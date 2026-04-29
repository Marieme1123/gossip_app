Rails.application.routes.draw do
  # root définit la page d'accueil (URL "/").
  # Ici, quand on arrive sur "/", Rails appelle la méthode "index" du GossipsController.
  root "gossips#index"

  # "resources :gossips" génère automatiquement les 7 routes REST standard :
  # GET    /gossips            => gossips#index   (liste tous les gossips)
  # GET    /gossips/new        => gossips#new     (formulaire de création)
  # POST   /gossips            => gossips#create  (enregistre le nouveau gossip)
  # GET    /gossips/:id        => gossips#show    (affiche un gossip précis)
  # GET    /gossips/:id/edit   => gossips#edit    (formulaire d'édition)
  # PATCH  /gossips/:id        => gossips#update  (enregistre les modifications)
  # DELETE /gossips/:id        => gossips#destroy (supprime le gossip)
  resources :gossips do

    # Les comments sont "imbriqués" dans les gossips (nested resources).
    # Cela signifie que les URLs des comments incluent l'id du gossip parent.
    # Exemple : POST /gossips/3/comments => crée un comment pour le gossip 3
    # On limite avec "only:" car on n'a pas besoin de index/show pour les comments.
    # Les routes générées seront :
    # POST   /gossips/:gossip_id/comments          => comments#create
    # GET    /gossips/:gossip_id/comments/:id/edit => comments#edit
    # PATCH  /gossips/:gossip_id/comments/:id      => comments#update
    # DELETE /gossips/:gossip_id/comments/:id      => comments#destroy
    resources :comments, only: [:create, :edit, :update, :destroy]
  end

  # Pour users et cities, on n'a besoin que de la page "show" (afficher un élément).
  # "only: [:show]" évite de générer des routes inutiles.
  resources :users, only: [:show]
  resources :cities, only: [:show]
end