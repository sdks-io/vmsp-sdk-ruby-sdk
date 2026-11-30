
# OCPI Command Response

## Structure

`OCPICommandResponse`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `status_code` | `Integer` | Optional | OCPI status code, any value other than 1000 indicates an error. |

## Example

```ruby
ocpi_command_response = OCPICommandResponse.new(
  2001
)
```

