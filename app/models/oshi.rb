class Oshi < ApplicationRecord
  belongs_to :group, optional: true

  has_many :posts, dependent: :destroy

  validates :name, presence: true
end

