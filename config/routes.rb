Rails.application.routes.draw do
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Devise authentication
  devise_for :users, controllers: {
    registrations: "users/registrations",
    sessions:      "users/sessions",
    passwords:     "users/passwords"
  }

  # Root
  root "home#index"

  # Dashboard (authenticated)
  get  "dashboard",           to: "dashboard#index",   as: :dashboard
  get  "dashboard/analytics", to: "analytics#index",   as: :analytics
  get  "dashboard/preview",   to: "dashboard#preview", as: :dashboard_preview

  # Profile settings
  get   "settings",         to: "profile_settings#edit",   as: :edit_profile_settings
  patch "settings",         to: "profile_settings#update", as: :profile_settings
  get   "settings/qr_code", to: "profile_settings#qr_code", as: :profile_qr_code

  # Click-tracking redirect
  get "/go/:id", to: "links_redirect#redirect", as: :link_redirect

  # Links (RESTful)
  resources :links, except: [:index, :show] do
    member do
      patch :toggle
    end
    collection do
      patch :reorder
    end
  end

  # Admin
  namespace :admin do
    root to: "dashboard#index"
    resources :users, only: [:index, :show, :edit, :update, :destroy]
    get "analytics", to: "analytics#index"
  end

  # Public profile pages — keep last (catch-all)
  get "/:username",         to: "profiles#show",  as: :public_profile
  get "/:username/qr",      to: "profiles#qr",    as: :profile_qr
end
