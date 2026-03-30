module Api
  module V1
    class ResultLogsController < BaseController
      before_action :set_post
      before_action :set_result_log, only: [ :update ]

      # POST /api/v1/posts/:post_id/result_logs
      def create
        log = @post.result_logs.build(result_log_params.merge(user: current_user))
        if log.save
          render json: result_log_json(log), status: :created
        else
          render json: { errors: log.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PATCH /api/v1/posts/:post_id/result_logs/:id
      def update
        if @result_log.update(result_log_params)
          render json: result_log_json(@result_log)
        else
          render json: { errors: @result_log.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def set_post
        @post = Post.find(params[:post_id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Not found" }, status: :not_found
      end

      def set_result_log
        @result_log = @post.result_logs.find_by!(id: params[:id], user: current_user)
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Not found" }, status: :not_found
      end

      def result_log_params
        params.require(:result_log).permit(:body)
      end

      def result_log_json(log)
        {
          id: log.id,
          body: log.body,
          post_id: log.post_id,
          created_at: log.created_at,
          updated_at: log.updated_at
        }
      end
    end
  end
end
