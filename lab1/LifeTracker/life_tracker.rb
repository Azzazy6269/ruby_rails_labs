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