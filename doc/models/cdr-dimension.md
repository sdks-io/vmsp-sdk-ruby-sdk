
# Cdr Dimension

A dimension value for a charging period.

## Structure

`CdrDimension`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `type` | [`CdrDimensionTypeEnum`](../../doc/models/cdr-dimension-type-enum.md) | Required | Defines the type of a CDR dimension. Some of these values are not useful for CDRs,<br>and SHALL therefore only be used in Sessions (marked as Session Only). |
| `volume` | `Float` | Required | Volume of the dimension consumed, measured according to the dimension type. |

## Example

```ruby
cdr_dimension = CdrDimension.new(
  CdrDimensionTypeEnum::RESERVATION_EXPIRES,
  164.92
)
```

