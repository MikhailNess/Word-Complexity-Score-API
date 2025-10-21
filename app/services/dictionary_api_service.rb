# frozen_string_literal: true

require "net/http"
require "json"

class DictionaryApiService < ApplicationService
  BASE_URL = "https://api.dictionaryapi.dev/api/v2/entries/en"
  EMPTY_RESULT = { synonyms_count: 0, antonyms_count: 0, definitions_count: 0 }.freeze

  param :word, type: Types::String

  def call
    data = JSON.parse(Net::HTTP.get(URI("#{BASE_URL}/#{word.downcase}")))
    meanings = data.flat_map { |entry| entry["meanings"] || [] }

    {
      synonyms_count: count_unique(meanings, "synonyms"),
      antonyms_count: count_unique(meanings, "antonyms"),
      definitions_count: meanings.sum { |m| m.dig("definitions")&.size || 0 }
    }
  rescue
    EMPTY_RESULT
  end

  private

  def count_unique(meanings, key)
    meanings.flat_map { |m| m[key] || [] }.uniq.size
  end
end
