class PostsController < ApplicationController
  allow_unauthenticated_access only: %i[ index show ]
  before_action :set_post, only: %i[ show edit update destroy]
  before_action :set_current_user, only: %i[show edit update destroy new create ]
  def index
    @posts = Post.most_recent
  end

  def show
   puts "user: #{Current.user}"
   @score = @post.total_score
    # @comments = @post.comments.includes(:user)
  # rescue ActiveRecord::RecordNotFound
    # Handle the case where the post itself is not found
    # redirect_to root_path, alert: "Post not found."
  end
# end

  def new

    # @current_user = Current.user
    @post = Post.new
    # @post = @current_user.posts.build
    # if @post.save
    #         redirect_to @post, notice: "Post successfully created!"
    # else

    # end
  end

  def create
    # @current_user = Current.user
    # @post.user = Current.user # User.find(1)
    @post = @current_user.posts.build(post_params)
    # @post = User.post.build(post_params)
    if @post.save
      redirect_to @post
    else

      render :new, status: :unprocessable_entity
    end
  end

  def edit

  end

  def update
    if @post.save
      redirect_to @post
    else

      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
  end

  private
  def set_post
    @post = Post.find(params[:id])


  rescue ActiveRecord::RecordNotFound
    # Handle the case where the post itself is not found
    redirect_to root_path, alert: "Post not found."
  end

  def set_current_user
    # @current_user = Current.user
resume_session

    @current_user = Current.user
  # rescue ActiveRecord::RecordNotFound
    # Handle the case where the post itself is not found
    # redirect_to root_path, alert: "User not found."
  end
  def post_params
    params.require(:post).permit(:title, :body)
  end
end
