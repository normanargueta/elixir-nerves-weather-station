# Sensor Hub Poncho

A multi-application Elixir project that provides sensor data collection, processing, and weather tracking capabilities. This poncho project contains three main applications that work together to create a comprehensive IoT sensor platform.

*Based on the instructions from ["Build a Weather Station with Elixir and Nerves"](https://pragprog.com/titles/passweather/build-a-weather-station-with-elixir-and-nerves/)*

## Applications

### SensorHub
A Nerves-based IoT application designed to run on embedded devices like Raspberry Pi. Collects environmental sensor data including temperature, humidity, air quality, and proximity measurements.

**Supported Targets:**
- Raspberry Pi (all models: Pi, Pi Zero, Pi 2, Pi 3, Pi 3A, Pi 4, Pi 5)
- BeagleBone Black
- OSD32MP1
- x86_64
- GRiSP2
- MangoPi MQ Pro

**Sensors:**
- BMP280 (temperature and pressure)
- SGP40 (air quality)
- VCNL4040 (proximity and ambient light)

### WeatherTracker
A Phoenix web application that provides a dashboard for viewing and analyzing weather data. Built with modern web technologies including LiveView for real-time updates.

**Features:**
- Real-time weather data visualization
- PostgreSQL database for data persistence
- Responsive web interface with Tailwind CSS
- API endpoints for data access

### Publisher
A lightweight library for publishing sensor data to external services. Handles HTTP requests and JSON serialization for data transmission.

## Project Structure

```
sensor_hub_poncho/
├── sensor_hub/        # Nerves IoT application
├── weather_tracker/   # Phoenix web dashboard
├── publisher/         # Data publishing library
└── README.md         # This file
```

## Prerequisites

### For Docker Setup (Recommended)
- Docker
- Docker Compose

### For Local Development
- Elixir 1.15+
- Erlang/OTP 26+
- Node.js (for Phoenix assets)
- PostgreSQL (for WeatherTracker)

## Getting Started

### 1. Install Dependencies

Navigate to each application directory and install dependencies:

```bash
# Install SensorHub dependencies
cd sensor_hub
mix deps.get

# Install WeatherTracker dependencies
cd ../weather_tracker
mix deps.get

# Install Publisher dependencies
cd ../publisher
mix deps.get
```

### 2. Running Applications

#### WeatherTracker (Docker - Recommended)
The easiest way to run WeatherTracker is using Docker Compose, which includes PostgreSQL (TimescaleDB) and Grafana:

```bash
cd weather_tracker
# Copy environment template and customize if needed
cp .env.example .env
docker-compose up
```

This will start:
- **WeatherTracker** at `http://localhost:4000` - Phoenix web dashboard
- **PostgreSQL** (TimescaleDB) at `localhost:5432` - Time-series database
- **Grafana** at `http://localhost:3000` - Data visualization (admin/admin)

#### WeatherTracker (Local Development)
For local development without Docker:

```bash
cd weather_tracker
mix ecto.setup
mix phx.server
```
Visit `http://localhost:4000` to access the dashboard.

#### SensorHub (Host Development)
```bash
cd sensor_hub
mix run --no-halt
```

#### SensorHub (Deploy to Target Device)
```bash
cd sensor_hub
export MIX_TARGET=rpi4  # or your target device
mix deps.get
mix firmware
mix burn  # Burns to SD card
```

## Configuration

### SensorHub
- `config/host.exs` - Host development configuration
- `config/target.exs` - Target device configuration
- `config/config.exs` - Shared configuration

### WeatherTracker
- Standard Phoenix configuration in `config/` directory
- Database configuration in `config/dev.exs`, `config/prod.exs`
- Environment variables in `.env` file (copy from `.env.example`)

### Environment Variables
The project uses environment variables for sensitive configuration:
- Copy `weather_tracker/.env.example` to `weather_tracker/.env`
- Customize database passwords and Grafana credentials as needed
- Default values are provided for development use

## Development

### Testing
```bash
# Test all applications
mix test

# Test specific application
cd sensor_hub && mix test
cd weather_tracker && mix test
cd publisher && mix test
```

### Code Quality
```bash
# Format code
mix format

# Run static analysis (if available)
mix credo
```

## Hardware Setup

For SensorHub deployment, connect sensors to your target device via I2C:

- **BMP280**: Temperature and pressure sensor
- **SGP40**: Air quality sensor
- **VCNL4040**: Proximity and ambient light sensor

Refer to each sensor's documentation for specific wiring instructions.
