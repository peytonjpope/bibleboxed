defmodule Bibleboxed.Repo.Migrations.CreateCategories do
  use Ecto.Migration

  def change do
    create table(:categories) do
      add :name, :string
      add :testament, :boolean, default: false, null: false

      timestamps(type: :utc_datetime)
    end
  end
end
