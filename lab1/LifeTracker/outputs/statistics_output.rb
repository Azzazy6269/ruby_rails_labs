require_relative "../interfaces/i_observer"

class StatisticsOutput
  include IObserver

  def initialize
    @stats = Hash.new(0)

    at_exit do
      print_summary
    end
  end

  def update(event)
    @stats[event.type] += 1
  end

  private

  def print_summary
    puts "\n=== Statistics Summary ==="

    if @stats.empty?
      puts "No events logged."
      return
    end

    @stats.each do |type, count|
      puts "#{type.capitalize}: #{count}"
    end
  end
end