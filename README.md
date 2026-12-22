# ORBIT AI

**An Android-first AI coding assistant plugin for Rustudio.**

ORBIT AI is designed to run inside [Rustudio](https://github.com/rustudio-org/rustudio) on Android. It is not a standalone Android app, website, or desktop-only Roblox Studio plugin.

## Target platform

- Android phones and tablets running Rustudio.
- Touch-friendly controls and compact layouts.
- Luau scripting help, code explanations, and debugging.
- Conversation UI with selectable code/message text.
- Uses the current Rustudio project and selection as context when supported.

## Current status

The repository currently contains the ORBIT AI plugin interface preview. The chat UI, responsive mobile layout, selection context control, conversation reset, and message selection controls are in place.

**AI responses and backend connection are not implemented yet.** The preview currently displays a placeholder response. The next milestone is connecting a secure backend.

## Install in Rustudio

1. Open the ORBIT AI repository and download `plugin/OrbitAI.plugin.lua`.
2. In Rustudio, use its plugin/addon workflow to load the Lua plugin file.
3. Open **ORBIT AI** from the plugin toolbar/menu.

Rustudio's plugin loading workflow may vary between builds. This project targets Rustudio's Android environment.

## Project structure

- `plugin/OrbitAI.plugin.lua` — ORBIT AI plugin UI and interactions.

## Important

ORBIT AI is an independent community project and is not affiliated with Roblox or the Rustudio developers.
