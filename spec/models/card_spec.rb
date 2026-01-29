require 'rails_helper'

RSpec.describe Card, type: :model do
  let(:board) { Board.create(title: "Board") }

  it "is valid with content" do
    card = Card.new(content: "Something", board: board)
    expect(card).to be_valid
  end

  it "is invalid without content" do
    card = Card.new(content: nil, board: board)
    expect(card).not_to be_valid
  end

  it "defaults to happy kind" do
    card = Card.new(content: "News", board: board)
    expect(card.happy?).to be_truthy
  end
end
