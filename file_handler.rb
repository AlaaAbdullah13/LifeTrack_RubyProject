# FileHandler — single responsibility: append the event to a log file.
#
# This class would only change if the file format or filename convention changes.
# It has no knowledge of ConsoleHandler, SQLiteHandler, or EventRouter.
#
# S — Single Responsibility: writes to file. Nothing else.
# L — Liskov Substitution: interchangeable with any other handler.

require_relative 'handler'

class FileHandler < Handler
  # We accept the log file path in the constructor so it's configurable.
  # Default is "events.log" in the current directory.
  def initialize(log_path = "events.log")
    @log_path = log_path
  end

  def handle(event)
    # File.open(path, mode) opens a file.
    # "a" = append mode — adds to the end without erasing what's there.
    #       Equivalent to Python's open(path, "a")
    #
    # The block form { |f| ... } automatically closes the file when the block ends.
    # This is Ruby's idiomatic way of ensuring resources are released — like Python's `with` statement.
    File.open(@log_path, "a") do |f|
      f.puts event.to_s   # writes the formatted event string followed by a newline
    end
  end
end