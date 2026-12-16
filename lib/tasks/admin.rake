namespace :admin do
  desc "ADMIN_EMAILS（カンマ区切り）に含まれる既存ユーザーを管理者にする。起動時に毎回実行しても安全"
  task sync: :environment do
    emails = ENV.fetch("ADMIN_EMAILS", "").split(",").map { |e| e.strip.downcase }.reject(&:blank?)
    if emails.empty?
      puts "[admin:sync] ADMIN_EMAILS is empty; skipped"
    else
      granted = User.where("LOWER(email) IN (?)", emails).where(admin: false).update_all(admin: true)
      missing = emails - User.where("LOWER(email) IN (?)", emails).pluck(:email).map(&:downcase)
      puts "[admin:sync] granted=#{granted} not_registered_yet=#{missing.size}"
    end
  end
end
