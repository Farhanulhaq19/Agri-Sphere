<p align="center">
  <img src="assets/img/2_mark_transparent.png" alt="AgriSphere" width="120">
</p>

<h3 align="center">One platform for the whole farm-to-market chain</h3>

<p align="center">
  Final Year Project: a Flutter mobile app with a Node.js + MongoDB backend that connects
  farmers, market persons, fertilizer suppliers, machinery owners and warehouse owners.
</p>

<p align="center">
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter">
  <img alt="Dart" src="https://img.shields.io/badge/Dart-%5E3.9-0175C2?logo=dart">
  <img alt="Node.js" src="https://img.shields.io/badge/Node.js-Express%205-339933?logo=node.js">
  <img alt="MongoDB" src="https://img.shields.io/badge/MongoDB-Mongoose-47A248?logo=mongodb">
</p>

---

## Documentation

| Doc | What's inside |
|---|---|
| [docs/DEMO_PART1.md](docs/DEMO_PART1.md) | **FYP Part 1 demo**: Machinery, Warehouse, Fertilizer Supplier and Marketplace, step by step with FR numbers |
| [docs/REQUIREMENTS_TRACEABILITY.md](docs/REQUIREMENTS_TRACEABILITY.md) | Every functional (FR-01 – FR-54) and non-functional requirement → screen → API → test, with measured results |
| [docs/DEMO.md](docs/DEMO.md) | Demo accounts and a 10-minute demo script (`npm run seed:demo`) |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | Architecture, ER, use-case and sequence diagrams |
| [docs/DEPLOY.md](docs/DEPLOY.md) | Going online: MongoDB Atlas, Render, APK, Firebase push |
| [docs/SETUP.md](docs/SETUP.md) | Local setup notes |

**Tests:** `npm test` in `backend` (19 unit tests), `flutter test` (27 tests, 10 of them for Urdu), `npm run demo:check` (132 end-to-end checks) and `npm run load:test` (100 concurrent users). **Urdu coverage:** `python scripts/check_urdu.py` (phrases) and `python scripts/check_urdu_full.py` (also server messages and notifications).

## Table of contents

