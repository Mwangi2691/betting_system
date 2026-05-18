defmodule BettingSystem.Repo.Migrations.CreateSportsAndGames do
  use Ecto.Migration

  def change do
    create table(:sports) do
      add :name, :string, null: false
      add :slug, :string, null: false
      add :status, :string, null: false, default: "active"
      timestamps(type: :utc_datetime)
    end

    create unique_index(:sports, [:slug, :name])

    create table(:games) do
      add :sport_id, references(:sports, on_delete: :restrict), null: false
      add :home_team, :string, null: false
      add :away_team, :string, null: false
      add :shedule, :utc_datetime, null: false
      add :status, :string, null: false, default: "scheduled"
      add :home_win_odds, :decimal, null: false, precision: 5, scale: 2
      add :draw_odds, :decimal, null: false, precision: 5, scale: 2
      add :away_win_odds, :decimal, null: false, precision: 5
      add :result, :string
      timestamps(type: :utc_datetime)
    end

    create index(:games, [:sport_id, :shedule])
  end
end
