require_relative 'board'
class Game
  attr_reader :board, :current_turn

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
      board.render
      puts "#{current_turn}'s turn"
      print "Enter move (e.g. e2 e4) or 'quit': "

      input = STDIN.gets
      break if input.nil?

      input = input.strip
      break if input.downcase == "quit"

      start_str, end_str = input.split

      unless start_str && end_str
        puts "Please enter a move like e2 e4"
        next
      end

      start_pos = parse_position(start_str)
      end_pos = parse_position(end_str)

      unless start_pos && end_pos
        puts "Invalid coordinates. Use files a-h and ranks 1-8."
        next
      end

      piece = board.piece_at(start_pos)

      unless piece
        puts "No piece at #{start_str}"
        next
      end

      unless piece.color == current_turn
        puts "That is not your piece"
        next
      end

      unless piece.valid_moves(board).include?(end_pos)
        puts "Illegal move"
        next
      end

      board.move_piece(start_pos, end_pos)
      switch_turn
    end
  end

  private

  def parse_position(input)
    match = input.match(/\A([a-h])([1-8])\z/i)
    return unless match

    col = match[1].downcase.ord - "a".ord
    row = Board::SIZE - match[2].to_i

    Position.new(row, col)
  end
end
