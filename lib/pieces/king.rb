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
end
