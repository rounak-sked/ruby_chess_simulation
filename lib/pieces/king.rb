require_relative 'piece'
require_relative '../movement/stepping'

class King < Piece
  include Stepping

  DIRECTIONS = [
    [1,0],
    [-1,0],
    [0,1],
    [0,-1],
    [1,1],
    [1,-1],
    [-1,1],
    [-1,-1]
  ]

  def valid_moves(board)
    stepping_moves(board, DIRECTIONS)
  end

  def symbol
    color == :white ? "K" : "k"
  end
end
