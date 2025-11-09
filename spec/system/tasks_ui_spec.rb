require 'rails_helper'

RSpec.describe "Tasks UI", type: :system do
  let!(:user) { create(:user, name: "John Doe") }

  it "displays user's tasks on the index page" do
    create(:task, user: user, title: "First Task", status: "pending")
    create(:task, user: user, title: "Second Task", status: "done")

    visit user_tasks_path(user)

    expect(page).to have_content("John Doe’s Tasks")
    expect(page).to have_link("New Task")
    expect(page).to have_content("First Task - pending")
    expect(page).to have_content("Second Task - done")
  end

  it "creates a new task from the UI" do
    visit new_user_task_path(user)

    expect(page).to have_content("New Task for John Doe")

    fill_in "Title", with: "UI Created Task"
    fill_in "Description", with: "This task was created through the form"
    select "pending", from: "Status"

    click_button "Create Task"

    expect(page).to have_current_path(user_tasks_path(user))
    expect(page).to have_content("UI Created Task")
  end

  it "marks a task as done from the UI" do
    task = create(:task, user: user, title: "Finish Homework", status: "pending")

    visit user_tasks_path(user)
    expect(page).to have_button("Mark as Done", count: 1)

    click_button "Mark as Done"

    expect(page).to have_current_path(user_tasks_path(user))
    expect(page).to have_content("Finish Homework - done")
  end
end
