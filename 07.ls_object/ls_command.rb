# frozen_string_literal: true

class LsCommand
  COLUMNS = 3

  def initialize(show_all:, reverse_mode:, long_format:)
    @show_all = show_all
    @reverse_mode = reverse_mode
    @long_format = long_format
  end

  def main
    files = read_files
    files = files.map { |file| FileStat.new(file) }
    files = files.reverse if @reverse_mode
    return if files.empty?

    if @long_format
      LongFormat.new(files).print
    else
      print_column_format(files)
    end
  end

  private

  def read_files
    Dir.glob('*', @show_all ? File::FNM_DOTMATCH : 0).sort
  end

  def max_filename_length(files)
    files.map { |file| file.file_name.length }.max
  end

  def print_column_format(files)
    max_length = max_filename_length(files)
    rows = files.size.ceildiv(COLUMNS)

    matrix = to_matrix(files, rows)
    print_matrix(matrix, max_length)
  end

  def print_matrix(matrix, max_length)
    matrix.each do |row|
      row.each do |file|
        print file.file_name.ljust(max_length + 2) if file
      end
      puts
    end
  end

  def to_matrix(file_list, row_count)
    columns = file_list.each_slice(row_count).to_a

    max_rows = columns.map(&:size).max || 0

    columns.each do |column|
      (max_rows - column.size).times do
        column << nil
      end
    end

    columns.transpose
  end
end
