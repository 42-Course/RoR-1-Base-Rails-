Rails.application.routes.draw do
  root "application#show"
  get "quick-search", to: "application#quick_search", as: :quick_search
  get ":page", to: "application#show", as: :page

  get "up" => "rails/health#show", as: :rails_health_check
end
