class CreateVeicles < ActiveRecord::Migration[8.1]
  def change
    create_table :veicles do |t|
      t.string :name, limit: 50
      t.string :type, limit: 30
      t.string :color, limit: 20
      t.string :plate, limit: 10
      t.integer :year, limit: 4

      t.timestamps
    end
  end
end
