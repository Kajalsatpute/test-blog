class AddSettingsToArticles < ActiveRecord::Migration[7.1]
  def change
    add_column :articles, :settings, :json, default: {}
  end
end
