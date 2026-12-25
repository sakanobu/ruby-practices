#!/usr/bin/env ruby
# frozen_string_literal: true

score = ARGV[0]
scores = score.split(',')
shots = []

TOTAL_SHOTS_TO_NINTH_FRAME = 18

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

point = 0

# 1 ~ 8 フレーム目
point += frames.each_cons(3).sum do |three_frames|
  current_frame, next_frame, next_next_frame = three_frames

  next current_frame.sum if current_frame.sum < 10

  next 10 + next_frame.first if current_frame.first != 10

  if next_frame.first == 10
    20 + next_next_frame.first
  else
    10 + next_frame.sum
  end
end

ninth_frame, tenth_frame = frames.drop(8)

# 9 フレーム目
point += if ninth_frame.sum < 10
           ninth_frame.sum
         elsif ninth_frame.first != 10
           10 + tenth_frame.first
         else
           10 + tenth_frame.take(2).sum
         end

# 10 フレーム目
point += tenth_frame.sum

puts point
