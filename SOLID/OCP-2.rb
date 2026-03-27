# frozen_string_literal: true

class Otchet
  def initialize(printer, displayer)
    @printer = printer
    @displayer = displayer
  end

  def print
    printer.print
  end

  def display
    displayer.display
  end
  # ...
end

class Printable
  def print
    raise StandardError
  end

  def sdf
  end
end

class HTMLPrinter < Printable
  def print
    'json'
  end
end

class JSONPrinter < Printable
  def print
    'json'
  end
end

# routes
resource :client, :index # /client.html
resource :json_client, :index # /json_client.html

class Client
  def index
    otchet = Otchet.new(Printer.new)
    otchet.print
  end
end

class JSONClient
  def index
    otchet = Otchet.new(JSONPrinter.new)
    otchet.print
  end
end
