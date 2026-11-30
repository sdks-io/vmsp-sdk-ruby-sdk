
# OCPI Unauthorized Response Exception

## Structure

`OCPIUnauthorizedResponseException`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `status_code` | `Integer` | Optional | OCPI status code. |
| `status_message` | `String` | Optional | Human-readable error description. |
| `timestamp` | `DateTime` | Optional | - |

## Example

```ruby
begin
  # make the API call
rescue OCPIUnauthorizedResponseException => e
  puts "Caught OCPIUnauthorizedResponseException: #{e.message}"
end
```

