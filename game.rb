COLORS = %w[blue green red yellow cyan magenta].freeze
NR_OF_GUESSES = 8

require_relative 'code'

# Class for the actual game to be played
class Game
  def initialize
    @code_cracked = false
    @guesses_made = 0
    @secret_code = []
    @guessed_codes = []
  end

  attr_reader :secret_code

  def set_secret_code
    puts 'A secret code is set by the computer'
    colors = Array.new(4) { COLORS.sample }
    @secret_code = Code.new(colors)
  end

  def make_guess
    print "Guess #{@guesses_made}: "
    guessed_colors = gets.chomp
    splitted_colors = guessed_colors.split(' ')
    if splitted_colors.any? { |color| !COLORS.include?(color) }
      puts 'INVALID INPUT, TRY AGAIN'
      return
    end
    guess_code = Code.new(splitted_colors)
    @guesses_made += 1
    puts guess_code
    @guessed_codes << guess_code
    check_guess(guess_code)
  end

  def check_guess(guess_code)
    red_pegs = 0
    white_pegs = 0
    secret_code_not_red = secret_code.colors.clone
    guess_not_red = [] # variable that contains the pins that are not right color right place

    guess_code.colors.each_with_index do |color, i|
      if color == secret_code.colors[i]
        secret_code_not_red[i] = nil
        red_pegs += 1
      else
        guess_not_red << color
      end
    end

    guess_not_red.each do |c|
      next unless (idx = secret_code_not_red.index(c))

      # if c is found in the secret code which was not right location already
      white_pegs += 1
      secret_code_not_red[idx] = nil # remove it so this color won't be counted again
    end

    @code_cracked = true if red_pegs == 4

    puts "White pegs: #{white_pegs}    Red pegs: #{red_pegs}\n"
  end

  def play
    set_secret_code
    puts "Please enter your guess, four colors seperated by a space.\nChoose from #{COLORS}"

    make_guess while @guesses_made < NR_OF_GUESSES && !@code_cracked
    return 'YOU WON' if @code_cracked

    "GAME OVER... THE SECRET CODE WAS: #{secret_code}"
  end
end

game = Game.new
puts game.play
