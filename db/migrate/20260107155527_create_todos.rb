class CreateTodos < ActiveRecord::Migration[8.1]
  def change
    create_table :todos do |t|
      t.string :title
      t.text :description
      t.boolean :completed
      t.date :due_date
      t.integer :priority
      t.references :category, null: true, foreign_key: true

      t.timestamps
    end
  end
end
