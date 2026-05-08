require_relative 'board'
require_relative 'player'
require_relative 'position'

class Game
  attr_reader :board

  def initialize
    @board = Board.new
    @board.setup

    @player_a = Player.new("Team A", :white)
    @player_b = Player.new("Team B", :black)

    @current_player = @player_a
  end

  def play
    loop do
      system("clear") || system("cls")

      display_header
      display_board
      display_turn_message

      print "Enter move (example: e2 e4) OR type 'exit': "

      input = gets.chomp.strip

      break if input.downcase == "exit"

      begin
        start_pos, end_pos = parse_input(input)

        piece = board.piece_at(start_pos)

        if piece.nil?
          puts "No piece found at starting position"
          pause
          next
        end

        if piece.color != @current_player.color
          puts "You can only move your own pieces"
          pause
          next
        end

        valid_moves = piece.valid_moves(board)

        unless valid_moves.include?(end_pos)
          puts "Invalid move for #{piece.class}"
          pause
          next
        end

        board.move_piece(start_pos, end_pos)

        switch_turn

      rescue => e
        puts "Error: #{e.message}"
        pause
      end
    end

    puts
    puts "Game Ended"
  end

  private

  def switch_turn
    @current_player =
      @current_player == @player_a ? @player_b : @player_a
  end

  def display_header
    puts
    puts "======================================="
    puts "        RUBY CHESS SIMULATION"
    puts "======================================="
    puts
    puts "Team A => WHITE Pieces (UPPERCASE)"
    puts "Team B => BLACK Pieces (lowercase)"
    puts
  end

  def display_turn_message
    puts
    puts "---------------------------------------"
    puts "Next Move: #{@current_player.name}"
    puts "---------------------------------------"
    puts
  end

  def display_board
    board.grid.each_with_index do |row, index|
      print "#{8 - index} "

      display_row = row.map do |piece|
        piece.nil? ? "." : piece.symbol
      end

      puts display_row.join(" ")
    end

    puts "  a b c d e f g h"
  end

  def parse_input(input)
    parts = input.split

    raise "Invalid input format" unless parts.length == 2

    start_pos = chess_to_position(parts[0])
    end_pos = chess_to_position(parts[1])

    [start_pos, end_pos]
  end

  def chess_to_position(chess_notation)
    column_map = {
      "a" => 0,
      "b" => 1,
      "c" => 2,
      "d" => 3,
      "e" => 4,
      "f" => 5,
      "g" => 6,
      "h" => 7
    }

    col = column_map[chess_notation[0].downcase]
    row = 8 - chess_notation[1].to_i

    position = Position.new(row, col)

    raise "Invalid board position" unless position.valid?

    position
  end

  def pause
    puts
    print "Press Enter to continue..."
    gets
  end
end