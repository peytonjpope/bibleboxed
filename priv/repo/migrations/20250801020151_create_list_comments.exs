defmodule Bibleboxed.Repo.Migrations.CreateListComments do
  use Ecto.Migration

  def change do
    create table(:list_comments) do
      add :text, :text
      add :user_id, references(:users, on_delete: :nothing)
      add :list_id, references(:lists, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:list_comments, [:user_id])
    create index(:list_comments, [:list_id])
  end
end
