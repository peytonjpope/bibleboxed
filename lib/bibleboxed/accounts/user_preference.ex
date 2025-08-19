defmodule Bibleboxed.Accounts.UserPreference do
  use Ecto.Schema
  import Ecto.Changeset

  schema "user_preferences" do
    field :bible_site, :string
    field :bible_version, :string
    field :is_private, :boolean, default: false
    
    # Associations
    belongs_to :user, Bibleboxed.Accounts.User


    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(user_preference, attrs) do
    user_preference
    |> cast(attrs, [:bible_site, :bible_version, :is_private])
    |> validate_required([:bible_site, :bible_version, :is_private])
  end
end
