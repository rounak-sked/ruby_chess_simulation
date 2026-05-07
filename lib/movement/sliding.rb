module Sliding
  def moves_in_directions(board, directions)
    moves = []

    directions.each do |dx, dy|
      current_row = position.row
      current_col = position.col

      loop do
        current_row += dx
        current_col += dy

        pos = Position.new(current_row, current_col)

        break unless pos.valid?

        piece = board.piece_at(pos)

        if piece.nil?
          moves << pos
        elsif enemy?(piece)
          moves << pos
          break
        else
          break
        end
      end
    end

    moves
  end
end