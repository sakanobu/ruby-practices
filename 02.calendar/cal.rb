#!/usr/bin/env ruby
# frozen_string_literal: true

require 'date'
require 'optparse'

today = Date.today

param_y, param_m = ARGV.getopts('y:m:').values_at('y', 'm')

year = param_y.nil? ? today.year : param_y.to_i
month = param_m.nil? ? today.month : param_m.to_i

puts "      #{month}月 #{year}"

puts '日 月 火 水 木 金 土'

date = Date.new(year, month, 1)

print '   ' * date.wday

(date..Date.new(year, month, -1)).each do |d|
  print d.strftime('%e')
  separator = d.saturday? ? "\n" : ' '
  print separator
end
