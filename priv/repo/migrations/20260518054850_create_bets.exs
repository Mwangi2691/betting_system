defmodule BettingSystem.Repo.Migrations.CreateBets do
  use Ecto.Migration

  def change do
    create table(:bets) do
      add :user_id, references(:users, on_delete: :restrict), null: false
      add :game_id, references(:games, on_delete: :restrict), null: false
      add :predicted_outcome, :string, null: false
      add :amount, :decimal, null: false, precision: 15, scale: 2
      add :odds_at_placement, :decimal, null: false, precision: 5, scale: 2
      add :potential_payout, :decimal, null: false, precision: 15, scale: 2
      add :actual_payout, :decimal, precision: 15, scale: 2
      add :status, :string, null: false, default: "pending"
      add :cancellation_reason, :string
      add :deleted_at, :utc_datetime

      timestamps(type: :utc_datetime)
    end

    create unique_index(:bets, [:user_id, :game_id, :predicted_outcome],
             name: :bets_no_duplicate_active_bets
           )

    create index(:bets, [:user_id, :status])
    create index(:bets, [:game_id])

    create table(:game_profits) do
      add :game_id, references(:games, on_delete: :restrict), null: false
      add :total_bets_placed, :decimal, null: false, precision: 15, scale: 2, default: 0
      add :total_payouts, :decimal, null: false, precision: 15, scale: 2, default: 0
      add :net_profit, :decimal, null: false, precision: 15, scale: 2, default: 0
      add :resolved_at, :utc_datetime

      timestamps(type: :utc_datetime)
    end

    create unique_index(:game_profits, [:game_id])

    create constraint(:bets, :positive_bet_amount, check: "amount > 0")
  end
end
