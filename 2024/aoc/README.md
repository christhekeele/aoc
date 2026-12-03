# Advent of Code 2024

## Usage

```sh
env INPUT_FILE=day/2/input/example.txt \
  mix run -e """
  AoC.Day.Two.Input.parse
  # |> AoC.Day.Two.Part.One.solve
  |> AoC.Day.Two.Part.Two.solve
  |> IO.inspect
  """
```
