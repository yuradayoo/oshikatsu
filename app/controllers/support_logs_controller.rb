class SupportLogsController < ApplicationController
  before_action :require_login
  before_action :set_support_log, only: [:edit, :update]

  def mypage
    @support_logs = current_user.support_logs
                                .includes(:group, :likes, :comments)
                                .order(created_at: :desc)
    @new_support_log = SupportLog.new
  end

  def create
    @support_log = current_user.support_logs.build(support_log_params)
    if @support_log.save
      redirect_to mypage_path, notice: "応援ログを投稿しました！"
    else
      @support_logs = current_user.support_logs
                                  .includes(:group, :likes, :comments)
                                  .order(created_at: :desc)
      @new_support_log = @support_log
      render :mypage, alert: "投稿に失敗しました。"
    end
  end

  def edit
  end

  def update
    if @support_log.update(support_log_params)
      redirect_to mypage_path, notice: "更新しました！"
    else
      render :edit
    end
  end

  private

  def require_login
    unless logged_in?
      redirect_to login_path, alert: "ログインしてください！"
    end
  end

  def set_support_log
    @support_log = current_user.support_logs.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to mypage_path, alert: "対象の応援ログが見つかりません。"
  end

  def support_log_params
    params.require(:support_log).permit(:oshi_name, :group_id, :title, :content, :date)
  end
end
