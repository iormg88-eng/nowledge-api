module Api
  module V1
    class AgrisController < BaseController
      skip_before_action :authenticate!
      before_action :try_authenticate
      before_action :set_post

      # POST /api/v1/posts/:post_id/agris
      def create
        agri = @post.agris.build(user: current_user)
        if agri.save
          render json: { agris_count: @post.agris.count }, status: :created
        else
          render json: { errors: agri.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/posts/:post_id/agris
      def destroy
        agri = current_user ? @post.agris.find_by!(user: current_user) : nil
        if agri
          agri.destroy!
          render json: { agris_count: @post.agris.count }
        else
          render json: { error: "Not found" }, status: :not_found
        end
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Not found" }, status: :not_found
      end

      private

      def set_post
        @post = Post.find(params[:post_id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Not found" }, status: :not_found
      end
    end
  end
end
