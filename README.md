# LifeTrack

LifeTrack is a small Ruby command-line application for recording and managing life events. It demonstrates simple handler patterns for different persistence backends (console, file, SQLite).

## Features
- Record events using a simple Ruby data model.
- Swapable handlers: console, file, or SQLite-backed storage.
- Minimal, beginner-friendly codebase suitable for learning Ruby I/O and lightweight persistence.

## Prerequisites
- Ruby 2.5 or newer
- Bundler (optional, recommended for dependency management)
- For SQLite storage: the `sqlite3` gem

## Installation
1. (Optional) Create a project gemset or use a Ruby version manager (rbenv/rvm).
2. Install dependencies (if you plan to use SQLite):

```bash
gem install sqlite3
```

Or use Bundler (create a `Gemfile` with `gem 'sqlite3'` and run `bundle install`).

## Quick Start
From the project root, run:

```bash
ruby main.rb
```

The application will run in its default mode. See the `main.rb` file to change which handler is used (console, file, or SQLite).

## Usage Examples
- Console handler: interactively enter events via terminal prompts when `console_handler` is selected.
- File handler: events are appended to a file (check `file_handler.rb` to see the default path and format).
- SQLite handler: stores events in a SQLite database file. Basic schema (example):

```sql
CREATE TABLE IF NOT EXISTS life_events (
	id INTEGER PRIMARY KEY AUTOINCREMENT,
	title TEXT NOT NULL,
	description TEXT,
	created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

You can initialize the DB using the `sqlite3` CLI:

```bash
sqlite3 lifetrack.db < schema.sql
```

Adjust paths and filenames inside `sqlite_handler.rb` as needed.

## Project Structure
- `main.rb` — entry point / runner
- `handler.rb` — common handler interface and base behavior
- `console_handler.rb` — interactive console handler
- `file_handler.rb` — persists events to a file
- `sqlite_handler.rb` — persists events to SQLite
- `event_router.rb` — routes events to the configured handler
- `life_event.rb` — `LifeEvent` model (attributes and helpers)

## Development Notes
- The codebase is intentionally small and focused on demonstrating simple persistence options.
- To change the active handler, edit `main.rb` or modify the router in `event_router.rb`.
- Consider adding a `Gemfile` and `bundle exec` workflow if this project grows.

## Contributing
- Feel free to open issues or submit pull requests with improvements or bug fixes.
- Keep changes small and focused; include tests where appropriate.

## Author
Created for learning and demonstration purposes.
