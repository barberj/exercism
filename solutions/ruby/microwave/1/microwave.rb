=begin
Write your code for the 'Microwave' exercise in this file. Make the tests in
`microwave_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/microwave` directory.
=end

class Microwave
  def timer
    smart_display = []
    _remainder = 0
    
    @buttons_reversed.each_with_index do |digit, index|
      digit += _remainder
      _remainder = 0

      if digit >=6 && index != 0
        _remainder = 1
        smart_display.unshift(digit - 6)
      else
        smart_display.unshift(digit)
      end

      smart_display.unshift(":") if index % 2 == 1
    end

    smart_display.unshift(_remainder) if _remainder > 0

    smart_display.join.sub(/\A:+/, "")
  end

  private

  def initialize(buttons)
      # persist the buttons in reverse order so we can iterate
      # carrying over any remainder into the next place holder
      # 90 Minutes can become 1:30
     @buttons_reversed = buttons.to_s.rjust(4,"0").chars.reverse.map(&:to_i)
  end
end