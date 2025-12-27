def main
  lines = File.read("input.txt").split("\n")
  rows = lines[0...-1].map { |raw| raw.split(" ").map(&:to_i) }
  ops = lines.last.split(" ")
  total = 0
  0.upto(ops.size-1).each do |idx|
    if ops[idx] == '+'
      total += rows.inject(0) { |acc, row| acc + row[idx] }
    else
      total += rows.inject(1) { |acc, row| acc * row[idx] }
    end
  end

  p "Total: #{total}"
end

main