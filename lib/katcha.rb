# frozen_string_literal: true

require "faraday"
require "json"
require "cgi"
require "uri"

require_relative "katcha/version"
require_relative "katcha/captcha"

module Katcha
  class Error < StandardError; end
end
