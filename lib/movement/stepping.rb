module Stepping
  def stepping_moves(board, directions)
    directions.filter_map do |dx, dy|
      pos = Position.new(position.row + dx, position.col + dy)

      next unless pos.valid?

      piece = board.piece_at(pos)

      pos if piece.nil? || enemy?(piece)
    end
  end
end