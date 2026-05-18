defmodule BettingSystem.Accounts.Permission do
  use Ecto.Schema
  import Ecto.Changeset

  schema "permissions" do
    field :name,     :string
    field :slug,     :string
    field :action,   :string
    field :resource, :string
    field :status,   :string, default: "active"

    has_many :role_permissions, BettingSystem.Accounts.RolePermission

    timestamps(type: :utc_datetime)
  end

  def changeset(permission, attrs) do
    permission
    |> cast(attrs, [:name, :slug, :action, :resource, :status])
    |> validate_required([:name, :slug, :action, :resource])
    |> unique_constraint([:name, :action, :resource])
  end
end
