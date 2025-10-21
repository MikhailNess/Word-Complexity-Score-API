# frozen_string_literal: true

class ComplexityCalculator < ApplicationService
  param :words, type: Types::Array.of(Types::String)

  def call
    words.each_with_object({}) do |word, results|
      data = DictionaryApiService.call(word)
      synonyms = data[:synonyms_count] || 0
      antonyms = data[:antonyms_count] || 0
      definitions = data[:definitions_count] || 0

      results[word] = definitions.zero? ? 0.0 : ((synonyms + antonyms).to_f / definitions).round(1)
    end
  end
end
