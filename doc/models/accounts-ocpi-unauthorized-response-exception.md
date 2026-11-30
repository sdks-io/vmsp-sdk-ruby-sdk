
# Accounts OCPI Unauthorized Response Exception

## Structure

`AccountsOCPIUnauthorizedResponseException`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `status_code` | `Integer` | Optional | - |
| `status_message` | `String` | Optional | - |
| `timestamp` | `DateTime` | Optional | - |

## Example

```ruby
begin
  # make the API call
rescue AccountsOCPIUnauthorizedResponseException => e
  puts "Caught AccountsOCPIUnauthorizedResponseException: #{e.message}"
end
```

