class PostsController < ApplicationController
  def index
    @posts = Post.page(params[:page])
  end

  def new
	  @post = Post.new
  end

  def create
	  @post = Post.new(params.require(:post).permit(:title, :body))
	  if @post.save
		  redirect_to posts_path, notice: 'Post was successfully created.'
	  else
		  render :new , notice: @post.errors
	  end
  end
end
