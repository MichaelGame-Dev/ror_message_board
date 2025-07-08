class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :comments
  has_many :posts
  has_many :post_scores, through: :posts, source: :score
  normalizes :email_address, with: ->(e) { e.strip.downcase }
  validates :first_name, :last_name, presence: true

  def full_name
    "#{first_name} #{last_name}"
  end

  def post_score_total
    posts.joins(:scores).sum('scores.value')
  end

  def comment_score_total
    comments.joins(:scores).sum('scores.value')
  end
end
