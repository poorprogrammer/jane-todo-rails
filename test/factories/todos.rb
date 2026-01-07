FactoryBot.define do
  factory :todo do
    sequence(:title) { |n| "Todo #{n}" }
    description { Faker::Lorem.sentence(word_count: 10) }
    completed { false }
    due_date { Date.current + rand(1..30).days }
    priority { Todo::PRIORITY_MEDIUM }
    category { nil }

    trait :completed do
      completed { true }
    end

    trait :overdue do
      due_date { Date.current - rand(1..7).days }
      completed { false }
    end

    trait :due_today do
      due_date { Date.current }
    end

    trait :high_priority do
      priority { Todo::PRIORITY_HIGH }
    end

    trait :medium_priority do
      priority { Todo::PRIORITY_MEDIUM }
    end

    trait :low_priority do
      priority { Todo::PRIORITY_LOW }
    end

    trait :with_category do
      association :category
    end
  end
end
