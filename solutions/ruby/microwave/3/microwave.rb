=begin
Write your code for the 'Microwave' exercise in this file. Make the tests in
`microwave_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/microwave` directory.
=end

class Microwave
  def timer
    @time.strftime("%M:%S")
  end

  private

  def initialize(time)
    seconds = time % 100
    minutes_in_seconds = time/100 * 60
    @time = Time.at(seconds + minutes_in_seconds).utc
  end
end