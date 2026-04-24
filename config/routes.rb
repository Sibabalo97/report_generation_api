Rails.application.routes.draw do
  namespace :api do
    post "reports/generate", to: "reports#generate"
  end
end