class Hamming
  VERSION = 1

  def self.compute(strand_a, strand_b)
    raise ArgumentError if strand_a.size != strand_b.size

    strand_a.size.times.inject(0) do |distance, nucleic_acid_index|
      change = if strand_a[nucleic_acid_index] != strand_b[nucleic_acid_index]
        1
      else
        0
      end

      distance + change
    end
  end
end