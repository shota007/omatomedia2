class CommentsController < ApplicationController
  # コメントはアカウント必須。編集・削除は投稿者本人（または管理者）のみ
  before_action :require_login
  before_action :set_own_comment, only: [:edit, :update, :destroy]

def create
    @comment = current_user.comments.new(comment_params)
    if @comment.save
      redirect_to content_path(@comment.content, anchor: "comments"), notice: 'コメントを投稿しました'
    else
      redirect_to content_path(@comment.content, anchor: "comment-form"), alert: 'コメントの投稿に失敗しました'
    end
end

def edit
  @content = Content.find(@comment.content_id)
  @users = User.all
end

def update
  @content = Content.find(@comment.content_id)  
  if @comment.update(comment_params)
      redirect_to @content, success:'更新しました'
  else
      flash.now[:danger] = '失敗しました'
      render :edit
  end
end

def destroy
  @content = Content.find(@comment.content_id)
  @comment.destroy!
  redirect_to @content, anchor: "comments", status: :see_other, success: '削除しました' 
end

private

def set_own_comment
  @comment = Comment.find(params[:id])
  return if @comment.user_id == current_user.id || admin?
  redirect_to root_path, alert: "権限がありません"
end

def comment_params
  params.permit(:comment, :content_id)
end

end