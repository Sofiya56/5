class Timer
  def self.measure(label = nil)
    start = Time.now
    result = yield
    duration = Time.now - start
    puts "#{label || 'Execution'} took #{duration.round(4)} seconds"
    result
  end
end
# Приклад використання:
Timer.measure("Heavy calculation") do
  sum = 0
  1_000_000.times { |i| sum += i }
  sum
end

