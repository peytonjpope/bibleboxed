defmodule Bibleboxed.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  schema "users" do
    field :username, :string
    field :email, :string
    field :favorite_verse, :string
    field :is_admin, :boolean, default: false

    # Associations
    has_one :user_preference, Bibleboxed.Accounts.UserPreference
    has_many :favorites, Bibleboxed.Accounts.Favorite
    has_many :favorite_books, through: [:favorites, :book]

    # Following relationships
    has_many :followed_users, Bibleboxed.Accounts.Following, foreign_key: :follower_id
    has_many :followers, Bibleboxed.Accounts.Following, foreign_key: :followed_id

    # Social content
    has_many :lists, Bibleboxed.Social.List
    has_many :logs, Bibleboxed.Social.Log
    has_many :log_likes, Bibleboxed.Social.LogLike
    has_many :list_likes, Bibleboxed.Social.ListLike
    has_many :log_comments, Bibleboxed.Social.LogComment
    has_many :list_comments, Bibleboxed.Social.ListComment

    has_many :tokens, Bibleboxed.Accounts.UserToken

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(user, attrs) do
    user
    |> cast(attrs, [:username, :email, :favorite_verse, :is_admin])
    |> validate_required([:username, :email])
    |> unique_constraint(:email)
    |> unique_constraint(:username)
  end

  @doc """
  A user changeset for registration via magic link.
  Only requires email, username comes later.
  """
  def registration_changeset(user, attrs, opts \\ []) do
    user
    |> cast(attrs, [:email])
    |> validate_email(opts)
  end

  @doc """
  A user changeset for setting username after magic link login.
  """
  def username_changeset(user, attrs) do
    user
    |> cast(attrs, [:username])
    |> validate_required([:username])
    |> validate_length(:username, min: 3, max: 30)
    |> validate_format(:username, ~r/^[a-zA-Z0-9_]+$/, message: "can only contain letters, numbers, and underscores")
    |> unique_constraint(:username)
  end

  defp validate_email(changeset, opts) do
    changeset
    |> validate_required([:email])
    |> validate_format(:email, ~r/^[^\s]+@[^\s]+$/, message: "must have the @ sign and no spaces")
    |> validate_length(:email, max: 160)
    |> maybe_validate_unique_email(opts)
  end

  defp maybe_validate_unique_email(changeset, opts) do
    if Keyword.get(opts, :validate_email, true) do
      changeset
      |> unsafe_validate_unique(:email, Bibleboxed.Repo)
      |> unique_constraint(:email)
    else
      changeset
    end
  end
end
