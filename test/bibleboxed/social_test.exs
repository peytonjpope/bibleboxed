defmodule Bibleboxed.SocialTest do
  use Bibleboxed.DataCase

  alias Bibleboxed.Social

  describe "lists" do
    alias Bibleboxed.Social.List

    import Bibleboxed.SocialFixtures

    @invalid_attrs %{name: nil, ordered: nil, is_reading_list: nil, is_private: nil}

    test "list_lists/0 returns all lists" do
      list = list_fixture()
      assert Social.list_lists() == [list]
    end

    test "get_list!/1 returns the list with given id" do
      list = list_fixture()
      assert Social.get_list!(list.id) == list
    end

    test "create_list/1 with valid data creates a list" do
      valid_attrs = %{name: "some name", ordered: true, is_reading_list: true, is_private: true}

      assert {:ok, %List{} = list} = Social.create_list(valid_attrs)
      assert list.name == "some name"
      assert list.ordered == true
      assert list.is_reading_list == true
      assert list.is_private == true
    end

    test "create_list/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Social.create_list(@invalid_attrs)
    end

    test "update_list/2 with valid data updates the list" do
      list = list_fixture()
      update_attrs = %{name: "some updated name", ordered: false, is_reading_list: false, is_private: false}

      assert {:ok, %List{} = list} = Social.update_list(list, update_attrs)
      assert list.name == "some updated name"
      assert list.ordered == false
      assert list.is_reading_list == false
      assert list.is_private == false
    end

    test "update_list/2 with invalid data returns error changeset" do
      list = list_fixture()
      assert {:error, %Ecto.Changeset{}} = Social.update_list(list, @invalid_attrs)
      assert list == Social.get_list!(list.id)
    end

    test "delete_list/1 deletes the list" do
      list = list_fixture()
      assert {:ok, %List{}} = Social.delete_list(list)
      assert_raise Ecto.NoResultsError, fn -> Social.get_list!(list.id) end
    end

    test "change_list/1 returns a list changeset" do
      list = list_fixture()
      assert %Ecto.Changeset{} = Social.change_list(list)
    end
  end

  describe "logs" do
    alias Bibleboxed.Social.Log

    import Bibleboxed.SocialFixtures

    @invalid_attrs %{text: nil, reread: nil, is_private: nil}

    test "list_logs/0 returns all logs" do
      log = log_fixture()
      assert Social.list_logs() == [log]
    end

    test "get_log!/1 returns the log with given id" do
      log = log_fixture()
      assert Social.get_log!(log.id) == log
    end

    test "create_log/1 with valid data creates a log" do
      valid_attrs = %{text: "some text", reread: true, is_private: true}

      assert {:ok, %Log{} = log} = Social.create_log(valid_attrs)
      assert log.text == "some text"
      assert log.reread == true
      assert log.is_private == true
    end

    test "create_log/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Social.create_log(@invalid_attrs)
    end

    test "update_log/2 with valid data updates the log" do
      log = log_fixture()
      update_attrs = %{text: "some updated text", reread: false, is_private: false}

      assert {:ok, %Log{} = log} = Social.update_log(log, update_attrs)
      assert log.text == "some updated text"
      assert log.reread == false
      assert log.is_private == false
    end

    test "update_log/2 with invalid data returns error changeset" do
      log = log_fixture()
      assert {:error, %Ecto.Changeset{}} = Social.update_log(log, @invalid_attrs)
      assert log == Social.get_log!(log.id)
    end

    test "delete_log/1 deletes the log" do
      log = log_fixture()
      assert {:ok, %Log{}} = Social.delete_log(log)
      assert_raise Ecto.NoResultsError, fn -> Social.get_log!(log.id) end
    end

    test "change_log/1 returns a log changeset" do
      log = log_fixture()
      assert %Ecto.Changeset{} = Social.change_log(log)
    end
  end
end
