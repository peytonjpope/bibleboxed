defmodule Bibleboxed.Social.ListLike do
  use Ecto.Schema
  import Ecto.Changeset

  schema "list_likes" do

    belongs_to :list, Bibleboxed.Social.List
    belongs_to :user, Bibleboxed.Accounts.User

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(list_like, attrs) do
    list_like
    |> cast(attrs, [])
    |> validate_required([])
  end
end
