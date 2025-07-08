class ScoresController < ApplicationController
  before_action :set_scorable

  def index
  end

  def show
  end

  def new
  end

  # def upvote
  #   create_score(1)
  # end

  # def downvote
  #   create_score(-1)
  # end
  def create
    @score = @scorable.scores.find_or_initialize_by(user: Current.user)
    new_value = params[:value].to_i
    if @score.value == new_value
      @score.destroy
      redirect_back(fallback_location: root_path)
    else
      @score.value = new_value
      if @score.save
      redirect_back(fallback_location: root_path)
    else
      redirect_back(fallback_location: root_path, alert: "Unable to vote")
    end
    end
  end

  def edit

  end

  def update
  end

  # def destroy

  #   @score = @scorable.scores.find_by(user: Current.user)
  #  @score.destroy if @score  # Only destroy if it exists
  #   redirect_back(fallback_location: root_path)
  # end
  private
  def set_scorable
    if params[:post_id]
      @scorable = Post.find(params[:post_id])
    elsif params[:comment_id]
      @scorable = Comment.find(params[:comment_id])
    end
  end
end
