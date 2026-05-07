class Position
  attr_reader :row, :col

  def initialize(row, col)
    @row = row
    @col = col
  end

  def ==(other)
    row == other.row && col == other.col
  end

  def valid?
    row.between?(0, 7) && col.between?(0, 7)
  end
end