def battery_banks
  File.read("input.txt").split("\n")
end

def two_battery_max(bank)
  l = 0
  r = 1
  max_l = bank[l].to_i
  max_r = bank[r].to_i
  sz = bank.size

  while r < sz
    bl = bank[l].to_i
    br = bank[r].to_i
    if br > bl && r < sz-1
      max_l = br
      max_r = bank[r+1].to_i
      l = r
    elsif br > max_r
      max_r = br
    end
    r += 1
  end

  return max_l*10 + max_r
end

def add_joltage(total, bank)
  return total + two_battery_max(bank)
end

def main
  start = 0
  fold = method(:add_joltage)
  p battery_banks.inject(start, &fold)
end

main
