def parse_range(raw)
  parts = raw.split("-")

  return [parts.first.to_i, parts.last.to_i]
end

def db
  lines = File.read("input.txt").split("\n")
  idstart = lines.index("")
  return {
    ranges: lines[0...idstart].map(&method(:parse_range)),
    ids: lines[idstart+1..-1].map(&:to_i)
  }
end

def find_range(id); return ->(rng) { id >= rng.first && id <= rng.last } end
def id_fresh?(source, id); source[:ranges].find(&find_range(id)) end

def main
  source = db
  total = 0
  source[:ids].each do |id|
    total += 1 if id_fresh?(source, id)
  end

  p "Total: #{total}"
end

main
