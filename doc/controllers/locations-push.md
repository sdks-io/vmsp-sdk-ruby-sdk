# Locations PUSH

```ruby
locations_push_controller = client.locations_push
```

## Class Name

`LocationsPUSHController`


# Receiver Put Location

The CPO pushes available Location objects to the eMSP.
PUT can be used to send new Location objects to the eMSP but also to replace existing Locations.

The country_code and party_id in the URL SHALL be the same value as the country_code and
party_id in the Location object being pushed.

```ruby
def receiver_put_location(x_request_id,
                          x_correlation_id,
                          country_code,
                          party_id,
                          location_id,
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
| `location_id` | `String` | Template, Required | Location.id of the Location object to retrieve or update.<br><br>**Constraints**: *Maximum Length*: `64` |
| `body` | [`Location`](../../doc/models/location.md) | Body, Required | New Location object, or Location object to replace. |

## Response Type

**200**: Successful OCPI response.

[`OCPIResponse`](../../doc/models/ocpi-response.md)

## Example Usage

```ruby
x_request_id = 'X-Request-ID2'

x_correlation_id = 'X-Correlation-ID2'

country_code = 'country_code0'

party_id = 'party_id2'

location_id = 'location_id4'

body = Location.new(
  'country_code6',
  'party_id8',
  'id6',
  false,
  'address2',
  'city4',
  'country0',
  GeoLocation.new(
    '50.770774',
    '-126.104965'
  ),
  'time_zone8',
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  nil,
  nil,
  nil,
  nil,
  nil,
  [],
  envrr,
  [],
  nil,
  [],
  nil,
  nil,
  nil,
  [],
  nil,
  nil,
  []
)

result = locations_push_controller.receiver_put_location(
  x_request_id,
  x_correlation_id,
  country_code,
  party_id,
  location_id,
  body
)
puts result
```

## Errors

| HTTP Status Code | Error Description | Exception Class |
|  --- | --- | --- |
| 400 | OCPI error response envelope | [`OCPIErrorResponseException`](../../doc/models/ocpi-error-response-exception.md) |
| 401 | Authorization failed. The credentials token is missing, invalid, or does not<br>match any known party. | [`OCPIUnauthorizedResponseException`](../../doc/models/ocpi-unauthorized-response-exception.md) |

