Rails.application.routes.draw do
  # 最初に表示されるページをログイン画面に設定
  root "sessions#new"

  # ログイン機能
  get    '/login',  to: 'sessions#new'
  post   '/login',  to: 'sessions#create'
  delete '/logout', to: 'sessions#destroy'

  # Welcomeページ（ログイン後のトップページとして使用）
  get "welcome", to: "welcome#index"
get '/logout', to: 'sessions#destroy'

resources :support_logs, only: [:create, :edit, :update]
get 'mypage', to: 'support_logs#mypage'

  # 他のルーティング
  resources :sessions, only: [:new, :create, :destroy]
  resources :users
  resources :groups do
	get 'oshis',on: :member
	end
  resources :oshis
  
  # ヘルスチェック用
  get "up" => "rails/health#show", as: :rails_health_check
end
