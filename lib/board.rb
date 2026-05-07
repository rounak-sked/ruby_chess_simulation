class Board
  SIZE = 8

  attr_reader :grid

  def initialize
    @grid = Array.new(SIZE) { Array.new(SIZE) }
  end

  def place_piece(piece, position)
    grid[position.row][position.col] = piece
    piece.position = position
  end

  def piece_at(position)
    grid[position.row][position.col]
  end

  def move_piece(start_pos, end_pos)
    piece = piece_at(start_pos)

    raise "No piece found" unless piece

    grid[end_pos.row][end_pos.col] = piece
    grid[start_pos.row][start_pos.col] = nil

    piece.position = end_pos
  end
end