# Sessions PUSH

```ruby
sessions_push_controller = client.sessions_push
```

## Class Name

`SessionsPUSHController`


# Receiver Put Session

Inform the eMSP's system about a new/updated Session object in the CPO's system.

When a PUT request is received for an existing Session object (the object is PUT to the
same URL), the newly received Session object SHALL replace the existing object.

Any charging_periods from the existing object SHALL be replaced by the charging_periods
from the newly received Session object. If the new Session object does not contain
charging_periods (field is omitted or contains an empty list), the charging_periods of
the existing object SHALL be removed (replaced by the new empty list).

```ruby
def receiver_put_session(x_request_id,
                         x_correlation_id,
                         country_code,
                         party_id,
                         session_id,
                         body)
```

## Authentication

This endpoint requires [ocpiAuthorization](../../doc/auth/custom-header-signature.md) **OR** [bearerAuthorization](../../doc/auth/oauth-2-bearer-token.md)

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `x_request_id` | `String` | Header, Required | Every request SHALL contain a unique request ID, the response to this request SHALL<br>contain the same ID. It is advised to use GUID/UUID as values. |
| `x_correlation_id` | `String` | Header, Required | Every request/response SHALL contain a unique correlation ID, every response to this<br>request SHALL contain the same ID. It is advised to use GUID/UUID as values.<br>When a Hub forwards a request to a party, the request SHALL contain the same<br>X-Correlation-ID HTTP header (with the same value). |
| `country_code` | `String` | Template, Required | Country code of the CPO that 'owns' this object (ISO-3166 alpha-2).<br><br>**Constraints**: *Minimum Length*: `2`, *Maximum Length*: `2` |
| `party_id` | `String` | Template, Required | Party ID (Provider ID) of the CPO that 'owns' this object (following the ISO-15118 standard).<br><br>**Constraints**: *Minimum Length*: `3`, *Maximum Length*: `3` |
| `session_id` | `String` | Template, Required | Session.id of the Session object to retrieve or update.<br><br>**Constraints**: *Maximum Length*: `36` |
| `body` | [`Session`](../../doc/models/session.md) | Body, Required | New or updated Session object. |

## Response Type

**200**: Successful OCPI response.

[`OCPIResponse`](../../doc/models/ocpi-response.md)

## Example Usage

```ruby
x_request_id = 'X-Request-ID2'

x_correlation_id = 'X-Correlation-ID2'

country_code = 'country_code0'

party_id = 'party_id2'

session_id = 'session_id8'

body = Session.new(
  'country_code6',
  'party_id8',
  'id6',
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  137.82,
  CdrToken.new(
    'country_code8',
    'party_id4',
    TokenTypeEnum::OTHER,
    'contract_id0'
  ),
  AuthMethodEnum::WHITELIST,
  'location_id0',
  'evse_uid0',
  'currency6',
  SessionStatusEnum::RESERVATION,
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  DateTimeHelper.from_rfc3339(nil),
  nil,
  [],
  nil,
  []
)

result = sessions_push_controller.receiver_put_session(
  x_request_id,
  x_correlation_id,
  country_code,
  party_id,
  session_id,
  body
)
puts result
```

## Errors

| HTTP Status Code | Error Description | Exception Class |
|  --- | --- | --- |
| 400 | OCPI error response envelope | [`OCPIErrorResponseException`](../../doc/models/ocpi-error-response-exception.md) |
| 401 | Authorization failed. The credentials token is missing, invalid, or does not<br>match any known party. | [`OCPIUnauthorizedResponseException`](../../doc/models/ocpi-unauthorized-response-exception.md) |

