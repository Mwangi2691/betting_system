defmodule BettingSystem.Betting.Bet do
  use Ecto.Schema
  import Ecto.Changeset

  schema "bets" do
    belongs_to :user, BettingSystem.Accounts.User
    belongs_to :game, BettingSystem.Sports.Game

    field :predicted_outcome, :string
    field :amount, :decimal
    field :odds_at_placement, :decimal
    field :potential_payout, :decimal
    field :actual_payout, :decimal
    field :status, :string, default: "pending"
    field :cancellation_reason, :string
    field :deleted_at, :utc_datetime

    timestamps(type: :utc_datetime)
  end

  def placement_changeset(bet, attrs) do
    bet
    |> cast(attrs, [:user_id, :game_id, :predicted_outcome, :amount])
    |> validate_required([:user_id, :game_id, :predicted_outcome, :amount])
    |> validate_number(:amount, greater_than: 0)
    |> validate_inclusion(:predicted_outcome, ["home_win", "away_win", "draw"])
    |> unique_constraint([:user_id, :game_id, :predicted_outcome],
      name: :bets_no_duplicate_active_bets,
      message: "You already have an active bet on this outcome"
    )
  end

  def cancellation_changeset(bet, reason) do
    change(bet,
      status: "cancelled",
      cancellation_reason: reason,
      deleted_at: DateTime.utc_now() |> DateTime.truncate(:second)
    )
  end

  def resolution_changeset(bet, "won") do
    change(bet, status: "won", actual_payout: bet.potential_payout)
  end

  def resolution_changeset(bet, "lost") do
    change(bet, status: "lost", actual_payout: Decimal.new("0"))
  end
end
