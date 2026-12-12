# frozen_string_literal: true

RSpec.describe Katcha do
  it "has a version number" do
    expect(Katcha::VERSION).not_to be nil
  end
end

RSpec.describe Katcha::Captcha do
  before do
    @site_key = "example_site_key"
    @secret_key = "example_secret_key"
    @katcha = Katcha::Captcha.new(@site_key, @secret_key)
    @good_response = "{\"success\": true}"
    @bad_response = "{\"status\": 404, \"message\": \"Challenge not exist\"}"
  end

  it "displays script tag" do
    script_tag = "<script src='https://widget.katcha.eu/1/api.js' async defer></script>"
    expect(Katcha::Captcha.display_tag).to eq(script_tag)
  end

  it "displays captcha html tag" do
    captcha = "<div class='katcha' data-site-key='#{@site_key}'></div>"
    expect(@katcha.display).to eq(captcha)
  end

  it "validates good response" do
    expect(@katcha.validate(@good_response)).to be(true)
  end

  it "validates bad response" do
    expect(@katcha.validate(@bad_response)).to be(false)
  end
end
