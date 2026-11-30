# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
User.find_or_create_by!(email_address: "admin@example.com") do |u|
  u.password = "changeme123"
end

[
  { name: "Chocolate Chip", description: "Clásica, crujiente por fuera y suave por dentro", price_cents: 250 },
  { name: "Red Velvet",     description: "Con chispas de chocolate blanco",                  price_cents: 300 },
  { name: "Nutella",        description: "Rellena de Nutella",                               price_cents: 350 }
].each do |attrs|
  Product.find_or_create_by!(name: attrs[:name]) do |p|
    p.assign_attributes(attrs.merge(active: true))
  end
end