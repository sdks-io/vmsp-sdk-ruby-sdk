
# OAuth 2 Bearer token



Documentation for accessing and setting credentials for bearerAuthorization.

## Auth Credentials

| Name | Type | Description | Getter |
|  --- | --- | --- | --- |
| AccessToken | `String` | The OAuth 2.0 Access Token to use for API requests. | `access_token` |



**Note:** Auth credentials can be set using `BearerAuthorizationCredentials` object, passed in as named parameter `bearer_authorization_credentials` in the client initialization.

## Usage Example

### Client Initialization

You must provide credentials in the client as shown in the following code snippet.

```ruby
require 'e_mobility_vmspocpiap_is'
include EMobilityVmspocpiapIs

client = Client.new(
  bearer_authorization_credentials: BearerAuthorizationCredentials.new(
    access_token: 'AccessToken'
  )
)
```


