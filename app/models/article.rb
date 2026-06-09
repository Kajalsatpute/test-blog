class Article < ApplicationRecord
  has_many :comments, dependent: :destroy

  validates :title, presence: {message: "is required" }
  validates :body, presence: true, length: { minimum: 10 }

  # after_initialize do |article|
  #   puts "You have initialized an object"
  # end

  # after_find do |article|
  #   puts "You have found an object!"
  # end
end
