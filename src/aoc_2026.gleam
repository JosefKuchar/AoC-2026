import argv
import day01
import gleam/int
import gleam/io
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  case argv.load().arguments {
    [arg] ->
      case run(arg) {
        Ok(Nil) -> Nil
        Error(msg) -> io.println_error(msg)
      }
    _ -> io.println_error("usage: gleam run -- <day>")
  }
}

fn run(arg: String) -> Result(Nil, String) {
  use day <- result.try(
    int.parse(arg)
    |> result.replace_error("invalid day number"),
  )

  use #(part1, part2) <- result.try(case day {
    1 -> Ok(#(day01.part1, day01.part2))
    _ -> Error("day not implemented")
  })

  let path =
    "inputs/day" <> string.pad_start(int.to_string(day), 2, "0") <> ".txt"

  use input <- result.try(
    simplifile.read(path)
    |> result.replace_error("Could not read " <> path),
  )

  io.println("part 1: " <> part1(input))
  io.println("part 2: " <> part2(input))

  Ok(Nil)
}
