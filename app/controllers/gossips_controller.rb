class GossipsController < ApplicationController

  # ACTION INDEX : affiche la liste de tous les gossips
  # Correspond à GET /gossips
  def index
    # On récupère TOUS les gossips de la base de données.
    # Le @ devant @gossips en fait une variable d'instance :
    # elle est accessible dans la vue correspondante (views/gossips/index.html.erb).
    # Sans le @, la variable serait locale au controller et la vue ne pourrait pas l'utiliser.
    @gossips = Gossip.all
  end

  # ACTION SHOW : affiche un gossip précis
  # Correspond à GET /gossips/:id
  def show
    # params[:id] contient l'id passé dans l'URL.
    # Par exemple, si l'URL est /gossips/3, alors params[:id] vaut "3".
    # .find() cherche en BDD le gossip avec cet id.
    # Si aucun gossip n'est trouvé, Rails lève automatiquement une erreur 404.
    @gossip = Gossip.find(params[:id])

    # On crée un commentaire vide pour le formulaire d'ajout de commentaire
    # qui se trouve sur la page show. Le form_with dans la vue en aura besoin.
    @comment = Comment.new
  end

  # ACTION NEW : affiche le formulaire de création d'un gossip
  # Correspond à GET /gossips/new
  def new
    # On crée un objet Gossip vide (pas encore sauvegardé en BDD).
    # La vue va l'utiliser pour construire le formulaire avec form_with.
    @gossip = Gossip.new
  end

  # ACTION CREATE : enregistre le nouveau gossip en BDD
  # Correspond à POST /gossips (le formulaire de "new" envoie ses données ici)
  def create
    # On crée un objet Gossip avec les données du formulaire.
    # On NE fait PAS Gossip.new(params[:gossip]) directement pour des raisons de sécurité
    # (mass assignment). On passe par la méthode privée gossip_params définie plus bas
    # qui autorise uniquement certains champs.
    @gossip = Gossip.new(gossip_params)

    # On assigne l'auteur du gossip. Pour l'instant on prend le premier user de la BDD
    # car on n'a pas encore de système d'authentification.
    @gossip.user = User.first

    # .save tente d'enregistrer le gossip en BDD.
    # Il retourne true si tout va bien, false si les validations échouent.
    if @gossip.save
      # Succès : on redirige vers la page show de ce gossip.
      # redirect_to @gossip est un raccourci Rails pour redirect_to gossip_path(@gossip).
      redirect_to @gossip
    else
      # Échec (champs invalides par exemple) : on ré-affiche le formulaire.
      # "render :new" affiche la vue new.html.erb SANS faire de redirection,
      # ce qui permet de conserver les erreurs dans @gossip pour les afficher à l'utilisateur.
      render :new
    end
  end

  # ACTION EDIT : affiche le formulaire de modification d'un gossip existant
  # Correspond à GET /gossips/:id/edit
  def edit
    # On retrouve le gossip à modifier via son id dans l'URL.
    # La vue va pré-remplir le formulaire avec ses données actuelles.
    @gossip = Gossip.find(params[:id])
  end

  # ACTION UPDATE : enregistre les modifications du gossip en BDD
  # Correspond à PATCH /gossips/:id (le formulaire d'edit envoie ses données ici)
  def update
    # On retrouve d'abord le gossip existant en BDD.
    @gossip = Gossip.find(params[:id])

    # .update() modifie les attributs ET sauvegarde en BDD en une seule opération.
    # Comme pour create, on passe par gossip_params pour la sécurité.
    if @gossip.update(gossip_params)
      # Succès : redirection vers la page show du gossip modifié.
      redirect_to @gossip
    else
      # Échec : on ré-affiche le formulaire d'édition avec les erreurs.
      render :edit
    end
  end

  # ACTION DESTROY : supprime un gossip de la BDD
  # Correspond à DELETE /gossips/:id
  def destroy
    # On retrouve le gossip à supprimer.
    @gossip = Gossip.find(params[:id])

    # .destroy() supprime l'enregistrement de la BDD.
    # Grâce au "dependent: :destroy" dans le modèle Gossip,
    # tous les commentaires liés seront aussi supprimés automatiquement.
    @gossip.destroy

    # Après suppression, on redirige vers la liste des gossips.
    # On ne peut pas redirect_to @gossip car il n'existe plus !
    redirect_to gossips_path
  end

  # Le mot-clé "private" signifie que les méthodes suivantes ne sont pas des actions.
  # Elles ne peuvent pas être appelées depuis une URL, uniquement depuis ce controller.
  private

  # Cette méthode sécurise les données du formulaire (protection contre le mass assignment).
  # params.require(:gossip) dit : "je veux les données dans params[:gossip]"
  # .permit(:title, :content) dit : "j'autorise UNIQUEMENT ces deux champs"
  # Si quelqu'un essaie d'envoyer un champ "user_id" par exemple, il sera ignoré.
  def gossip_params
    params.require(:gossip).permit(:title, :content)
  end
end