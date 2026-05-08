class Queen < Piece
  include Sliding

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
    moves_in_directions(board, DIRECTIONS)
  end

  def symbol
    color == :white ? "Q" : "q"
  end
end