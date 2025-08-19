defmodule Bibleboxed.Social.List do
  use Ecto.Schema
  import Ecto.Changeset

  schema "lists" do
    field :name, :string
    field :ordered, :boolean, default: false
    field :is_reading_list, :boolean, default: false
    field :is_private, :boolean, default: false
    
    belongs_to :user, Bibleboxed.Accounts.User

    # Associations
    has_many :list_books, Bibleboxed.Social.ListBook
    has_many :books, through: [:list_books, :book]
    has_many :list_likes, Bibleboxed.Social.ListLike
    has_many :list_comments, Bibleboxed.Social.ListComment

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(list, attrs) do
    list
    |> cast(attrs, [:name, :ordered, :is_reading_list, :is_private])
    |> validate_required([:name, :ordered, :is_reading_list, :is_private])
  end
end
