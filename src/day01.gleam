import gleam/dict
import gleam/int
import gleam/list
import gleam/string

pub fn part1(input: String) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.filter_map(int.parse)
  |> list.group(fn(n) { n })
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(list.length(b.1), list.length(a.1)) })
  |> list.take(3)
  |> list.fold(1, fn(acc, x) { acc * x.0 })
  |> int.to_string
}

pub fn part2(input: String) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.filter_map(int.parse)
  |> list.group(fn(n) { n })
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(list.length(a.1), list.length(b.1)) })
  |> list.take(3)
  |> list.fold(1, fn(acc, x) { acc * x.0 })
  |> int.to_string
}
