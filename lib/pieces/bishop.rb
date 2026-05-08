class Bishop < Piece
  include Sliding

  DIRECTIONS = [
    [1, 1],
    [1, -1],
    [-1, 1],
    [-1, -1]
  ]

  def valid_moves(board)
    moves_in_directions(board, DIRECTIONS)
  end

  def symbol
    color == :white ? "B" : "b"
  end
end