# lib/bibleboxed/accounts/user_notifier.ex

defmodule Bibleboxed.Accounts.UserNotifier do
  import Swoosh.Email

  alias Bibleboxed.Mailer
  alias Bibleboxed.Accounts.User

  # Delivers the email using the application mailer.
  defp deliver(recipient, subject, body) do
    no_reply_email_address =
      Application.fetch_env!(:bibleboxed, Bibleboxed.Mailer)
      |> Keyword.fetch!(:no_reply_email_address)

    email =
      new()
      |> to(recipient)
      |> from({"BibleBoxed", no_reply_email_address})
      |> subject(subject)
      |> text_body(body)

    with {:ok, _metadata} <- Mailer.deliver(email) do
      {:ok, email}
    else
      other ->
        IO.inspect(other, label: "Email delivery failed")
        other
    end
  end

  @doc """
  Deliver magic link to user's email for login/registration
  """
  def deliver_magic_link(%User{email: email}, url) do
    deliver(email, "Sign in to BibleBoxed", """
    ==============================
    Hello!

    Please use the link below to sign in to BibleBoxed:

    #{url}

    This link will expire in 24 hours for security.

    If you didn't request this email, please ignore it.

    Welcome to BibleBoxed!
    ==============================
    """)
  end

  @doc """
  Deliver welcome email after successful registration
  """
  def deliver_welcome_email(%User{email: email}) do
    deliver(email, "Welcome to BibleBoxed!", """
    ==============================
    Welcome to BibleBoxed!

    We're excited to have you join our community of scripture readers.

    Start by:
    • Exploring biblical books and their authors
    • Creating your reading lists
    • Logging your reading progress
    • Following other readers

    God Bless!
    ==============================
    """)
  end
end
