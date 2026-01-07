class Todo < ApplicationRecord
  belongs_to :category, optional: true

  # Priority levels
  PRIORITY_LOW = 1
  PRIORITY_MEDIUM = 2
  PRIORITY_HIGH = 3

  PRIORITIES = {
    PRIORITY_LOW => "Low",
    PRIORITY_MEDIUM => "Medium",
    PRIORITY_HIGH => "High"
  }.freeze

  validates :title, presence: true, length: { maximum: 255 }
  validates :priority, inclusion: { in: PRIORITIES.keys }, allow_nil: true

  # Scopes
  scope :completed, -> { where(completed: true) }
  scope :pending, -> { where(completed: false) }
  scope :overdue, -> { pending.where("due_date < ?", Date.current) }
  scope :due_today, -> { pending.where(due_date: Date.current) }
  scope :upcoming, -> { pending.where("due_date > ?", Date.current) }
  scope :by_priority, -> { order(priority: :desc) }
  scope :by_due_date, -> { order(due_date: :asc) }
  scope :high_priority, -> { where(priority: PRIORITY_HIGH) }
  scope :medium_priority, -> { where(priority: PRIORITY_MEDIUM) }
  scope :low_priority, -> { where(priority: PRIORITY_LOW) }

  # Instance methods
  def complete!
    update!(completed: true)
  end

  def incomplete!
    update!(completed: false)
  end

  def toggle_complete!
    update!(completed: !completed)
  end

  def overdue?
    due_date.present? && due_date < Date.current && !completed?
  end

  def due_today?
    due_date.present? && due_date == Date.current
  end

  def priority_name
    PRIORITIES[priority] || "None"
  end

  def priority_color
    case priority
    when PRIORITY_HIGH then "red"
    when PRIORITY_MEDIUM then "yellow"
    when PRIORITY_LOW then "green"
    else "gray"
    end
  end
end
