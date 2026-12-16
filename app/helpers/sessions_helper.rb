module SessionsHelper
    def log_in(user)
        session[:user_id] = user.id
    end

    def current_user
        if session[:user_id]
          @current_user ||= User.find_by(id: session[:user_id])
        end
    end

    def current_user?(user)
        user == current_user
    end

    def logged_in?
        !current_user.nil?
    end

    # 記事化など管理操作ができるユーザー（users.admin = true）
    def admin?
        current_user&.admin? == true
    end

    def log_out
        session.delete(:user_id)
        @current_user = nil
    end

end
