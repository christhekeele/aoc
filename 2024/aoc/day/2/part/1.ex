defmodule AoC.Day.Two.Part.One do
  def solve(reports) do
    reports
    |> Enum.filter(&safe?/1)
    |> Enum.count()
  end

  def safe?([first, second | _] = report) do
    initial_direction = direction(first, second)

    if initial_direction == :neither do
      false
    else
      report
      |> Enum.chunk_every(2, 1, :discard)
      |> Enum.reduce_while(true, fn [first, second], safe_so_far? ->
        if safe_so_far? do
          direction = direction(first, second)

          if direction == initial_direction do
            within_tolerance? =
              case initial_direction do
                :increasing -> second - first <= 3
                :decreasing -> first - second <= 3
              end

            {:cont, within_tolerance?}
          else
            {:halt, false}
          end
        else
          {:halt, false}
        end
      end)
    end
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
