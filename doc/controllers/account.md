# Account

```ruby
account_controller = client.account
```

## Class Name

`AccountController`


# Get Account

Returns the account details for the authenticated user, including products, benefits, and eMAIDs.

```ruby
def get_account(x_request_id,
                x_correlation_id,
                x_customer_id)
```

## Authentication

This endpoint requires [ocpiAuthorization](../../doc/auth/custom-header-signature.md) **OR** [bearerAuthorization](../../doc/auth/oauth-2-bearer-token.md)

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `x_request_id` | `String` | Header, Required | Every request SHALL contain a unique request ID, the response to this request SHALL<br>contain the same ID. It is advised to use GUID/UUID as values. |
| `x_correlation_id` | `String` | Header, Required | Every request/response SHALL contain a unique correlation ID, every response to this<br>request SHALL contain the same ID. It is advised to use GUID/UUID as values.<br>When a Hub forwards a request to a party, the request SHALL contain the same<br>X-Correlation-ID HTTP header (with the same value). |
| `x_customer_id` | `String` | Header, Required | Unique customer ID. |

## Response Type

**200**: OK

[`AccountResponse`](../../doc/models/account-response.md)

## Example Usage

```ruby
x_request_id = 'X-Request-ID2'

x_correlation_id = 'X-Correlation-ID2'

x_customer_id = 'X-Customer-ID0'

result = account_controller.get_account(
  x_request_id,
  x_correlation_id,
  x_customer_id
)
puts result
```

## Errors

| HTTP Status Code | Error Description | Exception Class |
|  --- | --- | --- |
| 400 | OCPI error response envelope. Error codes are returned based on account state. | [`AccountsOCPIErrorResponseException`](../../doc/models/accounts-ocpi-error-response-exception.md) |
| 401 | Authorization failed. | [`AccountsOCPIUnauthorizedResponseException`](../../doc/models/accounts-ocpi-unauthorized-response-exception.md) |
| 404 | The requested resource was not found. | [`AccountsOCPIResponseException`](../../doc/models/accounts-ocpi-response-exception.md) |
| 500 | OCPI error response envelope. Error codes are returned based on account state. | [`AccountsOCPIErrorResponseException`](../../doc/models/accounts-ocpi-error-response-exception.md) |

