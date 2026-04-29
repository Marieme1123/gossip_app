# On vide toutes les tables dans le bon ordre
# (on supprime d'abord les enfants avant les parents pour éviter les erreurs)
Comment.destroy_all
Gossip.destroy_all
User.destroy_all
City.destroy_all

# =====================
# CRÉATION DES VILLES
# =====================
paris    = City.create!(name: "Paris")
lyon     = City.create!(name: "Lyon")
bordeaux = City.create!(name: "Bordeaux")
marseille = City.create!(name: "Marseille")
lille    = City.create!(name: "Lille")

# =====================
# CRÉATION DES USERS
# =====================
alice = User.create!(
  first_name: "Alice",
  last_name: "Durand",
  email: "alice@mail.com",
  description: "Amatrice de ragots depuis toujours",
  age: 28,
  city: paris
)

bob = User.create!(
  first_name: "Bob",
  last_name: "Martin",
  email: "bob@mail.com",
  description: "Toujours dans les coins à écouter",
  age: 34,
  city: lyon
)

cara = User.create!(
  first_name: "Cara",
  last_name: "Petit",
  email: "cara@mail.com",
  description: "Reine du drama et des potins",
  age: 22,
  city: bordeaux
)

david = User.create!(
  first_name: "David",
  last_name: "Lopez",
  email: "david@mail.com",
  description: "Discret mais bien informé",
  age: 31,
  city: marseille
)

emma = User.create!(
  first_name: "Emma",
  last_name: "Bernard",
  email: "emma@mail.com",
  description: "Journaliste dans l'âme",
  age: 26,
  city: lille
)

# =====================
# CRÉATION DES GOSSIPS
# =====================
g1 = Gossip.create!(
  title: "Scandale au bureau",
  content: "Il paraît que le chef mange les collègues au sens figuré bien sûr...",
  user: alice
)

g2 = Gossip.create!(
  title: "Mystère à Lyon",
  content: "On a vu quelqu'un de très louche rôder près du métro Bellecour à minuit.",
  user: bob
)

g3 = Gossip.create!(
  title: "Drama à Bordeaux",
  content: "La voisine du 3ème a refait sa façade en rose fluo. Le quartier est en émoi.",
  user: cara
)

g4 = Gossip.create!(
  title: "Secret de famille",
  content: "J'ai appris que mon voisin est en réalité un ancien champion de patinage artistique.",
  user: david
)

g5 = Gossip.create!(
  title: "Affaire de croissants",
  content: "La boulangerie du coin utiliserait des croissants d'hier réchauffés. Honteux.",
  user: emma
)

g6 = Gossip.create!(
  title: "Le chat du maire",
  content: "Le chat du maire aurait été aperçu dans le restaurant le plus chic de Paris.",
  user: alice
)

# ========================
# CRÉATION DES COMMENTAIRES
# ========================
Comment.create!(content: "Choquant ! Je savais que quelque chose ne tournait pas rond.", user: bob,   gossip: g1)
Comment.create!(content: "J'y crois pas... tu as des preuves ?",                          user: cara,  gossip: g1)
Comment.create!(content: "C'est exactement ce que je pensais depuis le début !",          user: emma,  gossip: g1)

Comment.create!(content: "Dis-m'en plus, j'habite pas loin !",  user: alice, gossip: g2)
Comment.create!(content: "J'ai vu la même personne la semaine dernière.", user: david, gossip: g2)

Comment.create!(content: "Rose fluo ?? J'aurais adoré voir ça.",    user: bob,   gossip: g3)
Comment.create!(content: "Le quartier ne sera plus jamais le même.", user: alice, gossip: g3)

Comment.create!(content: "Incroyable ! Il m'a toujours semblé gracieux.", user: cara,  gossip: g4)
Comment.create!(content: "Tu as une photo ?",                              user: emma,  gossip: g4)

Comment.create!(content: "Je le savais ! Ils goûtent trop pareils.", user: david, gossip: g5)
Comment.create!(content: "Scandale absolu, je change de boulangerie.", user: bob, gossip: g5)

Comment.create!(content: "Le chat a plus de classe que moi.",       user: cara,  gossip: g6)
Comment.create!(content: "On l'a vu commander un filet de saumon.", user: david, gossip: g6)

puts "==============================="
puts "Seed terminé avec succès !"
puts "#{City.count} villes créées"
puts "#{User.count} users créés"
puts "#{Gossip.count} gossips créés"
puts "#{Comment.count} commentaires créés"
puts "==============================="