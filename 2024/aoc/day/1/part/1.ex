defmodule AoC.Day.One.Part.One do
  def solve({left, right}) do
    left = Enum.sort(left)
    right = Enum.sort(right)

    Enum.zip_reduce([left, right], 0, fn [left, right], acc ->
      acc + abs(left - right)
    end)
  end
end
