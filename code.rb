require 'colorize'

# Object to represent color codes, takes a string with 4 colors, split
# by a space. Has an @colors attribute with an array with the 4 colors
class Code
  def initialize(colors)
    @colors = colors.split(' ')
  end
  attr_reader :colors

  def to_s
    padded_colors = @colors.map { |c| c.ljust(6) }
    colored = @colors.map(&:to_sym)
    to_be_printed = "| #{padded_colors[0].colorize(colored[0])} |"
    to_be_printed += " #{padded_colors[1].colorize(colored[1])} |"
    to_be_printed += " #{padded_colors[2].colorize(colored[2])} |"
    to_be_printed + " #{padded_colors[3].colorize(colored[3])} |"
  end
end
