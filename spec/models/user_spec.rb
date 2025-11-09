require 'rails_helper'

RSpec.describe User, type: :model do

  it "is valid with name and email" do
    user = build(:user)
    expect(user).to be_valid
  end

  it "is invalid without name" do
    user = build(:user, name: nil)
    expect(user).not_to be_valid
  end

  it "validates email and uniqueness" do
    create(:user, email: "unique@example.com")
    u = build(:user, email: "unique@example.com")
    expect(u).not_to be_valid
    expect(u.errors[:email]).to include("has already been taken")
  end
  it "has many tasks" do
    u = create(:user)
    create_list(:task, 2, user: u)
    expect(u.tasks.count).to eq(2)
  end
end
