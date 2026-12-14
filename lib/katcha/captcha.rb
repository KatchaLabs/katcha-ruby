# frozen_string_literal: true

module Katcha
  # Base class for validating and displaying captcha for Katcha.
  class Captcha
    attr_reader :site_key, :secret_key

    def initialize(site_key, secret_key)
      @site_key = site_key
      @secret_key = secret_key
    end

    def verify(challenge_id)
      raise ArgumentError, "challenge_id cannot be empty" if challenge_id.nil? || challenge_id.empty?

      verify_url = URI.parse(ENV.fetch("KATCHA_VERIFY_URL", ""))
      return false unless verify_url.is_a?(URI::HTTPS) && verify_url.host && verify_url.userinfo.nil?
      data = { site_key: @site_key, secret_key: @secret_key, challenge_id: challenge_id }

      response = Faraday.post(verify_url) do |req|
        req.headers["Content-Type"] = "application/json"
        req.options.timeout = 5
        req.body = data.to_json
      end

      response.status == 200 && !response.body.to_s.empty? && validate(response.body)
    rescue URI::InvalidURIError, Faraday::Error, JSON::ParserError
      false
    end

    # Parse and validate response body
    def validate(body)
      raise ArgumentError, "body cannot be empty" if body.nil? || body.empty?

      parsed = JSON.parse(body)

      parsed.is_a?(Hash) && parsed["success"] == true
    end

    # Print captcha HTML tag
    def display
      "<div class='katcha' data-site-key='#{CGI.escapeHTML(@site_key.to_s)}'></div>"
    end

    # Print API script tag
    def self.display_tag
      "<script src='https://widget.katcha.eu/1/api.js' async defer></script>"
    end
  end
end
