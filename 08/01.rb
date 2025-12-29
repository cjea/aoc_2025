def junction_boxes
  File.read("input.txt").split("\n").map { |line| line.split(",").map(&:to_i) }
end

def distance_3d(p1, p2)
  x = (p1[0] - p2[0]).to_f
  y = (p1[1] - p2[1]).to_f
  z = (p1[2] - p2[2]).to_f

  return (x*x + y*y + z*z)**0.5
end

def main
  boxes = junction_boxes
  num_boxes = boxes.size
  box_handles = 0.upto(num_boxes - 1)
  circuits = box_handles.
    inject(Hash.new) { |acc, handle| acc[handle] = handle; acc }
  connections = box_handles.
    inject(Hash.new) { |acc, handle| acc[handle] = Set.new; acc }
  distances = box_handles.take(num_boxes-1).inject([]) do |acc, b|
    b1 = boxes[b]
    box_handles.drop(b+1).each do |b_prime|
      b2 = boxes[b_prime]
      acc << [distance_3d(b1, b2), b, b_prime]
    end
    acc
  end
  connect = ->(handle_1, handle_2) {
    connections[handle_1].add(handle_2)
    connections[handle_2].add(handle_1)

    old_circuit = circuits[handle_1]
    new_circuit = circuits[handle_2]
    circuits.keys.each do |handle|
      circuits[handle] = new_circuit if circuits[handle] == old_circuit
    end
  }

  distances
    .sort { |a, b| a.first <=> b.first }[0...num_boxes]
    .each { |task| connect[task[1], task[2]] }

  vals = circuits.values.inject(Hash.new) do |acc, circuit|
    acc[circuit] = (acc[circuit] || 0) + 1
    acc
  end

  p "Total: #{vals.values.sort.reverse[0...3].inject(&:*)}"
end

main
