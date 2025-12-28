BEAM = "S"
SPLITTER = "^"

def tachyon_manifold
  File.read("input.txt").split("\n")
end

def lookup(map, row, col)
  return map[row][col] if row < map.size

  return 1
end

def main
  map = tachyon_manifold
  entrance = map.first.index(BEAM)

  output = map.first.split("").map { nil }
  (map.size - 1).downto(0).each do |row_idx|
    program = map[row_idx]
    sz = program.size
    0.upto(sz - 1).each do |col_idx|
      next unless program[col_idx] == '.'

      output[col_idx] ||= lookup(map, row_idx+1, col_idx)
    end
    0.upto(sz - 1).each do |col_idx|
      next unless program[col_idx] == '^'

      output[col_idx] = output[col_idx-1] + output[col_idx+1]
    end
  end

  p "Total: #{output[entrance]}"
end

main
