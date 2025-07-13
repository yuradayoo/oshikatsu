# app/models/support_log.rb
class SupportLog < ApplicationRecord
  belongs_to :user
  belongs_to :group

  has_many :likes, dependent: :destroy  # ← これを追加
  has_many :comments, dependent: :destroy  # ← コメントも使っているならこちらも
  validates :date, presence: true
end
