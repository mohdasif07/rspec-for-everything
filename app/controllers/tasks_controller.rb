class TasksController < ApplicationController
  before_action :set_user
  before_action :set_task, only: %i[update]

  def index
    @tasks = @user.tasks
  end

  def new
    @task = @user.tasks.new
  end

  def create
    @task = @user.tasks.new(task_params)
    if @task.save 
      redirect_to user_tasks_path(@user), notice: 'Task created successfully!'
    else
      render :new
    end
  end

  def update
    if @task.update(status: 'done')
      redirect_to user_tasks_path(@user), notice: 'Task marked as done!'
    else
      redirect_to user_tasks_path(@user), alert: 'Unable to update task.'
    end
  end

  private

  def set_user
    @user = User.find(params[:user_id])
  end

  def set_task
    @task = @user.tasks.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :description, :status)
  end
end
