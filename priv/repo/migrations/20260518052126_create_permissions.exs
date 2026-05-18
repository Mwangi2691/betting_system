defmodule BettingSystem.Repo.Migrations.CreatePermissions do
  use Ecto.Migration

  def change do
    create table(:permissions) do
      add :name, :string, null: false
      add :slug, :string, null: false
      add :resource, :string, null: false
      add :action, :string, null: false
      add :status, :string, null: false, default: "active"

      timestamps(type: :utc_datetime)
    end

    create unique_index(:permissions, [:name, :resource, :action])


  end
end
