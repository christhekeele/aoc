defmodule AoC.Day.Six.Part.One do
  def solve(input) do
    input
    |> Enum.map(&race_winning_outcomes_count/1)
    |> Enum.reduce(fn x, y -> x * y end)
  end

  def race_winning_outcomes_count({time, distance}) do
    timeholds = 0..time
    |> Enum.map(fn time -> {time, })
  end
end
