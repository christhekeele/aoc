defmodule AoC.Day.Two.Input do
  def parse(input_file \\ System.fetch_env!("INPUT_FILE")) do
    input_file
    |> File.read!()
    |> String.split("\n")
    |> Enum.reject(&(&1 == ""))
    |> Enum.map(&parse_report/1)
  end

  def parse_report(line) do
    line
    |> String.split()
    |> Enum.map(fn string ->
      {number, ""} = Integer.parse(string)
      number
    end)
  end
end
