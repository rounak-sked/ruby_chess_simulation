require_relative 'position'
require_relative 'pieces/rook'
require_relative 'pieces/knight'
require_relative 'pieces/bishop'
require_relative 'pieces/queen'
require_relative 'pieces/king'
require_relative 'pieces/pawn'

class Board
  SIZE = 8

  attr_reader :grid

  def initialize
    @grid = Array.new(SIZE) { Array.new(SIZE) }
  end

  def place_piece(piece, position)
    grid[position.row][position.col] = piece
    piece.position = position
  end

  def piece_at(position)
    grid[position.row][position.col]
  end

  def move_piece(start_pos, end_pos)
    piece = piece_at(start_pos)

    raise "No piece found" unless piece

    grid[end_pos.row][end_pos.col] = piece
    grid[start_pos.row][start_pos.col] = nil

    piece.position = end_pos
  end

  def render
    puts "  a b c d e f g h"

    SIZE.times do |row|
      print "#{SIZE - row} "

      SIZE.times do |col|
        piece = grid[row][col]
        print "#{piece_symbol(piece)} "
      end

      puts "#{SIZE - row}"
    end

    puts "  a b c d e f g h"
  end

  # =========================
  # ADD THIS METHOD HERE
  # =========================
  def setup
    # White pieces
    place_piece(Rook.new(:white), Position.new(7, 0))
    place_piece(Knight.new(:white), Position.new(7, 1))
    place_piece(Bishop.new(:white), Position.new(7, 2))
    place_piece(Queen.new(:white), Position.new(7, 3))
    place_piece(King.new(:white), Position.new(7, 4))
    place_piece(Bishop.new(:white), Position.new(7, 5))
    place_piece(Knight.new(:white), Position.new(7, 6))
    place_piece(Rook.new(:white), Position.new(7, 7))

    8.times do |col|
      place_piece(Pawn.new(:white), Position.new(6, col))
    end

    # Black pieces
    place_piece(Rook.new(:black), Position.new(0, 0))
    place_piece(Knight.new(:black), Position.new(0, 1))
    place_piece(Bishop.new(:black), Position.new(0, 2))
    place_piece(Queen.new(:black), Position.new(0, 3))
    place_piece(King.new(:black), Position.new(0, 4))
    place_piece(Bishop.new(:black), Position.new(0, 5))
    place_piece(Knight.new(:black), Position.new(0, 6))
    place_piece(Rook.new(:black), Position.new(0, 7))

    8.times do |col|
      place_piece(Pawn.new(:black), Position.new(1, col))
    end
  end

  private

  def piece_symbol(piece)
    return "." unless piece

    symbol =
      case piece
      when King then "K"
      when Queen then "Q"
      when Rook then "R"
      when Bishop then "B"
      when Knight then "N"
      when Pawn then "P"
      else "?"
      end

    piece.color == :white ? symbol : symbol.downcase
  end
end
