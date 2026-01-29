class Board < ApplicationRecord
  has_many :cards, dependent: :destroy
  validates :title, presence: true
  validates :slug, presence: true, uniqueness: true
  
  before_validation :generate_slug

  private

  def generate_slug
    self.slug = title.parameterize if slug.blank? && title.present?
  end
end
