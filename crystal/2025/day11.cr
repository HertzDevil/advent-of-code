require "../support"

solve do
  test <<-INPUT, 5
    aaa: you hhh
    you: bbb ccc
    bbb: ddd eee
    ccc: ddd eee fff
    ddd: ggg
    eee: out
    fff: out
    ggg: out
    hhh: ccc fff iii
    iii: out
    INPUT

  answer do |input|
    edges = input.each_line.to_h do |line|
      from, _, tos = line.partition(": ")
      {from, tos.split(' ')}
    end

    nodes = {"you" => 1}
    count = 0
    until nodes.empty?
      nodes2 = Hash(String, Int32).new { 0 }
      nodes.each do |from, n|
        edges[from]?.try &.each do |to|
          if to == "out"
            count += n
          else
            nodes2.update(to, &.+(n))
          end
        end
      end
      nodes = nodes2
    end
    count
  end
end

solve do
  test <<-INPUT, 2
    svr: aaa bbb
    aaa: fft
    fft: ccc
    bbb: tty
    tty: ccc
    ccc: ddd eee
    ddd: hub
    hub: fff
    eee: dac
    dac: fff
    fff: ggg hhh
    ggg: out
    hhh: out
    INPUT

  answer do |input|
    edges = input.each_line.to_h do |line|
      from, _, tos = line.partition(": ")
      {from, tos.split(' ')}
    end

    nodes = {"svr" => {1_i64, 0_i64, 0_i64, 0_i64}}
    count = 0_i64
    until nodes.empty?
      nodes2 = Hash(String, {Int64, Int64, Int64, Int64}).new { {0_i64, 0_i64, 0_i64, 0_i64} }
      nodes.each do |from, (n, nd, nf, ndf)|
        edges[from]?.try &.each do |to|
          if to == "out"
            count += ndf
          else
            nodes2.update(to) do |n2, nd2, nf2, ndf2|
              case to
              when "dac"
                {0_i64, n + n2 + nd + nd2, 0_i64, nf + nf2 + ndf + ndf2}
              when "fft"
                {0_i64, 0_i64, n + n2 + nf + nf2, nd + nd2 + ndf + ndf2}
              else
                {n + n2, nd + nd2, nf + nf2, ndf + ndf2}
              end
            end
          end
        end
      end
      nodes = nodes2
    end
    count
  end
end
