require "application_system_test_case"

class TodosTest < ApplicationSystemTestCase
  setup do
    @category = create(:category, name: "Work", color: "#3B82F6")
  end

  test "visiting the todos index" do
    visit todos_url
    assert_selector "h1", text: "My Todos"
  end

  test "creating a todo" do
    visit todos_url
    click_on "Add Todo"

    assert_selector "h1", text: "Create New Todo"

    fill_in "Title", with: "Buy groceries"
    fill_in "Description", with: "Milk, eggs, bread"
    select "High", from: "Priority"
    fill_in "Due date", with: Date.current + 1.day
    select @category.name, from: "Category"

    click_on "Create Todo"

    # Wait for redirect and verify todo was created
    assert_current_path todos_path
    assert_text "Buy groceries"
  end

  test "creating a todo without title shows error" do
    visit new_todo_url

    click_on "Create Todo"

    assert_text "Title can't be blank"
  end

  test "editing a todo" do
    todo = create(:todo, title: "Original Title", category: @category)

    visit edit_todo_url(todo)

    assert_selector "h1", text: "Edit Todo"

    fill_in "Title", with: "Updated Title"
    click_on "Update Todo"

    # Wait for redirect and verify todo was updated
    assert_current_path todos_path
    assert_text "Updated Title"
  end

  test "deleting a todo" do
    todo = create(:todo, title: "Delete me")

    visit todos_url
    assert_text "Delete me"

    # Use direct button click with accept_confirm
    accept_confirm do
      within "##{dom_id(todo)}" do
        find("button[data-turbo-confirm]", visible: :all).click
      end
    end

    assert_no_text "Delete me"
  end

  test "toggling todo completion" do
    todo = create(:todo, title: "Toggle me", completed: false)

    visit todos_url

    within "##{dom_id(todo)}" do
      # Click the toggle button
      find("form[action='#{toggle_todo_path(todo)}'] button").click
    end

    # Wait for the page to update
    sleep 0.5

    # Verify the todo shows as completed
    visit todos_url
    todo.reload
    assert todo.completed?
  end

  test "filtering todos by status" do
    completed_todo = create(:todo, title: "Completed Task", completed: true)
    pending_todo = create(:todo, title: "Pending Task", completed: false)

    visit todos_url
    assert_text "Completed Task"
    assert_text "Pending Task"

    click_on "Completed"
    assert_text "Completed Task"

    click_on "Pending"
    assert_text "Pending Task"
  end

  test "filtering todos by category" do
    work_todo = create(:todo, title: "Work Task", category: @category)
    personal_category = create(:category, name: "Personal", color: "#10B981")
    personal_todo = create(:todo, title: "Personal Task", category: personal_category)

    visit todos_url
    assert_text "Work Task"
    assert_text "Personal Task"

    within "aside" do
      click_on "Work"
    end

    assert_text "Work Task"
  end

  test "searching todos" do
    create(:todo, title: "Buy groceries")
    create(:todo, title: "Call mom")

    visit todos_url
    assert_text "Buy groceries"
    assert_text "Call mom"

    fill_in placeholder: "Search todos...", with: "groceries"

    # Give Stimulus time to filter
    sleep 0.3

    assert_text "Buy groceries"
    # Call mom should be hidden
    assert_selector "[data-title='Call mom'].hidden", visible: false
  end

  test "viewing todo details" do
    todo = create(:todo,
      title: "Important Task",
      description: "This is a detailed description",
      priority: Todo::PRIORITY_HIGH,
      due_date: Date.current + 3.days,
      category: @category
    )

    visit todo_url(todo)

    assert_text "Important Task"
    assert_text "This is a detailed description"
    assert_text "High Priority"
    assert_text @category.name
  end
end

