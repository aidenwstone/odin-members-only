class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.string :title
      t.text :body
      t.references :member, null: false, foreign_key: true

      t.timestamps
    end
    add_index :posts, :title, unique: true
  end
end
