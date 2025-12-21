def read_ranges
  File.read("input.txt").split(",").map { |r| r.split("-").map(&:to_i) }
end

def merge_ranges(ranges)
  ret = []
  queue = ranges.sort_by { |r| r.first.to_i }
  while queue.first
    cur = queue.first

    while queue[1] && queue[1].first.to_i <= cur.last.to_i
      cur[1] = queue[1].last if cur[1].to_i < queue[1].last.to_i
      queue.delete_at 1
    end

    ret << cur
    queue.shift
  end

  return ret
end

def unmirror(n)
  tens = [Math.log10(n).to_i, 0].max

  return ((1.0*n) / 10**(tens)).to_i
end

def mirror(n)
  tens = Math.log10(n).to_i

  return n*10**(tens+1) + n
end

def main
  total = 0
  merge_ranges(read_ranges).each do |rng|
    h1 = unmirror(rng.first)
    n = mirror(h1)

    while n < rng.first
      h1 += 1
      n = mirror(h1)
    end

    while n <= rng.last
      total += n
      h1 += 1
      n = mirror(h1)
    end
  end

  p "Total is: #{total}"
end

main
