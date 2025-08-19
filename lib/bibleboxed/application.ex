defmodule Bibleboxed.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      BibleboxedWeb.Telemetry,
      Bibleboxed.Repo,
      {DNSCluster, query: Application.get_env(:bibleboxed, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Bibleboxed.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: Bibleboxed.Finch},
      # Start a worker by calling: Bibleboxed.Worker.start_link(arg)
      # {Bibleboxed.Worker, arg},
      # Start to serve requests, typically the last entry
      BibleboxedWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Bibleboxed.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    BibleboxedWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
