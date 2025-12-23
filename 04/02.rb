ROLL = "@"

def read_blueprint
  return File.read("input.txt").split("\n")
end

def neighbor_coords(blueprint, row, col)
  coords = []
  [-1, 0, 1].each do |dr|
      [-1, 0, 1].each do |dc|
        nr = row+dr
        nc = col+dc
        next if nr < 0 || nr >= blueprint.size
        next if nc < 0 || nc >= blueprint[nr].size

        coords << [row+dr, col+dc] unless dr.zero? && dc.zero?
      end
  end

  return coords
end

def roll_at?(blueprint)
  return ->(coords) { blueprint[coords[0]][coords[1]] == ROLL }
end

def neighbor_rolls(blueprint, row, col)
  return neighbor_coords(blueprint, row, col).select(&roll_at?(blueprint)).size
end

def remove_rolls(plan)
  total = 0
  0.upto(plan.size - 1).each do |row|
    0.upto(plan[row].size - 1).each do |col|
      next unless plan[row][col] == ROLL

      if neighbor_rolls(plan, row, col) < 4
        total += 1
        plan[row][col] = '.'
      end
    end
  end

  return total
end

def main
  plan = read_blueprint
  total = 0
  removed = remove_rolls(plan)
  until removed.zero?
    total += removed  
    removed = remove_rolls(plan) 
  end

  p "Total: #{total}"
end

main
