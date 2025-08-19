defmodule Bibleboxed.Repo.Migrations.CreateListBooks do
  use Ecto.Migration

  def change do
    create table(:list_books) do
      add :position, :integer
      add :list_id, references(:lists, on_delete: :nothing)
      add :book_id, references(:books, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:list_books, [:list_id])
    create index(:list_books, [:book_id])
  end
end
