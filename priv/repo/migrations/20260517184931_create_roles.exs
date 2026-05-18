defmodule BettingSystem.Repo.Migrations.CreateRoles do
  use Ecto.Migration

  def change do
    create table(:roles) do
      add :name, :string, null: false
      add :slug, :string, null: false
      add :description, :text
      add :status, :string, null: false, default: "active"
      
      timestamps(type: :utc_datetime)
    end

    create unique_index(:roles, [:slug])
    create unique_index(:roles, [:name])
  end
end
