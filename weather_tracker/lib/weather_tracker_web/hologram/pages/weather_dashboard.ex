defmodule WeatherTrackerWeb.Pages.WeatherDashboard do
  use Hologram.Page

  alias WeatherTrackerWeb.Component.{SensorCard, StationStatus}
  alias WeatherTracker.WeatherConditions

  route "/"
  layout WeatherTrackerWeb.Layouts.MainLayout, page_title: "Weather Station"

  def init(_params, component, _server) do
    reading = WeatherConditions.latest()
    online? = WeatherConditions.online?()

    component
    |> put_state(:reading, reading)
    |> put_state(:online?, online?)
  end

  def template do
    ~HOLO"""
    <div class="max-w-5xl mx-auto px-6 py-10 space-y-8">
      <header class="flex items-center justify-between">
        <h1 class="text-2xl font-semibold tracking-tight">Weather Station</h1>
        <StationStatus
          online?={@online?}
          last_seen={format_timestamp(@reading)}
        />
      </header>

      <section class="grid grid-cols-2 md:grid-cols-4 gap-4">
        <SensorCard label="Temperature" value={format_decimal(@reading, :temperature_c, 1)} unit="°C" />
        <SensorCard label="Pressure"    value={format_decimal(@reading, :pressure_pa, 0)}  unit="Pa" />
        <SensorCard label="Altitude"    value={format_decimal(@reading, :altitude_m, 1)}   unit="m" />
        <SensorCard label="Light"       value={format_decimal(@reading, :lux, 0)}           unit="lux" />
      </section>
    </div>
    """
  end

  defp format_decimal(nil, _field, _dp), do: "-"
  defp format_decimal(reading, field, dp) do
    reading
    |> Map.get(field)
    |> Decimal.to_float()
    |> :erlang.float_to_binary(decimals: dp)
  end

  defp format_timestamp(nil), do: "never"
  defp format_timestamp(%{timestamp: ts}) do
    Calendar.strftime(ts, "%b %d %H:%M:%S")
  end
end
