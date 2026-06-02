class LinksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_link, only: [:edit, :update, :destroy, :toggle]

  def new
    @link = current_user.links.build
  end

  def create
    @link = current_user.links.build(link_params)
    if @link.save
      respond_to do |format|
        format.html { redirect_to dashboard_path, notice: "Link added successfully!" }
        format.turbo_stream
      end
    else
      respond_to do |format|
        format.html { render :new, status: :unprocessable_entity }
        format.turbo_stream { render :create_error, status: :unprocessable_entity }
      end
    end
  end

  def edit
  end

  def update
    if @link.update(link_params)
      respond_to do |format|
        format.html { redirect_to dashboard_path, notice: "Link updated!" }
        format.turbo_stream
      end
    else
      respond_to do |format|
        format.html { render :edit, status: :unprocessable_entity }
        format.turbo_stream { render :update_error, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @link.destroy
    respond_to do |format|
      format.html { redirect_to dashboard_path, notice: "Link deleted." }
      format.turbo_stream
    end
  end

  def toggle
    @link.toggle_active!
    respond_to do |format|
      format.html { redirect_to dashboard_path }
      format.turbo_stream
    end
  end

  def reorder
    ordered_ids = params[:link_ids].map(&:to_i)
    Link.reorder_for_user!(current_user, ordered_ids)
    head :ok
  end

  private

  def set_link
    @link = current_user.links.find(params[:id])
  end

  def link_params
    params.require(:link).permit(:title, :url, :icon, :bg_color, :text_color, :active)
  end
end
