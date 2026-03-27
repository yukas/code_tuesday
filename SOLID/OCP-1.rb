# frozen_string_literal: true

class Otchet
  def initialize
  end

  def print
    "html"
  end

  def display
    "crt"
  end
  # ...
end

class JSONOtchet < Othet
  def print
    asd
    asd
    asd
    asd
    asd

    "json"
  end
end

class DiodOtchet < Otchet
  def display
    "diod"
  end
end

# routes
resource :client, :index # /client.html
resource :json_client, :index # /json_client.html

class Client
  def index
    otchet = Otchet.new
    otchet.print
  end
end

class JSONClient
  def index
    otchet = JSONOtchet.new
    otchet.print
  end
end
