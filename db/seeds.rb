# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "🌱 Seeding database..."

# Idempotency: Clear existing data to avoid duplicates
Card.destroy_all
Board.destroy_all

# Create a Demo Board
board = Board.create!(
  title: "Sprint 42 Retrospective", 
  slug: "sprint-42"
)

puts "  Created Board: #{board.title}"

# Add initial cards
cards_data = [
  { content: "Shipped the new dark mode! 🌙", kind: :happy, votes: 5 },
  { content: "Fixed the critical bug in production quickly", kind: :happy, votes: 12 },
  { content: "Deployment pipeline was a bit flaky", kind: :sad, votes: 3 },
  { content: "Need more test coverage on the API", kind: :action, votes: 8 },
  { content: "Team lunch was great 🍕", kind: :happy, votes: 2 }
]

cards_data.each do |card|
  board.cards.create!(
    content: card[:content],
    kind: card[:kind],
    votes_count: card[:votes]
  )
end

puts "  Added #{cards_data.count} cards."
puts "✅ Done! Run 'bin/dev' to start the server."
