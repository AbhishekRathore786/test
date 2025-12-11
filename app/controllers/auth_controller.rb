class AuthController < ApplicationController
  # No authentication required to sign in
  skip_before_action :verify_authenticity_token, only: [:login]

  def login
    @user = User.find_by(email: params[:email])

    if @user&.authenticate(params[:password])
      token = JsonWebToken.encode(user_id: @user.id)
      render json: { token: token, exp: 24.hours.from_now.iso8601 }, status: :ok
    else
      render json: { error: 'Invalid email / password' }, status: :unauthorized
    end
  end
end
