OIDC = {
  issuer: 'http://localhost:3000', # IdP
  client_id: 'test_uid',
  client_secret: 'CRsiYCHW5R3XiTSRzvvU4vpWGGy4NIVOMD2sH3Uh5sw',
  redirect_uri: 'http://localhost:4000/callback',
  authorize_endpoint: 'http://localhost:3000/oauth/authorize',
  token_endpoint: 'http://localhost:3000/oauth/token',
  jwks_uri: 'http://localhost:3000/oauth/jwks'
}