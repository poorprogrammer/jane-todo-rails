class TodosController < ApplicationController
  before_action :set_todo, only: %i[show edit update destroy toggle]
  before_action :set_categories, only: %i[new edit create update]

  def index
    @todos = filter_todos(Todo.includes(:category))
    @categories = Category.all

    respond_to do |format|
      format.html
      format.turbo_stream
    end
  end

  def show
  end

  def new
    @todo = Todo.new
  end

  def edit
  end

  def create
    @todo = Todo.new(todo_params)

    if @todo.save
      redirect_to todos_path, notice: "Todo was successfully created.", status: :see_other
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @todo.update(todo_params)
      redirect_to todos_path, notice: "Todo was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @todo.destroy
    redirect_to todos_path, notice: "Todo was successfully deleted.", status: :see_other
  end

  def toggle
    @todo.toggle_complete!

    respond_to do |format|
      format.html { redirect_to todos_path }
      format.turbo_stream
    end
  end

  private

  def set_todo
    @todo = Todo.find(params[:id])
  end

  def set_categories
    @categories = Category.all
  end

  def todo_params
    params.require(:todo).permit(:title, :description, :completed, :due_date, :priority, :category_id)
  end

  def filter_todos(todos)
    todos = todos.where(category_id: params[:category_id]) if params[:category_id].present?
    todos = todos.where(completed: params[:completed] == "true") if params[:completed].present?
    todos = todos.where(priority: params[:priority]) if params[:priority].present?

    case params[:filter]
    when "overdue"
      todos = todos.overdue
    when "due_today"
      todos = todos.due_today
    when "upcoming"
      todos = todos.upcoming
    when "completed"
      todos = todos.completed
    when "pending"
      todos = todos.pending
    end

    case params[:sort]
    when "priority"
      todos = todos.by_priority
    when "due_date"
      todos = todos.by_due_date
    else
      todos = todos.order(created_at: :desc)
    end

    todos
  end
end
