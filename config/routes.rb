require "sidekiq/web"

Rails.application.routes.draw do
  # Sidekiq Web UI (for monitoring)
  mount Sidekiq::Web => "/sidekiq"

  post "complexity-score", to: "complexity_score#create"
  get "complexity-score/:job_id", to: "complexity_score#show"
end
