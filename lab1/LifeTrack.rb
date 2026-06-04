module IObserver
  def update(event)
    raise NotImplementedError
  end
end

# Event object
class LifeEvent
  attr_reader :type, :description, :duration, :timestamp

  def initialize(type, description, duration)
    @type = type
    @description = description
    @duration = duration
    @timestamp = Time.now
  end
end

# Output 1: Console
class ConsoleOutput
  include IObserver

  def update(event)
    puts "[#{event.timestamp.strftime("%Y-%m-%d %H:%M")}] #{event.type.upcase} — #{event.description} (#{event.duration} min)"
  end
end

# Output 2: File
class FileOutput
  include IObserver

  def update(event)
    File.open("lifetrack_log.txt", "a") do |file|
      file.puts("[#{event.timestamp.strftime("%Y-%m-%d %H:%M")}] #{event.type.upcase} — #{event.description} (#{event.duration} min)")
    end
  end
end

# Output 3: Custom notification
class NotificationOutput
  include IObserver

  def update(event)
    puts "✓ Event logged successfully!"
  end
end

# Subject
class LifeTracker
  def initialize
    @observers = []
  end

  def attach(observer)
    @observers << observer
  end

  def notify(event)
    @observers.each do |observer|
      observer.update(event)
    end
  end

  def log_event(type, description, duration)
    event = LifeEvent.new(type, description, duration)
    notify(event)
  end
end

# -------------------------
# Main Program
# -------------------------

tracker = LifeTracker.new

tracker.attach(ConsoleOutput.new)
tracker.attach(FileOutput.new)
tracker.attach(NotificationOutput.new)

loop do
  puts "\n=== LifeTrack ==="
  puts "1. Log a work session"
  puts "2. Log a study session"
  puts "3. Log an exercise session"
  puts "4. Log a meal"
  puts "5. Exit"

  print "Choose an option: "
  choice = gets.chomp.to_i

  break if choice == 5

  types = {
    1 => "work",
    2 => "study",
    3 => "exercise",
    4 => "meal"
  }

  if types.key?(choice)
    print "Description: "
    description = gets.chomp

    print "Duration (minutes): "
    duration = gets.chomp.to_i

    tracker.log_event(types[choice], description, duration)
  else
    puts "Invalid choice."
  end
end
