class CommentsController < ApplicationController
  def create
    @idea = Idea.find(params[:idea_id])
    @comment = @idea.comments.build(comment_params)
    if @comment.save
      redirect_to @idea
    else
      redirect_to @idea, alert: "Comment not saved."
    end
  end

  private
  def comment_params
    params.require(:comment).permit(:body)
  end
end
