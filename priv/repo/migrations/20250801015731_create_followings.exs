defmodule Bibleboxed.Repo.Migrations.CreateFollowings do
  use Ecto.Migration

  def change do
    create table(:followings) do
      add :follower_id, references(:users, on_delete: :nothing)
      add :followed_id, references(:users, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:followings, [:follower_id])
    create index(:followings, [:followed_id])
  end
end
