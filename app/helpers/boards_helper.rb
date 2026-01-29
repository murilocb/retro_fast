module BoardsHelper
  def column_icon(kind)
    case kind
    when "happy" then "😊"
    when "sad" then "😟"
    when "action" then "🚀"
    end
  end
end
