# MindMesh

**Different minds. Different pieces. One shared solution.**

A real-time team mystery game for 2 to 5 players. Each player secretly holds different clues, so nobody can solve the case alone.

**Play it:** https://mindmesh-pv-nj.serverpod.space/

Built by team PraNi Verse for the LightHouse x Serverpod hackathon, Track 1 "Here, Together".

## How to play

1. One player creates a room, picks a mission and shares the 4-letter code.
2. Friends join with a nickname, and the host starts the mission.
3. Read your secret clues and tap **Share to Board**. Talk it over in person or on a call.
4. When the clues are shared, the team locks in one answer. A miss shows "Better Luck Next Time!" and a Try Again button.

There is deliberately no chat. The game is about talking to each other.

## Missions

- **The 9 PM Blackout**: one round, 4 clues.
- **The Missing Trophy**: one round, 4 clues.
- **Blackout: Three Rounds**: Discovery, Twist and Final Verdict, 12 clues. The host starts each new round once the current clues are shared.

## Why Serverpod matters

- **Live sync:** shared clues and round changes reach every device through a Serverpod stream (`watchRoom`).
- **Private clues:** the server only sends each player their own unshared clues, and only for unlocked rounds.
- **Server-side rules:** the server checks who can join, start, share and advance.
- **No peeking:** the server reveals the correct answer only when the team gets it right.
- **Persistence:** rooms, players and clue progress are stored in PostgreSQL.
- **Hosting:** deployed on Serverpod Cloud.

## Tech stack

Flutter, Riverpod, Serverpod 4.2.0 and PostgreSQL.

## Project structure

- `mindmesh_server`: endpoints, models, migrations, mission data and tests
- `mindmesh_client`: generated client code
- `mindmesh_flutter`: the app

## Run locally

You need Flutter and the Serverpod 4.2.0 CLI.

```bash
cd mindmesh_server
dart run bin/main.dart --apply-migrations
```

In a second terminal:

```bash
cd mindmesh_flutter
flutter run -d chrome
```

Run the server tests with `dart test` inside `mindmesh_server`.

## Roadmap (not built yet)

- Larger rooms of up to 20 players
- Hint tokens, voting and timed challenges
- Scores, leaderboard and achievements
- More mysteries and difficulty levels

## Team PraNi Verse

- **Niharika Jha**: frontend and backend development
- **Prateek Prameet Padhy**: UI/UX research and design
