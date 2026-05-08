require_relative 'piece'
require_relative '../movement/stepping'

class Knight < Piece
  include Stepping

  DIRECTIONS = [
    [2,1],
    [2,-1],
    [-2,1],
    [-2,-1],
    [1,2],
    [1,-2],
    [-1,2],
    [-1,-2]
  ]

  def valid_moves(board)
    stepping_moves(board, DIRECTIONS)
  end

  def symbol
    color == :white ? "N" : "n"
  end
end
