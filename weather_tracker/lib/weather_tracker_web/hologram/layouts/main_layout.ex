defmodule WeatherTrackerWeb.Layouts.MainLayout do
  use Hologram.Component

  prop :page_title, :string, default: "Weather Station"

  def template do
    ~HOLO"""
    <!DOCTYPE html>
    <html lang="en">
      <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>{@page_title}</title>
        <link rel="stylesheet" href="/assets/css/app.css" />
        <Hologram.UI.Runtime />
      </head>
      <body class="bg-gray-950 text-gray-100 min-h-screen">
        <slot />
      </body>
    </html>
    """
  end
end
