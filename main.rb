
require_relative 'life_event'
require_relative 'event_router'
require_relative 'console_handler'
require_relative 'file_handler'
require_relative 'sqlite_handler'

# ── Wiring ─────────────────────────────────────────────────────────────────────
router = EventRouter.new
router.register(ConsoleHandler.new)
router.register(FileHandler.new("events.log"))
router.register(SQLiteHandler.new("events.db"))

# ── Event type menu options ────────────────────────────────────────────────────
EVENT_TYPES = {
  "1" => "WORK",
  "2" => "STUDY",
  "3" => "EXERCISE",
  "4" => "MEAL"
}

# ── Helper: prompt for a non-empty string ─────────────────────────────────────
def ask(prompt)
  print prompt              
  input = gets.chomp       
  input.empty? ? ask(prompt) : input  
end

# ── Menu loop ─────────────────────────────────────────────────────────────────

loop do
  puts "\n=== LifeTrack ==="
  puts "1. Log a work session"
  puts "2. Log a study session"
  puts "3. Log an exercise session"
  puts "4. Log a meal"
  puts "5. Exit"
  print "\nChoose an option: "

  choice = gets.chomp

  break if choice == "5"   

  unless EVENT_TYPES.key?(choice)
    puts "Invalid choice. Please enter 1–5."
    next  
  end

  type        = EVENT_TYPES[choice]
  description = ask("Description: ")
  
  duration = loop do
  input = ask("Duration (minutes): ")
  num = input.to_i
  break num if num > 0
  puts "Please enter a number greater than 0 (e.g. 45)"
end
  event = LifeEvent.new(type, description, duration)

  router.dispatch(event)
end

puts "\nGoodbye! Your sessions have been saved to events.log and events.db."