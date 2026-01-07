require "test_helper"

class CategoriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @category = create(:category)
  end

  # Index
  test "should get index" do
    get categories_url
    assert_response :success
  end

  test "should display all categories" do
    category2 = create(:category, name: "Second Category")

    get categories_url
    assert_response :success
    # View content will be verified in system tests
  end

  # New
  test "should get new" do
    get new_category_url
    assert_response :success
  end

  # Create
  test "should create category" do
    assert_difference("Category.count") do
      post categories_url, params: { category: {
        name: "New Category",
        color: "#FF5733"
      } }
    end

    assert_redirected_to categories_url
    assert_equal "Category was successfully created.", flash[:notice]
  end

  test "should not create category with invalid params" do
    assert_no_difference("Category.count") do
      post categories_url, params: { category: { name: "", color: "" } }
    end

    assert_response :unprocessable_entity
  end

  test "should not create category with duplicate name" do
    assert_no_difference("Category.count") do
      post categories_url, params: { category: { name: @category.name, color: "#FF5733" } }
    end

    assert_response :unprocessable_entity
  end

  test "should not create category with invalid color format" do
    assert_no_difference("Category.count") do
      post categories_url, params: { category: { name: "Valid Name", color: "invalid" } }
    end

    assert_response :unprocessable_entity
  end

  # Edit
  test "should get edit" do
    get edit_category_url(@category)
    assert_response :success
  end

  # Update
  test "should update category" do
    patch category_url(@category), params: { category: { name: "Updated Name" } }
    assert_redirected_to categories_url
    assert_equal "Category was successfully updated.", flash[:notice]

    @category.reload
    assert_equal "Updated Name", @category.name
  end

  test "should not update category with invalid params" do
    patch category_url(@category), params: { category: { name: "" } }
    assert_response :unprocessable_entity
  end

  # Destroy
  test "should destroy category" do
    assert_difference("Category.count", -1) do
      delete category_url(@category)
    end

    assert_redirected_to categories_url
    assert_equal "Category was successfully deleted.", flash[:notice]
  end

  test "should nullify todos when category is destroyed" do
    todo = create(:todo, category: @category)

    delete category_url(@category)

    todo.reload
    assert_nil todo.category_id
  end
end
