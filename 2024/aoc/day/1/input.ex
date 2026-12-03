defmodule AoC.Day.One.Input do
  def parse(input_file \\ System.fetch_env!("INPUT_FILE")) do
    input_file
    |> File.read!()
    |> String.split("\n")
    |> Enum.reject(&(&1 == ""))
    |> Enum.reduce({[], []}, &parse_line/2)
  end

  def parse_line(line, {left_list, right_list}) do
    [left, right] = String.split(line)
    {left, ""} = Integer.parse(left)
    {right, ""} = Integer.parse(right)
    {[left | left_list], [right | right_list]}
  end
end
