# CD Rs PULL

```ruby
cd_rs_pull_controller = client.cd_rs_pull
```

## Class Name

`CDRsPULLController`

## Methods

* [Sender Get Cdrs](../../doc/controllers/cd-rs-pull.md#sender-get-cdrs)
* [Sender Get Cdr](../../doc/controllers/cd-rs-pull.md#sender-get-cdr)


# Sender Get Cdrs

Fetch CDRs from the CPO's system. If additional parameters date_from and/or date_to
are provided, only CDRs with last_updated between the given date_from (including) and
date_to (excluding) will be returned. This request is paginated.

```ruby
def sender_get_cdrs(x_request_id,
                    x_correlation_id,
                    date_from: nil,
                    date_to: nil,
                    offset: 0,
                    limit: nil)
```

## Authentication

This endpoint requires [bearerAuthorization](../../doc/auth/oauth-2-bearer-token.md)

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `x_request_id` | `String` | Header, Required | Every request SHALL contain a unique request ID, the response to this request SHALL<br>contain the same ID. It is advised to use GUID/UUID as values. |
| `x_correlation_id` | `String` | Header, Required | Every request/response SHALL contain a unique correlation ID, every response to this<br>request SHALL contain the same ID. It is advised to use GUID/UUID as values.<br>When a Hub forwards a request to a party, the request SHALL contain the same<br>X-Correlation-ID HTTP header (with the same value). |
| `date_from` | `DateTime` | Query, Optional | Only return objects that have last_updated after or equal to this Date/Time (inclusive). |
| `date_to` | `DateTime` | Query, Optional | Only return objects that have last_updated up to this Date/Time, but not including (exclusive). |
| `offset` | `Integer` | Query, Optional | The offset of the first object returned. Default is 0.<br><br>**Default**: `0`<br><br>**Constraints**: `>= 0` |
| `limit` | `Integer` | Query, Optional | Maximum number of objects to GET.<br><br>**Constraints**: `>= 1` |

## Response Type

**200**: Successful response containing a list of CDRs.

[`V3CdrsResponse`](../../doc/models/v3-cdrs-response.md)

## Example Usage

```ruby
x_request_id = 'X-Request-ID2'

x_correlation_id = 'X-Correlation-ID2'

offset = 0

result = cd_rs_pull_controller.sender_get_cdrs(
  x_request_id,
  x_correlation_id,
  offset: offset
)
puts result
```

## Errors

| HTTP Status Code | Error Description | Exception Class |
|  --- | --- | --- |
| 400 | OCPI error response envelope | [`OCPIErrorResponseException`](../../doc/models/ocpi-error-response-exception.md) |
| 401 | Authorization failed. The credentials token is missing, invalid, or does not<br>match any known party. | [`OCPIUnauthorizedResponseException`](../../doc/models/ocpi-unauthorized-response-exception.md) |


# Sender Get Cdr

Fetch a specific CDR by its ID.

```ruby
def sender_get_cdr(x_request_id,
                   x_correlation_id,
                   cdr_id)
```

## Authentication

This endpoint requires [bearerAuthorization](../../doc/auth/oauth-2-bearer-token.md)

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `x_request_id` | `String` | Header, Required | Every request SHALL contain a unique request ID, the response to this request SHALL<br>contain the same ID. It is advised to use GUID/UUID as values. |
| `x_correlation_id` | `String` | Header, Required | Every request/response SHALL contain a unique correlation ID, every response to this<br>request SHALL contain the same ID. It is advised to use GUID/UUID as values.<br>When a Hub forwards a request to a party, the request SHALL contain the same<br>X-Correlation-ID HTTP header (with the same value). |
| `cdr_id` | `String` | Template, Required | CDR.id of the CDR object to retrieve.<br><br>**Constraints**: *Maximum Length*: `64` |

## Response Type

**200**: Successful response containing a specific CDR object.

[`V3CdrsResponse1`](../../doc/models/v3-cdrs-response-1.md)

## Example Usage

```ruby
x_request_id = 'X-Request-ID2'

x_correlation_id = 'X-Correlation-ID2'

cdr_id = 'cdr_id6'

result = cd_rs_pull_controller.sender_get_cdr(
  x_request_id,
  x_correlation_id,
  cdr_id
)
puts result
```

## Errors

| HTTP Status Code | Error Description | Exception Class |
|  --- | --- | --- |
| 400 | OCPI error response envelope | [`OCPIErrorResponseException`](../../doc/models/ocpi-error-response-exception.md) |
| 401 | Authorization failed. The credentials token is missing, invalid, or does not<br>match any known party. | [`OCPIUnauthorizedResponseException`](../../doc/models/ocpi-unauthorized-response-exception.md) |
| 404 | The requested resource was not found. | [`OCPIResponseErrorException`](../../doc/models/ocpi-response-error-exception.md) |

