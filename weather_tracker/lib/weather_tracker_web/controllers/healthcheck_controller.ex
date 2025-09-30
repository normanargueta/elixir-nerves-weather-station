defmodule WeatherTrackerWeb.HealthcheckController do
  use WeatherTrackerWeb, :controller

  def show(conn, _params) do
    json(conn, %{status: "ok", timestamp: DateTime.utc_now()})
  end
end