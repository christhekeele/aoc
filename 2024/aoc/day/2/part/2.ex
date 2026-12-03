defmodule AoC.Day.Two.Part.Two do
  @problem_threshold 1

  def solve(reports) do
    reports
    |> Enum.filter(&safe?/1)
    |> Enum.count()
  end

  # Bad implementation:
  # this recovers if there is 1 unsafe transition,
  # instead of checking if an elimination creates
  # only safe transitions
  def safe?([first, second | _] = report) do
    initial_direction = direction(first, second)

    report
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.reduce_while({0, initial_direction}, fn
      [first, second], {problems, previous_direction} ->
        if problems <= @problem_threshold do
          current_direction = direction(first, second)

          if current_direction == previous_direction do
            within_tolerance? =
              case current_direction do
                :increasing -> second - first <= 3
                :decreasing -> first - second <= 3
              end

            if within_tolerance? do
              {:cont, {problems, current_direction}}
            else
              {:cont, {problems + 1, current_direction}}
            end
          else
            {:cont, {problems + 1, current_direction}}
          end
        else
          {:halt, false}
        end
    end)
  end

  def safe?([_one_item]), do: true

  defp direction(first, second) do
    cond do
      first < second -> :increasing
      first > second -> :decreasing
      true -> :neither
    end
  end
end
