# ORBIT AI

**An Android-first AI coding assistant plugin for Rustudio.**

ORBIT AI provides a touch-friendly chat interface for Roblox Studio and Luau coding. It is configured to use the separately deployed **Syntra AI** service.

## Features
- Responsive chat UI for narrow/mobile and desktop layouts
- Luau explanations, code generation, and debugging prompts
- Selected Studio instance names sent as optional context
- Recent conversation history sent with each request
- Copyable assistant responses
- Backend URL configured in the plugin source

## Syntra AI connection

The plugin currently sends requests to:

`https://syntra-ai-backend.onrender.com/chat`

It sends a JSON POST body with:
- `message`: the user's prompt
- `history`: recent `{ role, content }` messages
- `selection`: selected Studio instance paths, when available

For the plugin to display a response, Syntra's `POST /chat` route must accept that JSON and return JSON containing a text field named `reply`, `response`, `output`, or `text`.

The known `GET /health` response confirms that the Render service is running, but it does not by itself verify that `POST /chat` exists or uses this request format. Test chat from the plugin to verify the integration.

**Security:** Do not put provider API keys or shared secret tokens in the client plugin. Keep provider credentials in the backend's private environment settings. The selected instance context is sent to the configured backend when the user sends a message.

## Repository backend

The `backend/` folder contains an optional standalone OpenAI-backed ORBIT service. It is separate from the deployed Syntra AI service and is not the endpoint currently configured in the plugin.

To deploy that optional service, deploy the `backend` directory to a Node.js 20+ host, set `OPENAI_API_KEY` as a private environment variable, and use `npm start`. Its health endpoint is `/health`.

## Load the plugin

Open `plugin/OrbitAI.plugin.lua` in your Rustudio plugin workflow, enable HTTP requests if prompted, and test a short message. Live chat requires Syntra AI's `POST /chat` endpoint to match the request/response contract above.
