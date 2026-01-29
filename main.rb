# Variables
player_one = 'X' # X/O Default: X
player_two = 'O' # X/O Default: O
mode = 1 # Player/Computer Default: 1

# Functions
def request_mode
  while choice = gets.chomp
    return choice if %w[1 2].include?(choice)

    puts 'Invalid Entry: Please input either 1 or 2 to choose.'

  end
end

def request_symbol
  while choice = gets.chomp
    return choice if %w[X O].include?(choice)

    puts 'Invalid Entry: Please input either X or O to choose.'

  end
end

def choose_player_two(p1)
  if p1 == 'X'
    'O'
  else
    'X'
  end
end

# 1. Game start - Collect game setting data:
puts '###########################'
puts 'Welcome to CLI Tic Tac Toe!'
puts '###########################'
# 1a. Play against friend OR Play against computer
puts 'Please choose game mode:'
puts '1. Player vs Player'
puts '2. Player vs Computer'
mode = request_mode

puts 'You have chosen: Player vs Player' if mode == 1
puts 'You have chosen: Player vs Computer' if mode == 2

# 1b. IF versus player, ask for player 1's choice (X or O), and assign the other value to player 2 (e.t.c.)

puts 'Please choose which symbol you wish to play as (X or O):'
player_one = request_symbol
player_two = choose_player_two(player_one)

puts 'Brilliant choice! Now, let the games begin...'
puts '#############################################'

# 2. Roll a dice to choose who goes first

puts 'Rolling dice to choose who goes first'
puts 'Player 1 rolling dice...'
sleep(2)
p1_dice = rand(1..10)
puts "Player 1 rolls: #{p1_dice}"
puts 'Player 2 rolling dice...'
sleep(2)
p2_dice = rand(1..10)
puts "Player 2 rolls: #{p2_dice}"

if p1_dice > p2_dice
  puts 'Player 1 goes first!'
else
  puts 'Player 2 goes first!'
end

# 3. Print grid and ask for number (or provide answer from computer after detalay for thinking)

# 4. Then, print updated grid with X or O replacing the relevant number

# 5. Ask for next input from second player
