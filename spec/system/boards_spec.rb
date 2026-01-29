require 'rails_helper'

RSpec.describe "Boards", type: :system do
  before do
    driven_by(:rack_test)
  end

  it "user creates a new board" do
    visit root_path
    click_on "New board"
    
    fill_in "Title", with: "My Retro"
    click_on "Create Board"
    
    expect(page).to have_content("My Retro")
    expect(page).to have_content("Wait, what?")
  end

  it "user creates a card on a board" do
    board = Board.create(title: "Retro Test")
    visit board_path(board)
    
    within("#happy_cards_section") do
      fill_in "card[content]", with: "Great job!"
      click_on "+"
    end
    
    expect(page).to have_content("Great job!")
    expect(board.cards.count).to eq(1)
  end
end
