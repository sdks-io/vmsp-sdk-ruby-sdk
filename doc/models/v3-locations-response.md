
# V3 Locations Response

## Structure

`V3LocationsResponse`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `status_code` | `Integer` | Required | OCPI status code, 1000 for success. |
| `status_message` | `String` | Optional | An optional status message which may help when debugging. |
| `timestamp` | `DateTime` | Required | The time this message was generated. |
| `data` | [`Array[Location]`](../../doc/models/location.md) | Optional | Response data object or list of objects. |

## Example

```ruby
v3_locations_response = V3LocationsResponse.new(
  1000,
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  'status_message0',
  [
    Location.new(
      'country_code0',
      'party_id2',
      'id0',
      false,
      'address6',
      'city0',
      'country4',
      GeoLocation.new(
        'latitude4',
        'longitude4'
      ),
      'time_zone2',
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      'charging_accessibility0',
      'name0',
      'postal_code2',
      'state6',
      'province4',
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
    ),
    Location.new(
      'country_code0',
      'party_id2',
      'id0',
      false,
      'address6',
      'city0',
      'country4',
      GeoLocation.new(
        'latitude4',
        'longitude4'
      ),
      'time_zone2',
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      'charging_accessibility0',
      'name0',
      'postal_code2',
      'state6',
      'province4',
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
    ),
    Location.new(
      'country_code0',
      'party_id2',
      'id0',
      false,
      'address6',
      'city0',
      'country4',
      GeoLocation.new(
        'latitude4',
        'longitude4'
      ),
      'time_zone2',
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      'charging_accessibility0',
      'name0',
      'postal_code2',
      'state6',
      'province4',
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
  ]
)
```

