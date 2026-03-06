class SettingsController < ApplicationController
  layout "admin"
  before_action :set_setting

  def edit
  end

  def update
    if @setting.update(setting_params)
      redirect_to settings_path, notice: t('notices.profile_updated')
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_setting
    @setting = Setting.first || Setting.create(name: "Your Name", title: "Fullstack Developer")
  end

  def setting_params
    params.expect(setting: [ :name, :title, :bio, :email, :github_url, :linkedin_url ])
  end
end
