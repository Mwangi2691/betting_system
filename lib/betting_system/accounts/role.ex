defmodule BettingSystem.Accounts.Role do
  use Ecto.Schema
  import Ecto.Changeset

  schema "roles" do
    field :name,        :string
    field :slug,        :string
    field :description, :string
    field :status,      :string, default: "active"

    has_many :role_permissions, BettingSystem.Accounts.RolePermission
    has_many :user_roles, BettingSystem.Accounts.UserRole

    timestamps(type: :utc_datetime)
  end

  def changeset(role, attrs) do
    role
    |> cast(attrs, [:name, :slug, :description, :status])
    |> validate_required([:name, :slug])
    |> unique_constraint(:name)
    |> unique_constraint(:slug)
  end
end
