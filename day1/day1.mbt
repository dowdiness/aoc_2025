///|
pub fn solve1(content : String) -> Int {
  let lines = content.split("\n")
  let (_, ans) = lines.fold(fn(acc, item) {
    let (current, total) = acc
    let direction = try? item[0:1]
    let num = try? @strconv.parse_int(item[1:])
    let result = match ( direction, num ) {
      (Ok(['L']), Ok(n)) => (current - n) % 100
      (Ok(['R']), Ok(n)) => (current + n) % 100
      _ => current
    }
    (result, if result == 0 { total + 1 } else { total })
  }, init=(50, 0))
  ans
}

///|
test "solve" {
  let test_input = "L68\nL30\nR48\nL5\nR60\nL55\nL1\nL99\nR9143\nL82\n"
  let ans = solve1(test_input)
  assert_eq(3, ans)
}
