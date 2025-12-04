///|
priv enum Direction {
  Left
  Right
}

///|
priv struct Instruction {
  direction : Direction
  steps : Int
}

///|
fn parse_int_simple(s : String) -> Int? {
  let mut result = 0
  let mut found_digit = false
  for i = 0; i < s.length(); i = i + 1 {
    match s.get(i) {
      Some(ch) =>
        if ch >= '0'.to_int() && ch <= '9'.to_int() {
          result = result * 10 + (ch - '0'.to_int())
          found_digit = true
        } else {
          return None
        }
      None => return None
    }
  }
  if found_digit {
    Some(result)
  } else {
    None
  }
}

///|
fn parse_line(line : String) -> Option[Instruction] {
  let len = line.length()
  if len < 2 {
    return None
  }

  // Get first character (returns Int?)
  match line.get(0) {
    Some(first_char) => {
      let dir = if first_char == 'L'.to_int() {
        Direction::Left
      } else if first_char == 'R'.to_int() {
        Direction::Right
      } else {
        return None
      }

      // Get substring from index 1 to end
      let steps_str = try? line[1:].to_string()

      // Try to parse the integer
      match steps_str {
        Ok(s) => match parse_int_simple(s) {
          Some(num) => Some({ direction: dir, steps: num })
          None => None
        }
        Err(_) => None
      }
    }
    None => None
  }
}

///|
fn parse_input(content : String) -> Array[Instruction] {
  let lines_array : Array[String] = []

  // Manually split by newline
  let mut start = 0
  for i = 0; i < content.length(); i = i + 1 {
    match content.get(i) {
      Some(ch) =>
        if ch == '\n'.to_int() {
          try {
            let line = content[start:i].to_string()
            lines_array.push(line)
          } catch {
            _ as e => println("Error extracting line: \{e}")
          }
          start = i + 1
        }
      None => ()
    }
  }

  // Add the last line if exists
  if start < content.length() {
    try {
      let line = content[start:].to_string()
      lines_array.push(line)
    } catch {
      _ as e => println("Error extracting last line: \{e}")
    }
  }
  let instructions : Array[Instruction] = []
  for i = 0; i < lines_array.length(); i = i + 1 {
    let line = lines_array[i]
    // Simple trim - just check if line has content
    if line.length() > 0 {
      match parse_line(line) {
        Some(inst) => instructions.push(inst)
        None => ()
      }
    }
  }
  instructions
}

///|
pub fn solve(content : String) -> Unit {
  let instructions = parse_input(content)
  println("Parsed \{instructions.length()} instructions")

  // Print first few instructions as example
  let limit = if instructions.length() < 5 { instructions.length() } else { 5 }
  for i = 0; i < limit; i = i + 1 {
    let inst = instructions[i]
    let dir_str = match inst.direction {
      Direction::Left => "Left"
      Direction::Right => "Right"
    }
    println("\{dir_str} \{inst.steps}")
  }
}

///|
test "solve" {
  let test_input = "L68\nL30\nR48\nL5\nR60\nL55\nL1\nL99\nR14\nL82\n"
  solve(test_input)
  assert_eq(1, 1)
}

test "write_and_read" {
  let path = "1.txt"
  // write content to the file
  @fs.write_string_to_file(
    "1.txt",
    (
      #|target/
      #|.mooncakes/
      #|
    ),
  )
  // make sure the file has been create
  assert_true(@fs.path_exists(path))
  let byte = @fs.read_file_to_bytes(path)
  // verify file content
  inspect(
    byte,
    content=
    (
      #|b"target/\x0a.mooncakes/\x0a"
    )
    ,
  )
  @fs.remove_file(path)
  assert_false(@fs.path_exists(path))
  try {
    @fs.read_file_to_string(path) |> ignore
  } catch {
    _ as e => inspect(e, content="IOError(\"Failed to read file 1.txt: No such file or directory (os error 2)\")")
  }
  let bytes = Bytes::from_array([65, 97].map(fn(x) { x.to_byte() }))
  @fs.write_bytes_to_file(path, bytes)
  assert_true(@fs.path_exists(path))
  let content = @fs.read_file_to_string(path)
  inspect(content, content="Aa")
  @fs.remove_file(path)
  assert_false(@fs.path_exists(path))
  try {
    @fs.remove_file(path) |> ignore
  } catch {
    _ as e => inspect(e, content="IOError(\"Failed to remove file 1.txt: No such file or directory (os error 2)\")")
  }
}
