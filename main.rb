CUBE_FACES = %w[F B L R U D]

MODIFIER_CUBE_CCW = "'"
MODIFIER_NONE = ""
MODIFIER_DOUBLE = "2"

SCRAMBLE_LENGTH = 19

def get_3x3x3_scramble(length)
  possible_modifiers = [MODIFIER_NONE, MODIFIER_CUBE_CCW, MODIFIER_DOUBLE]

  move_index = 0
  scramble = []
  while move_index < length
    move_face = CUBE_FACES.sample

    if move_index > 0
      while move_face == scramble[-1][0]
        move_face = CUBE_FACES.sample
      end
    end

    move = move_face + possible_modifiers.sample

    scramble.append(move)

    move_index += 1
  end
  
  return scramble.join(" ")
end

if ARGV[0] == "3"
  puts get_3x3x3_scramble(SCRAMBLE_LENGTH)
else
  puts "Usage: qsc 3" 
end