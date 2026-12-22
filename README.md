# Varilka

A Flutter app that suggests a recipe from the ingredients you have at home.

**Stack:** Flutter, Dart, Supabase Edge Functions, OpenAI API · **Status:** in development

## What it is

You type in your ingredients. The app sends them to a backend function and shows a recipe with time, difficulty, amounts and steps. The interface is in English. The language of the recipe depends on the backend prompt.

## Why I built it

It was my first larger AI project. I wanted to go through the whole path, from a mobile screen to a language model and back.

## How it works

```text
Flutter app ──> Supabase Edge Function ──> OpenAI API
     ▲                                         │
     └──────────── recipe as JSON ─────────────┘
```

The app never talks to OpenAI directly, so the OpenAI key stays on the server.

## Run it

You need Flutter and your own Supabase project with a function named `generateRecipe`.

Create `.env` in the project root:

```text
SUPABASE_URL=
SUPABASE_ANON_KEY=
```

```bash
flutter pub get
flutter run
```

## Status and limits

- The `generateRecipe` function is not in this repository, so a clone does not work on its own.
- The only test is the default Flutter template and does not match this app.
- Error handling is basic.

## What I learned

- Building a screen and data models in Flutter
- Turning a model's answer into fixed JSON the app can read
- Keeping API keys out of a mobile app
