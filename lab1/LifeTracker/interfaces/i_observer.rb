module IObserver
  def update(event)
    raise NotImplementedError,
          "#{self.class} must implement update(event)"
  end
end