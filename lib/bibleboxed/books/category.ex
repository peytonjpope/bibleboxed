defmodule Bibleboxed.Books.Category do
  use Ecto.Schema
  import Ecto.Changeset

  schema "categories" do
    field :name, :string
    field :testament, :boolean, default: false

    # Associations
    has_many :books, Bibleboxed.Books.Book

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(category, attrs) do
    category
    |> cast(attrs, [:name, :testament])
    |> validate_required([:name, :testament])
  end
end
