# Scout Butler

A Flutter + Serverpod app that tracks product URLs and notifies you when prices meet your target (e.g. “Alert me when price drops below ₹80,000”). Supports Vijay Sales, Flipkart, Amazon, and similar sites.

---

## Prerequisites

- **Git**
- **Dart SDK** (3.8+) – [dart.dev/get-dart](https://dart.dev/get-dart)
- **Flutter SDK** (3.32+) – [flutter.dev/docs/get-started/install](https://docs.flutter.dev/get-started/install)
- **PostgreSQL** – [postgresql.org/download](https://www.postgresql.org/download/)

---

## 1. Clone the repository

```bash
git clone <your-repo-url> scout_butler
cd scout_butler
```

Replace `<your-repo-url>` with the actual URL (e.g. `https://github.com/yourusername/scout_butler.git`).

---

## 2. Set up PostgreSQL

1. Install and start PostgreSQL.
2. Create a database named `scout_butler`:

   ```bash
   # Using psql (replace with your postgres user if different)
   psql -U postgres -c "CREATE DATABASE scout_butler;"
   ```

   Or use pgAdmin / any PostgreSQL client to create a database with the same name.

---

## 3. Configure the server

### 3.1 Database connection

Edit **`scout_butler_server/config/development.yaml`** and set the database section to match your PostgreSQL setup:

```yaml
database:
  host: localhost
  port: 5432          # Default PostgreSQL port (change if yours is different, e.g. 8090)
  name: scout_butler
  user: postgres
```

### 3.2 Database password

Edit **`scout_butler_server/config/passwords.yaml`** and set your PostgreSQL password under `development`:

```yaml
development:
  database: 'YOUR_POSTGRES_PASSWORD_HERE'
  redis: 'lMojvlvMLRzDRVurVvqsffNedKuKFlpR'
  serviceSecret: 'q3B0Nn7GPV30qy9jtRJWu1J3IELXYlmL'
  emailSecretHashPepper: 'cGSqblRR7qPxjSesloB0gkJ4dxP3JyVW'
  jwtHmacSha512PrivateKey: '1rvWbXI25Jdo-j5QEIN4K5PC-OlRBeia'
  jwtRefreshTokenHashPepper: 'EQiZIYsWNgVCgmlYg1x39_ZOTdxriEjj'
```

Keep the other values as-is for local development, or replace with your own secrets if you prefer.

---

## 4. Start the backend server

From the project root:

```bash
cd scout_butler_server
dart pub get
dart run bin/main.dart --apply-migrations
```

- **Leave this terminal open.** The server runs at **http://localhost:8080**.
- `--apply-migrations` applies database migrations (required on first run and after schema changes).

You should see the server start without errors. If you see a database connection error, double-check Step 2 and Step 3.

---

## 5. Run the Flutter app

Open a **new** terminal and run:

```bash
cd scout_butler_flutter
flutter pub get
flutter run
```

- Choose a device when prompted (e.g. **Chrome**, **Windows**, or an attached phone/emulator).
- The app will open and connect to **http://localhost:8080** by default.

### Running on Android emulator or physical device

From the emulator/device, `localhost` points to the device itself, not your PC. Update the API URL in the app:

1. Open **`scout_butler_flutter/lib/main.dart`**.
2. Change the client URL:
   - **Android emulator:** `Client('http://10.0.2.2:8080/');`
   - **Physical device:** use your computer’s LAN IP, e.g. `Client('http://192.168.1.5:8080/');`

Then run `flutter run` again and pick the Android device.

---

## 6. Use the app

1. **Sign in**  
   - Tap **Get Started with Email**, enter your email, then the OTP sent to the server (or use the dev OTP: **`12345678`** if configured that way).

2. **Dashboard**  
   - After login you’ll see the Scout Dashboard. If you have no products yet, you’ll see an empty state.

3. **Add a product to track**  
   - Tap **Track Product**.  
   - **Name:** e.g. `iPhone 17 Mist Blue`  
   - **URL:** full product page URL (e.g. from Vijay Sales, Flipkart, Amazon).  
   - **Target price:** e.g. `80000` (you’ll get an alert when the scraped price goes **below** this).  
   - Tap **Start Tracking**.

4. **Product cards**  
   - Each tracked product appears as a card with image (if available), current price, and “Alert below: ₹…” (or “Alert above: ₹…” if you used that condition).

5. **Price alerts**  
   - The backend checks product pages about **every 1 minute**. When the current price meets your condition (e.g. drops below the target), a **Price alert!** popup appears in the app.

---

## Project structure

| Path | Description |
|------|-------------|
| `scout_butler_server/` | Serverpod backend (API, auth, DB, scraper, periodic checks). |
| `scout_butler_flutter/` | Flutter app (login, dashboard, track product, alerts). |
| `scout_butler_client/` | Generated Serverpod client used by the Flutter app. |

Key server config:

- **`scout_butler_server/config/development.yaml`** – DB host/port/name, server ports.
- **`scout_butler_server/config/passwords.yaml`** – DB password and auth secrets.

---

## Troubleshooting

| Issue | What to do |
|--------|------------|
| **Database connection error** | Check PostgreSQL is running, database `scout_butler` exists, and `development.yaml` + `passwords.yaml` match your setup. |
| **500 when adding a product** | Ensure the server is running and you’re logged in. Check server logs in the terminal where you ran `dart run bin/main.dart`. |
| **“Error loading missions”** | Server must be running and reachable. On emulator/device, use `10.0.2.2:8080` or your PC’s LAN IP in `main.dart`. |
| **OTP not received** | In development, the server may use a fixed OTP (e.g. `12345678`). Check server logs or your email provider if you expect real emails. |
| **Price not updating on card** | Scraper runs on add and every minute in the background. Some sites may block or change HTML; check server logs for scrape errors. |

---

## Quick reference: start from scratch

```bash
# Terminal 1 – backend
cd scout_butler_server
dart pub get
dart run bin/main.dart --apply-migrations

# Terminal 2 – app
cd scout_butler_flutter
flutter pub get
flutter run
```

Then open the app → sign in with email + OTP → **Track Product** → add name, URL, and target price.
