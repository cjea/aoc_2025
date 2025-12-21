def battery_banks
  File.read("input.txt").split("\n")
end

def max_idx(bank, l, r)
  ret = l
  while l <= r
    ret = l if bank[l] > bank[ret]
    l += 1
  end

  return ret
end

def twelve_battery_max(bank)
  sz = bank.size
  total = 0
  l = 0
  12.downto(1) do |n|
    idx = max_idx(bank, l, sz - n)
    l = idx + 1
    total += bank[idx].to_i * 10**(n-1)
  end

  return total
end

def add_joltage(total, bank)
  return total + twelve_battery_max(bank)
end

def main
  start = 0
  fold = method(:add_joltage)
  p battery_banks.inject(start, &fold)
end

main
