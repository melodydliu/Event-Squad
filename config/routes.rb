Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
  resource :registration, only: [ :new, :create ]
  resources :email_verifications, only: [ :show, :create ], param: :token
  resource :profile, only: [ :show, :edit, :update ]
  resource :account, only: [ :show, :update ] do
    patch :update_email
    patch :update_password
  end

  resources :users, only: [ :show ]
  resources :freelancers, only: [ :index ]

  resources :jobs do
    resource :status, only: [ :update ], controller: "jobs/statuses"
    resource :checkout, only: [ :new, :create ], controller: "jobs/checkouts" do
      get :success
    end
    resource :bookmark, only: [ :create, :destroy ], controller: "jobs/bookmarks"
    resources :reviews, only: [ :new, :create ], controller: "jobs/reviews"
    resources :job_applications, only: [ :create, :destroy ] do
      member do
        patch :accept
        patch :reject
      end
    end
  end

  resource :dashboard, only: [ :show ]
  resource :billing, only: [ :show ]

  mount Pay::Engine, at: "/pay", as: "pay_engine"

  get "up" => "rails/health#show", as: :rails_health_check

  root "sessions#new"
end
