defmodule Bibleboxed.Social.LogLike do
  use Ecto.Schema
  import Ecto.Changeset

  schema "log_likes" do

    belongs_to :log, Bibleboxed.Social.Log
    belongs_to :user, Bibleboxed.Accounts.User

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(log_like, attrs) do
    log_like
    |> cast(attrs, [])
    |> validate_required([])
  end
end
