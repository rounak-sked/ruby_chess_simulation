class Game
  attr_reader :board

  def initialize
    @board = Board.new
    @board.setup
    @current_turn = :white
  end

  def switch_turn
    @current_turn =
      @current_turn == :white ? :black : :white
  end

  def play
    loop do
      puts "#{@current_turn}'s turn"

      # Input handling

      switch_turn
    end
  end
end