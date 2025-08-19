defmodule Bibleboxed.Repo.Migrations.CreateAuthors do
  use Ecto.Migration

  def change do
    create table(:authors) do
      add :name, :string
      add :bio, :text
      add :era, :string
      add :photo_url, :string

      timestamps(type: :utc_datetime)
    end
  end
end
