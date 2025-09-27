class Idea < ApplicationRecord
  has_many :comments, dependent: :destroy
end
