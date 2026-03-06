class ApplicationController < ActionController::Base
  include Authentication
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :set_locale
  before_action :set_setting
  allow_unauthenticated_access only: :change_language

  def change_language
    if I18n.available_locales.map(&:to_s).include?(params[:locale])
      session[:locale] = params[:locale]
    end
    redirect_back_or_to root_path
  end

  private

  def set_locale
    I18n.locale = session[:locale] || I18n.default_locale
  end

  def set_setting
    @setting = Setting.first || Setting.new(name: "Mahmoud Salem", title: "Fullstack Developer")
  end
end
