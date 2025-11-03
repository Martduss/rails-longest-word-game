class GamesController < ApplicationController
  def new
    @letters = []
    alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ".chars
    @letters << alphabet.sample(1) while 10 > @letters.size


  end

  def score
    @guess = params[:word]
    @letters = params[:letters]
    @url = "https://dictionary.lewagon.com/#{@guess}"
    words_serialized = URI.parse(@url).read
    @words = JSON.parse(words_serialized)

    # Le mot ne peut pas être créé à partir de la grille d’origine
    if @guess.upcase.chars.all? { |letter| @letters.gsub(" ","").chars.count(letter) >= @guess.upcase.chars.count(letter) }
      if @words["found"]
        return @message = "Congratulations! #{@guess} is a valid English word!"
      else
        return @message = "Sorry but #{@guess} does not seem to be a valid English word...."
      end
    else
      return @message = "Sorry but #{@guess} can't be build out of #{@letters}.gsub(" ",",")"
    end
    # Le mot est valide d’après la grille, mais ce n’est pas un mot anglais valide.
  end
end
