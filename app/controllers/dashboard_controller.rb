class DashboardController < ApplicationController
  layout "admin"

  def index
    @projects_count = Project.count
    @has_profile = Setting.exists?
    @recent_projects = Project.all.with_attached_image.order(created_at: :desc).limit(3)
  end
end
