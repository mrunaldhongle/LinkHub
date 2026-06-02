module Admin
  class UsersController < ApplicationController
    before_action :authenticate_user!
    before_action :require_admin!
    before_action :set_user, only: [:show, :edit, :update, :destroy]

    def index
      @pagy, @users = pagy(User.recent, limit: 20)
    end

    def show
      @links  = @user.links.ordered
      @clicks = @user.total_clicks
    end

    def edit
    end

    def update
      if @user.update(admin_user_params)
        redirect_to admin_users_path, notice: "User updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @user.destroy
      redirect_to admin_users_path, notice: "User deleted."
    end

    private

    def set_user
      @user = User.find(params[:id])
    end

    def admin_user_params
      params.require(:user).permit(:username, :display_name, :email, :admin, :bio)
    end
  end
end
