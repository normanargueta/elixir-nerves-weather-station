defmodule WeatherTrackerWeb.Component.ReadingsFeed do
  use Hologram.Component

  prop :readings, :list, default: []

  def template do
    ~HOLO"""
    <div class="rounded-xl bg-gray-800 border border-gray-700 overflow-hidden">
      <div class="px-5 py-3 border-b border-gray-700 text-sm font-medium text-gray-400">
        Live Feed
      </div>
      <ul class="divide-y divide-gray-700 max-h-64 overflow-y-auto">
        {%for reading <- @readings}
          <li class="px-5 py-2 text-sm font-mono flex justify-between">
            <span class="text-gray-500">{format_ts(reading.timestamp)}</span>
            <span>{format_val(reading.temperature_c)}°C</span>
            <span>{format_val(reading.pressure_pa)} Pa</span>
            <span>{format_val(reading.lux)} lux</span>
          </li>
        {/for}
      </ul>
    </div>
    """
  end

  defp format_ts(ts), do: Calendar.strftime(ts, "%H:%M:%S")
  defp format_val(nil), do: "-"
  defp format_val(d), do: d |> Decimal.to_float() |> :erlang.float_to_binary(decimals: 1)
end
