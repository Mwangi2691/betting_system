defmodule BettingSystem.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  schema "users" do
    field :first_name, :string
    field :last_name, :string
    field :email, :string
    field :msisdn, :string
    field :password_hash, :string
    field :role, :string, default: "frontend"
    field :deleted_at, :utc_datetime

    field :password, :string, virtual: true

    has_many :bets, BettingSystem.Betting.Bet
    has_many :user_roles, BettingSystem.Accounts.UserRole

    timestamps(type: :utc_datetime)
  end

  def registration_changeset(user, attrs) do
    user
    |> cast(attrs, [:first_name, :last_name, :email, :msisdn, :password])
    |> validate_required([:first_name, :last_name, :email, :msisdn, :password])
    |> validate_length(:password, min: 8)
    |> validate_format(:email, ~r/^[^\s]+@[^\s]+$/)
    |> unique_constraint(:email)
    |> unique_constraint(:msisdn)
    |> hash_password()
  end

  def update_changeset(user, attrs) do
    user
    |> cast(attrs, [:first_name, :last_name, :msisdn])
    |> validate_required([:first_name, :last_name])
    |> unique_constraint(:msisdn)
  end

  def soft_delete_changeset(user) do
    change(user, deleted_at: DateTime.utc_now() |> DateTime.truncate(:second))
  end

  defp hash_password(changeset) do
    case get_change(changeset, :password) do
      nil ->
        changeset

      password ->
        changeset
        |> put_change(:password_hash, Bcrypt.hash_pwd_salt(password))
        |> delete_change(:password)
    end
  end
end
