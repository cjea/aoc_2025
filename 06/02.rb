def gather(nums, op)
    if op == '+'
      return nums.inject(0) { |acc, num| acc + num }
    else
      return nums.inject(1) { |acc, num| acc * num }
    end
end

def vertical(rows, op_idx, width)
  out = []
  op_idx.upto(op_idx+width-1) do |col|
    out << rows.inject("") do |acc, row|
        acc + row[col].strip
    end.to_i
  end

  return out
end

def index_ops(op_line)
  return op_line.split("").inject([[], 0]) do |acc, char|
    acc[0] += [acc[1]] unless char == " "
    acc[1] += 1

    acc
  end.first
end

def main
  lines = File.read("input.txt").split("\n")
  rows = lines[0...-1]
  op_line = lines.last
  op_indexes = index_ops(op_line)

  num_ops = op_indexes.size
  total = 0
  0.upto(num_ops-1).each do |i|
    op_index = op_indexes[i]
    next_op_idx = if i + 1 < num_ops
                  then op_indexes[i + 1]
                  else op_line.size + 1
                  end
    width = next_op_idx-1-op_index
    nums = vertical(rows, op_index, width)
    total += gather(nums, op_line[op_index])
  end


  p "Total: #{total}"
end

main

