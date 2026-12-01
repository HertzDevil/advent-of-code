require "../support"

solve do
  test <<-INPUT, 186276
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    INPUT

  answer &.split
    .tally
    .to_a
    .sort_by!(&.last)
    .last(3)
    .product(&.first.to_i)
end

solve do
  test <<-INPUT, 193050
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    INPUT

  answer &.split
    .tally
    .to_a
    .sort_by!(&.last)
    .first(3)
    .product(&.first.to_i)
end
