class CreateSettings < ActiveRecord::Migration[8.1]
  def change
    create_table :settings do |t|
      t.string :name
      t.string :title
      t.text :bio
      t.string :email
      t.string :github_url
      t.string :linkedin_url

      t.timestamps
    end
  end
end
