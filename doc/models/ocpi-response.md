
# OCPI Response

OCPI Response envelope wrapping all successful responses.

## Structure

`OCPIResponse`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `status_code` | `Integer` | Required | OCPI status code, 1000 for success. |
| `status_message` | `String` | Optional | An optional status message which may help when debugging. |
| `timestamp` | `DateTime` | Required | The time this message was generated. |
| `data` | `Object` | Optional | Response data object or list of objects. |

## Example

```ruby
ocpi_response = OCPIResponse.new(
  1000,
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  'status_message2',
  JSON.parse('{"key1":"val1","key2":"val2"}')
)
```

