defmodule Bibleboxed.Books.BookAuthor do
  use Ecto.Schema
  import Ecto.Changeset

  schema "book_authors" do
    field :authorship_note, :string
    
    # Associations
    belongs_to :book, Bibleboxed.Books.Book
    belongs_to :author, Bibleboxed.Books.Author

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(book_author, attrs) do
    book_author
    |> cast(attrs, [:book_id, :author_id, :authorship_note])
    |> validate_required([:book_id])
  end
end
