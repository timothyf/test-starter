module Api
  module V1
    class UsersController < ApplicationController
      before_action :authenticate_user!

      def index
        pagy, users = pagy(User.order(:id))
        render json: { users: users.as_json(only: %i[id email]), pagination: pagy_metadata(pagy) }
      end
    end
  end
end
