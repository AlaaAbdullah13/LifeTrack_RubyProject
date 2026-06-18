# LifeEvent is a pure data class — it carries information about one logged event.
# It has NO logic, NO printing, NO file I/O. Just data. That is its single responsibility (S).
#
# attr_reader creates read-only getters for each field automatically.
# It is equivalent to writing:
#   def type;        @type;        end
#   def description; @description; end
#   def duration;    @duration;    end
#   def timestamp;   @timestamp;   end

class LifeEvent
  attr_reader :type, :description, :duration, :timestamp

  # initialize is Ruby's constructor — called automatically when you do LifeEvent.new(...)
  # The = Time.now gives timestamp a default value so callers don't have to pass it.
  def initialize(type, description, duration, timestamp = Time.now)
    @type        = type         # String  — e.g. "STUDY", "WORK", "EXERCISE", "MEAL"
    @description = description  # String  — e.g. "Deep work on Ruby SOLID principles"
    @duration    = duration     # Integer — minutes
    @timestamp   = timestamp    # Time    — when the event was logged
  end

  # to_s is Ruby's __str__ equivalent — called automatically by puts and string interpolation.
  # Every handler can call event.to_s and get a clean, formatted string.
  # Format: [2026-06-03 14:51] STUDY — Deep work on Ruby SOLID principles (45 min)
  def to_s
    "[#{@timestamp.strftime('%Y-%m-%d %H:%M')}] #{@type} — #{@description} (#{@duration} min)"
  end
end