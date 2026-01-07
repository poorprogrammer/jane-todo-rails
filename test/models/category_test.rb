require "test_helper"

class CategoryTest < ActiveSupport::TestCase
  # Validations
  test "should be valid with valid attributes" do
    category = build(:category)
    assert category.valid?
  end

  test "should require name" do
    category = build(:category, name: nil)
    assert_not category.valid?
    assert_includes category.errors[:name], "can't be blank"
  end

  test "should require unique name" do
    create(:category, name: "Work")
    category = build(:category, name: "Work")
    assert_not category.valid?
    assert_includes category.errors[:name], "has already been taken"
  end

  test "should require color" do
    category = build(:category, color: nil)
    assert_not category.valid?
    assert_includes category.errors[:color], "can't be blank"
  end

  test "should require valid hex color format" do
    category = build(:category, color: "invalid")
    assert_not category.valid?
    assert_includes category.errors[:color], "must be a valid hex color"
  end

  test "should accept valid 6-digit hex color" do
    category = build(:category, color: "#FF5733")
    assert category.valid?
  end

  test "should accept valid 3-digit hex color" do
    category = build(:category, color: "#F00")
    assert category.valid?
  end

  test "should accept lowercase hex color" do
    category = build(:category, color: "#ff5733")
    assert category.valid?
  end

  # Associations
  test "should have many todos" do
    category = create(:category)
    todo1 = create(:todo, category: category)
    todo2 = create(:todo, category: category)

    assert_equal 2, category.todos.count
    assert_includes category.todos, todo1
    assert_includes category.todos, todo2
  end

  test "should nullify todos when destroyed" do
    category = create(:category)
    todo = create(:todo, category: category)

    category.destroy

    todo.reload
    assert_nil todo.category_id
  end

  # Class methods
  test "should have available colors" do
    assert_equal 7, Category.available_colors.size
    assert Category.available_colors.all? { |c| c.match?(/\A#[A-Fa-f0-9]{6}\z/) }
  end
end
