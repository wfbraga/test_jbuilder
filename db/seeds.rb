# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Add seeds for clients
Client.create!([
  { name: 'Alice', cdp: 'CDP001', phone: '11999990001' },
  { name: 'Bob', cdp: 'CDP002', phone: '11999990002' },
  { name: 'Carol', cdp: 'CDP003', phone: '11999990003' }
])

# Add seeds for veicles
Veicle.create!([
  { name: 'Fusca', car_type: 'Carro', color: 'Azul', plate: 'ABC1234', year: 1980 },
  { name: 'Civic', car_type: 'Carro', color: 'Preto', plate: 'DEF5678', year: 2015 },
  { name: 'Titan', car_type: 'Moto', color: 'Vermelho', plate: 'GHI9012', year: 2020 }
])
