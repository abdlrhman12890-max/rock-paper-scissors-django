# rock-paper-scissors-django

A small Rock Paper Scissors game played in the browser, built with Django. You pick rock, paper or scissors, the server picks one at random, and the page tells you whether you won, lost or drew. The last result is kept in your session, so it is still shown after the page reloads.

There is no JavaScript in this project: every round is a normal form submit, the result is decided in Python on the server, and the page is redrawn with Django templates.

## What each part does

| Path | What it is |
| --- | --- |
| `rock/manage.py` | Django's command line entry point (run the server, apply migrations) |
| `rock/rock/settings.py` | project settings: installed apps, database (SQLite), templates, static files |
| `rock/rock/urls.py` | root URL map: sends `/` to the game app and `/admin/` to Django admin |
| `rock/game/views.py` | the game itself: picks the computer move, decides win/lose/draw, stores it in the session |
| `rock/game/urls.py` | one route, `""`, pointing at `game_rouls` |
| `rock/game/templates/game/index.html` | the whole page: title, result banner, the three choice cards, footer |
| `rock/game/static/css/styles.css` | the neon styling |
| `rock/game/static/images/` | the rock, paper and scissors card art |
| `rock/run.bat` | one-click start for Windows |
| `rock/run.sh` | one-click start for macOS and Linux |

The game rules live in two lists at the top of `views.py`: `choices` and `wins`. Adding a move means adding it in both places.

## Run it on Windows

1. Install Python 3.10 or newer from [python.org](https://www.python.org/downloads/) and tick **Add python.exe to PATH** during setup.
2. Double-click `rock/run.bat`.

The first run creates a private virtual environment in `rock/venv`, installs Django into it, creates the database, starts the server and opens http://127.0.0.1:8000/ in your browser. Later runs skip the setup and start in a couple of seconds. The first run needs internet (to download Django); after that it works offline. Keep the black window open while you play: closing it stops the server.

If you prefer PowerShell, `rock/run.ps1` does the same thing, but Windows may refuse to run it because of its execution policy, so use `run.bat`.

## Run it on Linux or macOS

```bash
cd rock
chmod +x run.sh
./run.sh
```

Same steps: it creates `venv` on the first run, installs Django, migrates, starts the server and opens the browser. It needs `python3`, `python3-venv` and `python3-pip` from your distribution. On Debian or Ubuntu that is:

```bash
sudo apt install python3 python3-venv python3-pip
```

Then open http://127.0.0.1:8000/ if the browser does not open by itself.

## Run it by hand

```bash
cd rock
python -m venv venv
source venv/bin/activate        # Windows: venv\Scripts\activate
pip install django
python manage.py migrate
python manage.py runserver
```

## What you need installed

- Python 3.10 or newer (Django 6 needs it; the project also runs on Django 4.2 and 5.x).
- Internet on the first run only, to install Django.
- Nothing else: no database server, no Node, no build step. The database is a single SQLite file created by `migrate`.

## Notes and limits

- It is the Django development server, not a production deployment: `DEBUG = True` and `ALLOWED_HOSTS` is empty, so it only answers on your own machine.
- The result is stored in the Django session, which is why the page remembers the last round. Clearing cookies resets it.
- `db.sqlite3` and `venv/` are ignored by git and are recreated on demand.
