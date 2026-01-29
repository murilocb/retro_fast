class CardsController < ApplicationController
  before_action :set_board

  def create
    @card = @board.cards.new(card_params)

    if @card.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @board }
      end
    else
      redirect_to @board, alert: "Failed to create card"
    end
  end

  def destroy
    @card = @board.cards.find(params[:id])
    @card.destroy
    
    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.remove(@card) }
      format.html { redirect_to @board }
    end
  end

  def edit
    @card = @board.cards.find(params[:id])
  end

  def update
    @card = @board.cards.find(params[:id])
    if @card.update(card_params)
      redirect_to @board, notice: "Card updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def vote
    @card = @board.cards.find(params[:id])
    @card.increment!(:votes_count)
    
    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.replace(@card) }
      format.html { redirect_to @board }
    end
  end

  private

  def set_board
    @board = Board.find(params[:board_id])
  end

  def card_params
    params.require(:card).permit(:content, :kind)
  end
end
