class IdTokenVerifier
  def self.verify!(id_token)
    header, payload = JWT.decode(
      id_token,
      nil,
      false,
      algorithm: 'RS256'
    )

    payload
  end
end