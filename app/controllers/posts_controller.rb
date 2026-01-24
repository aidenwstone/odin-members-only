class PostsController < ApplicationController
  before_action :authenticate_member!, only: [ :new, :create ]

  def index
  end

  def new
    @post = Post.new
  end

  def create
  end

  private

  def post_params
    params.expect(post: [ :title, :body, :member_id ])
  end
end
