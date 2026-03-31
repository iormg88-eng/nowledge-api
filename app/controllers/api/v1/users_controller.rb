module Api
  module V1
    class UsersController < BaseController
      skip_before_action :authenticate!, only: [ :show ]

      # GET /api/v1/users/:id
      def show
        user = User.find(params[:id])
        posts = user.posts.published.includes(:agris, :comments).order(created_at: :desc)
        render json: {
          id: user.id,
          name: user.name,
          bio: user.bio,
          avatar_url: user.avatar_url,
          prefecture: user.prefecture,
          x_url: user.x_url,
          instagram_url: user.instagram_url,
          note_url: user.note_url,
          youtube_url: user.youtube_url,
          tiktok_url: user.tiktok_url,
          posts_count: posts.count,
          posts: posts.map { |post|
            {
              id: post.id,
              curiosity: post.curiosity,
              status: post.status,
              tags: post.tags,
              agris_count: post.agris.size,
              comments_count: post.comments.size,
              created_at: post.created_at
            }
          }
        }
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Not found" }, status: :not_found
      end

      # GET /api/v1/users/me
      def me
        render json: {
          id: current_user.id,
          name: current_user.name,
          bio: current_user.bio,
          avatar_url: current_user.avatar_url,
          prefecture: current_user.prefecture,
          x_url: current_user.x_url,
          instagram_url: current_user.instagram_url,
          note_url: current_user.note_url,
          youtube_url: current_user.youtube_url,
          tiktok_url: current_user.tiktok_url,
          role: current_user.role
        }
      end

      # PATCH /api/v1/users/me
      def update_me
        if current_user.update(user_params)
          render json: {
            id: current_user.id,
            name: current_user.name,
            bio: current_user.bio,
            avatar_url: current_user.avatar_url,
            prefecture: current_user.prefecture,
            x_url: current_user.x_url,
            instagram_url: current_user.instagram_url,
            note_url: current_user.note_url,
            youtube_url: current_user.youtube_url,
            tiktok_url: current_user.tiktok_url
          }
        else
          render json: { errors: current_user.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def user_params
        params.require(:user).permit(:name, :bio, :avatar_url, :prefecture,
                                     :x_url, :instagram_url, :note_url, :youtube_url, :tiktok_url)
      end
    end
  end
end
