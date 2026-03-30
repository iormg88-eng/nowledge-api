require "net/http"

module Api
  module V1
    class BaseController < ApplicationController
      before_action :authenticate!

      private

      def authenticate!
        token = extract_token
        payload = decode_jwt(token)
        @current_user = find_or_initialize_user(payload)
      rescue JWT::DecodeError, JWT::ExpiredSignature => e
        Rails.logger.error "JWT Error: #{e.class} - #{e.message}"
        render json: { error: "Unauthorized" }, status: :unauthorized
      end

      # トークンがあれば認証、なくてもエラーにしない
      def try_authenticate
        header = request.headers["Authorization"]
        return unless header&.start_with?("Bearer ")
        token = header.split(" ").last
        payload = decode_jwt(token)
        @current_user = find_or_initialize_user(payload)
      rescue JWT::DecodeError, JWT::ExpiredSignature
        @current_user = nil
      end

      def current_user
        @current_user
      end

      def extract_token
        header = request.headers["Authorization"]
        raise JWT::DecodeError, "Missing token" unless header&.start_with?("Bearer ")
        header.split(" ").last
      end

      def decode_jwt(token)
        jwks = fetch_jwks
        payload, = JWT.decode(token, nil, true, algorithms: [ "ES256", "RS256" ], jwks: { keys: jwks["keys"] })
        payload
      end

      def fetch_jwks
        Rails.cache.fetch("supabase_jwks", expires_in: 1.hour) do
          supabase_url = ENV.fetch("NEXT_PUBLIC_SUPABASE_URL", nil) || "https://bkrypagmauwoamirsezw.supabase.co"
          uri = URI("#{supabase_url}/auth/v1/.well-known/jwks.json")
          response = Net::HTTP.get(uri)
          JSON.parse(response)
        end
      end

      def find_or_initialize_user(payload)
        supabase_uid = payload["sub"]
        User.find_or_create_by!(supabase_uid: supabase_uid) do |u|
          u.name = payload.dig("user_metadata", "name") || "ユーザー"
        end
      end
    end
  end
end
