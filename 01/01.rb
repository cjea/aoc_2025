INSTRUCTIONS = { "L" => :-, "R" => :+ }

def parse_line(line)
  return [INSTRUCTIONS[line[0]], line[1..-1].to_i]
end

START = 50

def main
  zeros = 0
  File.read("input.txt").split("\n").map(&method(:parse_line)).
    inject(START) do |acc, cur|
      acc = acc.send(*cur) % 100
      zeros += 1 if acc.zero?

      acc
    end

    puts "Zeroes: #{zeros}"
end

main

