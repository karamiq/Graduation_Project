# Gyroscope Transmitter App

A Flutter app that reads gyroscope sensor data from the device and transmits the X and Y values to a backend endpoint.

## Features

- 📱 Real-time gyroscope data reading
- 🔄 Continuous transmission of X and Y values to backend
- 🎯 Configurable backend URL
- 📊 Live display of gyroscope values
- ▶️ Start/Stop transmission control
- 📈 Transmission status and counter

## How It Works

1. The app continuously reads gyroscope data from the device sensor
2. When transmission is started, it sends X and Y gyroscope values to your backend endpoint every 100ms (10 times per second)
3. Data is sent as JSON with the following structure:
   ```json
   {
     "x": 0.1234,
     "y": -0.5678,
     "timestamp": "2026-01-19T12:34:56.789Z"
   }
   ```

## Usage

1. Enter your backend URL in the text field (e.g., `http://192.168.1.100:3000/api/gyroscope`)
2. Press "Start Transmission" to begin sending data
3. The app will display:
   - Current X, Y, Z gyroscope values (Z is shown but not transmitted)
   - Transmission status
   - Number of successful transmissions
4. Press "Stop Transmission" to stop sending data

## Backend Requirements

Your backend endpoint should:
- Accept POST requests
- Handle JSON content type
- Accept data in the format: `{"x": number, "y": number, "timestamp": string}`
- Return status code 200 or 201 for successful reception

## Testing

To test locally, you can use a simple backend server. Here's an example using Node.js/Express:

```javascript
const express = require('express');
const app = express();

app.use(express.json());

app.post('/api/gyroscope', (req, res) => {
  console.log('Received:', req.body);
  res.status(200).json({ success: true });
});

app.listen(3000, () => {
  console.log('Server running on port 3000');
});
```

## Getting Started

1. Install dependencies:
   ```bash
   flutter pub get
   ```

2. Run the app:
   ```bash
   flutter run
   ```

## Permissions

The app requires access to device sensors. Permissions are handled automatically by the `sensors_plus` package.

## Dependencies

- `sensors_plus`: ^6.0.1 - For accessing device gyroscope
- `http`: ^1.2.2 - For making HTTP requests to the backend

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
