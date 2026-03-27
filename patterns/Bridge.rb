# Bridge Pattern Implementation

# Implementor interface
class WindowImplementor
  def draw_window
    raise NotImplementedError, 'Subclasses must implement draw_window'
  end

  def draw_button
    raise NotImplementedError, 'Subclasses must implement draw_button'
  end
end

# Concrete Implementors
class WindowsWindowImpl < WindowImplementor
  def draw_window
    puts 'Drawing window in Windows style'
  end

  def draw_button
    puts 'Drawing button in Windows style'
  end
end

class MacWindowImpl < WindowImplementor
  def draw_window
    puts 'Drawing window in Mac style'
  end

  def draw_button
    puts 'Drawing button in Mac style'
  end
end

class LinuxWindowImpl < WindowImplementor
  def draw_window
    puts 'Drawing window in Linux style'
  end

  def draw_button
    puts 'Drawing button in Linux style'
  end
end

# Factory to create implementors
class Factory
  def self.get_window
    case RUBY_PLATFORM
    when /win32/
      WindowsWindowImpl.new
    when /darwin/
      MacWindowImpl.new
    else
      LinuxWindowImpl.new
    end
  end
end

# Abstraction
class Window
  attr_reader :implementor

  def initialize
    @implementor = get_implementor
  end

  def draw
    @implementor.draw_window
  end

  private

  def get_implementor
    Factory.get_window
  end
end

# Refined Abstraction
class DialogWindow < Window
  def draw
    super
    @implementor.draw_button
    puts 'Dialog window ready'
  end
end

# Client code
puts '=== Bridge Pattern Demo ==='
puts "\nBasic Window:"
window = Window.new
window.draw

puts "\nDialog Window:"
dialog = DialogWindow.new
dialog.draw

puts "\nForcing different implementations:"
# Demonstrate with different implementations
implementations = [WindowsWindowImpl.new, MacWindowImpl.new, LinuxWindowImpl.new]
implementations.each_with_index do |impl, index|
  puts "\n--- Implementation #{index + 1} ---"
  window_with_impl = Window.new
  window_with_impl.instance_variable_set(:@implementor, impl)
  window_with_impl.draw
end
