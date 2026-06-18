# Handler is the shared contract (interface) that every output must satisfy.
#
# Ruby has no formal `interface` keyword like Java or TypeScript.
# We simulate one with a base class that RAISES an error if a subclass
# forgets to implement the required method.
#
# This satisfies:
#   I — Interface Segregation: exactly one method, nothing extra
#   D — Dependency Inversion: EventRouter will depend on THIS class, never on concrete handlers
#   L — Liskov Substitution: any subclass can replace any other — they all have handle(event)

class Handler
  # handle(event) is the one method every output must implement.
  #
  # self.class.name resolves to the actual subclass name at runtime.
  # So if SQLiteHandler forgets to implement handle, the error message will say:
  #   "SQLiteHandler must implement handle(event)"
  #
  # This fails LOUDLY, not silently. A broken subclass crashes immediately.
  def handle(event)
    raise NotImplementedError, "#{self.class.name} must implement handle(event)"
  end
end