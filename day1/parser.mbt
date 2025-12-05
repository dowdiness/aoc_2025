///|
pub enum Direction {
  Left
  Right
}

///|
pub struct Instruction {
  direction : Direction
  steps : Int
}

///|
pub fn parse_int_simple(s : String) -> Int? {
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
pub fn parse_input(content : String) -> Array[Instruction] {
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
