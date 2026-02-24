COLORS = %w[blue green yellow red orange purple].freeze
NR_OF_GUESSES = 8

require_relative 'code'

# Class for the actual game to be played
class Game
  def initialize
    @secret_code = []
    @guessed_codes = []
  end

  attr_accessor :secret_code

  def set_secret_code(first, second, third, fourth)
    @secret_code = Code.new(first, second, third, fourth)
  end
end

game = Game.new
game.set_secret_code('purple', 'blue', 'blue', 'purple')
p game
