def red_tiles
  File
    .read("input.txt")
    .split("\n")
    .map { |line| line.split(",").reverse.map(&:to_i) }
end

def turn(p1, p2)
  r1 = p1.first; r2 = p2.first
  c1 = p1.last; c2 = p2.last
  raise "Points must be colinear" unless r1 == r2 || c1 == c2

  if r1 != r2
    return (if r2 < r1 then "U" else "D" end)
  elsif c1 != c2
    return (if c2 < c1 then "L" else "R" end)
  end

  raise "No turn: #{p1}, #{p2}"
end

CLOCKWISE = Set.new %w[UR RD DL LU]
COUNTER_CLOCKWISE = Set.new %w[UL LD DR RU]

# Clockwise tile path will return a negative number.
def direction(tiles)
  sz = tiles.size
  turns = 0
  buf = turn(tiles[0], tiles[1]) + turn(tiles[1], tiles[2]) 
  acc = ->() { turns += if CLOCKWISE.include? (buf) then -1 else 1 end }

  acc.()
  2.upto(sz-1).each do |idx|
    nxt = (idx + 1) % sz
    buf = buf[1] + turn(tiles[idx], tiles[nxt])
    acc.()
  end

  return turns
end

def mv(tile, *args)
  args.each do |dir|
    case dir
    when :up;    tile[0] -= 1
    when :down;  tile[0] += 1
    when :left;  tile[1] -= 1
    when :right; tile[1] += 1
    end
  end

  return tile
end

def outline_clockwise(tiles)
  out = []
  sz = tiles.size
  prev_dir = turn(tiles.last, tiles.first)
  dir = turn(tiles.first, tiles[1])
  peek_dir = nil
  0.upto(sz - 1).each do |idx|
    nxt = (idx+1) % sz
    peek = (idx+2) % sz
    tile_1 = tiles[idx].dup
    tile_2 = tiles[nxt].dup
    tile_3 = tiles[peek].dup
    peek_dir = turn(tile_2, tile_3)
    if dir == "R"
      mv(tile_1, :up)
      mv(tile_1, :left)   if prev_dir == "U"
      mv(tile_1, :right)  if prev_dir == "D"
      mv(tile_2, :up)
      mv(tile_2, :left)   if peek_dir == "U"
      mv(tile_2, :right)  if peek_dir == "D"
    elsif dir == "D"
      mv(tile_1, :right)
      mv(tile_1, :up)     if prev_dir == "L"
      mv(tile_1, :down)   if prev_dir == "R"
      mv(tile_2, :right)
      mv(tile_2, :down)   if peek_dir == "R"
      mv(tile_2, :up)     if peek_dir == "L"
    elsif dir == "L"
      mv(tile_1, :down)
      mv(tile_1, :left)   if prev_dir == "U"
      mv(tile_1, :right)  if prev_dir == "D"
      mv(tile_2, :down)
      mv(tile_2, :left)   if peek_dir == "U"
      mv(tile_2, :right)  if peek_dir == "D"
    elsif dir == "U"
      mv(tile_1, :left)
      mv(tile_1, :down)   if prev_dir == "L"
      mv(tile_1, :up)     if prev_dir == "R"
      mv(tile_2, :left)
      mv(tile_2, :up)     if peek_dir == "R"
      mv(tile_2, :down)   if peek_dir == "L"
    end
    out << tile_1
    out << tile_2
    prev_dir = dir
    dir = peek_dir
  end

  return out
end

def hash_of_arrays; return Hash.new { |h, k| h[k] = [] } end

def main
  tiles = red_tiles
  clockwise = direction(tiles).negative?
  bounds = outline_clockwise(if clockwise then tiles else tiles.reverse end)
  h = hash_of_arrays
  0.upto(bounds.size - 2) do |idx|
    cur = bounds[idx]
    nxt = bounds[idx+1]
    next unless cur.first == nxt.first

    h[cur.first].push([cur.last, nxt.last].sort) 
  end

  sz = tiles.size
  total = 0
  0.upto(sz-2).each do |i|
    r1 = tiles[i]
    (i+1).upto(sz-1).each do |j|
      r2 = tiles[j]

      l = 1 + (r1.first-r2.first).abs
      w = 1 + (r1.last-r2.last).abs
      a = l * w
      next unless a > total

      rows = if r1[0] < r2[0] then (r1[0]..r2[0]) else (r2[0]..r1[0]) end
      cols = if r1[1] < r2[1] then (r1[1]..r2[1]) else (r2[1]..r1[1]) end
      crosses_bounds = h.keys.select(&rows.method(:include?)).any? do |row|
        h[row].any? do |span|
          (span.first <= cols.first && cols.first <= span.last) ||
          (span.first <= cols.last && cols.last <= span.last)
        end
      end
      next if crosses_bounds

      total = a
    end

  end

  p "Total: #{total}"
end

main
