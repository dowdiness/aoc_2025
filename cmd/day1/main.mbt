fn main {
  let path = "input.txt"
  let content = try?@fs.read_file_to_string(path)
  match content {
    Ok(c) => println(@lib.solve(c))
    Err(e) => println("Error reading file: \{e}")
  }
}
