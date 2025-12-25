def parse_range(raw)
  parts = raw.split("-")

  return [parts.first.to_i, parts.last.to_i]
end

def db
  lines = File.read("input.txt").split("\n")
  idstart = lines.index("")
  ranges = lines[0...idstart].map(&method(:parse_range))
  compressed = compress_ranges ranges

  return { ranges: compressed, ids: lines[idstart+1..-1].map(&:to_i) }
end

def compress_ranges(ranges)
  queue = ranges.sort { |r1, r2| r1.first - r2.first }
  arr = []
  until queue.empty?
    cur = queue.first
    nxt = queue[1]
    while nxt && nxt.first <= cur.last
      cur[1] = nxt[1] if nxt[1] > cur[1]
      queue.delete_at(1)
      nxt = queue[1]
    end
    arr << queue.shift
  end

  arr
end

def main
  total = 0
  db[:ranges].each do |rng|
    total += rng.last + 1 - rng.first
  end

  p "Total: #{total}"
end

main
