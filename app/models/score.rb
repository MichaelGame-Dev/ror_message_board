class Score < ApplicationRecord
  belongs_to :scorable, polymorphic: true
  belongs_to :user
  validates :value, inclusion: { in: [-1, 1] }

end
