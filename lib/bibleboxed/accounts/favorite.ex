defmodule Bibleboxed.Accounts.Favorite do
  use Ecto.Schema
  import Ecto.Changeset

  schema "favorites" do

    belongs_to :user, Bibleboxed.Accounts.User
    belongs_to :book, Bibleboxed.Books.Book

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(favorite, attrs) do
    favorite
    |> cast(attrs, [])
    |> validate_required([])
  end
end
