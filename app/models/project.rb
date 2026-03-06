class Project < ApplicationRecord
  has_one_attached :image

  validates :title, presence: true
  validates :category, inclusion: { in: ["Frontend", "Backend", "Database"], allow_blank: true }
end
