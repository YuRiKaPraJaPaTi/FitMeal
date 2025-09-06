class FitnessLog < ApplicationRecord
  belongs_to :user

  validates :activity_type, presence: true
end
