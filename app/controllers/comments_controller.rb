class CommentsController < ApplicationController
  allow_unauthenticated_access only: %i[ show ]
  before_action :set_post
  before_action :set_comment, only: %i[ edit update destroy]
  def new

    # @post = Post.find(params[:post_id])
    @comment = @post.comments.build
  end

  def show
  end

  def create
    @comment = @post.comments.build(comment_params)
    # @post = Post.find(params[:post_id])
    # @comment = Comment.new(comment_params)
    @comment.user = Current.user
    if @comment.save
      redirect_to @post, notice: 'Comment was successfully created.'
    else
      # Handle validation errors, re-render the post show page with errors
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  Rails.logger.debug "Post ID: #{params[:post_id]}, Comment ID: #{params[:id]}"

    # @comment = Comment.comment_params
  end

  def update
    if @comment.update(comment_params)
      redirect_to @comment.post, notice: 'comment was updated'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
   @comment.destroy
    redirect_to @post, notice: 'Comment was successfully deleted.'
  end
private
  def set_comment

    # @comment = Post.comment.find(params[:id])
 @comment = @post.comments.find(params[:id])

    # Optional: ensure only the comment owner can edit
    unless @comment.user == Current.user
      redirect_to @post, alert: 'You can only edit your own comments.'
    end
  end
def set_post
    @post = Post.find(params[:post_id])
  end
  def comment_params
    params.require(:comment).permit( :body)
  end
end
