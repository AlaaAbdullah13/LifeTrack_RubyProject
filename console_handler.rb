# ConsoleHandler — single responsibility: print the event to the terminal.
#
# This class would only change if the terminal output FORMAT changes.
# It has no knowledge of FileHandler, SQLiteHandler, or EventRouter.
#
# S — Single Responsibility: prints to terminal. Nothing else.
# L — Liskov Substitution: can replace any other handler in the router without breaking it.

require_relative 'handler'

class ConsoleHandler < Handler
  # < Handler means ConsoleHandler inherits from Handler (same as Python's class ConsoleHandler(Handler))
  # By implementing handle(event) here, we satisfy the contract.
  # If we removed this method, the parent's handle() would raise NotImplementedError.

  def handle(event)
    # event.to_s calls the to_s method we defined on LifeEvent
    # puts is Ruby's print-with-newline — equivalent to Python's print()
    puts "\n#{event}"        # prints the formatted event string
    puts "✓ Event logged."  # confirmation message
  end
end