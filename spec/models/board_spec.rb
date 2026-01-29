require 'rails_helper'

RSpec.describe Board, type: :model do
  it "is valid with a title" do
    board = Board.new(title: "Retro 1")
    expect(board).to be_valid
  end

  it "is invalid without a title" do
    board = Board.new(title: nil)
    expect(board).not_to be_valid
  end

  it "can have many cards" do
    board = Board.create(title: "Retro")
    card1 = board.cards.create(content: "Good", kind: :happy)
    card2 = board.cards.create(content: "Bad", kind: :sad)
    
    expect(board.cards.count).to eq(2)
  end
end
