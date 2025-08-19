defmodule Bibleboxed.Repo.Migrations.CreateLogs do
  use Ecto.Migration

  def change do
    create table(:logs) do
      add :text, :text
      add :reread, :boolean, default: false, null: false
      add :is_private, :boolean, default: false, null: false
      add :user_id, references(:users, on_delete: :nothing)
      add :book_id, references(:books, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:logs, [:user_id])
    create index(:logs, [:book_id])
  end
end
