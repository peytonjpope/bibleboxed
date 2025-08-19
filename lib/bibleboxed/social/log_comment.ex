defmodule Bibleboxed.Social.LogComment do
  use Ecto.Schema
  import Ecto.Changeset

  schema "log_comments" do
    field :text, :string
    
    belongs_to :user, Bibleboxed.Accounts.User
    belongs_to :log, Bibleboxed.Social.Log

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(log_comment, attrs) do
    log_comment
    |> cast(attrs, [:text])
    |> validate_required([:text])
  end
end
