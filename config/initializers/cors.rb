Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    allowed_origins = [
      "http://localhost:3000",
      "http://localhost:3001",
      ENV["FRONTEND_URL"]
    ].compact

    origins(*allowed_origins)

    resource "*",
      headers: :any,
      methods: [ :get, :post, :put, :patch, :delete, :options, :head ]
  end
end
