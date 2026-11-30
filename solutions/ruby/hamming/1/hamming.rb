require 'pry'
class Hamming
  VERSION = 1

  def self.compute(strand_a, strand_b)
    raise ArgumentError if strand_a.size != strand_b.size

    nucleic_acids_a = strand_a.scan(/\w/)
    nucleic_acids_b = strand_b.scan(/\w/)

    nucleic_acids_a.zip(nucleic_acids_b).inject(0) do |distance, nucleic_acids|
      current_distance = if nucleic_acids.first != nucleic_acids.last
        1
      else
        0
      end

      distance + current_distance
    end
  end
end