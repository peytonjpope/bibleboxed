defmodule BibleboxedWeb.Router do
  use BibleboxedWeb, :router
  import BibleboxedWeb.UserAuth


  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {BibleboxedWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
    plug :fetch_current_user
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  pipeline :authenticated do
    plug :require_authenticated_user
  end

  scope "/", BibleboxedWeb do
    pipe_through [:browser, :authenticated]  # Changed from :require_authenticated_user

    # Home page
    get "/", PageController, :home

    live_session :authenticated, on_mount: [{BibleboxedWeb.UserAuth, :ensure_authenticated}] do
    # User management
      live "/users", UserLive.Index, :index
      live "/users/new", UserLive.Index, :new
      live "/users/:id/edit", UserLive.Index, :edit
      live "/users/:id", UserLive.Show, :show
      live "/users/:id/show/edit", UserLive.Show, :edit

      # Books
      live "/books", BookLive.Index, :index
      live "/books/new", BookLive.Index, :new
      live "/books/:id/edit", BookLive.Index, :edit
      live "/books/:id", BookLive.Show, :show
      live "/books/:id/show/edit", BookLive.Show, :edit

      # Categories
      live "/categories", CategoryLive.Index, :index
      live "/categories/new", CategoryLive.Index, :new
      live "/categories/:id/edit", CategoryLive.Index, :edit
      live "/categories/:id", CategoryLive.Show, :show
      live "/categories/:id/show/edit", CategoryLive.Show, :edit

      # Authors
      live "/authors", AuthorLive.Index, :index
      live "/authors/new", AuthorLive.Index, :new
      live "/authors/:id/edit", AuthorLive.Index, :edit
      live "/authors/:id", AuthorLive.Show, :show
      live "/authors/:id/show/edit", AuthorLive.Show, :edit

      # Lists
      live "/lists", ListLive.Index, :index
      live "/lists/new", ListLive.Index, :new
      live "/lists/:id/edit", ListLive.Index, :edit
      live "/lists/:id", ListLive.Show, :show
      live "/lists/:id/show/edit", ListLive.Show, :edit

      # Logs (reviews/reading completion)
      live "/logs", LogLive.Index, :index
      live "/logs/new", LogLive.Index, :new
      live "/logs/:id/edit", LogLive.Index, :edit
      live "/logs/:id", LogLive.Show, :show
      live "/logs/:id/show/edit", LogLive.Show, :edit
    end

    # Custom routes for your app features

  end

  scope "/auth", BibleboxedWeb do
    pipe_through [:browser, :redirect_if_user_is_authenticated]

    get "/login", UserSessionController, :new
    post "/login", UserSessionController, :create
  end

  scope "/auth", BibleboxedWeb do
    pipe_through :browser

    get "/magic-link/:token", UserSessionController, :create
    delete "/logout", UserSessionController, :delete
  end

  # Other scopes may use custom stacks.
  # scope "/api", BibleboxedWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:bibleboxed, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: BibleboxedWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview, base_path: "/dev/mailbox"
    end
  end
end
