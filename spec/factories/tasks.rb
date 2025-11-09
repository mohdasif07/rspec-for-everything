FactoryBot.define do
  factory :task do
    association :user
    sequence(:title) { |n| "Task #{n}" }
    description { "A task description" }
    status { "pending" }

    trait :done do
      status { "done" }
    end

    trait :in_progress do
      status { "in_progress" }
    end
  end
end
