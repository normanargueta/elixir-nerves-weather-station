defmodule WeatherTracker.WeatherConditions do
  alias WeatherTracker.{
    Repo,
    WeatherConditions.WeatherCondition
  }

  import Ecto.Query

  def create_entry(attrs) do
    result =
      %WeatherCondition{}
      |> WeatherCondition.create_changeset(attrs)
      |> Repo.insert()

    case result do
      {:ok, reading} ->
        Hologram.Realtime.broadcast_action(:weather_conditions, :new_reading, reading: reading)
      _ ->
        :ok
    end

    result
  end

  def latest do
    from(w in WeatherCondition,
      order_by: [desc: w.timestamp],
      limit: 1
    )
    |> Repo.one()
  end

  def online? do
    case latest() do
      nil -> false
      reading -> NaiveDateTime.diff(NaiveDateTime.utc_now(), reading.timestamp, :second) < 60
    end
  end
end
