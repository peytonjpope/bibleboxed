# lib/bibleboxed_web/controllers/user_session_controller.ex

defmodule BibleboxedWeb.UserSessionController do
  use BibleboxedWeb, :controller

  alias Bibleboxed.Accounts

  def new(conn, _params) do
    render(conn, :new, error_message: nil)
  end

  def create(conn, %{"email" => email}) when is_binary(email) do
    # Send magic link
    case Accounts.send_magic_link(email) do
      {:ok, _email} ->
        conn
        |> put_flash(:info, "Magic link sent! Check your email to sign in.")
        |> redirect(to: ~p"/")

      {:error, _changeset} ->
        render(conn, :new, error_message: "There was an error sending the magic link.")
    end
  end

  def create(conn, %{"token" => token}) do
    # Login via magic link token
    case Accounts.login_user_by_token(token) do
      {:ok, user} ->
        conn
        |> log_in_user(user)
        |> put_flash(:info, "Welcome back!")
        |> redirect_after_login(user)

      :error ->
        conn
        |> put_flash(:error, "Invalid or expired magic link.")
        |> redirect(to: ~p"/auth/login")
    end
  end

  def create(conn, _params) do
    render(conn, :new, error_message: "Please enter your email.")
  end

  def delete(conn, _params) do
    conn
    |> log_out_user()
    |> put_flash(:info, "Logged out successfully.")
    |> redirect(to: ~p"/")
  end

  defp log_in_user(conn, user) do
    token = Accounts.generate_user_session_token(user)

    conn
    |> renew_session()
    |> put_session(:user_token, token)
    |> put_session(:live_socket_id, "users_sessions:#{Base.url_encode64(token)}")
  end

  defp log_out_user(conn) do
    user_token = get_session(conn, :user_token)
    user_token && Accounts.delete_user_session_token(user_token)

    conn
    |> renew_session()
    |> delete_session(:user_token)
    |> delete_session(:live_socket_id)
  end

  defp redirect_after_login(conn, user) do
    if user.username do
      # User has username, redirect to home
      redirect(conn, to: ~p"/")
    else
      # New user needs to set username
      redirect(conn, to: ~p"/auth/username")
    end
  end

  defp renew_session(conn) do
    conn
    |> configure_session(renew: true)
    |> clear_session()
  end
end
