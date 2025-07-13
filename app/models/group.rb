class Group < ApplicationRecord
has_many :oshis, dependent: :destroy
has_many :support_logs
end
