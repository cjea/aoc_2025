def read_ranges
  File.read("input.txt").split(",").map { |r| r.split("-").map(&:to_i) }
end

def char_freqs(s)
  positions = Hash.new { [] }
  s.split("").each_with_index { |c, i| positions[c] <<= i }

  return positions
end

def bad_id?(n)
  s = n.to_s
  sz = s.size
  pattern = ""
  1.upto(sz/2).each do |len|
    pattern += s[len-1] 
    next unless (sz%len).zero?

    reps = sz/len
    return true if reps >= 2 && s == pattern * reps
  end

  return false
end

def main
  total = 0
  read_ranges.each do |rng|
    (rng.first).upto(rng.last).each do |n|
      b = bad_id?(n)
      total += n if b
    end
  end

  p "Total is: #{total}"
end

main
