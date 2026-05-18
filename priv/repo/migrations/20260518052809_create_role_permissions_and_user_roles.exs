defmodule BettingSystem.Repo.Migrations.CreateRolePermissionsAndUserRoles do
  use Ecto.Migration

  def change do
    create table(:role_permissions) do
      add :role_id, references(:roles, on_delete: :delete_all), null: false
      add :permission_id, references(:permissions, on_delete: :delete_all), null: false

      timestamps(type: :utc_datetime)

    end
    create unique_index(:role_permissions, [:role_id, :permission_id])
    create table(:user_roles) do
      add :user_id, references(:users, on_delete: :delete_all), null: false
      add :role_id, references(:roles, on_delete: :delete_all), null: false

      timestamps(type: :utc_datetime)
    end
    create unique_index(:user_roles, [:user_id, :role_id])

  end
end
