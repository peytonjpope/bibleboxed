defmodule Bibleboxed.Accounts.Following do
  use Ecto.Schema
  import Ecto.Changeset

  schema "followings" do

    belongs_to :follower, Bibleboxed.Accounts.User
    belongs_to :followed, Bibleboxed.Accounts.User

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(following, attrs) do
    following
    |> cast(attrs, [])
    |> validate_required([])
  end
end
