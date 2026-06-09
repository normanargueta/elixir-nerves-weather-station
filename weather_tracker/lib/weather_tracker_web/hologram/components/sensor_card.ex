defmodule WeatherTrackerWeb.Component.SensorCard do
  use Hologram.Component

  prop :label, :string
  prop :value, :string
  prop :unit, :string
  prop :status, :atom, default: :normal

  def template do
    ~HOLO"""
    <div class={"sensor-card rounded-xl p-6 bg-gray-800 border #{border_class(@status)}"}>
      <p class="text-sm text-gray-400 uppercase tracking-widest">{@label}</p>
      <p class="text-4xl font-bold mt-2 tabular-nums">{@value}</p>
      <p class="text-gray-500 text-sm mt-1">{@unit}</p>
    </div>
    """
  end

  defp border_class(:alert), do: "border-red-500"
  defp border_class(:warning), do: "border-yellow-500"
  defp border_class(_), do: "border-gray-700"
end
