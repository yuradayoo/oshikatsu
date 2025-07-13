class Like < ApplicationRecord
  belongs_to :user
  belongs_to :support_log
end
