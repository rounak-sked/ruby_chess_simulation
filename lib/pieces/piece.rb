class Piece
  attr_accessor :position
  attr_reader :color

  def initialize(color)
    @color = color
  end

  def valid_moves(board)
    []
  end

  def enemy?(other_piece)
    other_piece && other_piece.color != color
  end

  def symbol
    "?"
  end
end