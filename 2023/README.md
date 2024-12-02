# Advent of Code 2023

## Usage

```sh
env INPUT_FILE=day/6/input/example.txt \
  mix eval """
  AoC.Day.Six.Input.parse
  # |> AoC.Day.Six.Part.One.solve
  # |> AoC.Day.Six.Part.Two.solve
  |> IO.inspect
  """
```
