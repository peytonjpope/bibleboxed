defmodule Bibleboxed.Repo do
  use Ecto.Repo,
    otp_app: :bibleboxed,
    adapter: Ecto.Adapters.Postgres
end
