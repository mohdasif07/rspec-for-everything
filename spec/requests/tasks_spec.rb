require 'rails_helper'

RSpec.describe TasksController, type: :request do
  let!(:user) { create(:user) }
  let!(:task) { create(:task, user: user) }

  describe "GET /users/:user_id/tasks" do
    it "shows all tasks" do
      get user_tasks_path(user)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(task.title)
    end
  end

  describe "GET /users/:user_id/tasks/new" do
    it "shows the new task form" do
      get new_user_task_path(user)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("New Task")
    end
  end

  describe "POST /users/:user_id/tasks" do
    it "creates a task with valid data" do
      task_params = attributes_for(:task)
      post user_tasks_path(user), params: { task: task_params }

      expect(response).to redirect_to(user_tasks_path(user))
      follow_redirect!
      expect(response.body).to include("Task created successfully!")
    end

    it "renders new again with invalid data" do
      post user_tasks_path(user), params: { task: { title: "" } }

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("error")
    end
  end

  describe "PATCH /users/:user_id/tasks/:id" do
    it "marks a task as done" do
      patch user_task_path(user, task)
      expect(response).to redirect_to(user_tasks_path(user))
      expect(task.reload.status).to eq("done")
    end
  end
end
