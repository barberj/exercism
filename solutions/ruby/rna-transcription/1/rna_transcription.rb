class Complement
  VERSION = 2

  DNA_RNA_MAP = {
    'G' => 'C',
    'C' => 'G',
    'T' => 'A',
    'A' => 'U'
  }

  def self.of_dna(nucleotides)
    nucleotides.
      chars.
      flat_map { |nucleotide| DNA_RNA_MAP.fetch(nucleotide) }.
      join
  rescue KeyError
    raise ArgumentError
  end

  def self.of_rna(nucleotides)
    nucleotides.
      chars.
      flat_map { |nucleotide| DNA_RNA_MAP.invert.fetch(nucleotide) }.
      join
  rescue KeyError
    raise ArgumentError
  end
end