class ErrorsController < ActionController::Base
  # リクエスト形式に応じてエラー応答を返す
  def show
    error = request.env["action_dispatch.exception"]

    case error
    when ActionController::RoutingError, ActiveRecord::RecordNotFound
      status = 404
    when StandardError
      status = 500
    else
      return
    end

    if request.format.html? || request.format == Mime::ALL
      render template: "errors/#{status}", status: status, layout: 'error'
    else
      render plain: "#{status} #{Rack::Utils::HTTP_STATUS_CODES.fetch(status)}", status: status
    end
  end
end
