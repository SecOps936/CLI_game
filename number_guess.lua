-- number_guess.lua (Terminal-friendly Number Guessing Game)
math.randomseed(os.time())
local secret = math.random(1, 100)
local guess = nil
local attempts = 0

print("Welcome to the Number Guessing Game (1-100)")

while true do
    io.write("Enter your guess: ")
    io.flush()
    local input = io.read("*l")
    local num = tonumber(input)

    if not num then
        print("Please enter a valid number.")
    else
        guess = num
        attempts = attempts + 1

        if guess < secret then
            print("Too low! Try again.")
        elseif guess > secret then
            print("Too high! Try again.")
        else
            print("Correct! You guessed the number in " .. attempts .. " attempts.")
            break
        end
    end
end
