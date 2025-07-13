class User < ApplicationRecord  

  enum :role, { editor: 0, admin: 1 }

  has_many :oshis, dependent: :destroy  
  has_many :posts, dependent: :destroy
  has_secure_password
  has_many :support_logs, dependent: :destroy
  has_many :likes, dependent: :destroy
end

