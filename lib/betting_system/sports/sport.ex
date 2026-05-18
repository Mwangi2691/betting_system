defmodule BettingSystem.Sports.Sport do
  use Ecto.Schema
  import Ecto.Changeset

  schema "sports" do
    field :name,   :string
    field :slug,   :string
    field :status, :string, default: "active"

    has_many :games, BettingSystem.Sports.Game

    timestamps(type: :utc_datetime)
  end

  def changeset(sport, attrs) do
    sport
    |> cast(attrs, [:name, :slug, :status])
    |> validate_required([:name, :slug])
    |> unique_constraint(:name)
    |> unique_constraint(:slug)
  end
end
