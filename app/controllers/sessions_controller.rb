class SessionsController < ApplicationController
  def login
    state = SecureRandom.hex(16)
    session[:state] = state

    redirect_to "#{OIDC[:authorize_endpoint]}?#{
      {
        response_type: 'code',
        client_id: OIDC[:client_id],
        redirect_uri: OIDC[:redirect_uri],
        scope: 'openid',
        state:
      }.to_query
    }"
  end

  def callback
    raise 'invalid state' unless params[:state] == session.delete(:state)

    res = Faraday.post(OIDC[:token_endpoint]) do |req|
      req.headers['Content-Type'] = 'application/x-www-form-urlencoded'
      req.body = {
        grant_type: 'authorization_code',
        code: params[:code],
        redirect_uri: OIDC[:redirect_uri],
        client_id: OIDC[:client_id],
        client_secret: OIDC[:client_secret]
      }
    end

    token = JSON.parse(res.body)
    session[:id_token] = token['id_token']

    #redirect_to root_path
  end
end