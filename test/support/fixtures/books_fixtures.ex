defmodule Bibleboxed.BooksFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Bibleboxed.Books` context.
  """

  @doc """
  Generate a category.
  """
  def category_fixture(attrs \\ %{}) do
    {:ok, category} =
      attrs
      |> Enum.into(%{
        name: "some name",
        testament: true
      })
      |> Bibleboxed.Books.create_category()

    category
  end

  @doc """
  Generate a author.
  """
  def author_fixture(attrs \\ %{}) do
    {:ok, author} =
      attrs
      |> Enum.into(%{
        bio: "some bio",
        era: "some era",
        name: "some name",
        photo_url: "some photo_url"
      })
      |> Bibleboxed.Books.create_author()

    author
  end

  @doc """
  Generate a book.
  """
  def book_fixture(attrs \\ %{}) do
    {:ok, book} =
      attrs
      |> Enum.into(%{
        description: "some description",
        length: 42,
        title: "some title",
        written_date: "some written_date"
      })
      |> Bibleboxed.Books.create_book()

    book
  end
end
