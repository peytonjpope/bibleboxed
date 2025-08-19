defmodule Bibleboxed.SocialFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Bibleboxed.Social` context.
  """

  @doc """
  Generate a list.
  """
  def list_fixture(attrs \\ %{}) do
    {:ok, list} =
      attrs
      |> Enum.into(%{
        is_private: true,
        is_reading_list: true,
        name: "some name",
        ordered: true
      })
      |> Bibleboxed.Social.create_list()

    list
  end

  @doc """
  Generate a log.
  """
  def log_fixture(attrs \\ %{}) do
    {:ok, log} =
      attrs
      |> Enum.into(%{
        is_private: true,
        reread: true,
        text: "some text"
      })
      |> Bibleboxed.Social.create_log()

    log
  end
end
