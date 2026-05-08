require_relative 'piece'
require_relative '../movement/sliding'

class Rook < Piece
  include Sliding

  DIRECTIONS = [
    [1, 0],
    [-1, 0],
    [0, 1],
    [0, -1]
  ]

  def valid_moves(board)
    moves_in_directions(board, DIRECTIONS)
  end

  def symbol
    color == :white ? "R" : "r"
  end
end