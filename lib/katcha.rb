# frozen_string_literal: true

require_relative "katcha/version"
require_relative "katcha/captcha"
require "faraday"
require "json"

module Katcha
  class Error < StandardError; end
end
