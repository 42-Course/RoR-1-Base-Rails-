Rails.application.routes.draw do
  root "application#show"
  get ":page", to: "application#show", as: :page

  get "up" => "rails/health#show", as: :rails_health_check
end
