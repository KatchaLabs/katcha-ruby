<h1>
  <img src="https://docs.katcha.eu/brand/favicon.svg" width="80" />
  Katcha
  
  <!-- Badges -->



</h1>

Katcha library in Ruby


## Installation

Add this line to your application's Gemfile:

```ruby
gem 'katcha'
```

And then execute:

    $ bundle install

Or install it yourself as:

    $ gem install katcha

## Usage

```ruby
# Display script tag
Katcha::Captcha.display_tag # => <script src='https://widget...

# Initialize base class
katcha = Katcha::Captcha.new("your_site_key", "your_secret_key")

# Display captcha HTML tag
katcha.display # => <div class='katcha'...

# Verify challenge_id
katcha.verify("challenge_id") # => true or false
```

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake spec` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`.

## Contributing

Bug reports and pull requests are welcome on GitHub at https://docs.katcha.eu/plugins
