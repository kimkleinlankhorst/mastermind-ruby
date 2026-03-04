COLORS = %w[blue green yellow red orange purple].freeze
NR_OF_GUESSES = 8

require_relative 'code'

# Class for the actual game to be played
class Game
  def initialize
    @guesses_made = 0
    @secret_code = []
    @guessed_codes = []
  end

  attr_accessor :secret_code

  def set_secret_code
    puts 'A secret code is set by the computer'
    colors = "#{COLORS.sample} #{COLORS.sample} #{COLORS.sample} #{COLORS.sample}"
    @secret_code = Code.new(colors)
  end

  def make_guess
    @guesses_made += 1
    puts "Please enter your guess, four colors seperated by a space.\nChoose from #{COLORS}"
    guessed_colors = gets.chomp
    guess_code = Code.new(guessed_colors)
    @guessed_codes.append(guess_code)
    puts "Nr of guesses made: #{@guesses_made} of 8"
    check_guess(guess_code)
  end

  # NOW blue blue blue blue on blue yellow yellow blue results
  # in 2 red AND two white, the white shouldn't show up!
  def check_guess(guess_code)
    red_pegs = 0
    white_pegs = 0
    secret_code_not_red = secret_code.colors
    guess_not_red = [] # variable that contains the pins that are not right color right place

    guess_code.colors.each_with_index do |color, i|
      if color == secret_code.colors[i]
        secret_code_not_red[i] = ' '
        red_pegs += 1
      else
        guess_not_red.append(color)
      end
    end

    guess_not_red.each { |c| white_pegs += 1 if secret_code_not_red.include?(c) }

    puts "White pegs: #{white_pegs}"
    puts "Red pegs: #{red_pegs}"
  end
end

game = Game.new
game.set_secret_code
puts game.secret_code
game.make_guess
