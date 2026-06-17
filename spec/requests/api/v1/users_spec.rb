require "rails_helper"

RSpec.describe "Api::V1::Users", type: :request do
  let(:password) { "Password123!" }
  let!(:user) { User.create!(email: "owner@example.com", password: password, password_confirmation: password) }

  describe "GET /api/v1/users" do
    it "returns unauthorized when user is not signed in" do
      get "/api/v1/users"

      expect(response).to have_http_status(:unauthorized)
    end

    it "returns paginated users for authenticated users" do
      3.times do |index|
        User.create!(
          email: "member#{index}@example.com",
          password: password,
          password_confirmation: password
        )
      end

      post "/users/sign_in", params: { user: { email: user.email, password: password } }
      get "/api/v1/users"

      expect(response).to have_http_status(:ok)
      parsed = JSON.parse(response.body)

      expect(parsed["users"].size).to be >= 4
      expect(parsed["pagination"]).to include("page", "count", "pages")
    end
  end
end
