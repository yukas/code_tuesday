class Shape
  def clone
  end
end

class Rectangle < Shape
  attr_accessor :width, :height

  def initialize(source: nil)
    return unless source

    @width = source.width
    @height = source.height
    @foo = source.instance_variable_get(:@foo)
  end

  def draw
    log
  end

  def clone
    Rectangle.new(source: self)
  end

  private

  attr_accessor :foo

  def log
    self.foo = "12"
  end
end

r1 = Rectangle.new
r1.width = 10
r1.height = 20
r1.draw

r2 = r1.clone
puts r2.inspect
