defmodule BettingSystemWeb.PageController do
  use BettingSystemWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
