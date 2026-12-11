#!/usr/bin/env ruby

# frozen_string_literal: true

require 'date'
require 'optparse'

def create_calendar(year, month)
  calendar_lines = []
  target_date = Date.new(year, month)

  calendar_lines.push year_and_month_row(target_date)
  calendar_lines.push('日 月 火 水 木 金 土  ')
  calendar_lines.concat dates_rows(target_date)
  calendar_lines.push(' ' * 22) if calendar_lines.size == 6
  calendar_lines.push(' ' * 22) if calendar_lines.size == 7
  calendar_lines
end

def year_and_month_row(date)
  (' ' * 6) + "#{date.month}月 #{date.year}" + (' ' * 8) + (date.month < 10 ? ' ' : '')
end

def dates_rows(date)
  next_month_from_target_date = date.next_month
  beginning_date_of_target_month = Date.new(date.year, date.month)
  end_date_of_target_month = Date.new(next_month_from_target_date.year, next_month_from_target_date.month).prev_day

  dates_full_string = "#{' ' * 3 * beginning_date_of_target_month.wday}" \
    "#{(beginning_date_of_target_month..end_date_of_target_month).map { |d| d.strftime('%e ') }.join}" \
    "#{' ' * 3 * (6 - end_date_of_target_month.wday)}"

  dates_full_string.each_char.each_slice(21).map do |lines|
    "#{lines.join}" + ' '
  end
end

def parse_arguments(argv)
  params_y, params_m = OptionParser.getopts(argv, 'y:m:', symbolize_names: true).values_at(:y, :m)
  today = Date.today

  if params_y.nil? && params_m.nil?
    [today.year, today.month]
  elsif params_y.nil? && valid_month_value?(params_m)
    [today.year, params_m.to_i]
  elsif valid_year_value?(params_y) && valid_month_value?(params_m)
    [params_y.to_i, params_m.to_i]
  else
    raise ArgumentError
  end
end

def valid_year_value?(params_y)
  integer?(params_y.to_s) && (1970..2100).cover?(params_y.to_i)
end

def valid_month_value?(params_m)
  integer?(params_m.to_s) && (1..12).cover?(params_m.to_i)
end

def integer?(str)
  str.to_i.to_s == str
end

def highlight_current_date_color(calendar, day)
  calendar.map.with_index do |calendar_line, i|
    next calendar_line if i.zero? || i == 1

    calendar_line.gsub(/#{day}/, "\e[97;103m\\&\e[0m")
  end.to_a
end

def main
  begin
    year, month = parse_arguments(ARGV)
  rescue ArgumentError, OptionParser::ParseError
    puts '引数を確認してください。'
    exit(false)
  end

  today = Date.today
  calendar = create_calendar(year, month)

  if today.year == year && today.month == month
    puts highlight_current_date_color(calendar, today.day)
  else
    puts calendar
  end
end

if __FILE__ == $PROGRAM_NAME
  main
end
