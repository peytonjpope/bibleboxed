defmodule Bibleboxed.BooksTest do
  use Bibleboxed.DataCase

  alias Bibleboxed.Books

  describe "categories" do
    alias Bibleboxed.Books.Category

    import Bibleboxed.BooksFixtures

    @invalid_attrs %{name: nil, testament: nil}

    test "list_categories/0 returns all categories" do
      category = category_fixture()
      assert Books.list_categories() == [category]
    end

    test "get_category!/1 returns the category with given id" do
      category = category_fixture()
      assert Books.get_category!(category.id) == category
    end

    test "create_category/1 with valid data creates a category" do
      valid_attrs = %{name: "some name", testament: true}

      assert {:ok, %Category{} = category} = Books.create_category(valid_attrs)
      assert category.name == "some name"
      assert category.testament == true
    end

    test "create_category/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Books.create_category(@invalid_attrs)
    end

    test "update_category/2 with valid data updates the category" do
      category = category_fixture()
      update_attrs = %{name: "some updated name", testament: false}

      assert {:ok, %Category{} = category} = Books.update_category(category, update_attrs)
      assert category.name == "some updated name"
      assert category.testament == false
    end

    test "update_category/2 with invalid data returns error changeset" do
      category = category_fixture()
      assert {:error, %Ecto.Changeset{}} = Books.update_category(category, @invalid_attrs)
      assert category == Books.get_category!(category.id)
    end

    test "delete_category/1 deletes the category" do
      category = category_fixture()
      assert {:ok, %Category{}} = Books.delete_category(category)
      assert_raise Ecto.NoResultsError, fn -> Books.get_category!(category.id) end
    end

    test "change_category/1 returns a category changeset" do
      category = category_fixture()
      assert %Ecto.Changeset{} = Books.change_category(category)
    end
  end

  describe "authors" do
    alias Bibleboxed.Books.Author

    import Bibleboxed.BooksFixtures

    @invalid_attrs %{name: nil, bio: nil, era: nil, photo_url: nil}

    test "list_authors/0 returns all authors" do
      author = author_fixture()
      assert Books.list_authors() == [author]
    end

    test "get_author!/1 returns the author with given id" do
      author = author_fixture()
      assert Books.get_author!(author.id) == author
    end

    test "create_author/1 with valid data creates a author" do
      valid_attrs = %{name: "some name", bio: "some bio", era: "some era", photo_url: "some photo_url"}

      assert {:ok, %Author{} = author} = Books.create_author(valid_attrs)
      assert author.name == "some name"
      assert author.bio == "some bio"
      assert author.era == "some era"
      assert author.photo_url == "some photo_url"
    end

    test "create_author/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Books.create_author(@invalid_attrs)
    end

    test "update_author/2 with valid data updates the author" do
      author = author_fixture()
      update_attrs = %{name: "some updated name", bio: "some updated bio", era: "some updated era", photo_url: "some updated photo_url"}

      assert {:ok, %Author{} = author} = Books.update_author(author, update_attrs)
      assert author.name == "some updated name"
      assert author.bio == "some updated bio"
      assert author.era == "some updated era"
      assert author.photo_url == "some updated photo_url"
    end

    test "update_author/2 with invalid data returns error changeset" do
      author = author_fixture()
      assert {:error, %Ecto.Changeset{}} = Books.update_author(author, @invalid_attrs)
      assert author == Books.get_author!(author.id)
    end

    test "delete_author/1 deletes the author" do
      author = author_fixture()
      assert {:ok, %Author{}} = Books.delete_author(author)
      assert_raise Ecto.NoResultsError, fn -> Books.get_author!(author.id) end
    end

    test "change_author/1 returns a author changeset" do
      author = author_fixture()
      assert %Ecto.Changeset{} = Books.change_author(author)
    end
  end

  describe "books" do
    alias Bibleboxed.Books.Book

    import Bibleboxed.BooksFixtures

    @invalid_attrs %{length: nil, description: nil, title: nil, written_date: nil}

    test "list_books/0 returns all books" do
      book = book_fixture()
      assert Books.list_books() == [book]
    end

    test "get_book!/1 returns the book with given id" do
      book = book_fixture()
      assert Books.get_book!(book.id) == book
    end

    test "create_book/1 with valid data creates a book" do
      valid_attrs = %{length: 42, description: "some description", title: "some title", written_date: "some written_date"}

      assert {:ok, %Book{} = book} = Books.create_book(valid_attrs)
      assert book.length == 42
      assert book.description == "some description"
      assert book.title == "some title"
      assert book.written_date == "some written_date"
    end

    test "create_book/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Books.create_book(@invalid_attrs)
    end

    test "update_book/2 with valid data updates the book" do
      book = book_fixture()
      update_attrs = %{length: 43, description: "some updated description", title: "some updated title", written_date: "some updated written_date"}

      assert {:ok, %Book{} = book} = Books.update_book(book, update_attrs)
      assert book.length == 43
      assert book.description == "some updated description"
      assert book.title == "some updated title"
      assert book.written_date == "some updated written_date"
    end

    test "update_book/2 with invalid data returns error changeset" do
      book = book_fixture()
      assert {:error, %Ecto.Changeset{}} = Books.update_book(book, @invalid_attrs)
      assert book == Books.get_book!(book.id)
    end

    test "delete_book/1 deletes the book" do
      book = book_fixture()
      assert {:ok, %Book{}} = Books.delete_book(book)
      assert_raise Ecto.NoResultsError, fn -> Books.get_book!(book.id) end
    end

    test "change_book/1 returns a book changeset" do
      book = book_fixture()
      assert %Ecto.Changeset{} = Books.change_book(book)
    end
  end
end
