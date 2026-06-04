require_relative "life_event"
require_relative "life_tracker"

require_relative "outputs/console_output"
require_relative "outputs/file_output"
require_relative "outputs/statistics_output"

tracker = LifeTracker.new

# Register outputs
tracker.attach(ConsoleOutput.new)
tracker.attach(FileOutput.new)
tracker.attach(StatisticsOutput.new)

loop do
  puts "\n=== LifeTrack ==="
  puts "1. Log a work session"
  puts "2. Log a study session"
  puts "3. Log an exercise session"
  puts "4. Log a meal"
  puts "5. Exit"

  print "\nChoose an option: "
  choice = gets.chomp.to_i

  break if choice == 5

  event_types = {
    1 => "work",
    2 => "study",
    3 => "exercise",
    4 => "meal"
  }

  if event_types.key?(choice)
    print "Description: "
    description = gets.chomp

    print "Duration (minutes): "
    duration = gets.chomp.to_i

    tracker.log_event(
      event_types[choice],
      description,
      duration
    )

    puts "✓ Event logged."
  else
    puts "Invalid option."
  end
end