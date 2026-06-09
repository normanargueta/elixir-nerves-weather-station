defmodule WeatherTrackerWeb.Component.StationStatus do
  use Hologram.Component

  prop :online?, :boolean
  prop :last_seen, :string

  def template do
    ~HOLO"""
    <div class="flex items-center gap-3 text-sm">
      <span class={"w-2.5 h-2.5 rounded-full #{dot_class(@online?)}"} />
      <span>{status_label(@online?)}</span>
      <span class="text-gray-500">· Last seen: {@last_seen}</span>
    </div>
    """
  end

  defp dot_class(true), do: "bg-green-500 animate-pulse"
  defp dot_class(false), do: "bg-red-500"

  defp status_label(true), do: "Online"
  defp status_label(false), do: "Offline"
end
