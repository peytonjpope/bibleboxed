defmodule Bibleboxed.Repo.Migrations.CreateListLikes do
  use Ecto.Migration

  def change do
    create table(:list_likes) do
      add :list_id, references(:lists, on_delete: :nothing)
      add :user_id, references(:users, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:list_likes, [:list_id])
    create index(:list_likes, [:user_id])
  end
end
