defmodule Bibleboxed.Books.Book do
  use Ecto.Schema
  import Ecto.Changeset

  schema "books" do
    field :length, :integer
    field :description, :string
    field :title, :string
    field :written_date, :string

    # Associations
    belongs_to :category, Bibleboxed.Books.Category
    has_many :book_authors, Bibleboxed.Books.BookAuthor
    has_many :authors, through: [:book_authors, :author]

    has_many :favorites, Bibleboxed.Accounts.Favorite
    has_many :list_books, Bibleboxed.Social.ListBook
    has_many :logs, Bibleboxed.Social.Log

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(book, attrs) do
    book
    |> cast(attrs, [:title, :description, :written_date, :length, :category_id])
    |> validate_required([:title, :description, :written_date, :category_id])
  end
end
