defmodule BettingSystem.Repo.Migrations.CreateUsers do
  use Ecto.Migration

  def change do
    create table(:users) do
      add :first_name, :string, null: false
      add :middle_name, :string, null: false
      add :last, :string, null: false
      add :email, :string, null: false
      add :password, :string, null: false
      add :msisdn, :string, null: false
      add :role, :string, null: false, default: "frontend"
      add :deleted_at, :utc_datetime
    end

    create unique_index(:users, [:email])
    create unique_index(:users, [:msisdn])
  end
end
