class AddDeltaToBooks < ActiveRecord::Migration[8.1]
  def change
    add_column :books, :delta, :boolean
  end
end
