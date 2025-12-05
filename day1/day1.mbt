///|
pub fn solve(content : String) -> Int {
  let lines = content.split("\n")
  let (_, ans) = lines.fold(fn(acc, item) {
    let (cur, total) = acc
    let direction = try? item[0:1]
    let num = try? @strconv.parse_int(item[1:])
    let result = match ( direction, num ) {
      (Ok(['L']), Ok(n)) => {
        let calc = cur - n
        guard calc >= 0 else { (100 - calc.abs() % 100) }
        calc
      }
      (Ok(['R']), Ok(n)) => (cur + n) % 100
      _ => cur
    }
    println("Current: \{cur}, Instruction: \{item}, New: \{result}, Total: \{total}")
    (result, if result == 0 { total + 1 } else { total })
  }, init=(50, 0))
  ans
}

///|
test "solve" {
  let test_input = "L68\nL30\nR48\nL5\nR60\nL55\nL1\nL99\nR14\nL82\n"
  let ans = solve(test_input)
  assert_eq(3, ans)
}
