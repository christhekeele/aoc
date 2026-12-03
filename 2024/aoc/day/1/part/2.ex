defmodule AoC.Day.One.Part.Two do
  def solve({left, right}) do
    right_frequencies = Enum.frequencies(right)

    for item <- left, reduce: 0 do
      acc -> item * Map.get(right_frequencies, item, 0) + acc
    end
  end
end
