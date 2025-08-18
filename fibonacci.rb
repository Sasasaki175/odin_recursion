def fibs(num)
  seq = []

  for i in 0..(num - 1) do
    seq << if seq.length == 0
             0
           elsif seq.length == 1
             1
           else
             seq[-1] + seq[-2]
           end
  end

  return seq
end

def fibs_rec(num)
  return [0] if num == 1
  return [0, 1] if num == 2
    
  seq = fibs_rec(num - 1)
  seq << seq[-1] + seq[-2]

  return seq
end

p fibs(8)

p fibs_rec(8)