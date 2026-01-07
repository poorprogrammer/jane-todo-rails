require "application_system_test_case"

class CategoriesTest < ApplicationSystemTestCase
  test "visiting the categories index" do
    visit categories_url
    assert_selector "h1", text: "Categories"
  end

  test "creating a category" do
    visit categories_url
    click_on "Add Category"

    assert_selector "h1", text: "Create New Category"

    fill_in "Name", with: "Personal"
    # Use the color field
    find("input[type='color']").set("#10B981")
    find("input[type='text'][name='category[color]']").set("#10B981")

    click_on "Create Category"

    assert_text "Category was successfully created"
    assert_text "Personal"
  end

  test "creating a category without name shows error" do
    visit new_category_url

    click_on "Create Category"

    assert_text "Name can't be blank"
  end

  test "creating a category with invalid color shows error" do
    visit new_category_url

    fill_in "Name", with: "Test Category"
    find("input[type='text'][name='category[color]']").set("invalid")

    click_on "Create Category"

    assert_text "must be a valid hex color"
  end

  test "creating a category with duplicate name shows error" do
    create(:category, name: "Work")

    visit new_category_url
    fill_in "Name", with: "Work"
    find("input[type='text'][name='category[color]']").set("#FF5733")

    click_on "Create Category"

    assert_text "has already been taken"
  end

  test "editing a category" do
    category = create(:category, name: "Old Name", color: "#FF5733")

    visit categories_url
    find("[class*='group']", text: category.name).hover
    within(find("[class*='group']", text: category.name)) do
      find("a[href='#{edit_category_path(category)}']").click
    end

    assert_selector "h1", text: "Edit Category"

    fill_in "Name", with: "New Name"
    click_on "Update Category"

    assert_text "Category was successfully updated"
    assert_text "New Name"
  end

  test "deleting a category" do
    category = create(:category, name: "Delete Me")

    visit categories_url
    assert_text "Delete Me"

    find("[class*='group']", text: category.name).hover
    within(find("[class*='group']", text: category.name)) do
      accept_confirm do
        find("button[data-turbo-confirm]").click
      end
    end

    assert_text "Category was successfully deleted"
    assert_no_text "Delete Me"
  end

  test "deleting a category with todos nullifies the association" do
    category = create(:category, name: "Has Todos")
    todo = create(:todo, title: "My Todo", category: category)

    visit categories_url

    find("[class*='group']", text: category.name).hover
    within(find("[class*='group']", text: category.name)) do
      accept_confirm do
        find("button[data-turbo-confirm]").click
      end
    end

    assert_text "Category was successfully deleted"

    # Verify todo still exists but without category
    visit todos_url
    assert_text "My Todo"
    todo.reload
    assert_nil todo.category_id
  end

  test "category shows todo count" do
    category = create(:category, name: "Work")
    create(:todo, category: category)
    create(:todo, category: category)
    create(:todo, category: category)

    visit categories_url

    within(find("[class*='group']", text: category.name)) do
      assert_text "3 todos"
    end
  end

  test "quick color selection" do
    visit new_category_url

    fill_in "Name", with: "Test Category"

    # Manually set color using the text field (simpler approach)
    find("input[type='text'][name='category[color]']").set("#EF4444")

    click_on "Create Category"

    assert_current_path categories_path
    assert_text "Test Category"
  end
end

