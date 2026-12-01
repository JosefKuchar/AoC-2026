import gleam/dict
import gleam/int
import gleam/list
import gleam/order.{type Order}
import gleam/string

pub fn part1(input: String) {
  solve(input, fn(a, b) { int.compare(b, a) })
}

pub fn part2(input: String) {
  solve(input, fn(a, b) { int.compare(a, b) })
}

pub fn solve(input: String, compare: fn(Int, Int) -> Order) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.filter_map(int.parse)
  |> list.group(fn(n) { n })
  |> dict.to_list
  |> list.sort(fn(a, b) { compare(list.length(a.1), list.length(b.1)) })
  |> list.take(3)
  |> list.fold(1, fn(acc, x) { acc * x.0 })
  |> int.to_string
}
