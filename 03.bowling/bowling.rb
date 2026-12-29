#!/usr/bin/env ruby
# frozen_string_literal: true

TOTAL_SHOTS_TO_NINTH_FRAME = 18

scores = ARGV[0].split(',')
shots = []

scores.each do |s|
  if s == 'X'
    shots << 10
    shots << 0 if shots.size <= TOTAL_SHOTS_TO_NINTH_FRAME
  else
    shots << s.to_i
  end
end

frames = shots.each_slice(2).to_a

if frames.size == 11
  last_shot = frames.pop.first
  frames.last << last_shot
end

puts(frames.each_with_index.sum do |frame, i|
  next_frame, after_next_frame = frames[i + 1, 2]

  # 10 フレーム目、もしくは、オープンフレーム
  next frame.sum if i == 9 || frame.sum < 10

  # スペア
  next 10 + next_frame.first if frame.first != 10

  # ストライク
  if i == 8
    10 + next_frame.take(2).sum
  elsif next_frame.first == 10
    20 + after_next_frame.first
  else
    10 + next_frame.sum
  end
end)
