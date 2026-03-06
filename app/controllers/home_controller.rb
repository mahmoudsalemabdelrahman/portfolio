class HomeController < ApplicationController
  allow_unauthenticated_access

  def index
    @projects = Project.all.with_attached_image
  end
end
