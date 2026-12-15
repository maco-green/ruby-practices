# frozen_string_literal: true

class LongFormat
  def initialize(files)
    @files = files
  end

  def print
    total = @files.map(&:blocks).sum
    puts "total #{total}"

    @files.each do |file|
      puts [
        file.file_mode,
        file.nlink.to_s.rjust(2),
        file.owner_name.ljust(10),
        file.group_name.ljust(6),
        file.size.to_s.rjust(4),
        file.mtime.strftime('%_m %e %H:%M'),
        file.file_name
      ].join(' ')
    end
  end
end
