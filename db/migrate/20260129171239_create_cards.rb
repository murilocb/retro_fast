class CreateCards < ActiveRecord::Migration[8.1]
  def change
    create_table :cards do |t|
      t.text :content
      t.integer :kind
      t.references :board, null: false, foreign_key: true
      t.integer :votes_count

      t.timestamps
    end
  end
end
