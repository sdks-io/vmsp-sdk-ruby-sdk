
# Location

The Location object describes the location and its properties where a group of EVSEs
that belong together are installed. Typically, the Location object is the exact location
of the group of EVSEs, but it can also be the entrance of a parking garage which contains
these EVSEs. The exact way to reach each EVSE can be further specified by its own properties.

## Structure

`Location`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `charging_accessibility` | `String` | Optional | Site accessibility by vehicle or program. This field is specific for Tesla chargers. |
| `country_code` | `String` | Required | ISO-3166 alpha-2 country code of the CPO that 'owns' this Location.<br><br>**Constraints**: *Minimum Length*: `2`, *Maximum Length*: `2` |
| `party_id` | `String` | Required | ID of the CPO that 'owns' this Location (following the ISO-15118 standard).<br><br>**Constraints**: *Minimum Length*: `3`, *Maximum Length*: `3` |
| `id` | `String` | Required | Uniquely identifies the location within the CPOs platform (and suboperator platforms). This field can never be changed, modified or renamed.<br><br>**Constraints**: *Maximum Length*: `64` |
| `publish` | `TrueClass \| FalseClass` | Required | Defines if a Location may be published on a website or app etc.<br>When the same location has EVSEs that may be published and may not be published,<br>two 'Locations' should be created. |
| `name` | `String` | Optional | Display name of the location.<br><br>**Constraints**: *Maximum Length*: `255` |
| `address` | `String` | Required | Street/block name and house number if available.<br><br>**Constraints**: *Maximum Length*: `45` |
| `city` | `String` | Required | City or town.<br><br>**Constraints**: *Maximum Length*: `45` |
| `postal_code` | `String` | Optional | Postal code of the location, may only be omitted when the location has no postal code.<br><br>**Constraints**: *Maximum Length*: `10` |
| `state` | `String` | Optional | State or province of the location, only to be used when relevant.<br><br>**Constraints**: *Maximum Length*: `20` |
| `province` | `String` | Optional | Province of the location, only to be used when relevant.<br><br>**Constraints**: *Maximum Length*: `100` |
| `country` | `String` | Required | ISO 3166-1 alpha-3 code for the country of this location.<br><br>**Constraints**: *Minimum Length*: `3`, *Maximum Length*: `3` |
| `coordinates` | [`GeoLocation`](../../doc/models/geo-location.md) | Required | This class defines the geo location of the Charge Point. The geodetic system to be used is WGS 84.<br>Five decimal places is seen as a minimum for GPS coordinates as this gives approximately 1 meter precision.<br>More is always better. Seven decimal places gives approximately 1cm precision. |
| `related_locations` | [`Array[AdditionalGeoLocation]`](../../doc/models/additional-geo-location.md) | Optional | Geographical location of related points relevant to the user. |
| `parking_type` | [`ParkingTypeEnum`](../../doc/models/parking-type-enum.md) | Optional | Reflects the general type of the charge point's location. May be used for user information. |
| `evses` | [`Array[EVSE]`](../../doc/models/evse.md) | Optional | List of EVSEs that belong to this Location. |
| `help_phone` | `String` | Optional | Phone number for help or support at the location. New in OCPI 2.3.0.<br><br>**Constraints**: *Maximum Length*: `25` |
| `directions` | [`Array[DisplayText]`](../../doc/models/display-text.md) | Optional | Human-readable directions on how to reach the location. |
| `operator` | [`BusinessDetails`](../../doc/models/business-details.md) | Optional | Business details of an operator, suboperator, or owner. |
| `suboperator` | [`BusinessDetails`](../../doc/models/business-details.md) | Optional | Business details of an operator, suboperator, or owner. |
| `owner` | [`BusinessDetails`](../../doc/models/business-details.md) | Optional | Business details of an operator, suboperator, or owner. |
| `facilities` | [`Array[FacilityEnum]`](../../doc/models/facility-enum.md) | Optional | Optional list of facilities this charging location directly belongs to. |
| `time_zone` | `String` | Required | One of IANA tzdata's TZ-values representing the time zone of the location. Examples "Europe/Oslo", "Europe/Zurich".<br><br>**Constraints**: *Maximum Length*: `255` |
| `opening_times` | [`Hours`](../../doc/models/hours.md) | Optional | Opening and access hours of the location. |
| `charging_when_closed` | `TrueClass \| FalseClass` | Optional | Indicates if the EVSEs are still charging outside the opening hours of the location. Default is true. |
| `images` | [`Array[Image]`](../../doc/models/image.md) | Optional | Links to images related to the location such as photos or logos. |
| `last_updated` | `DateTime` | Required | Timestamp when this Location or one of its EVSEs or Connectors were last updated (or created). |

## Example

```ruby
location = Location.new(
  'country_code4',
  'party_id6',
  'id4',
  false,
  'address0',
  'city6',
  'country8',
  GeoLocation.new(
    '50.770774',
    '-126.104965'
  ),
  'time_zone6',
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  'charging_accessibility4',
  'name4',
  'postal_code6',
  'state0',
  'province2',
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
```

