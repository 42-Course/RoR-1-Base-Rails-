Rails.application.routes.draw do
  root "application#show"
  get "log-book", to: "application#log_book", as: :log_book
  post "log-book", to: "application#write_log", as: :write_log
  get ":page", to: "application#show", as: :page

  get "up" => "rails/health#show", as: :rails_health_check
end
