require "sidekiq/web"

Rails.application.routes.draw do
  mount Sidekiq::Web => "/sidekiq"
  root "books#index"

  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    delete "books/clear_cache", to: "books#clear_cache"
    post "books/send_report", to: "books#send_report"
    resources :books
    get "search", to: "books#search"
  end
end
