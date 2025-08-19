defmodule Bibleboxed.Books.Author do
  use Ecto.Schema
  import Ecto.Changeset

  schema "authors" do
    field :name, :string
    field :bio, :string
    field :era, :string
    field :photo_url, :string

    # Associations
    has_many :book_authors, Bibleboxed.Books.BookAuthor
    has_many :books, through: [:book_authors, :book]


    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(author, attrs) do
    author
    |> cast(attrs, [:name, :bio, :era, :photo_url])
    |> validate_required([:name, :bio, :era])
  end
end
