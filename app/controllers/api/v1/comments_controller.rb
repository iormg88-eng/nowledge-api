module Api
  module V1
    class CommentsController < BaseController
      before_action :set_post
      before_action :set_comment, only: [ :destroy ]

      # GET /api/v1/posts/:post_id/comments
      def index
        comments = @post.comments.includes(:user).order(created_at: :asc)
        render json: comments.map { |c| comment_json(c) }
      end

      # POST /api/v1/posts/:post_id/comments
      def create
        comment = @post.comments.build(comment_params.merge(user: current_user))
        if comment.save
          render json: comment_json(comment), status: :created
        else
          render json: { errors: comment.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/posts/:post_id/comments/:id
      def destroy
        @comment.destroy!
        head :no_content
      end

      private

      def set_post
        @post = Post.find(params[:post_id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Not found" }, status: :not_found
      end

      def set_comment
        @comment = @post.comments.find_by!(id: params[:id], user: current_user)
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Not found" }, status: :not_found
      end

      def comment_params
        params.require(:comment).permit(:body)
      end

      def comment_json(comment)
        {
          id: comment.id,
          body: comment.body,
          author: {
            id: comment.user.id,
            name: comment.user.name
          },
          created_at: comment.created_at
        }
      end
    end
  end
end
