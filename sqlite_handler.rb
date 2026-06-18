# SQLiteHandler — single responsibility: persist the event to a SQLite database.
#
# Hard constraint satisfied: past sessions survive between runs.
# On next startup, all previous events are still in the database.
#
# S — Single Responsibility: writes to SQLite. Nothing else.
# L — Liskov Substitution: interchangeable with any other handler.

require_relative 'handler'
require 'sqlite3'   # the sqlite3 gem — install with: gem install sqlite3

class SQLiteHandler < Handler
  # We accept the database path in the constructor so it's configurable.
  def initialize(db_path = "events.db")
    @db = SQLite3::Database.new(db_path)   # creates the file if it doesn't exist
    create_table_if_needed                  # idempotent — safe to call every startup
  end

  def handle(event)
    # db.execute runs a SQL statement.
    # The ? placeholders are parameterized queries — they prevent SQL injection.
    # Values are passed as the second argument in the exact order of the ? marks.
    @db.execute(
      "INSERT INTO events (type, description, duration, timestamp) VALUES (?, ?, ?, ?)",
      [event.type, event.description, event.duration, event.timestamp.to_s]
    )
  end

  private

  # private means this method can only be called from inside this class.
  # It's a setup helper — not part of the public Handler contract.
  def create_table_if_needed
    # IF NOT EXISTS makes this idempotent — running it twice doesn't break anything.
    # This is why past sessions survive: the table persists across runs because
    # events.db is a file on disk, not an in-memory structure.
    @db.execute <<~SQL
      CREATE TABLE IF NOT EXISTS events (
        id          INTEGER PRIMARY KEY AUTOINCREMENT,
        type        TEXT    NOT NULL,
        description TEXT    NOT NULL,
        duration    INTEGER NOT NULL,
        timestamp   TEXT    NOT NULL
      )
    SQL
    # <<~SQL is a heredoc — Ruby's way of writing multi-line strings cleanly.
    # The ~ strips leading whitespace so indentation doesn't end up in the SQL string.
  end
end