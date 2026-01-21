# db/migrate/XXXXXXXXXXXXXX_rename_type_to_car_type_in_veicles.rb
class RenameTypeToCarTypeInVeicles < ActiveRecord::Migration[8.1]
  def change
    rename_column :veicles, :type, :car_type
  end
end
