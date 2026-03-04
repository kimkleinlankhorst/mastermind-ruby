# Object to represent color codes, takes a string with 4 colors, split
# by a space. Has an @colors attribute with an array with the 4 colors
class Code
  def initialize(colors)
    @colors = colors.split(' ')
  end
  attr_reader :colors

  def to_s
    padded = @colors.map { |c| c.ljust(6) }
    "| #{padded[0]} | #{padded[1]} | #{padded[2]} | #{padded[3]} |"
  end
end
