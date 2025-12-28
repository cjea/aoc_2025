BEAM = "S"
SPLITTER = "^"

def tachyon_manifold
  File.read("input.txt").split("\n")
end

def main
  map = tachyon_manifold
  entrance = map.first.index(BEAM)
  splitters = Set.new([entrance])
  buffer = Set.new

  total = 0
  map[1..-1].each do |row|
    buffer.clear
    splitters.each do |idx|
      next unless row[idx] == SPLITTER

      total += 1
      splitters.delete idx
      buffer.add idx - 1
      buffer.add idx + 1
    end
    splitters.merge buffer
  end

  p "Total: #{total}"
end

main
