# frozen_string_literal: true

module UbConferenceCenter
  class Tax
    attr_reader :rate

    def initialize(rate)
      @rate = rate
    end

    def calculate(price)
      (price * rate).round
    end
  end
end
