require 'rails_helper'

RSpec.describe "RetroFast Flow", type: :system do
  before do
    driven_by(:selenium, using: :headless_chrome, screen_size: [1400, 1400])
  end

  it "complete lifecycle: create board, add card, vote" do
    # 1. Visit Home
    visit root_path
    expect(page).to have_content("RetroFast")
    
    # 2. Create New Board
    click_on "Start New Board"
    expect(page).to have_content("Create a new board")
    
    fill_in "Title", with: "System Test Board"
    click_on "Create Board"
    
    # 3. Verify Board Created
    expect(page).to have_content("System Test Board")
    expect(page).to have_content("WAIT, WHAT?") # Uppercase via CSS
    
    # 4. Add a Card (Happy Column)
    within("#happy_cards_section") do
      find("form#new_card_happy input[type='text']").set("Integration tests are working!")
      click_on "+"
    end
    
    # 5. Verify Card Appears
    expect(page).to have_content("Integration tests are working!")
    
    # 6. Vote on Card
    card = Card.last
    within("#card_#{card.id}") do
        find("button.group\\/vote").click
    end
    
    # Verify vote count increased (might need wait/reload if tailored for hotwire check without sleep)
    # Ideally checking for updated text content
    expect(page).to have_text("1") # Assuming starts at 0
  end
end
