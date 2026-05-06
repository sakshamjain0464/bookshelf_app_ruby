require "redis"

class BookSearchService
  def self.search(query, language: nil, order: "asc")
    redis = Redis.new

    # ✅ cache ONLY by query
    cache_key = "search:#{query.downcase}"

    cached = redis.get(cache_key)

    results =
      if cached.present?
        puts "✅ Cache hit for #{query}"

        JSON.parse(cached)
      else
        puts "❌ Cache miss for #{query}"

        sphinx_results = SphinxSearchService.search(query)

        redis.set(cache_key, sphinx_results.to_json)
        redis.expire(cache_key, 7.days.to_i)

        sphinx_results
      end

    # 🔍 filter by language
    if language.present?
      results = results.select do |book|
        book["language"].to_s.downcase == language.downcase
      end
    end

    # ↕️ sort by title
    results = results.sort_by do |book|
      book["title"].to_s.downcase
    end

    results.reverse! if order == "desc"

    results
  end
end
