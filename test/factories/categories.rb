FactoryBot.define do
  factory :category do
    sequence(:name) { |n| "Category #{n}" }
    color { Category::COLORS.sample }

    trait :work do
      name { "Work" }
      color { "#3B82F6" }
    end

    trait :personal do
      name { "Personal" }
      color { "#10B981" }
    end

    trait :shopping do
      name { "Shopping" }
      color { "#F59E0B" }
    end
  end
end
