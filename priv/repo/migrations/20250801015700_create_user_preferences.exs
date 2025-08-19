defmodule Bibleboxed.Repo.Migrations.CreateUserPreferences do
  use Ecto.Migration

  def change do
    create table(:user_preferences) do
      add :bible_site, :string
      add :bible_version, :string
      add :is_private, :boolean, default: false, null: false
      add :user_id, references(:users, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:user_preferences, [:user_id])
  end
end
