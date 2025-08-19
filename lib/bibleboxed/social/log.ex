defmodule Bibleboxed.Social.Log do
  use Ecto.Schema
  import Ecto.Changeset

  schema "logs" do
    field :text, :string
    field :reread, :boolean, default: false
    field :is_private, :boolean, default: false
    
    belongs_to :user, Bibleboxed.Accounts.User
    belongs_to :book, Bibleboxed.Books.Book

    # Associations
    has_many :log_likes, Bibleboxed.Social.LogLike
    has_many :log_comments, Bibleboxed.Social.LogComment

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(log, attrs) do
    log
    |> cast(attrs, [:text, :reread, :is_private])
    |> validate_required([:text, :reread, :is_private])
  end
end
