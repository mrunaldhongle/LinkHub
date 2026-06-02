class LinksRedirectController < ApplicationController
  def redirect
    link = Link.find(params[:id])
    LinkClick.record!(link, request)
    link.increment_click!
    redirect_to link.url, allow_other_host: true, status: :found
  end
end
