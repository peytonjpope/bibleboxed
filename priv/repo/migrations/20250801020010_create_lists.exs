defmodule Bibleboxed.Repo.Migrations.CreateLists do
  use Ecto.Migration

  def change do
    create table(:lists) do
      add :name, :string
      add :ordered, :boolean, default: false, null: false
      add :is_reading_list, :boolean, default: false, null: false
      add :is_private, :boolean, default: false, null: false
      add :user_id, references(:users, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:lists, [:user_id])
  end
end