- [The problem](#the-problem)
- [What AgriSphere does](#what-agrisphere-does)
- [User roles](#user-roles)
- [Features by module](#features-by-module)
- [Requirements and testing](#requirements-and-testing)
- [Tech stack](#tech-stack)
- [Architecture](#architecture)
- [Project structure](#project-structure)
- [Getting started](#getting-started)
- [Configuration](#configuration)
- [API overview](#api-overview)
- [Demo data](#demo-data)
- [Development workflow](#development-workflow)
- [Team](#team)

---

## The problem

Small and medium farmers rely on middlemen to sell produce, can't easily get expert advice,
and have trouble finding tractors, harvesters or cold storage when they need them. Each of these
services lives in a different place, usually offline, with little price transparency.

## What AgriSphere does

AgriSphere brings these services into one app:

- **Rent machinery:** farmers book a free slot in advance; owners manage their fleet, technicians, maintenance, schedule and earnings. A slot can only be booked once.
- **Store produce:** many farmers share one warehouse. Each storage type (Cold Storage, Dry Store, Grain Silo, Open Yard) has its own space, counted for the dates asked; owners track stored goods, readings, labour, loading and payments.
- **Buy inputs:** fertilizer suppliers sell seeds, fertilizer and pesticides, tagged by the crops they suit, and offer expert services such as soil testing.
- **Sell directly:** farmers list produce, market persons browse, negotiate offers, order and track pickup and delivery.
- **No double booking:** items in the cart are held for the buyer for 30 minutes, and machinery and storage requests hold their slot or space for 30 minutes, then go back automatically.
- **Smart tools:** a fertilizer calculator (crop + acres → bags → cheapest suppliers), availability calendars, per-acre machine pricing with group booking for neighbours, price alerts, selling stored crop straight from the warehouse, warehouse receipts with a QR check, alerts when storage readings go out of range, batch and expiry dates on inputs, and 30-day usage charts for owners.
- **Live updates:** when availability or stock changes, every open app refreshes within about a second.
- **Get advice and manage crops:** farmers ask experts, use the AgriChatBot and track crop tasks.

The app supports **English and Urdu**, with right-to-left layout for Urdu. Server messages and notifications are shown in Urdu too, and the speaker buttons read the screen in the app's language: Urdu with the phone's Urdu voice in Urdu mode (never English), English in English mode.

## User roles

One account can hold several roles and switch between them without logging out.

| Role | What they do |
|---|---|
| **Farmer** | Books machinery and storage, buys inputs, sells produce, requests experts, manages crops |
| **Market Person** (Buyer) | Views and adds products, makes offers, buys, manages orders and tracks pickup and delivery; can also book machinery and storage |
| **Fertilizer Supplier** | Lists seeds, fertilizer and pesticides with stock and price, accepts or rejects orders, offers expert services; can rent storage |
| **Expert** | Answers farmers' questions |
| **Machinery Owner** | Lists machines, accepts bookings, manages technicians, maintenance and earnings |
| **Warehouse Owner** | Lists warehouses, accepts storage requests, manages labour, readings and payments |
| **Admin** | Views platform stats, verifies users and moderates listings. Only emails listed in `ADMIN_EMAILS` can be admins. |

## Features by module

**Part 1 (FYP demo) covers four modules: Machinery (09), Warehouse (10), Fertilizer Supplier (07) and the
Marketplace (04 + 05 Orders & Checkout).** The other modules are built and tested too; the four above are the
ones demonstrated with `docs/DEMO_PART1.md`.

| # | Module | Highlights |
|---|---|---|
| 01 | **Auth & Profile** | Onboarding, sign up with **email only** (verified with an OTP code), log in with email, strong password rule, Google Sign-In, forgot / reset / change password (with *Forgot password?* on Change password), mobile number and address asked once at the first order or booking and saved on the profile, role selection and switching, notifications, account settings |
| 02 | **Dashboard** | Home dashboard and bottom navigation for farmers and buyers |
| 03 | **Crops** | Smart crop calendar (full-season task plan per crop with real dates), weather-aware irrigation tips, crop photos |
| 04 | **Marketplace** | Market persons can also sell, **"For my crop" filter for seeds / fertilizer / pesticides**, live stock updates, browse with photos, sort by newest / near me / price / rating, distance badges, product photo gallery and pickup map, sell produce with photos and map pin, offers, market average price |
| 05 | **Orders & Checkout** | **Cart holds stock for 30 minutes** (countdown, then it goes back on sale), seller **accepts or rejects** each order, buyer confirms "received", cart → checkout (receiver, phone, city, address), Standard / Express delivery, **Cash on Delivery, Easypaisa or card via Easypaisa** with payment screenshot + transaction ID, seller / admin verification, order tracking, cancellation |
| 06 | **Expert** | Ask an expert, expert inbox and answers |
| 11 | **Social** | Buyer ↔ seller **live chat** (WebSockets), saved items, reviews, seller profiles, push notifications |
| 12 | **AI** | **AgriChatBot** (free AI farming assistant for every role, English & Urdu, 24/7) |
| 07 | **Fertilizer Supplier** | Dashboard, product catalogue with stock, price and suitable crops, low-stock list, incoming orders with accept / reject / dispatch, **expert services** (add services, accept or reject farmer requests), storage booking, profile |
| 08 | **Admin** | Charts (sales, users, orders), Easypaisa payment verification queue, user verification, listing moderation, activity log |
| 09 | **Machinery** | **One booking per slot** (a request holds the slot for 30 minutes while the owner decides, then expires), maintenance assigned to a technician, live availability updates, machine photos, map location and "near me" search, field pin with directions, live machine position on map, Easypaisa / card / cash payments with owner verification, browse and book machines, booking detail and live progress, payment and rating; owner home, fleet, technicians, schedule, maintenance and earnings |
| 10 | **Warehouse** | **Space per storage type** (e.g. Cold Storage 300 t + Dry Store 500 t) shared by many farmers, free space counted **for the requested dates**, requests hold space for 30 minutes, live free-space display, warehouse photos, map location and "near me" search, partial online payments with screenshot verification, browse warehouses and request storage, storage booking detail, payment and rating; owner home, warehouses, labour, storage readings and tasks, payments |

## Requirements and testing

The app is aligned with the requirements in our report (Chapter 3). The full mapping is in
[docs/REQUIREMENTS_TRACEABILITY.md](docs/REQUIREMENTS_TRACEABILITY.md).

| Requirement | How it is checked | Result |
|---|---|---|
| FR-01 – FR-54 (all modules, all five stakeholders) | `npm run demo:check` | 132 / 132 checks pass, including refusals (wrong password, email already registered, wrong mobile number, weak password, double booking) |
| NFR-01: 95% of booking, ordering and payment requests within 5 s, 100 concurrent users | `npm run load:test` | Pass: 100 users, 600 requests, 0 server errors, 98% within 5 s with a 3G estimate |
| NFR-02: changes visible within 2 s | `npm run demo:check` | Another user's app is told in about 15 ms |
| NFR-02: 10 users book the same slot at once → exactly one | `npm run demo:check` | 1 booked, 9 refused |
| NFR-03: Urdu and English, switch within 2 taps | Language button in the top bar | 1 tap |
| NFR-03: installed size ≤ 50 MB | Unused large images kept out of the app bundle (`design/brand/`) | Check the APK size after `flutter build apk --release --split-per-abi` |

Run both scripts with the backend running, then reset the demo data:

```powershell
cd backend
npm run demo:check
npm run load:test
npm run seed:demo
```

## Tech stack

| Layer | Technology |
|---|---|
| Mobile / web client | Flutter (Dart ^3.9), Material Design |
| Client packages | `http`, `shared_preferences`, `google_sign_in`, `image_picker`, `flutter_map` + `latlong2` (OpenStreetMap), `geolocator`, `url_launcher` |
| Maps & location | OpenStreetMap tiles and Nominatim search (free, no API key), device GPS, Google Maps directions link |
| AI | Free by default: **Ollama** (runs on the server computer, offline) or **Groq** (free online key); a built-in farming guide answers when no model is running. Claude is optional. |
| Real-time | Socket.IO live chat, notifications and live availability / stock updates; Firebase Cloud Messaging push (optional) |
| CI | GitHub Actions: Flutter analyze, tests and debug APK build; backend install, syntax checks and unit tests |
| Payments | Cash on Delivery and manual Easypaisa transfers (card payments through the Easypaisa app) verified by screenshot |
| Backend | Node.js, Express 5 |
| Database | MongoDB with Mongoose |
| Auth | JWT, bcrypt password hashing, Google ID token verification, email OTP |
| Email | Nodemailer (codes are logged to the console when email isn't configured) |
| Security | Custom per-IP rate limiting on sensitive auth routes, role-based access checks, strong passwords (upper, lower, number, special character) |
| Consistency | Atomic stock updates, a per-machine / per-warehouse lock so parallel requests cannot double-book, and a background job that releases expired holds |

## Architecture

AgriSphere follows a **five-layer architecture**. Every layer is a real folder in the code, and each
feature module (Auth, Machinery, Warehouse, Agri Inputs, Product Selling, Notifications, plus Farm,
Admin, AI and Shared) has its own sub-folder in every layer.

| Layer | What it does | Where it lives |
|---|---|---|
| **Presentation** | Screens and widgets the five roles use | `lib/presentation/<module>/` |
| **Business logic** | Role modules: one class per module that the screens call (e.g. `MachineryLogic`) | `lib/business/<module>/` (app) · `backend/controllers/<module>/` (API) |
| **Service** | REST API client and endpoints, notification service, push, live updates, email | `lib/services/` (app) · `backend/routes/<module>/`, `backend/services/` (API) |
| **Data access** | Mongoose models, one file per collection | `backend/models/<module>/` |
| **Data** | AgriSphere database (MongoDB) and its connection | `backend/config/database.js` |

```
 Farmer · Machinery Owner · Warehouse Owner · Market Person · Fertilizer Supplier
                                    │
 PRESENTATION    lib/presentation/<module>/screens      (Flutter UI)
                                    │  calls
 BUSINESS LOGIC  lib/business/<module>/<module>_logic.dart   e.g. MachineryLogic.post('/machinery/:id/book')
                                    │  HTTPS / JSON (JWT)
 SERVICE         lib/services/api ──▶ backend/routes/<module>/*.routes.js   +  services/notification.service.js
                                    │
 BUSINESS LOGIC  backend/controllers/<module>/*.controller.js   (rules: prices, clashes, statuses, payments)
                                    │
 DATA ACCESS     backend/models/<module>/*.model.js   (Mongoose)
                                    │
 DATA            backend/config/database.js ──▶ MongoDB (AgriSphere database)
```

- **`/api/auth`** handles accounts: signup, OTP, login, Google, passwords and roles.
- **`/api/agri`** handles everything else. `middleware/auth.middleware.js` works out the caller from the
  JWT, then `routes/index.js` hands the request to the routes of the matching module.

## Project structure

```
agrisphere/
├── lib/                                  Flutter app
│   ├── main.dart                         App entry point
│   ├── core/                             CROSS-LAYER CONFIG
│   │   └── i18n/            English / Urdu text, language switching
│   ├── presentation/                     PRESENTATION LAYER
│   │   ├── shared/          theme/, widgets/   Shared UI
│   │   ├── auth/            Login, signup, OTP, profile, roles, session_helper.dart
│   │   ├── machinery/       Browse, book, track · owner fleet, technicians, maintenance, earnings
│   │   ├── warehouse/       Browse, request storage · owner warehouses, labour, payments
│   │   ├── agri_inputs/     Supplier products, stock, orders · ask an expert
│   │   ├── product_selling/ Marketplace, offers, cart, checkout, order tracking, favourites
│   │   ├── notifications/   Notifications and chat
│   │   ├── farm/            Farmer / buyer dashboard, crops and tasks
│   │   ├── admin/           Admin console
│   │   └── ai/              AgriChatBot
│   ├── business/                         BUSINESS LOGIC LAYER (one *_logic.dart per module)
│   │   ├── auth/            auth_logic.dart, roles.dart
│   │   ├── machinery/ warehouse/ agri_inputs/ product_selling/
│   │   ├── notifications/ farm/ admin/ ai/
│   │   └── shared/          shared_logic.dart, validators.dart
│   └── services/                         SERVICE LAYER
│       ├── api/             agri_api.dart (REST client), api_service.dart (accounts)
│       ├── notifications/   push.dart (Firebase), realtime.dart (Socket.IO)
│       └── device/          weather.dart, speak.dart
├── backend/                              Node.js API
│   ├── server.js                         Express app start-up
│   ├── routes/<module>/*.routes.js       SERVICE LAYER: REST endpoints only (index.js mounts them)
│   ├── controllers/<module>/*.controller.js  BUSINESS LOGIC LAYER: one function per endpoint
│   ├── services/                         SERVICE LAYER: notification, push, realtime, email
│   ├── middleware/                       Auth (JWT, roles), rate limiting, input sanitising
│   ├── models/<module>/*.model.js        DATA ACCESS LAYER: Mongoose models
│   ├── config/database.js                DATA LAYER: MongoDB connection
│   ├── utils/                            Helpers (geo, uploads, counters, seed data, farming guide)
│   └── .env.example                      Environment template
├── assets/img/                           Logos, hero and role images
├── docs/                                 Setup, demo, deploy and architecture notes
└── test/                                 Flutter tests
```

## Getting started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart 3.9 or newer)
- [Node.js](https://nodejs.org/) 18 or newer
- [MongoDB](https://www.mongodb.com/try/download/community), running locally or on MongoDB Atlas
- Android Studio with an emulator, or Chrome for the web build

### 1. Clone

```powershell
git clone https://github.com/Farhanulhaq19/Agri-Sphere.git
```

```powershell
cd Agri-Sphere
```

### 2. Start the backend

```powershell
cd backend
```

```powershell
copy .env.example .env
```

Edit `backend/.env` (see [Configuration](#configuration)), then:

```powershell
npm install
```

```powershell
npm start
```

You should see `MongoDB connected` and `API running on port 5000`.
Open <http://localhost:5000> to check that it prints *AgriSphere API is running*.

### 3. Run the Flutter app

From the project root:

```powershell
flutter pub get
```

| Target | Command | API address used |
|---|---|---|
| Chrome | `flutter run -d chrome` | `http://localhost:5000` |
| Android emulator | `flutter run` | `http://10.0.2.2:5000` |
| Real phone (same Wi-Fi) | `flutter run --dart-define=API_HOST=http://YOUR_PC_IP:5000` | your PC's LAN IP |

> On a real phone, find your PC's IP with `ipconfig` and allow port 5000 through Windows Firewall.

### 4. Run checks

```powershell
flutter analyze
```

```powershell
flutter test
```

With the backend running (see [Requirements and testing](#requirements-and-testing)):

```powershell
cd backend; npm test; npm run demo:check
```

## Configuration

All backend settings live in `backend/.env` (never commit this file).

| Variable | Required | Description |
|---|---|---|
| `PORT` | no | API port, defaults to `5000` |
| `MONGO_URI` | **yes** | MongoDB connection string, e.g. `mongodb://127.0.0.1:27017/agrisphere` |
| `JWT_SECRET` | **yes** | Long random string used to sign login tokens |
| `GOOGLE_CLIENT_ID` | for Google login | Google OAuth **web** client ID |
| `EMAIL_USER` / `EMAIL_PASS` | no | Email account for sending OTP codes (e.g. a Gmail app password) |
| `DEV_MODE` | no | `true` makes development easier: OTP codes are returned/logged instead of only emailed |
| `ADMIN_EMAILS` | no | Comma-separated emails that are allowed to be Admin |
| `CORS_ORIGIN` | no | Allowed origin for the web client, defaults to `*` |
| `EASYPAISA_NUMBER` / `EASYPAISA_NAME` | no | Easypaisa account buyers send online payments to |
| `SEED_DEMO_DATA` | no | `true` loads demo listings and fleet on first request. Set to `false` in production |
| `CART_HOLD_MIN` | no | Minutes an item in the cart holds its stock (default `30`) |
| `MACHINE_REQUEST_HOLD_MIN` | no | Minutes a machinery booking request holds its slot while the owner decides (default `30`) |
| `STORAGE_REQUEST_HOLD_MIN` | no | Minutes a storage request holds its space while the owner decides (default `30`) |

> **No email set up?** Leave `EMAIL_USER` / `EMAIL_PASS` empty. The OTP code is printed in the backend console,
> so you can still verify accounts during development.

### Free AI setup

AgriChatBot needs no paid service:

| Option | Setup | Notes |
|---|---|---|
| **Ollama** (default) | Install from [ollama.com](https://ollama.com), then `ollama pull gemma3:4b` | Runs on the backend computer, offline, no limits |
| **Groq** | Free key from [console.groq.com](https://console.groq.com) → `GROQ_API_KEY=` (and `AI_PROVIDER=groq`) in `backend/.env` | Fast, free tier has rate limits |
| **Built-in guide** | Nothing | Answers ~25 common farming topics when no model is running |

`http://localhost:5000/api/health` shows which one is active (`"ai": "ollama" | "groq" | "offline"`).

### Testing on a phone

Run the backend on your laptop, allow port 5000 in Windows Firewall, then build with your laptop's Wi-Fi IP:

```powershell
flutter build apk --release --dart-define=API_HOST=http://YOUR-LAPTOP-IP:5000
```

## API overview

All `/api/agri` routes require `Authorization: Bearer <token>`.

<details>
<summary><b>Auth</b>: <code>/api/auth</code></summary>

| Method | Path | Purpose |
|---|---|---|
| POST | `/signup` | Create account |
| POST | `/send-otp` | Send email verification code |
| POST | `/verify-email` | Verify email with code |
| POST | `/login` | Mobile number (or email) + password login |
| POST | `/google` | Google Sign-In |
| POST | `/forgot-password` · `/reset-password` | Password reset via OTP |
| POST | `/change-password` | Change password (logged in) |
| POST | `/switch-role` · `/add-role` · `/remove-role` | Multi-role management |
| PUT | `/account` | Update account |
| GET | `/me` | Current user |

</details>

<details>
<summary><b>Features</b>: <code>/api/agri</code></summary>

| Area | Main endpoints |
|---|---|
| Profile | `GET /me`, `PUT /profile`, `GET /notifications`, `POST /notifications/read` |
| Farmer & crops | `GET /dashboard`, `GET/POST /crops`, `GET/PATCH/DELETE /crops/:id`, `POST /crops/:id/tasks/:tid/toggle` |
| Marketplace | `GET/POST /listings`, `GET/PATCH/DELETE /listings/:id`, `GET /market-average` |
| Offers | `POST /listings/:id/offers`, `GET /offers`, `PATCH /offers/:id/respond`, `PATCH /offers/:id/cancel` |
| Cart & orders | `GET/POST /cart` (holds stock for 30 min), `PATCH/DELETE /cart/:id`, `GET/POST /orders`, `GET /orders/sales`, `PATCH /orders/:id/status` (accept / reject / dispatch / received), `POST /orders/:id/cancel` |
| Inputs by crop | `GET /listings?kind=input&crop=Wheat` |
| Expert | `GET/POST /queries`, `GET /expert/queries`, `POST /expert/queries/:id/answer` |
| Expert services | Supplier: `GET/POST /supplier/services`, `DELETE /supplier/services/:id`, `GET /supplier/service-requests`, `PATCH /expert-requests/:id/respond`; farmer: `GET /expert-services?crop=`, `POST /expert-services/:id/request`, `GET /expert-requests/mine`, `PATCH /expert-requests/:id`, `PATCH /expert-requests/:id/cancel` |
| Supplier | `GET /supplier/dashboard`, `GET/POST /supplier/products`, `PATCH/DELETE /supplier/products/:id`, `GET /supplier/orders` |
| Admin | `GET /admin/stats`, `GET /admin/users`, `PATCH /admin/verify/:userId`, `PATCH /admin/listings/:id` |
| Machinery (renter) | `GET /machinery`, `GET /machinery/:id`, `POST /machinery/:id/book`, `GET /machinery-bookings/mine`, cancel / pay / rate |
| Machinery (owner) | `/machinery-owner/dashboard`, `machines`, `technicians`, `bookings`, `schedule`, `earnings`, `maintenance`; booking `respond` / `progress` / `location` / `mark-paid` |
| Warehouse (renter) | `GET /warehouses`, `GET /warehouses/:id?from=&days=` (free space per storage type for those dates), `POST /warehouses/:id/request`, `GET /storage-bookings/mine`, cancel / pay / rate |
| Warehouse (owner) | `/warehouse-owner/dashboard`, `warehouses`, `labour`, `bookings`, `payments`; booking `respond` / `stored` / `release` / `readings` / `tasks` / `mark-paid` |

</details>

## Demo data

`npm run seed:demo` in `backend` creates demo accounts for every role (password `Demo@12345`)
with machines, warehouses (separate Cold Storage and Dry Store space), seeds, fertilizer, pesticides,
expert services, orders and bookings. It is safe to run before every demo; see [docs/DEMO_PART1.md](docs/DEMO_PART1.md).

When `SEED_DEMO_DATA` is not `false`, the backend also adds sample marketplace listings, machinery and
warehouses on the first `/api/agri` request, so a fresh install has content to browse.

## Development workflow

- `main` is the stable branch.
- New work happens on `feature/<module>-module` branches and goes into `develop`, then into `main` through pull requests.
- Run `flutter analyze` before you commit.
- Never commit `backend/.env`, `google-services.json` or any keys.

## Team

| Name | Role |
|---|---|
| Farhan Ul Haq | Group Member |
| Adeel Abbas | Group Member |
| Muhammad Amanullah | Group Member |
| **Mr. Abu Zhar** | Supervisor |

_Final Year Project, Semester 7–8._
