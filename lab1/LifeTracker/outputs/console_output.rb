require_relative "../interfaces/i_observer"

class ConsoleOutput
  include IObserver

  def update(event)
    puts "\n[#{event.timestamp.strftime("%Y-%m-%d %H:%M")}] #{event.type.upcase} — #{event.description} (#{event.duration} min)"
  end
end