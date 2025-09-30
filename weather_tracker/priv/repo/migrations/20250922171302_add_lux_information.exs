defmodule WeatherTracker.Repo.Migrations.AddLuxInformation do
  use Ecto.Migration

  def change do
    alter table(:weather_conditions) do
      add :lux, :decimal
    end
  end
end
