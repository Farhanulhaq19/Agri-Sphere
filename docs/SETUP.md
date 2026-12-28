# AgriSphere - Setup Guide

## Backend (Node + MongoDB)
1. Start the MongoDB service.
2. In `backend/`, copy `.env.example` to `.env` and fill in the values.
3. Run:

    cd backend
    npm install
    npm start

You should see `MongoDB connected` and `API running on port 5000`.

## Flutter app
    flutter pub get
    flutter run -d chrome

Android emulator uses `10.0.2.2:5000`, Chrome uses `localhost:5000`.

## Project structure
The code follows five layers (see the Architecture section of README.md):

    lib/presentation/<module>/   screens and widgets (presentation layer)
    lib/business/<module>/       one *_logic.dart per module (business logic layer)
    lib/services/                REST client, push, realtime, weather (service layer)
    lib/core/i18n/               English / Urdu text used by every layer
    backend/routes/<module>/     REST endpoints (service layer)
    backend/controllers/<module>/ endpoint logic (business logic layer)
    backend/models/<module>/     Mongoose models (data access layer)
    backend/config/database.js   MongoDB connection (data layer)

## Branches
`main` is stable. Work happens in `feature/<module>-module` branches and is merged by pull request.