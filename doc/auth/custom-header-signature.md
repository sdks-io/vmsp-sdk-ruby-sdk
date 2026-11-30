
# Custom Header Signature



Documentation for accessing and setting credentials for ocpiAuthorization.

## Auth Credentials

| Name | Type | Description | Getter |
|  --- | --- | --- | --- |
| Authorization | `String` | A fixed token header. Format `Token <token_value>`. | `authorization` |



**Note:** Auth credentials can be set using `OcpiAuthorizationCredentials` object, passed in as named parameter `ocpi_authorization_credentials` in the client initialization.

## Usage Example

### Client Initialization

You must provide credentials in the client as shown in the following code snippet.

```ruby
require 'e_mobility_vmspocpiap_is'
include EMobilityVmspocpiapIs

client = Client.new(
  ocpi_authorization_credentials: OcpiAuthorizationCredentials.new(
    authorization: 'Authorization'
  )
)
```


