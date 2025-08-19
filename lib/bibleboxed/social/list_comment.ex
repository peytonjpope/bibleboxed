defmodule Bibleboxed.Social.ListComment do
  use Ecto.Schema
  import Ecto.Changeset

  schema "list_comments" do
    field :text, :string
    
    belongs_to :user, Bibleboxed.Accounts.User
    belongs_to :list, Bibleboxed.Social.List

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(list_comment, attrs) do
    list_comment
    |> cast(attrs, [:text])
    |> validate_required([:text])
  end
end
