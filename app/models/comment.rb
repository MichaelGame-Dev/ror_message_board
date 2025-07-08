class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :post

  has_many :scores, as: :scorable, dependent: :destroy

  def total_score
    scores.sum(:value)
  end
end
