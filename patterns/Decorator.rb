class Printer
  def print
    raise NotImplementedError, "#{self.class} has not implemented method '#{__method__}'"
  end
end

class LaserPrinter < Printer
  def print
    "Laser print"
  end
end

class BWLaserPrinter
  def initialize(printer)
  end

  def additional
    "asasdasdW"
    printer.print
    "asdasd"
  end
end

class PrinterDecorator < Printer
  attr_accessor :printer

  def initialize(printer)
    @printer = printer
  end

  def print
    @printer.print
  end
end

class BWPrinterDecorator < PrinterDecorator
  def print
    output << "Start print in B&W"
    output << printer.print
    output << "End print in b&w"
  end
end

class ColorPrinterDecorator < PrinterDecorator
  def print
    output << "Start print in COLOR"
    output << printer.print
    output << "End print in COLOR"
  end
end

class AAAA
  def initialize(printer)
  end

  def qweqweqweqwe
    printer.asccac
  end
end

laser = LaserPrinter.new
laser.print

bw = BWPrinterDecorator.new(laser)
bw.print

bw = ColorPrinterDecorator.new(bw)
bw.print
