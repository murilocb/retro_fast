class Card < ApplicationRecord
  belongs_to :board
  enum :kind, { happy: 0, sad: 1, action: 2 }, default: :happy
  validates :content, presence: true

  broadcasts_to :board
end
