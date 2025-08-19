# lib/bibleboxed/accounts.ex

defmodule Bibleboxed.Accounts do
  @moduledoc """
  The Accounts context.
  """

  import Ecto.Query, warn: false
  alias Bibleboxed.Repo
  alias Bibleboxed.Accounts.{User, UserToken, UserNotifier}

  ## User Management

  @doc """
  Gets a user by email.
  """
  def get_user_by_email(email) when is_binary(email) do
    Repo.get_by(User, email: email)
  end

  @doc """
  Gets a single user.
  """
  def get_user!(id), do: Repo.get!(User, id)

  ## User Management (add these functions)

  @doc """
  Returns the list of users.
  """
  def list_users do
    Repo.all(User)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking user changes.
  """
  def change_user(%User{} = user, attrs \\ %{}) do
    User.changeset(user, attrs)
  end

  @doc """
  Deletes a user.
  """
  def delete_user(%User{} = user) do
    Repo.delete(user)
  end

  @doc """
  Creates a user.
  """
  def create_user(attrs \\ %{}) do
    %User{}
    |> User.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a user.
  """
  def update_user(%User{} = user, attrs) do
    user
    |> User.changeset(attrs)
    |> Repo.update()
  end

  ## Magic Link Authentication

  @doc """
  Creates a new user with email only (for registration via magic link).
  """
  def register_user(attrs) do
    %User{}
    |> User.registration_changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Sends magic link for login/registration.
  If user exists, sends login link. If new email, creates user and sends registration link.
  """
  def send_magic_link(email) do
    user = get_user_by_email(email)

    if user do
      # Existing user - send login link
      send_user_magic_link(user)
    else
      # New user - create and send registration link
      case register_user(%{email: email}) do
        {:ok, user} ->
          send_user_magic_link(user)
        {:error, changeset} ->
          {:error, changeset}
      end
    end
  end

  defp send_user_magic_link(user) do
    {encoded_token, user_token} = UserToken.build_email_token(user, "magic_link")
    Repo.insert!(user_token)

    # Build the magic link URL
    url = build_magic_link_url(encoded_token)
    UserNotifier.deliver_magic_link(user, url)
  end

  defp build_magic_link_url(token) do
    # For now, hardcode the URL. Later we'll use proper URL helpers
    "http://localhost:4000/auth/magic-link/#{token}"
  end

  @doc """
  Logs in user from magic link token.
  """
  def login_user_by_token(token) do
    with {:ok, query} <- UserToken.verify_email_token_query(token, "magic_link"),
         %User{} = user <- Repo.one(query) do
      # Delete the used token
      delete_user_tokens(user, "magic_link")
      {:ok, user}
    else
      _ -> :error
    end
  end

  @doc """
  Updates a user's username (for new users after magic link login).
  """
  def update_user_username(user, attrs) do
    user
    |> User.username_changeset(attrs)
    |> Repo.update()
  end

  ## Session Management

  @doc """
  Generates a session token for the user.
  """
  def generate_user_session_token(user) do
    {token, user_token} = UserToken.build_session_token(user)
    Repo.insert!(user_token)
    token
  end

  @doc """
  Gets the user with the given signed token.
  """
  def get_user_by_session_token(token) do
    {:ok, query} = UserToken.verify_session_token_query(token)
    Repo.one(query)
  end

  @doc """
  Deletes the signed token with the given context.
  """
  def delete_user_session_token(token) do
    Repo.delete_all(UserToken.by_token_and_context_query(token, "session"))
    :ok
  end

  @doc """
  Deletes user tokens for the given context.
  """
  def delete_user_tokens(user, context) do
    Repo.delete_all(UserToken.by_user_and_contexts_query(user, [context]))
  end
end
