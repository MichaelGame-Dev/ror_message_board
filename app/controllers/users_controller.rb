class UsersController < ApplicationController
  before_action :set_user, only: %i[ show ]
  before_action :set_current_user, only: %i[ edit update destroy]
  def index
  end

  def show
    # @user = User.first
    @posts = @user.posts.order(created_at: :desc).limit(15)
    @comments = @user.comments.includes(:post).order(created_at: :desc).limit(15)
    @combined_activities = (@posts + @comments).sort_by!(&:created_at).reverse!.first(15)
  end

  def new
  end

  def create
  end

  def edit
  end

  def update
  end

  def destroy
  end
  private
  def set_user
    @user = User.find(params[:id])
  end
  def set_current_user
    @user = Current.user
  end
end
