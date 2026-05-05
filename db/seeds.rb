# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Clearing existing books..."
Book.delete_all

puts "Seeding books..."

books = [
  {
    title: "Atomic Habits",
    author: "James Clear",
    isbn: "9780735211292",
    description: "A practical guide to building good habits and breaking bad ones.",
    language: "English",
    cover_image: "https://example.com/atomic.jpg"
  },
  {
    title: "Deep Work",
    author: "Cal Newport",
    isbn: "9781455586691",
    description: "Focus without distraction to achieve high productivity.",
    language: "English",
    cover_image: "https://example.com/deepwork.jpg"
  },
  {
    title: "Clean Code",
    author: "Robert C. Martin",
    isbn: "9780132350884",
    description: "A handbook of agile software craftsmanship.",
    language: "English",
    cover_image: "https://example.com/cleancode.jpg"
  },
  {
    title: "The Alchemist",
    author: "Paulo Coelho",
    isbn: "9780061122415",
    description: "A journey of self-discovery and dreams.",
    language: "English",
    cover_image: "https://example.com/alchemist.jpg"
  },
  {
    title: "Rich Dad Poor Dad",
    author: "Robert Kiyosaki",
    isbn: "9781612680194",
    description: "What the rich teach their kids about money.",
    language: "English",
    cover_image: "https://example.com/richdad.jpg"
  },
  {
    title: "Think and Grow Rich",
    author: "Napoleon Hill",
    isbn: "9781585424337",
    description: "Classic book on wealth mindset and success.",
    language: "English",
    cover_image: "https://example.com/think.jpg"
  },
  {
    title: "Ikigai",
    author: "Héctor García",
    isbn: "9780143130727",
    description: "The Japanese secret to a long and happy life.",
    language: "English",
    cover_image: "https://example.com/ikigai.jpg"
  },
  {
    title: "Sapiens",
    author: "Yuval Noah Harari",
    isbn: "9780062316097",
    description: "A brief history of humankind.",
    language: "English",
    cover_image: "https://example.com/sapiens.jpg"
  }
]

books.each do |book|
  Book.create!(book)
end

puts "Seeded #{Book.count} books ✅"
