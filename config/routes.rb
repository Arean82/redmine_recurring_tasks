# Plugin's routes
# See: http://guides.rubyonrails.org/routing.html

resources :recurring_tasks, except: [:index] do
  collection do
    post :run_now
  end
end
