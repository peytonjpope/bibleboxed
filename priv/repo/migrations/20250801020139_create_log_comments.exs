defmodule Bibleboxed.Repo.Migrations.CreateLogComments do
  use Ecto.Migration

  def change do
    create table(:log_comments) do
      add :text, :text
      add :user_id, references(:users, on_delete: :nothing)
      add :log_id, references(:logs, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:log_comments, [:user_id])
    create index(:log_comments, [:log_id])
  end
end
