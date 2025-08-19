defmodule Bibleboxed.Repo.Migrations.CreateLogLikes do
  use Ecto.Migration

  def change do
    create table(:log_likes) do
      add :log_id, references(:logs, on_delete: :nothing)
      add :user_id, references(:users, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:log_likes, [:log_id])
    create index(:log_likes, [:user_id])
  end
end
