# Boursorama Article API – Ruby example (stdlib only)
# Usage: PILOTERR_API_KEY=your-key ruby article.rb
require "json"
require "net/http"
require "uri"

uri = URI("https://api.piloterr.com/v2/boursorama/article")
uri.query = URI.encode_www_form('query' => 'https://www.boursorama.com/actualite-economique/actualites/budget-le-senat-s-oppose-frontalement-au-gouvernement-sur-le-photovoltaique-84751d19109d7aec7830ef34820cff8f')

request = Net::HTTP::Get.new(uri)
request["x-api-key"] = ENV.fetch("PILOTERR_API_KEY")

response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 120) do |http|
  http.request(request)
end

abort "Piloterr error #{response.code}: #{response.body}" unless response.is_a?(Net::HTTPSuccess)

puts JSON.pretty_generate(JSON.parse(response.body))
