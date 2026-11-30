
# Additional Geo Location

This class defines an additional geo location that is relevant for the Charge Point. The geodetic system to be used is WGS 84.

## Structure

`AdditionalGeoLocation`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `latitude` | `String` | Required | Latitude of the point in decimal degree. Example 50.770774. Decimal separator "." required.<br><br>**Constraints**: *Maximum Length*: `10`, *Pattern*: `-?[0-9]{1,2}\.[0-9]{5,7}` |
| `longitude` | `String` | Required | Longitude of the point in decimal degree. Example -126.104965. Decimal separator "." required.<br><br>**Constraints**: *Maximum Length*: `11`, *Pattern*: `-?[0-9]{1,3}\.[0-9]{5,7}` |
| `name` | [`DisplayText`](../../doc/models/display-text.md) | Optional | Multi-language text with a language code and text value. |

## Example

```ruby
additional_geo_location = AdditionalGeoLocation.new(
  'latitude0',
  'longitude0',
  DisplayText.new(
    'language2',
    'text0'
  )
)
```

