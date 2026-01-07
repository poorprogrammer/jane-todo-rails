require "test_helper"

class TodosControllerTest < ActionDispatch::IntegrationTest
  setup do
    @category = create(:category)
    @todo = create(:todo, category: @category)
  end

  # Index
  test "should get index" do
    get todos_url
    assert_response :success
  end

  test "should filter todos by category" do
    other_category = create(:category, name: "Other")
    other_todo = create(:todo, category: other_category)

    get todos_url(category_id: @category.id)
    assert_response :success
    # View content will be verified in system tests
  end

  test "should filter todos by status" do
    completed_todo = create(:todo, :completed)

    get todos_url(filter: "completed")
    assert_response :success
  end

  test "should filter overdue todos" do
    overdue_todo = create(:todo, :overdue)

    get todos_url(filter: "overdue")
    assert_response :success
  end

  test "should sort todos by priority" do
    high = create(:todo, :high_priority)
    low = create(:todo, :low_priority)

    get todos_url(sort: "priority")
    assert_response :success
  end

  test "should sort todos by due_date" do
    get todos_url(sort: "due_date")
    assert_response :success
  end

  # Show
  test "should show todo" do
    get todo_url(@todo)
    assert_response :success
  end

  # New
  test "should get new" do
    get new_todo_url
    assert_response :success
  end

  # Create
  test "should create todo" do
    assert_difference("Todo.count") do
      post todos_url, params: { todo: {
        title: "New Todo",
        description: "Description",
        priority: Todo::PRIORITY_HIGH,
        due_date: Date.current + 1.day,
        category_id: @category.id
      } }
    end

    assert_redirected_to todos_url
    assert_equal "Todo was successfully created.", flash[:notice]
  end

  test "should not create todo with invalid params" do
    assert_no_difference("Todo.count") do
      post todos_url, params: { todo: { title: "" } }
    end

    assert_response :unprocessable_entity
  end

  # Edit
  test "should get edit" do
    get edit_todo_url(@todo)
    assert_response :success
  end

  # Update
  test "should update todo" do
    patch todo_url(@todo), params: { todo: { title: "Updated Title" } }
    assert_redirected_to todos_url
    assert_equal "Todo was successfully updated.", flash[:notice]

    @todo.reload
    assert_equal "Updated Title", @todo.title
  end

  test "should not update todo with invalid params" do
    patch todo_url(@todo), params: { todo: { title: "" } }
    assert_response :unprocessable_entity
  end

  # Destroy
  test "should destroy todo" do
    assert_difference("Todo.count", -1) do
      delete todo_url(@todo)
    end

    assert_redirected_to todos_url
    assert_equal "Todo was successfully deleted.", flash[:notice]
  end

  # Toggle
  test "should toggle todo completion" do
    assert_not @todo.completed?

    patch toggle_todo_url(@todo)
    assert_redirected_to todos_url

    @todo.reload
    assert @todo.completed?
  end

  test "should toggle completed todo to incomplete" do
    @todo.update!(completed: true)

    patch toggle_todo_url(@todo)

    @todo.reload
    assert_not @todo.completed?
  end
end
