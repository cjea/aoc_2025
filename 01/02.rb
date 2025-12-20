INSTRUCTIONS = { "L" => :-, "R" => :+ }

def parse_line(line)
  return [INSTRUCTIONS[line[0]], line[1..-1].to_i]
end

def lines
  File.read("input.txt").split("\n").map(&method(:parse_line))
end

START = 50

def main
  zeros = 0
  lines.inject(START) do |acc, cur|
    zeros += cur[1] / 100

    dials = cur[1] % 100
    n = acc.send(cur.first, dials)
    m = n % 100

    crossed = acc != 0 && n != m
    landed = dials != 0 && m == 0
    zeros += 1 if crossed || landed

    m
  end

    puts "Zeros: #{zeros}"
end

main
