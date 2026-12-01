import day01
import gleeunit/should

pub fn part1_test() {
  let input =
    "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"

  day01.part1(input)
  |> should.equal("186276")
}

pub fn part2_test() {
  let input =
    "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"

  day01.part2(input)
  |> should.equal("193050")
}
