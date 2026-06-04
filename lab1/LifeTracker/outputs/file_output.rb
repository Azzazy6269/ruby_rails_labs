require_relative "../interfaces/i_observer"

class FileOutput
  include IObserver

  Dir.mkdir("logs") unless Dir.exist?("logs")

  def update(event)
    File.open("logs/lifetrack_log.txt", "a") do |file|
      file.puts(
        "[#{event.timestamp.strftime("%Y-%m-%d %H:%M")}] #{event.type.upcase} — #{event.description} (#{event.duration} min)"
      )
    end
  end
end