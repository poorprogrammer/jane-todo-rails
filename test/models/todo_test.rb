require "test_helper"

class TodoTest < ActiveSupport::TestCase
  # Validations
  test "should be valid with valid attributes" do
    todo = build(:todo)
    assert todo.valid?
  end

  test "should require title" do
    todo = build(:todo, title: nil)
    assert_not todo.valid?
    assert_includes todo.errors[:title], "can't be blank"
  end

  test "should limit title to 255 characters" do
    todo = build(:todo, title: "a" * 256)
    assert_not todo.valid?
    assert_includes todo.errors[:title], "is too long (maximum is 255 characters)"
  end

  test "should accept title with 255 characters" do
    todo = build(:todo, title: "a" * 255)
    assert todo.valid?
  end

  test "should validate priority inclusion" do
    todo = build(:todo, priority: 5)
    assert_not todo.valid?
    assert_includes todo.errors[:priority], "is not included in the list"
  end

  test "should accept valid priority values" do
    [Todo::PRIORITY_LOW, Todo::PRIORITY_MEDIUM, Todo::PRIORITY_HIGH].each do |priority|
      todo = build(:todo, priority: priority)
      assert todo.valid?, "Priority #{priority} should be valid"
    end
  end

  test "should allow nil priority" do
    todo = build(:todo, priority: nil)
    assert todo.valid?
  end

  # Associations
  test "should belong to category optionally" do
    todo = build(:todo, category: nil)
    assert todo.valid?
  end

  test "should belong to category" do
    category = create(:category)
    todo = create(:todo, category: category)
    assert_equal category, todo.category
  end

  # Scopes
  test "completed scope should return only completed todos" do
    completed = create(:todo, :completed)
    pending = create(:todo, completed: false)

    assert_includes Todo.completed, completed
    assert_not_includes Todo.completed, pending
  end

  test "pending scope should return only pending todos" do
    completed = create(:todo, :completed)
    pending = create(:todo, completed: false)

    assert_includes Todo.pending, pending
    assert_not_includes Todo.pending, completed
  end

  test "overdue scope should return pending todos past due date" do
    overdue = create(:todo, :overdue)
    future = create(:todo, due_date: Date.current + 1.day)
    completed_overdue = create(:todo, due_date: Date.current - 1.day, completed: true)

    assert_includes Todo.overdue, overdue
    assert_not_includes Todo.overdue, future
    assert_not_includes Todo.overdue, completed_overdue
  end

  test "due_today scope should return pending todos due today" do
    today = create(:todo, :due_today)
    tomorrow = create(:todo, due_date: Date.current + 1.day)
    completed_today = create(:todo, due_date: Date.current, completed: true)

    assert_includes Todo.due_today, today
    assert_not_includes Todo.due_today, tomorrow
    assert_not_includes Todo.due_today, completed_today
  end

  test "upcoming scope should return pending todos with future due dates" do
    future = create(:todo, due_date: Date.current + 1.day)
    today = create(:todo, :due_today)
    past = create(:todo, :overdue)

    assert_includes Todo.upcoming, future
    assert_not_includes Todo.upcoming, today
    assert_not_includes Todo.upcoming, past
  end

  test "by_priority scope should order by priority descending" do
    low = create(:todo, :low_priority)
    high = create(:todo, :high_priority)
    medium = create(:todo, :medium_priority)

    ordered = Todo.by_priority.to_a
    assert_equal high, ordered.first
    assert_equal low, ordered.last
  end

  test "by_due_date scope should order by due date ascending" do
    future = create(:todo, due_date: Date.current + 5.days)
    soon = create(:todo, due_date: Date.current + 1.day)
    today = create(:todo, due_date: Date.current)

    ordered = Todo.by_due_date.to_a
    assert_equal today, ordered.first
    assert_equal future, ordered.last
  end

  test "high_priority scope should return high priority todos" do
    high = create(:todo, :high_priority)
    low = create(:todo, :low_priority)

    assert_includes Todo.high_priority, high
    assert_not_includes Todo.high_priority, low
  end

  # Instance methods
  test "complete! should mark todo as completed" do
    todo = create(:todo, completed: false)
    todo.complete!
    assert todo.completed?
  end

  test "incomplete! should mark todo as not completed" do
    todo = create(:todo, completed: true)
    todo.incomplete!
    assert_not todo.completed?
  end

  test "toggle_complete! should toggle completion status" do
    todo = create(:todo, completed: false)

    todo.toggle_complete!
    assert todo.completed?

    todo.toggle_complete!
    assert_not todo.completed?
  end

  test "overdue? should return true for pending todos past due date" do
    todo = create(:todo, :overdue)
    assert todo.overdue?
  end

  test "overdue? should return false for completed todos" do
    todo = create(:todo, due_date: Date.current - 1.day, completed: true)
    assert_not todo.overdue?
  end

  test "overdue? should return false for todos with no due date" do
    todo = create(:todo, due_date: nil)
    assert_not todo.overdue?
  end

  test "due_today? should return true for todos due today" do
    todo = create(:todo, :due_today)
    assert todo.due_today?
  end

  test "due_today? should return false for todos not due today" do
    todo = create(:todo, due_date: Date.current + 1.day)
    assert_not todo.due_today?
  end

  test "priority_name should return priority label" do
    assert_equal "Low", build(:todo, :low_priority).priority_name
    assert_equal "Medium", build(:todo, :medium_priority).priority_name
    assert_equal "High", build(:todo, :high_priority).priority_name
    assert_equal "None", build(:todo, priority: nil).priority_name
  end

  test "priority_color should return appropriate color" do
    assert_equal "green", build(:todo, :low_priority).priority_color
    assert_equal "yellow", build(:todo, :medium_priority).priority_color
    assert_equal "red", build(:todo, :high_priority).priority_color
    assert_equal "gray", build(:todo, priority: nil).priority_color
  end
end
