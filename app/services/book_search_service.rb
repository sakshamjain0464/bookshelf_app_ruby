# app/services/book_search_service.rb
require "redis"
class BookSearchService
  def self.search(query)
    redis = Redis.new
    cache_key = "search:#{query}"

    cached = redis.get(cache_key)
    puts "Cache hit for query: #{query}"
    puts "Cached result: #{cached}"
    if cached
      results = JSON.parse(cached)
      if !results.empty?
        puts "Cached result is empty for query: #{query}"
      end
      return results
    end

    puts "Cache miss for query: #{query}"

    results = SphinxSearchService.search(query)

    redis.set(cache_key, results.to_json)
    redis.expire(cache_key, 7.days.to_i)

    results
  end
end
