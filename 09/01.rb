def red_tiles
  File
    .read("input.txt")
    .split("\n")
    .map { |line| line.split(",").reverse.map(&:to_i) }
end

def main
  reds = red_tiles
  sz = reds.size
  total = 0
  0.upto(sz-2).each do |i|
    r1 = reds[i]
    (i+1).upto(sz-1).each do |j|
      r2 = reds[j]
      l = 1 + (r1.first-r2.first).abs
      w = 1 + (r1.last-r2.last).abs
      a = l * w
      total = a if a > total
    end
  end
  p "Total: #{total}"
end

main

