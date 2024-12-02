defmodule AoC.Day.Six.Input do
  def parse(input_file \\ System.fetch_env!("INPUT_FILE")) do
    # [[seeds] | maps] =
    input_file
    |> File.read!()
    |> String.split("\n")
    |> Enum.reject(&(&1 == ""))
    |> Enum.map(&String.split(&1, ~r{\s+}))
    |> Enum.map(&Enum.drop(&1, 1))
    |> Enum.map(&Enum.map(&1, fn string -> String.to_integer(string) end))
    |> Enum.zip()

    # |> Enum.map(fn {time, distance} -> %{time: time, distance: distance} end)
  end
end
