require_relative 'piece'

class Pawn < Piece
  def valid_moves(board)
    moves = []

    direction = color == :white ? -1 : 1

    forward = Position.new(
      position.row + direction,
      position.col
    )

    if forward.valid? && board.piece_at(forward).nil?
      moves << forward
    end

    moves
  end

  def symbol
    color == :white ? "P" : "p"
  end
end
