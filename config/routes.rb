Rails.application.routes.draw do

  resource :session                    # ログイン・ログアウト
  resources :passwords, param: :token  # パスワードリセット

  # アカウント作成
  resources :registrations, only: %i[new create destroy], as: :registrations

  root "home#index"

  # ログイン済みユーザー
  get "dashboard", to: "dashboard#index"

  get "up" => "rails/health#show", as: :rails_health_check
end
