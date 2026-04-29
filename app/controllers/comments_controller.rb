class CommentsController < ApplicationController

  # ACTION CREATE : crée un nouveau commentaire pour un gossip
  # Correspond à POST /gossips/:gossip_id/comments
  def create
    # On retrouve d'abord le gossip PARENT grâce à gossip_id dans l'URL.
    # C'est l'avantage des nested resources : on sait toujours à quel gossip
    # appartient le commentaire qu'on est en train de créer.
    @gossip = Gossip.find(params[:gossip_id])

    # On crée le commentaire via @gossip.comments.new()
    # Cela assigne automatiquement le gossip_id du commentaire.
    # C'est équivalent à Comment.new(comment_params.merge(gossip: @gossip))
    @comment = @gossip.comments.new(comment_params)

    # Pour l'instant, l'auteur du commentaire est le premier user (pas d'auth).
    @comment.user = User.first

    # On sauvegarde (sans gestion d'erreur pour simplifier ici).
    @comment.save

    # On redirige vers la page du gossip pour voir le commentaire apparaître.
    redirect_to @gossip
  end

  # ACTION EDIT : affiche le formulaire de modification d'un commentaire
  # Correspond à GET /gossips/:gossip_id/comments/:id/edit
  def edit
    # On a besoin du gossip parent (pour le lien retour et pour le form_with).
    @gossip = Gossip.find(params[:gossip_id])

    # On trouve le commentaire précis à modifier.
    # On le cherche DANS les comments du gossip (et non Comment.find tout seul)
    # pour s'assurer que ce commentaire appartient bien à ce gossip.
    @comment = @gossip.comments.find(params[:id])
  end

  # ACTION UPDATE : enregistre les modifications du commentaire
  # Correspond à PATCH /gossips/:gossip_id/comments/:id
  def update
    @gossip = Gossip.find(params[:gossip_id])
    @comment = @gossip.comments.find(params[:id])

    if @comment.update(comment_params)
      # Succès : on retourne sur la page du gossip.
      redirect_to @gossip
    else
      render :edit
    end
  end

  # ACTION DESTROY : supprime un commentaire
  # Correspond à DELETE /gossips/:gossip_id/comments/:id
  def destroy
    @gossip = Gossip.find(params[:gossip_id])
    @comment = @gossip.comments.find(params[:id])
    @comment.destroy

    # Après suppression du commentaire, on retourne sur la page du gossip parent.
    redirect_to @gossip
  end

  private

  def comment_params
    # On n'autorise que le champ "content" pour les commentaires.
    params.require(:comment).permit(:content)
  end
end