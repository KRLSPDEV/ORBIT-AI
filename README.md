# ORBIT AI

**An Android-first AI coding assistant plugin for Rustudio.**

ORBIT AI provides a touch-friendly Luau assistant UI and a separate Node.js backend that securely calls the OpenAI API. The OpenAI API key stays on the backend and must never be placed in the plugin.

## Features
- Mobile-responsive chat UI
- OpenAI-powered Luau explanations, code generation, and debugging
- Optional selected-instance context
- Short conversation context
- Backend request validation, per-IP rate limiting, and bounded input
- Health endpoint for deployment checks

## Backend deployment
1. Deploy the `backend` folder to a Node.js 20+ host with HTTPS.
2. Set the service root/working directory to `backend` (or deploy the repository and set the start command to `cd backend && npm start`).
3. Add `OPENAI_API_KEY` as a private environment variable in the host dashboard. Optionally set `OPENAI_MODEL` (default: `gpt-4o-mini`).
4. Start with `npm start`.
5. Check `https://YOUR-HOST/health`. It should report `status: ok` and `configured: true`.

Never commit a real API key or `.env` file. API usage may incur charges under the OpenAI account.

## Connect the plugin
Open `plugin/OrbitAI.plugin.lua` and replace `https://YOUR-ORBIT-BACKEND.example` with your deployed HTTPS backend origin. Load the plugin in Rustudio and allow HTTP requests if prompted. The plugin talks only to your backend; the OpenAI key is not shipped to the client.

**Important:** A public client plugin cannot keep a shared gateway token secret. The backend therefore uses strict input bounds and basic per-IP throttling. For a public production release, add authenticated user accounts or a per-user pairing system and stronger abuse controls before broadly sharing the endpoint.

## Current status
The plugin UI and backend source are committed. Live AI requires a deployed backend, a valid OpenAI API key stored in the host's secret settings, and the backend URL configured in the plugin. No live service is bundled with this repository.
