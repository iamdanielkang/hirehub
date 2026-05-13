module ApplicationHelper
  def status_badge_class(status)
    case status.to_s
    when "received"    then "bg-blue-500/10 text-blue-400"
    when "reviewed"    then "bg-yellow-500/10 text-yellow-400"
    when "shortlisted" then "bg-emerald-500/10 text-emerald-400"
    when "rejected"    then "bg-red-500/10 text-red-400"
    else "bg-slate-700 text-slate-400"
    end
  end
end
