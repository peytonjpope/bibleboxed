defmodule Bibleboxed.Social.ListBook do
  use Ecto.Schema
  import Ecto.Changeset

  schema "list_books" do
    field :position, :integer
    
    belongs_to :list, Bibleboxed.Social.List
    belongs_to :book, Bibleboxed.Books.Book

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(list_book, attrs) do
    list_book
    |> cast(attrs, [:position])
    |> validate_required([:position])
  end
end
