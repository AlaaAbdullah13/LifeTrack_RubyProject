# EventRouter is the Observer (publisher) in the Observer pattern.
# Registered handlers are the observers (subscribers).
#
# When dispatch(event) is called, ALL registered handlers fire simultaneously.
# The router never knows which specific handlers are registered — it only
# knows they all respond to handle(event). This is the key to:
#
#   D — Dependency Inversion: @handlers holds Handler objects (the abstraction).
#       Search this entire file for "ConsoleHandler", "FileHandler", "SQLiteHandler" — zero results.
#   O — Open/Closed: to add a new output, you create a new file and register it in main.rb.
#       You NEVER open this file. It is closed for modification.

require_relative 'handler'

class EventRouter
  def initialize
    # @handlers is just a Ruby Array — equivalent to a Python list or JS array.
    # << is the append operator — same as .push() in JS or .append() in Python.
    @handlers = []
  end

  # register adds a handler to the list.
  # The only requirement: it must be a Handler subclass.
  # We check this at registration time so broken wiring fails early.
  def register(handler)
    unless handler.is_a?(Handler)
      raise ArgumentError, "#{handler.class.name} must inherit from Handler"
    end
    @handlers << handler
  end

  # dispatch is the core of the Observer pattern.
  # It calls handle(event) on every registered handler.
  #
  # .each is Ruby's forEach — it iterates the array and yields each element to the block.
  # |h| is the block parameter — h is each handler in turn.
  # Every handler fires. No handler knows the others exist.
  def dispatch(event)
    @handlers.each { |h| h.handle(event) }
  end
end