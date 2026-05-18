defmodule BettingSystem.Sports.Game do
  use Ecto.Schema
  import Ecto.Changeset

  schema "games" do
    belongs_to :sport, BettingSystem.Sports.Sport

    field :home_team, :string
    field :away_team, :string
    field :scheduled_at, :utc_datetime
    field :status, :string, default: "scheduled"
    field :home_win_odds, :decimal
    field :away_win_odds, :decimal
    field :draw_odds, :decimal
    field :result, :string

    has_many :bets, BettingSystem.Betting.Bet

    timestamps(type: :utc_datetime)
  end

  def changeset(game, attrs) do
    game
    |> cast(attrs, [
      :sport_id,
      :home_team,
      :away_team,
      :scheduled_at,
      :status,
      :home_win_odds,
      :away_win_odds,
      :draw_odds
    ])
    |> validate_required([
      :sport_id,
      :home_team,
      :away_team,
      :scheduled_at,
      :home_win_odds,
      :away_win_odds
    ])
    |> validate_number(:home_win_odds, greater_than: 0)
    |> validate_number(:away_win_odds, greater_than: 0)
  end

  def result_changeset(game, result) do
    game
    |> change(result: result, status: "finished")
    |> validate_inclusion(:result, ["home_win", "away_win", "draw"])
  end

  def status_changeset(game, status) do
    game
    |> change(status: status)
    |> validate_inclusion(:status, ["scheduled", "open", "closed", "finished", "cancelled"])
  end
end
