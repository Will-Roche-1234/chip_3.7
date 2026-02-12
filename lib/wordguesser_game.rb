class WordGuesserGame
  # add the necessary class methods, attributes, etc. here
  # to make the tests in spec/wordguesser_game_spec.rb pass.

  # Get a word from remote "random word" service

  def initialize(word)
    @word = word
    @guesses = ''
    @wrong_guesses = ''
  end

  attr_accessor :word, :guesses, :wrong_guesses

  def guess(letter)
    raise ArgumentError if letter.nil?()
    raise ArgumentError if !(letter =~ /^[a-zA-Z]$/)
    letter = letter.downcase
    return false if @guesses.include?(letter)
    return false if @wrong_guesses.include?(letter)

    if @word.include?(letter)
      @guesses = @guesses + letter
    else
      @wrong_guesses = @wrong_guesses + letter
    end
  end

  def word_with_guesses
    result = ''
    for letter in @word.chars
      if @guesses.include?(letter)
        result = result + letter
      else
        result = result + '-'
      end
    end
    return result
  end

  def check_win_or_lose
    if word_with_guesses == @word
      return :win
    elsif @wrong_guesses.length > 6
      return :lose
    else
      return :play
    end
  end

  # You can test it by installing irb via $ gem install irb
  # and then running $ irb -I. -r app.rb
  # And then in the irb: irb(main):001:0> WordGuesserGame.get_random_word
  #  => "cooking"   <-- some random word
  def self.get_random_word
    require 'uri'
    require 'net/http'
    uri = URI('https://esaas-randomword-27a759b6224d.herokuapp.com/RandomWord') 
    Net::HTTP.start(uri.host, uri.port, use_ssl: true) do |http| 
      return http.post(uri, "").body
    end
  end
end
