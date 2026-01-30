# Scout Butler – How to Run

## 1. Database (PostgreSQL)

- Install PostgreSQL if needed.
- Create a database named `scout_butler`.
- In **`scout_butler_server/config/development.yaml`** the DB is set to:
  - host: `localhost`
  - port: `8090`
  - name: `scout_butler`
  - user: `postgres`
- If your PostgreSQL is on the default port **5432**, change in `development.yaml`:
  - `port: 5432` (under `database:`).
- Password is in **`scout_butler_server/config/passwords.yaml`** under `development: database: '...'`. Set it to your real Postgres password if different.

## 2. Start the server

```bash
cd scout_butler_server
dart pub get
dart run bin/main.dart --apply-migrations
```

- Leave this terminal open. Server runs at **http://localhost:8080**.
- `--apply-migrations` applies DB migrations on first run.

## 3. Run the Flutter app

In a **new** terminal:

```bash
cd scout_butler_flutter
flutter pub get
flutter run
```

- Pick a device (Chrome, Windows, or Android/iOS).
- **If using Android emulator:** the app uses `http://localhost:8080`. From the emulator, use `http://10.0.2.2:8080`. Edit **`lib/main.dart`** and set:
  - `client = Client('http://10.0.2.2:8080/');` for emulator, or your PC’s LAN IP for a real device.

## 4. Use the app

1. **Login:** Use email + OTP. For dev, OTP is **`12345678`** (or `1`–`8` as in your setup).
2. **Dashboard:** Tap **Track Product**.
3. **Add a product:**
   - **Name:** e.g. `iPhone 17 Mist Blue`
   - **URL:** e.g.  
     `https://www.vijaysales.com/p/P245179/245181/apple-iphone-17-256gb-storage-mist-blue?...`
   - **Target price:** e.g. `80000` (alert when price goes below this).
4. **Save.** The card will show current price and “Alert below: ₹80000”.
5. **Alerts:** Backend checks every 1 minute. When the scraped price is below your target, a **Price alert!** popup appears in the app.

## Troubleshooting

- **500 when adding product:** Server now catches scrape errors and still saves the mission. Check server logs for details.
- **“Error loading missions”:** Ensure the server is running and the app’s API URL matches (localhost vs 10.0.2.2).
- **DB connection error:** Check `config/development.yaml` (host, port, name) and `config/passwords.yaml` (database password).
