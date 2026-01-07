class Category < ApplicationRecord
  has_many :todos, dependent: :nullify

  validates :name, presence: true, uniqueness: true
  validates :color, presence: true,
    format: { with: /\A#([A-Fa-f0-9]{6}|[A-Fa-f0-9]{3})\z/, message: "must be a valid hex color" }

  # Default colors for categories
  COLORS = %w[#EF4444 #F59E0B #10B981 #3B82F6 #8B5CF6 #EC4899 #6B7280].freeze

  def self.available_colors
    COLORS
  end
end
