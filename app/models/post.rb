class Post < ApplicationRecord
  validates :title, :body, presence: true
  belongs_to :user
  has_many :scores, as: :scorable, dependent: :destroy
  has_many :comments
  scope :most_recent, -> { order(created_at: :desc).limit(20) }
  scope :top, -> {order()}
 def total_score
    scores.sum(:value)
  end
 def upvote_by(user)
    existing_score = scores.find_by(user: user)

    if existing_score
      if existing_score.value == 1
        # Already upvoted, remove the vote
        existing_score.destroy
      else
        # Was downvoted, change to upvote
        existing_score.update!(value: 1)
      end
    else
      # No existing vote, create upvote
      scores.create!(user: user, value: 1)
    end
  end

  def downvote_by(user)
    existing_score = scores.find_by(user: user)


    if existing_score
      if existing_score.value == -1
        # Already downvoted, remove the vote
        existing_score.destroy
      else
        # Was upvoted, change to downvote
        existing_score.update!(value: -1)
      end
    else
      # No existing vote, create downvote
      scores.create!(user: user, value: -1)
    end
  end

  def unvote_by(user)
    scores.find_by(user: user)&.destroy
  end

  def vote_value_by(user)
    scores.find_by(user: user)&.value || 0
  end
end
