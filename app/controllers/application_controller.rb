class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
  private

  def authorize_request
    header = request.headers['Authorization']
    header = header.split(' ').last if header.present? && header.to_s.start_with?('Bearer')
    decoded = JsonWebToken.decode(header)
    if decoded && decoded[:user_id]
      @current_user = User.find_by(id: decoded[:user_id])
      render json: { error: 'Invalid token' }, status: :unauthorized unless @current_user
    else
      render json: { error: 'Not Authorized' }, status: :unauthorized
    end
  end

  # optionally expose current_user
  def current_user
    @current_user
  end
  helper_method :current_user if respond_to?(:helper_method)
end
