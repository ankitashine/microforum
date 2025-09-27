class IdeasController < ApplicationController
  def index
    @ideas = Idea.all.order(created_at: :desc)
  end

  def show
    @idea = Idea.find(params[:id])
    @comments = @idea.comments
    @comment = Comment.new
  end

  def new
    @idea = Idea.new
  end

  def create
    @idea = Idea.new(idea_params)
    if @idea.save
      redirect_to @idea
    else
      render :new
    end
  end

  private
  def idea_params
    params.require(:idea).permit(:title, :body)
  end
end

