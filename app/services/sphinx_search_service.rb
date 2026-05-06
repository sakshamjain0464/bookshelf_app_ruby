require "mysql2"

class SphinxSearchService
  def self.search(query)
    client = Mysql2::Client.new(
      host: "127.0.0.1",
      port: 9306,
      username: "",
      password: "",
      ssl_mode: "DISABLED",
      secure_auth: false
    )

    escaped_query = Mysql2::Client.escape(query)

    sql = "SELECT * FROM books_all WHERE MATCH('#{escaped_query}*')"

    results = client.query(sql)

    puts "Sphinx search results for query: #{results.to_a}"

   Book.where(id: results.map { |row| row["id"] })
  end
end
