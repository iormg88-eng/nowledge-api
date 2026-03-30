module Api
  module V1
    class PostsController < BaseController
      skip_before_action :authenticate!, only: [ :index, :show ]
      before_action :try_authenticate, only: [ :index, :show ]
      before_action :set_post, only: [ :show ]
      before_action :set_own_post, only: [ :update, :destroy ]

      # GET /api/v1/posts
      def index
        posts = Post.published
                    .includes(:user, :agris, :comments)
                    .order(created_at: :desc)
        if params[:q].present?
          q = params[:q].delete_prefix("#")
          posts = posts.where(
            "curiosity ILIKE :q OR trial ILIKE :q OR findings ILIKE :q OR :tag = ANY(tags)",
            q: "%#{q}%", tag: q
          )
        end
        render json: posts.map { |post| post_json(post) }
      end

      # GET /api/v1/posts/mine
      def mine
        posts = current_user.posts
                            .includes(:user, :agris, :comments)
                            .order(created_at: :desc)
        if params[:q].present?
          q = params[:q].delete_prefix("#")
          posts = posts.where(
            "curiosity ILIKE :q OR trial ILIKE :q OR findings ILIKE :q OR :tag = ANY(tags)",
            q: "%#{q}%", tag: q
          )
        end
        render json: posts.map { |post| post_json(post) }
      end

      # GET /api/v1/posts/:id
      def show
        render json: post_json(@post, detail: true)
      end

      # POST /api/v1/posts
      def create
        post = current_user.posts.build(post_params)
        if post.save
          render json: post_json(post), status: :created
        else
          render json: { errors: post.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PATCH /api/v1/posts/:id
      def update
        if @post.update(post_params)
          render json: post_json(@post)
        else
          render json: { errors: @post.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/posts/:id
      def destroy
        @post.destroy!
        head :no_content
      end

      private

      def set_post
        @post = Post.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Not found" }, status: :not_found
      end

      def set_own_post
        @post = current_user.posts.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Not found" }, status: :not_found
      end

      def post_params
        params.require(:post).permit(:curiosity, :trial, :findings, :status, tags: [])
      end

      def post_json(post, detail: false)
        json = {
          id: post.id,
          curiosity: post.curiosity,
          trial: post.trial,
          findings: post.findings,
          status: post.status,
          tags: post.tags,
          agris_count: post.agris.size,
          comments_count: post.comments.size,
          author: {
            id: post.user.id,
            supabase_uid: post.user.supabase_uid,
            name: post.user.name
          },
          created_at: post.created_at,
          updated_at: post.updated_at
        }

        if detail
          json[:result_logs] = post.result_logs.order(:created_at).map do |log|
            { id: log.id, body: log.body, created_at: log.created_at }
          end
          json[:comments] = post.comments.includes(:user).order(:created_at).map do |c|
            { id: c.id, body: c.body, author: { id: c.user.id, name: c.user.name }, created_at: c.created_at }
          end
        end

        json
      end
    end
  end
end
